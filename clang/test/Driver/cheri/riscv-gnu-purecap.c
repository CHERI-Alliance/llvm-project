// The gnu_purecap environment names the CHERI RISC-V pure-capability ABI with
// glibc. It selects that ABI, a CHERI ISA by default, and the Debian
// multiarch directories riscv64-linux-gnu_purecap.

// RUN: %clang --target=riscv64-linux-gnu_purecap -### -c %s 2>&1 \
// RUN:   | FileCheck --check-prefix=DEFAULT %s
// RUN: %clang --target=riscv64-linux-gnu_purecap -mabi=l64pc128d -### -c %s 2>&1 \
// RUN:   | FileCheck --check-prefix=DEFAULT %s
// With riscv64-linux-gnu, a pure-capability -mabi selects gnu_purecap and so
// the default -march, too.
// RUN: %clang --target=riscv64-linux-gnu -mabi=l64pc128d -### -c %s 2>&1 \
// RUN:   | FileCheck --check-prefix=DEFAULT %s
// DEFAULT: "-cc1" "-triple" "riscv64-unknown-linux-gnu_purecap"
// DEFAULT-SAME: "-target-feature" "+zcheripurecap"
// DEFAULT-SAME: "-target-feature" "+cap-mode"
// DEFAULT-SAME: "-target-abi" "l64pc128d"

// As for lp64*, the floating-point calling convention follows -march.
// RUN: %clang --target=riscv64-linux-gnu_purecap -march=rv64imac_zcheripurecap \
// RUN:   -### -c %s 2>&1 | FileCheck --check-prefix=SOFT-FLOAT %s
// SOFT-FLOAT: "-target-feature" "+cap-mode"
// SOFT-FLOAT-SAME: "-target-abi" "l64pc128"

// RUN: not %clang --target=riscv64-linux-gnu_purecap -mabi=lp64d -### -c %s 2>&1 \
// RUN:   | FileCheck --check-prefix=CONFLICT %s
// CONFLICT: error: ABI 'lp64d' is incompatible with target triple 'riscv64-unknown-linux-gnu_purecap'
// CONFLICT-NOT: error:
// The default ABI of -march must be pure-capability, too.
// RUN: not %clang --target=riscv64-linux-gnu_purecap -march=rv64e_zcheripurecap \
// RUN:   -### -c %s 2>&1 | FileCheck --check-prefix=LP64E %s
// LP64E: error: ABI 'lp64e' is incompatible with target triple 'riscv64-unknown-linux-gnu_purecap'
// LP64E-NOT: error:

// Only RISC-V implements gnu_purecap.
// RUN: not %clang --target=aarch64-linux-gnu_purecap -### -c %s 2>&1 \
// RUN:   | FileCheck --check-prefix=AARCH64 %s
// AARCH64: error: unknown target triple 'aarch64-unknown-linux-gnu_purecap'

// musl keeps its environment.
// RUN: %clang --target=riscv64-linux-musl -march=rv64imafdc_zcheripurecap \
// RUN:   -mabi=l64pc128d -### -c %s 2>&1 | FileCheck --check-prefix=MUSL %s
// MUSL: "-cc1" "-triple" "riscv64-unknown-linux-musl"
// MUSL-SAME: "-target-abi" "l64pc128d"

// RUN: not %clang --target=riscv64-linux-gnu_purecap -march=rv64gc -### -c %s 2>&1 \
// RUN:   | FileCheck --check-prefix=NO-CHERI %s
// NO-CHERI: error: invalid ABI 'l64pc128d', pure capability ABI requires CHERI extension to be specified

// Headers, libraries and the loader are those of riscv64-linux-gnu_purecap,
// never those of riscv64-linux-gnu (lp64d).
// RUN: %clang -### %s 2>&1 --target=riscv64-linux-gnu_purecap \
// RUN:     -rtlib=platform --unwindlib=platform \
// RUN:     --sysroot=%S/Inputs/debian_riscv64_multiarch_tree \
// RUN:   | FileCheck --check-prefix=PURECAP \
// RUN:     --implicit-check-not='{{riscv64-linux-gnu[/"]}}' %s
// With riscv64-linux-gnu, a pure-capability -mabi selects gnu_purecap.
// RUN: %clang -### %s 2>&1 --target=riscv64-linux-gnu \
// RUN:     -march=rv64imafdc_zcheripurecap -mabi=l64pc128d \
// RUN:     -rtlib=platform --unwindlib=platform \
// RUN:     --sysroot=%S/Inputs/debian_riscv64_multiarch_tree \
// RUN:   | FileCheck --check-prefix=PURECAP \
// RUN:     --implicit-check-not='{{riscv64-linux-gnu[/"]}}' %s
// PURECAP: "-cc1" "-triple" "riscv64-unknown-linux-gnu_purecap"
// PURECAP-SAME: "-isysroot" "[[SYSROOT:[^"]+]]"
// PURECAP-SAME: "-internal-externc-isystem" "[[SYSROOT]]/usr/include/riscv64-linux-gnu_purecap"
// PURECAP-SAME: "-internal-externc-isystem" "[[SYSROOT]]/usr/include"
// PURECAP: "{{.*}}ld{{(.exe)?}}" "--sysroot=[[SYSROOT]]"
// PURECAP-SAME: "-dynamic-linker" "/lib/ld-linux-riscv64-l64pc128d.so.1"
// PURECAP-SAME: "[[SYSROOT]]/usr/lib/riscv64-linux-gnu_purecap{{/|\\\\}}Scrt1.o"
// PURECAP-SAME: "-L[[SYSROOT]]/usr/lib/riscv64-linux-gnu_purecap"
// PURECAP-SAME: "-L[[SYSROOT]]/usr/lib"

// riscv64-linux-gnu, including CHERI hybrid code, keeps lp64d.
// RUN: %clang -### %s 2>&1 --target=riscv64-linux-gnu \
// RUN:     -march=rv64imafdc_zcherihybrid -rtlib=platform --unwindlib=platform \
// RUN:     --sysroot=%S/Inputs/debian_riscv64_multiarch_tree \
// RUN:   | FileCheck --check-prefix=HYBRID --implicit-check-not='{{gnu_purecap[/"]}}' %s
// HYBRID: "-cc1" "-triple" "riscv64-unknown-linux-gnu"
// HYBRID-SAME: "-isysroot" "[[SYSROOT:[^"]+]]"
// HYBRID-SAME: "-internal-externc-isystem" "[[SYSROOT]]/usr/include/riscv64-linux-gnu"
// HYBRID: "{{.*}}ld{{(.exe)?}}" "--sysroot=[[SYSROOT]]"
// HYBRID-SAME: "-dynamic-linker" "/lib/ld-linux-riscv64-lp64d.so.1"
// HYBRID-SAME: "[[SYSROOT]]/usr/lib/riscv64-linux-gnu{{/|\\\\}}Scrt1.o"
// HYBRID-SAME: "-L[[SYSROOT]]/usr/lib/riscv64-linux-gnu"

// compiler-rt is in the per-target runtime directory of gnu_purecap, not in
// that of riscv64-linux-gnu (lp64d).
// RUN: %clang --target=riscv64-linux-gnu_purecap -print-runtime-dir \
// RUN:     -resource-dir=%S/Inputs/riscv64_gnu_purecap_resource_dir 2>&1 \
// RUN:   | FileCheck --check-prefix=RUNTIME-PURECAP %s
// RUN: %clang --target=riscv64-linux-gnu -march=rv64imafdc_zcheripurecap \
// RUN:     -mabi=l64pc128d -print-runtime-dir \
// RUN:     -resource-dir=%S/Inputs/riscv64_gnu_purecap_resource_dir 2>&1 \
// RUN:   | FileCheck --check-prefix=RUNTIME-PURECAP %s
// RUNTIME-PURECAP: lib{{/|\\}}riscv64-unknown-linux-gnu_purecap{{$}}
// RUN: %clang --target=riscv64-linux-gnu -print-runtime-dir \
// RUN:     -resource-dir=%S/Inputs/riscv64_gnu_purecap_resource_dir 2>&1 \
// RUN:   | FileCheck --check-prefix=RUNTIME-LP64D %s
// RUNTIME-LP64D: lib{{/|\\}}riscv64-unknown-linux-gnu{{$}}
