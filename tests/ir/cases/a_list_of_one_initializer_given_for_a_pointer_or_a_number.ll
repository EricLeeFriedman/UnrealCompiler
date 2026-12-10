target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gs@@3UStruct@@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

define dso_local i32 @"?f@@YAJJ@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?f@@YAJPEBUStruct@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 50
}

define dso_local i32 @"?g@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store i32 0, ptr %v58, align 4
  %t0 = call i32 @"??$read@UA@@@@YAHAEAUSelect@@@Z"(ptr %v58)
  store i32 %t0, ptr %v59, align 4
  %t1 = call i32 @"?f@@YAJJ@Z"(i32 3)
  %t2 = fpext float 0x4004000000000000 to double
  store double %t2, ptr %m0, align 8
  %t3 = call i32 @"?g@@YAHAEBN@Z"(ptr %m0)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v60, align 4
  %t5 = load i32, ptr %v59, align 4
  %t6 = load i32, ptr %v58, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v60, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$read@UA@@@@YAHAEAUSelect@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"?StaticStruct@A@@SAPEAUStruct@@XZ"()
  %t2 = call ptr @"?ReadOnly@Select@@QEAAAEAU1@PEBUStruct@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v48, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$read@UA@@@@YAHAEAUSelect@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?StaticStruct@A@@SAPEAUStruct@@XZ"() comdat {
L0:
  ret ptr @"?gs@@3UStruct@@A"
}

$"?StaticStruct@A@@SAPEAUStruct@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?ReadOnly@Select@@QEAAAEAU1@PEBUStruct@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"?ReadOnly@Select@@QEAAAEAU1@PEBUStruct@@@Z" = comdat any

