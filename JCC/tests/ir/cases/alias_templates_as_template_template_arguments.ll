target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$Ext@UParams@@$$YReg@@@@QEAA@XZ"(ptr %v40)
  %t1 = call i32 @"?Get@?$Ext@UParams@@$$YReg@@@@QEAAHXZ"(ptr %v40)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Ext@UParams@@$$YReg@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t0, i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Ext@UParams@@$$YReg@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Ext@UParams@@$$YReg@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Generic@Base@@QEAAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?Get@?$Ext@UParams@@$$YReg@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?Generic@Base@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Generic@Base@@QEAAHXZ" = comdat any

