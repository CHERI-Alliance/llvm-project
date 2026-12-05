# REQUIRES: riscv

## Verify that -z cheri-force-no-pcc-segment suppresses the PCC segment and
## associated padding section.

# RUN: llvm-mc -filetype=obj -triple=riscv64 -mattr=+zcheripurecap,+cap-mode -target-abi=l64pc128 %s -o %t.o
# RUN: ld.lld -z separate-code -z cheri-force-no-pcc-segment %t.o -o %t
# RUN: llvm-readelf -S -l %t | FileCheck %s

# CHECK-LABEL: Section Headers:
# CHECK-NEXT:    [Nr] Name              Type            Address          Off    Size   ES Flg Lk Inf Al
# CHECK-NEXT:    [ 0]                   NULL            0000000000000000 000000 000000 00      0   0  0
# CHECK-NEXT:    [ 1] .rodata           PROGBITS        0000000000010120 000120 000001 00   A  0   0  1
# CHECK-NEXT:    [ 2] .text             PROGBITS        0000000000011000 001000 000008 00  AX  0   0  4
# CHECK-NOT:          .pad.cheri.pcc

# CHECK-LABEL: Program Headers:
# CHECK-NEXT:    Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
# CHECK-NEXT:    PHDR           0x000040 0x0000000000010040 0x0000000000010040 0x0000e0 0x0000e0 R   0x8
# CHECK-NEXT:    LOAD           0x000000 0x0000000000010000 0x0000000000010000 0x000121 0x000121 R   0x1000
# CHECK-NEXT:    LOAD           0x001000 0x0000000000011000 0x0000000000011000 0x001000 0x001000 R E 0x1000
# CHECK-NOT:     CHERI_PCC

cllc ct0, foo

.rodata
foo:
.space 1
