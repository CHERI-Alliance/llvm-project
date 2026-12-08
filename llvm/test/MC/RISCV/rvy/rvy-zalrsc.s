/// TODO: Update CHERI LR/SC to only require Zalrsc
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

lr.y a0, (a1)
// CHECK: lr.y	a0, (a1)
// CHECK-ASM-SAME: # encoding: [0x7b,0xb5,0x05,0x10]
lr.y.aq a0, (a1)
// CHECK: lr.y.aq	a0, (a1)
// CHECK-ASM-SAME: # encoding: [0x7b,0xb5,0x05,0x14]
lr.y.rl a0, (a1)
// CHECK: lr.y.rl	a0, (a1)
// CHECK-ASM-SAME: # encoding: [0x7b,0xb5,0x05,0x12]
lr.y.aqrl a0, (a1)
// CHECK: lr.y.aqrl	a0, (a1)
// CHECK-ASM-SAME: # encoding: [0x7b,0xb5,0x05,0x16]

sc.y a0, a1, (a2)
// CHECK: sc.y	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x18]
sc.y.aq a0, a1, (a2)
// CHECK: sc.y.aq	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x1c]
sc.y.rl a0, a1, (a2)
// CHECK: sc.y.rl	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x1a]
sc.y.aqrl a0, a1, (a2)
// CHECK: sc.y.aqrl	a0, a1, (a2)
// CHECK-ASM-SAME: # encoding: [0x7b,0x35,0xb6,0x1e]
