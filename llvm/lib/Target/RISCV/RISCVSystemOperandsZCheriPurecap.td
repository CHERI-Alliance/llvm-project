//===- RISCVSystemOperandsZCheriPurecap.td -----------------*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file defines the symbolic operands permitted for various kinds of
// CHERI RISC-V system instruction.
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// CHERI CSR (control and status register read/write) instruction options.
//===----------------------------------------------------------------------===//


class CheriSysReg<string name, bits<12> op> {
  string Name = name;
  bits<12> Encoding = op;
}

class ZCheriSysReg<string name, bits<12> op>
    : CheriSysReg<name, op>;

multiclass CheriExtSysReg<string name, bits<12> op> {
  def C  : ZCheriSysReg<!strconcat(name, "c"), op>;
}

multiclass CheriSysRegsList {
  def NAME # SysRegsList : GenericTable {
    let FilterClass = "CheriSysReg";
    let Fields = [
      "Name", "Encoding"
    ];

    let PrimaryKey = [ "Encoding" ];
    let PrimaryKeyName = "lookup" # NAME # "SysRegByEncoding";
  }

  def lookup # NAME # SysRegByName : SearchIndex {
    let Table = !cast<GenericTable>(NAME # "SysRegsList");
    let Key = [ "Name" ];
  }
}

defm ZCheri : CheriSysRegsList;

//===----------------------------------------------------------------------===//
// Debug-mode Cheri CSRs
//===----------------------------------------------------------------------===//
defm : CheriExtSysReg<"dpc", 0x7b1>;
defm : CheriExtSysReg<"dscratch0", 0x7b2>;
defm : CheriExtSysReg<"dscratch1", 0x7b3>;
def : ZCheriSysReg<"dinfc", 0x7bd>;

//===----------------------------------------------------------------------===//
// Machine-mode Cheri CSRs
//===----------------------------------------------------------------------===//
defm : CheriExtSysReg<"mtvec", 0x305>;
defm : CheriExtSysReg<"mscratch", 0x340>;
defm : CheriExtSysReg<"mepc", 0x341>;
def : ZCheriSysReg<"mtidc", 0x780>;

//===----------------------------------------------------------------------===//
// Supervisor-mode Cheri CSRs
//===----------------------------------------------------------------------===//
defm : CheriExtSysReg<"stvec", 0x105>;
defm : CheriExtSysReg<"sscratch", 0x140>;
defm : CheriExtSysReg<"sepc", 0x141>;
def : SysReg<"stval2", 0x14b>;
def : ZCheriSysReg<"stidc", 0x580>;

//===----------------------------------------------------------------------===//
// User-mode Cheri CSRs
//===----------------------------------------------------------------------===//
defm : CheriExtSysReg<"jvt", 0x017>;
def : ZCheriSysReg<"utidc", 0x480>;

//===----------------------------------------------------------------------===//
// Zcherihybrid CSRs
//===----------------------------------------------------------------------===//
def : ZCheriSysReg<"dddc", 0x7bc>;
def : ZCheriSysReg<"mtdc", 0x74c>;
def : ZCheriSysReg<"stdc", 0x163>;
def CSR_DDC : ZCheriSysReg<"ddc", 0x416>;

//===----------------------------------------------------------------------===//
// Hypervisor Trap Handling
//===----------------------------------------------------------------------===//
def : SysReg<"htval2", 0x64b>;

//===----------------------------------------------------------------------===//
// Virtual Supervisor Registers
//===----------------------------------------------------------------------===//
defm : CheriExtSysReg<"vstvec", 0x205>;
defm : CheriExtSysReg<"vsscratch", 0x240>;
defm : CheriExtSysReg<"vsepc", 0x241>;
def : ZCheriSysReg<"vstdc", 0x245>;
def : SysReg<"vstval2", 0x24b>;
def : ZCheriSysReg<"vstidc", 0xa80>;
