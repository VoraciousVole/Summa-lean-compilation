import Lake
open Lake DSL

package FormalSumma where
  -- Standalone public repository; zero external Lean package dependencies.

@[default_target]
lean_lib FormalSumma where
  globs := #[.submodules `FormalSumma, .one `FormalSumma]
