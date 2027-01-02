target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXAEAU?$E@$00@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call ptr @"??$?0$$V@?$SF@H@@QEAA@XZ"(ptr %m0)
  call void @"??$seed@U?$SF@H@@@?$E@$00@@QEAAX$$QEAU?$SF@H@@@Z"(ptr %t0, ptr %m0)
  ret void
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %v68 = alloca [4 x i8], align 4
  %t0 = sext i32 1 to i64
  %t1 = call ptr @"??0?$E@$00@@QEAA@_K@Z"(ptr %v68, i64 %t0)
  call void @"?f@@YAXAEAU?$E@$00@@@Z"(ptr %v68)
  %t2 = load i32, ptr %v68, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca i32, align 4
  store i32 0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v70, align 4
  %t4 = load i32, ptr %v70, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$SF@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@?$SF@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$seed@U?$SF@H@@@?$E@$00@@QEAAX$$QEAU?$SF@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = load ptr, ptr %v72, align 8
  %t3 = call ptr @"??$?0U?$SF@H@@@?$E@$00@@QEAA@$$QEAU?$SF@H@@Utag@@@Z"(ptr %t0, ptr %t2, i8 %t1)
  ret void
}

$"??$seed@U?$SF@H@@@?$E@$00@@QEAAX$$QEAU?$SF@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$E@$00@@QEAA@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$E@$00@@QEAA@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$SF@H@@@?$E@$00@@QEAA@$$QEAU?$SF@H@@Utag@@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  store i8 %a1, ptr %v55, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$SF@H@@@?$E@$00@@QEAA@$$QEAU?$SF@H@@Utag@@@Z" = comdat any

