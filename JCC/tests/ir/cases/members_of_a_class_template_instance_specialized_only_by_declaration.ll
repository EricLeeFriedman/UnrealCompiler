target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$Reg@UF@@UU@@@P@M@@QEAA@XZ"(ptr %v32)
  %t1 = call ptr @"??0?$Reg@UG@@UU@@@P@M@@QEAA@XZ"(ptr %v33)
  %t2 = call i32 @"?Get@?$Reg@UF@@UU@@@P@M@@QEBAHXZ"(ptr %v32)
  %t3 = load i32, ptr %v33, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local ptr @"??0?$Reg@UF@@UU@@@P@M@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 10, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?Get@?$Reg@UF@@UU@@@P@M@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

define dso_local ptr @"??0?$Reg@UG@@UU@@@P@M@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 200, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

