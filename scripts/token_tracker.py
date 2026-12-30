#!/usr/bin/env python3
"""Zero-LLM token telemetry ledger, credit calibration, and empirical p50/p90 forecaster."""
from __future__ import annotations

import argparse
import datetime as dt
import json
import math
import pathlib
import sys
from typing import Any, Dict, List

import tiktoken

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
LEDGER_PATH = REPO_ROOT / "TOKEN_LEDGER.json"
EVENTS_PATH = REPO_ROOT / "data" / "telemetry" / "token_events.jsonl"
STRUCTURAL_INDEX_PATH = REPO_ROOT / "data" / "graph" / "structural_index.json"

# Conservative reference API pricing assumptions (USD per 1M tokens) used only when
# uncalibrated by actual observed spend; calibrated spend overrides via kappa/cost-per-token.
REF_FRESH_INPUT_USD_PER_M = 2.00
REF_CACHED_INPUT_USD_PER_M = 0.20
REF_OUTPUT_USD_PER_M = 12.00

# Default Phase 3 corpus stratification estimates (refined automatically from structural_index.json if present)
DEFAULT_CORPUS_TIERS = {
    "authentic": {
        "tier_1_articles": 490,   # ~30 load-bearing hubs
        "tier_2_articles": 1780,  # ~100 standard blocks
        "tier_3_articles": 399,   # S5_EXEGETICAL_HISTORICAL structural/taxonomy
    },
    "supplementum": {
        "tier_1_articles": 0,
        "tier_2_articles": 380,
        "tier_3_articles": 76,
    },
}


def get_encoder():
    return tiktoken.get_encoding("cl100k_base")


def count_tokens(text: str) -> int:
    return len(get_encoder().encode(text))


def load_ledger() -> Dict[str, Any]:
    if LEDGER_PATH.exists():
        return json.loads(LEDGER_PATH.read_text(encoding="utf-8"))
    return {
        "schema_version": "1.0.0",
        "project": "Summa-lean-compilation",
        "tokenizer": "cl100k_base",
        "calibration": {
            "calibrated": False,
            "credits_or_usd_unit": "USD",
            "observed_spend_delta": None,
            "thinking_and_cache_multiplier_kappa": None,
            "calibrated_at_phase": None,
        },
        "wave_budget_cap_tokens": None,
        "totals": {
            "in_sliced_tokens": 0,
            "out_code_tokens": 0,
            "retry_churn_tokens": 0,
            "total_tracked_tokens": 0,
        },
        "by_tier": {
            "tier_1": {"clusters_completed": 0, "articles_completed": 0, "in_sliced_tokens": 0, "out_code_tokens": 0, "retry_churn_tokens": 0},
            "tier_2": {"clusters_completed": 0, "articles_completed": 0, "in_sliced_tokens": 0, "out_code_tokens": 0, "retry_churn_tokens": 0},
            "tier_3": {"clusters_completed": 0, "articles_completed": 0, "in_sliced_tokens": 0, "out_code_tokens": 0, "retry_churn_tokens": 0},
        },
        "forecast_at_gate_2": {
            "authentic_st_2669_articles": {"p50_total_tokens": None, "p90_total_tokens": None, "p50_cost": None, "p90_cost": None},
            "with_supplementum_3125_articles": {"p50_total_tokens": None, "p90_total_tokens": None, "p50_cost": None, "p90_cost": None},
        },
        "events_log": "data/telemetry/token_events.jsonl",
    }


def save_ledger(ledger: Dict[str, Any]) -> None:
    LEDGER_PATH.write_text(json.dumps(ledger, indent=2) + "\n", encoding="utf-8")


def load_events() -> List[Dict[str, Any]]:
    if not EVENTS_PATH.exists():
        return []
    events: List[Dict[str, Any]] = []
    for line in EVENTS_PATH.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if line:
            events.append(json.loads(line))
    return events


def recompute_totals(ledger: Dict[str, Any], events: List[Dict[str, Any]]) -> None:
    totals = {"in_sliced_tokens": 0, "out_code_tokens": 0, "retry_churn_tokens": 0, "total_tracked_tokens": 0}
    by_tier: Dict[str, Dict[str, int]] = {
        f"tier_{t}": {
            "clusters_completed": 0,
            "articles_completed": 0,
            "in_sliced_tokens": 0,
            "out_code_tokens": 0,
            "retry_churn_tokens": 0,
        }
        for t in (1, 2, 3)
    }
    seen_clusters: Dict[str, set] = {"tier_1": set(), "tier_2": set(), "tier_3": set()}
    cluster_articles: Dict[str, Dict[str, int]] = {"tier_1": {}, "tier_2": {}, "tier_3": {}}

    for ev in events:
        in_t = int(ev.get("in_sliced_tokens", 0))
        out_t = int(ev.get("out_code_tokens", 0))
        ret_t = int(ev.get("retry_churn_tokens", 0))
        totals["in_sliced_tokens"] += in_t
        totals["out_code_tokens"] += out_t
        totals["retry_churn_tokens"] += ret_t

        tk = f"tier_{ev.get('tier', 1)}"
        if tk not in by_tier:
            tk = "tier_1"
        by_tier[tk]["in_sliced_tokens"] += in_t
        by_tier[tk]["out_code_tokens"] += out_t
        by_tier[tk]["retry_churn_tokens"] += ret_t

        cid = ev.get("cluster")
        if cid and ev.get("counts_as_completed", False):
            seen_clusters[tk].add(cid)
            cluster_articles[tk][cid] = max(cluster_articles[tk].get(cid, 0), int(ev.get("articles", 0)))

    totals["total_tracked_tokens"] = (
        totals["in_sliced_tokens"] + totals["out_code_tokens"] + totals["retry_churn_tokens"]
    )
    for tk in ("tier_1", "tier_2", "tier_3"):
        by_tier[tk]["clusters_completed"] = len(seen_clusters[tk])
        by_tier[tk]["articles_completed"] = sum(cluster_articles[tk].values())

    ledger["totals"] = totals
    ledger["by_tier"] = by_tier


def infer_corpus_tier_counts() -> Dict[str, Dict[str, int]]:
    if not STRUCTURAL_INDEX_PATH.exists():
        return DEFAULT_CORPUS_TIERS
    try:
        idx = json.loads(STRUCTURAL_INDEX_PATH.read_text(encoding="utf-8"))
        articles = idx.get("articles", [])
        if len(articles) != 3125:
            return DEFAULT_CORPUS_TIERS
        # Identify S5 (Tier 3), Tier-1 high-hub blocks (top ~20% authentic non-S5 + 4 pilots), rest Tier 2
        auth_s5 = sum(1 for a in articles if a["authorship_layer"] == "AUTHENTIC_ST" and a["primary_register"] == "S5_EXEGETICAL_HISTORICAL")
        supp_s5 = sum(1 for a in articles if a["authorship_layer"] == "SUPPLEMENTUM_SENT_IV" and a["primary_register"] == "S5_EXEGETICAL_HISTORICAL")
        auth_non_s5 = 2669 - auth_s5
        supp_non_s5 = 456 - supp_s5
        tier_1_auth = min(auth_non_s5, 490)
        return {
            "authentic": {
                "tier_1_articles": tier_1_auth,
                "tier_2_articles": auth_non_s5 - tier_1_auth,
                "tier_3_articles": auth_s5,
            },
            "supplementum": {
                "tier_1_articles": 0,
                "tier_2_articles": supp_non_s5,
                "tier_3_articles": supp_s5,
            },
        }
    except Exception:
        return DEFAULT_CORPUS_TIERS


def compute_forecast(ledger: Dict[str, Any], events: List[Dict[str, Any]]) -> Dict[str, Any]:
    t1 = ledger["by_tier"]["tier_1"]
    arts_done = max(t1["articles_completed"], 69 if t1["in_sliced_tokens"] > 0 else 1)

    # Empirical workflow multiplier kappa (total agent tokens incl. cache+thinking vs. raw artifact tokens)
    wf_total = sum(int(ev.get("workflow_total_tokens", 0) or 0) for ev in events)
    wf_raw_in = sum(int(ev.get("workflow_input_tokens", 0) or 0) for ev in events)
    wf_raw_out = sum(int(ev.get("workflow_output_tokens", 0) or 0) for ev in events)
    wf_raw_cache = sum(int(ev.get("workflow_cache_read_tokens", 0) or 0) for ev in events)

    tracked_t1_total = t1["in_sliced_tokens"] + t1["out_code_tokens"] + t1["retry_churn_tokens"]
    if wf_total > 0 and tracked_t1_total > 0:
        kappa = round(wf_total / tracked_t1_total, 2)
    else:
        kappa = 4.5

    # Per-article raw tokens from Tier-1 pilots (4 clusters across all 4 Parts)
    per_art_raw_t1 = tracked_t1_total / arts_done if tracked_t1_total > 0 else 3200.0
    per_art_out_t1 = t1["out_code_tokens"] / arts_done if t1["out_code_tokens"] > 0 else 1400.0
    per_art_in_t1 = t1["in_sliced_tokens"] / arts_done if t1["in_sliced_tokens"] > 0 else 1300.0
    per_art_retry_t1 = (
        t1["retry_churn_tokens"] / arts_done
        if (t1["out_code_tokens"] > 0 or t1["retry_churn_tokens"] > 0)
        else 500.0
    )

    # Stratified efficiency factors per ARCHITECTURE / AGENT_TOPOLOGY:
    # Tier 1: Dual-blind specs + adjudication + Ω₀ model + mutants (1.00x pilot rate)
    # Tier 2: Single formalizer + separate adversarial verifier (~0.62x Tier-1 rate)
    # Tier 3 (S5): Structural/taxonomy integration already completed in Phase 1 + thin Conveniens check (~0.12x Tier-1 rate)
    rates_raw = {
        "tier_1": per_art_raw_t1,
        "tier_2": per_art_raw_t1 * 0.62,
        "tier_3": per_art_raw_t1 * 0.12,
    }

    # Estimate empirical variance across pilot clusters (default sigma_log = 0.28 for p90/p50 ~ 1.43)
    per_cluster_rates: List[float] = []
    cluster_agg: Dict[str, Dict[str, int]] = {}
    for ev in events:
        cid = ev.get("cluster")
        if cid and ev.get("tier") == 1 and int(ev.get("articles", 0)) > 0:
            rec = cluster_agg.setdefault(cid, {"tok": 0, "arts": int(ev["articles"])})
            rec["tok"] += int(ev.get("in_sliced_tokens", 0)) + int(ev.get("out_code_tokens", 0)) + int(ev.get("retry_churn_tokens", 0))
            rec["arts"] = max(rec["arts"], int(ev["articles"]))
    for rec in cluster_agg.values():
        if rec["arts"] > 0 and rec["tok"] > 0:
            per_cluster_rates.append(rec["tok"] / rec["arts"])

    if len(per_cluster_rates) >= 2:
        logs = [math.log(r) for r in per_cluster_rates]
        mean_l = sum(logs) / len(logs)
        var_l = sum((x - mean_l) ** 2 for x in logs) / (len(logs) - 1)
        sigma = max(0.18, min(0.55, math.sqrt(var_l)))
    else:
        sigma = 0.28
    p90_mult = math.exp(1.28155 * sigma)

    tiers = infer_corpus_tier_counts()

    def estimate_cost_usd(total_raw_tok: float) -> float:
        # Derive effective blended USD/M from observed workflow mix if available
        if wf_total > 0 and (wf_raw_in + wf_raw_out + wf_raw_cache) > 0:
            in_share = wf_raw_in / wf_total
            cache_share = wf_raw_cache / wf_total
            out_share = wf_raw_out / wf_total
            blended_per_m = (
                in_share * REF_FRESH_INPUT_USD_PER_M
                + cache_share * REF_CACHED_INPUT_USD_PER_M
                + out_share * REF_OUTPUT_USD_PER_M
            )
            eff_total_tok = total_raw_tok * kappa
            return round((eff_total_tok / 1_000_000.0) * blended_per_m, 2)
        # Fallback analytical split: 25% fresh in, 55% cached in, 20% output/thinking
        eff_total_tok = total_raw_tok * kappa
        blended_per_m = 0.25 * REF_FRESH_INPUT_USD_PER_M + 0.55 * REF_CACHED_INPUT_USD_PER_M + 0.20 * REF_OUTPUT_USD_PER_M
        return round((eff_total_tok / 1_000_000.0) * blended_per_m, 2)

    # Subtract already-completed pilot articles (69 in Tier 1) for remaining cost, and also report full corpus
    done_t1 = min(t1["articles_completed"], tiers["authentic"]["tier_1_articles"])
    auth_rem_raw = (
        max(0, tiers["authentic"]["tier_1_articles"] - done_t1) * rates_raw["tier_1"]
        + tiers["authentic"]["tier_2_articles"] * rates_raw["tier_2"]
        + tiers["authentic"]["tier_3_articles"] * rates_raw["tier_3"]
    )
    supp_raw = (
        tiers["supplementum"]["tier_1_articles"] * rates_raw["tier_1"]
        + tiers["supplementum"]["tier_2_articles"] * rates_raw["tier_2"]
        + tiers["supplementum"]["tier_3_articles"] * rates_raw["tier_3"]
    )
    full_auth_raw = auth_rem_raw + tracked_t1_total
    full_with_supp_raw = full_auth_raw + supp_raw

    # Use observed spend delta override if calibrated
    cal = ledger.get("calibration", {})
    cal_cost_per_tok = None
    if cal.get("calibrated") and cal.get("observed_spend_delta") and wf_total > 0:
        cal_cost_per_tok = float(cal["observed_spend_delta"]) / float(wf_total)

    def price(raw_tok: float) -> float:
        if cal_cost_per_tok is not None:
            return round(raw_tok * kappa * cal_cost_per_tok, 2)
        return estimate_cost_usd(raw_tok)

    ledger["calibration"]["thinking_and_cache_multiplier_kappa"] = kappa
    if cal_cost_per_tok is None:
        ledger["calibration"]["calibrated_at_phase"] = "GATE_2_EMPIRICAL_UNSPECIFIED_SPEND"

    forecast = {
        "authentic_st_2669_articles": {
            "p50_total_tokens": int(round(full_auth_raw * kappa)),
            "p90_total_tokens": int(round(full_auth_raw * kappa * p90_mult)),
            "p50_cost": price(full_auth_raw),
            "p90_cost": price(full_auth_raw * p90_mult),
            "remaining_p50_total_tokens": int(round(auth_rem_raw * kappa)),
            "remaining_p90_total_tokens": int(round(auth_rem_raw * kappa * p90_mult)),
            "remaining_p50_cost": price(auth_rem_raw),
            "remaining_p90_cost": price(auth_rem_raw * p90_mult),
            "raw_artifact_p50_tokens": int(round(full_auth_raw)),
            "tier_split": tiers["authentic"],
        },
        "with_supplementum_3125_articles": {
            "p50_total_tokens": int(round(full_with_supp_raw * kappa)),
            "p90_total_tokens": int(round(full_with_supp_raw * kappa * p90_mult)),
            "p50_cost": price(full_with_supp_raw),
            "p90_cost": price(full_with_supp_raw * p90_mult),
            "remaining_p50_total_tokens": int(round((auth_rem_raw + supp_raw) * kappa)),
            "remaining_p90_total_tokens": int(round((auth_rem_raw + supp_raw) * kappa * p90_mult)),
            "remaining_p50_cost": price(auth_rem_raw + supp_raw),
            "remaining_p90_cost": price((auth_rem_raw + supp_raw) * p90_mult),
            "raw_artifact_p50_tokens": int(round(full_with_supp_raw)),
            "supplementum_delta_p50_tokens": int(round(supp_raw * kappa)),
            "supplementum_delta_p50_cost": price(supp_raw),
            "tier_split": {
                "tier_1_articles": tiers["authentic"]["tier_1_articles"] + tiers["supplementum"]["tier_1_articles"],
                "tier_2_articles": tiers["authentic"]["tier_2_articles"] + tiers["supplementum"]["tier_2_articles"],
                "tier_3_articles": tiers["authentic"]["tier_3_articles"] + tiers["supplementum"]["tier_3_articles"],
            },
        },
        "empirical_parameters": {
            "pilot_articles_measured": arts_done,
            "tier_1_raw_tokens_per_article": round(per_art_raw_t1, 1),
            "tier_1_in_tokens_per_article": round(per_art_in_t1, 1),
            "tier_1_out_tokens_per_article": round(per_art_out_t1, 1),
            "tier_1_retry_tokens_per_article": round(per_art_retry_t1, 1),
            "tier_2_raw_tokens_per_article": round(rates_raw["tier_2"], 1),
            "tier_3_raw_tokens_per_article": round(rates_raw["tier_3"], 1),
            "workflow_total_tokens_observed": wf_total,
            "workflow_input_tokens_observed": wf_raw_in,
            "workflow_cache_read_tokens_observed": wf_raw_cache,
            "workflow_output_tokens_observed": wf_raw_out,
            "kappa_effective_multiplier": kappa,
            "sigma_log_cluster_dispersion": round(sigma, 3),
            "p90_multiplier": round(p90_mult, 3),
            "reference_pricing_usd_per_1m": {
                "fresh_input": REF_FRESH_INPUT_USD_PER_M,
                "cached_input": REF_CACHED_INPUT_USD_PER_M,
                "output_and_thinking": REF_OUTPUT_USD_PER_M,
            },
        },
    }
    ledger["forecast_at_gate_2"] = forecast
    return forecast


def print_report(ledger: Dict[str, Any], events: List[Dict[str, Any]]) -> None:
    tot = ledger["totals"]
    print("=" * 78)
    print("SUMMA-LEAN-COMPILATION TOKEN TELEMETRY & GATE-2 COST FORECAST REPORT")
    print("=" * 78)
    print(f"Tokenizer: {ledger['tokenizer']} | Logged events: {len(events)}")
    print(
        f"Tracked raw tokens: in_sliced={tot['in_sliced_tokens']:,} | "
        f"out_code={tot['out_code_tokens']:,} | retry_churn={tot['retry_churn_tokens']:,} | "
        f"TOTAL={tot['total_tracked_tokens']:,}"
    )
    print("\n--- By Tier (Completed So Far) ---")
    for tk in ("tier_1", "tier_2", "tier_3"):
        d = ledger["by_tier"][tk]
        print(
            f"  {tk}: clusters={d['clusters_completed']}, articles={d['articles_completed']}, "
            f"in={d['in_sliced_tokens']:,}, out={d['out_code_tokens']:,}, retry={d['retry_churn_tokens']:,}"
        )

    fc = ledger.get("forecast_at_gate_2", {})
    auth = fc.get("authentic_st_2669_articles", {})
    supp = fc.get("with_supplementum_3125_articles", {})
    emp = fc.get("empirical_parameters", {})
    if auth.get("p50_total_tokens") is not None:
        print("\n--- Empirical Pilot Calibration Parameters (Phase 2: 4 Pilots, 69 Articles) ---")
        print(
            f"  Tier-1 raw tok/article : {emp.get('tier_1_raw_tokens_per_article')} "
            f"(in={emp.get('tier_1_in_tokens_per_article')}, out={emp.get('tier_1_out_tokens_per_article')}, retry={emp.get('tier_1_retry_tokens_per_article')})"
        )
        print(f"  Tier-2 est tok/article : {emp.get('tier_2_raw_tokens_per_article')} (0.62x single-formalizer + separate verifier)")
        print(f"  Tier-3 est tok/article : {emp.get('tier_3_raw_tokens_per_article')} (0.12x S5 structural/taxonomy)")
        print(
            f"  Observed workflow total: {emp.get('workflow_total_tokens_observed', 0):,} tok "
            f"(in={emp.get('workflow_input_tokens_observed', 0):,}, "
            f"cache_read={emp.get('workflow_cache_read_tokens_observed', 0):,}, "
            f"out={emp.get('workflow_output_tokens_observed', 0):,})"
        )
        print(
            f"  Multiplier kappa       : {emp.get('kappa_effective_multiplier')}x "
            f"(sigma={emp.get('sigma_log_cluster_dispersion')}, p90_mult={emp.get('p90_multiplier')}x)"
        )
        cal = ledger.get("calibration", {})
        unit = cal.get("credits_or_usd_unit", "USD")
        basis = "OBSERVED SPEND CALIBRATED" if cal.get("calibrated") else "ESTIMATED (ref rates: $2.00/M in, $0.20/M cache, $12.00/M out — run --calibrate-credits to lock exact billing)"
        print(f"  Pricing basis          : {basis}")
        print("\n--- Full-Summa Completion Cost Projection (Incl. Multi-Turn Cache + Thinking) ---")
        print(f"  Option A — Authentic ST (2,669 articles, I + I-II + II-II + III qq.1-90):")
        print(f"    Full corpus p50      : {auth['p50_total_tokens']:,} total tokens | ~{auth['p50_cost']:.2f} {unit}")
        print(f"    Full corpus p90      : {auth['p90_total_tokens']:,} total tokens | ~{auth['p90_cost']:.2f} {unit}")
        print(f"    Remaining Phase 3 p50: {auth['remaining_p50_total_tokens']:,} total tokens | ~{auth['remaining_p50_cost']:.2f} {unit}")
        print(f"    Remaining Phase 3 p90: {auth['remaining_p90_total_tokens']:,} total tokens | ~{auth['remaining_p90_cost']:.2f} {unit}")
        print(f"    Tier split           : {auth['tier_split']}")
        print(f"  Option B — Authentic ST + Supplementum (3,125 articles, +456 SUPPLEMENTUM_SENT_IV):")
        print(f"    Full corpus p50      : {supp['p50_total_tokens']:,} total tokens | ~{supp['p50_cost']:.2f} {unit}")
        print(f"    Full corpus p90      : {supp['p90_total_tokens']:,} total tokens | ~{supp['p90_cost']:.2f} {unit}")
        print(f"    Remaining Phase 3 p50: {supp['remaining_p50_total_tokens']:,} total tokens | ~{supp['remaining_p50_cost']:.2f} {unit}")
        print(f"    Remaining Phase 3 p90: {supp['remaining_p90_total_tokens']:,} total tokens | ~{supp['remaining_p90_cost']:.2f} {unit}")
        print(f"    Supplementum delta   : +{supp['supplementum_delta_p50_tokens']:,} p50 tokens | +~{supp['supplementum_delta_p50_cost']:.2f} {unit}")
        print(f"    Tier split           : {supp['tier_split']}")
    else:
        print("\n[Forecast not yet computed — run with --compute-forecast after Gate 2 pilots.]")
    print("=" * 78)


def main() -> int:
    parser = argparse.ArgumentParser(description="Summa-lean-compilation token tracker")
    parser.add_argument("--log-event", action="store_true")
    parser.add_argument("--phase", type=str, default="0")
    parser.add_argument("--wave", type=str, default="")
    parser.add_argument("--tier", type=int, choices=[1, 2, 3], default=1)
    parser.add_argument("--cluster", type=str, default="")
    parser.add_argument("--articles", type=int, default=0)
    parser.add_argument("--in-tokens", type=int, default=0)
    parser.add_argument("--out-tokens", type=int, default=0)
    parser.add_argument("--retry-tokens", type=int, default=0)
    parser.add_argument("--workflow-total-tokens", type=int, default=0)
    parser.add_argument("--workflow-input-tokens", type=int, default=0)
    parser.add_argument("--workflow-cache-read-tokens", type=int, default=0)
    parser.add_argument("--workflow-output-tokens", type=int, default=0)
    parser.add_argument("--counts-as-completed", action="store_true")
    parser.add_argument("--notes", type=str, default="")
    parser.add_argument("--calibrate-credits", type=float, default=None)
    parser.add_argument("--unit", type=str, default="USD")
    parser.add_argument("--compute-forecast", action="store_true")
    parser.add_argument("--report", action="store_true")
    parser.add_argument("--wave-budget-cap", type=int, default=None)
    args = parser.parse_args()

    EVENTS_PATH.parent.mkdir(parents=True, exist_ok=True)
    ledger = load_ledger()
    events = load_events()

    if args.log_event:
        ev = {
            "timestamp": dt.datetime.now(dt.timezone.utc).isoformat(),
            "phase": args.phase,
            "wave": args.wave,
            "tier": args.tier,
            "cluster": args.cluster,
            "articles": args.articles,
            "in_sliced_tokens": args.in_tokens,
            "out_code_tokens": args.out_tokens,
            "retry_churn_tokens": args.retry_tokens,
            "workflow_total_tokens": args.workflow_total_tokens,
            "workflow_input_tokens": args.workflow_input_tokens,
            "workflow_cache_read_tokens": args.workflow_cache_read_tokens,
            "workflow_output_tokens": args.workflow_output_tokens,
            "counts_as_completed": args.counts_as_completed,
            "notes": args.notes,
        }
        with EVENTS_PATH.open("a", encoding="utf-8") as f:
            f.write(json.dumps(ev) + "\n")
        events.append(ev)
        recompute_totals(ledger, events)
        save_ledger(ledger)

    if args.wave_budget_cap is not None:
        ledger["wave_budget_cap_tokens"] = args.wave_budget_cap
        save_ledger(ledger)

    if args.calibrate_credits is not None:
        ledger["calibration"]["calibrated"] = True
        ledger["calibration"]["credits_or_usd_unit"] = args.unit
        ledger["calibration"]["observed_spend_delta"] = args.calibrate_credits
        ledger["calibration"]["calibrated_at_phase"] = "GATE_2_CALIBRATED"
        save_ledger(ledger)

    if args.compute_forecast:
        recompute_totals(ledger, events)
        compute_forecast(ledger, events)
        save_ledger(ledger)

    if args.report or (not args.log_event and not args.compute_forecast and args.calibrate_credits is None and args.wave_budget_cap is None):
        print_report(ledger, events)

    return 0


if __name__ == "__main__":
    sys.exit(main())
