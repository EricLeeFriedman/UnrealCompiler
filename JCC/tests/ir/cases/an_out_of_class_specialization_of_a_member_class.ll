target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca [16 x i8], align 4
  %t0 = call ptr @"??0?$Cmd@$0N@@@QEAA@H@Z"(ptr %v53, i32 3)
  %t1 = getelementptr inbounds i8, ptr %v53, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v53, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0?$Cmd@$0N@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v49, align 4
  %t2 = call ptr @"??0?$IB@$0N@@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 4, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Cmd@$0N@@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$IB@$0N@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$IB@$0N@@@QEAA@H@Z" = comdat any

