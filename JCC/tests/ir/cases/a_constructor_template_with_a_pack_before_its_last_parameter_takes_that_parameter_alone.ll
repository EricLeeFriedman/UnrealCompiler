target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Al@@QEAA@H@Z"(ptr %v40, i32 3)
  %t1 = call i32 @"??$make_paren@U?$Holder@HUAl@@@@@@YAHAEBUAl@@@Z"(ptr %v40)
  %t2 = call i32 @"??$make_brace@U?$Holder@HUAl@@@@@@YAHAEBUAl@@@Z"(ptr %v40)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0Al@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Al@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make_paren@U?$Holder@HUAl@@@@@@YAHAEBUAl@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v33 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??$?0$$V@?$Holder@HUAl@@@@QEAA@AEBUAl@@@Z"(ptr %v33, ptr %t0)
  %t2 = load i32, ptr %v33, align 4
  ret i32 %t2
}

$"??$make_paren@U?$Holder@HUAl@@@@@@YAHAEBUAl@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make_brace@U?$Holder@HUAl@@@@@@YAHAEBUAl@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call ptr @"??$?0$$V@?$Holder@HUAl@@@@QEAA@AEBUAl@@@Z"(ptr %v38, ptr %t0)
  %t2 = load i32, ptr %v38, align 4
  ret i32 %t2
}

$"??$make_brace@U?$Holder@HUAl@@@@@@YAHAEBUAl@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@?$Holder@HUAl@@@@QEAA@AEBUAl@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$$V@?$Holder@HUAl@@@@QEAA@AEBUAl@@@Z" = comdat any

