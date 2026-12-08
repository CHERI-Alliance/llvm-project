// RUN: llvm-mc --triple=riscv32 -mattr=+y,+h --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv32 --mattr=+y,+h --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv64 --mattr=+y,+h --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv64 --mattr=+y,+h --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv32 -mattr=+y,+h,+cap-mode -target-abi il32pc64 --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv32 --mattr=+y,+h,+cap-mode -target-abi il32pc64 --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s
// RUN: llvm-mc --triple=riscv64 --mattr=+y,+h,+cap-mode -target-abi l64pc128 --riscv-no-aliases --show-encoding < %s \
// RUN:   | FileCheck --check-prefixes=CHECK,CHECK-ASM %s
// RUN: llvm-mc --filetype=obj --triple=riscv64 --mattr=+y,+h,+cap-mode -target-abi l64pc128 --riscv-add-build-attributes < %s \
// RUN:   | llvm-objdump -M no-aliases -d --no-print-imm-hex - | FileCheck %s

hlv.y a0, (a1)
// CHECK: hlv.y	a0, (a1)
// CHECK-ASM-SAME: # encoding: [0x73,0xc5,0x05,0x70]
hsv.y a0, (a1)
// CHECK: hsv.y	a0, (a1)
// CHECK-ASM-SAME: # encoding: [0x73,0xc0,0xa5,0x72]
