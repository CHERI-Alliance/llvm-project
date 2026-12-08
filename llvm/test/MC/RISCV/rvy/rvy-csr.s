// RUN: llvm-mc --triple=riscv32 -mattr=+y,+cap-mode -target-abi il32pc64 --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv32 --mattr=+y,+cap-mode -target-abi il32pc64 --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv64 --mattr=+y,+cap-mode -target-abi l64pc128 --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv64 --mattr=+y,+cap-mode -target-abi l64pc128 --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s

csrrw a0, dpc, a1
// CHECK: csrrw	a0, dpc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x15,0x7b]
csrrw a0, dscratch0, a1
// CHECK: csrrw	a0, dscratch0, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x25,0x7b]
csrrw a0, dscratch1, a1
// CHECK: csrrw	a0, dscratch1, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x35,0x7b]
csrrw a0, drootcsel, a1
// CHECK: csrrw	a0, drootcsel, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xd5,0x7b]
csrrw a0, drootc, a1
// CHECK: csrrw	a0, drootc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xe5,0x7b]

csrrw a0, mtvec, a1
// CHECK: csrrw	a0, mtvec, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x55,0x30]
csrrw a0, mscratch, a1
// CHECK: csrrw	a0, mscratch, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x05,0x34]
csrrw a0, mepc, a1
// CHECK: csrrw	a0, mepc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x15,0x34]
csrrw a0, mtidc, a1
// CHECK: csrrw	a0, mtidc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xf5,0x37]

csrrw a0, stvec, a1
// CHECK: csrrw	a0, stvec, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x55,0x10]
csrrw a0, sscratch, a1
// CHECK: csrrw	a0, sscratch, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x05,0x14]
csrrw a0, sepc, a1
// CHECK: csrrw	a0, sepc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x15,0x14]
csrrw a0, stidc, a1
// CHECK: csrrw	a0, stidc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xf5,0x17]

csrrw a0, jvt, a1
// CHECK: csrrw	a0, jvt, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x75,0x01]
csrrw a0, utidc, a1
// CHECK: csrrw	a0, utidc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xf5,0x07]

csrrw a0, dddc, a1
// CHECK: csrrw	a0, dddc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xf5,0x7b]
csrrw a0, ddc, a1
// CHECK: csrrw	a0, ddc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xf5,0x03]

csrrw a0, vstvec, a1
// CHECK: csrrw	a0, vstvec, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x55,0x20]
csrrw a0, vsscratch, a1
// CHECK: csrrw	a0, vsscratch, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x05,0x24]
csrrw a0, vsepc, a1
// CHECK: csrrw	a0, vsepc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0x15,0x24]
csrrw a0, vstidc, a1
// CHECK: csrrw	a0, vstidc, a1
// CHECK-ASM-SAME: # encoding: [0x73,0x95,0xf5,0x27]
