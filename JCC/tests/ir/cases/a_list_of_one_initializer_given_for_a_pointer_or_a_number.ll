target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gs@@3UStruct@@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  store i32 0, ptr %v53, align 4
  %t0 = call i32 @"??$read@UA@@@@YAHAEAUSelect@@@Z"(ptr %v53)
  store i32 %t0, ptr %v54, align 4
  %t1 = call ptr @"??$ReadOnly@UA@@@Select@@QEAAAEAU0@W4Optional@@@Z"(ptr %v53, i32 1)
  %t2 = load i32, ptr %v54, align 4
  %t3 = load i32, ptr %v53, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$read@UA@@@@YAHAEAUSelect@@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"?StaticStruct@A@@SAPEAUStruct@@XZ"()
  %t2 = call ptr @"?ReadOnly@Select@@QEAAAEAU1@PEBUStruct@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v49, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$read@UA@@@@YAHAEAUSelect@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$ReadOnly@UA@@@Select@@QEAAAEAU0@W4Optional@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 20000, %L1 ], [ 10000, %L2 ]
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$ReadOnly@UA@@@Select@@QEAAAEAU0@W4Optional@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?StaticStruct@A@@SAPEAUStruct@@XZ"() comdat {
L0:
  ret ptr @"?gs@@3UStruct@@A"
}

$"?StaticStruct@A@@SAPEAUStruct@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?ReadOnly@Select@@QEAAAEAU1@PEBUStruct@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"?ReadOnly@Select@@QEAAAEAU1@PEBUStruct@@@Z" = comdat any

