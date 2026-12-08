/// TODO: Update CHERI AMOs to only require Zaamo
// RUN: llvm-mc --triple=riscv32 -mattr=+y,+a --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv32 --mattr=+y,+a --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv64 --mattr=+y,+a --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv64 --mattr=+y,+a --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv32 -mattr=+y,+a,+cap-mode -target-abi il32pc64 --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv32 --mattr=+y,+a,+cap-mode -target-abi il32pc64 --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv64 --mattr=+y,+a,+cap-mode -target-abi l64pc128 --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv64 --mattr=+y,+a,+cap-mode -target-abi l64pc128 --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s

amoswap.y a0, a1, (a2)
// CHECK: amoswap.y	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x08]
amoswap.y.aq a0, a1, (a2)
// CHECK: amoswap.y.aq	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x0c]
amoswap.y.rl a0, a1, (a2)
// CHECK: amoswap.y.rl	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x0a]
amoswap.y.aqrl a0, a1, (a2)
// CHECK: amoswap.y.aqrl	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x0e]
