// RUN: llvm-mc --triple=riscv32 -mattr=+y,+zyhybrid --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv32 --mattr=+y,+zyhybrid --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv64 --mattr=+y,+zyhybrid --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv64 --mattr=+y,+zyhybrid --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s

ymoder a0, a1
// CHECK: ymoder	a0, a1
// CHECK-ASM-SAME: # encoding: [0x7b,0x85,0x65,0xf4]
ymodew a0, a1, a2
// CHECK: ymodew	a0, a1, a2
// CHECK-ASM-SAME: # encoding: [0x7b,0x85,0xc5,0x56]
ymodeswy
// CHECK: ymodeswy
// CHECK-ASM-SAME: # encoding: [0x7b,0x00,0x00,0x56]
ymodeswi
// CHECK: ymodeswi
// CHECK-ASM-SAME: # encoding: [0x7b,0x00,0x10,0x56]
