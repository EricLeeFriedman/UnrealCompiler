target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"??H@YAHAEBUOb@@PEBX@Z"(ptr %a0, ptr %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  ret i32 2
}

define dso_local i32 @"?k@@YAHPEADH@Z"(ptr %a0, i32 %a1) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  ret i32 1
}

define dso_local i32 @"?k@@YAHPEBDJ@Z"(ptr %a0, i32 %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %a0, ptr %v43, align 8
  store i32 %a1, ptr %v44, align 4
  ret i32 2
}

define dso_local i32 @"?k2@@YAHPEADPEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  ret i32 1
}

define dso_local i32 @"?k2@@YAHPEBDPEAD@Z"(ptr %a0, ptr %a1) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  ret i32 2
}

define dso_local i32 @"?k3@@YAHPEAD0@Z"(ptr %a0, ptr %a1) {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  ret i32 1
}

define dso_local i32 @"?k3@@YAHPEBDZZ"(ptr %a0, ...) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 2
}

define dso_local i32 @"?m@@YAHPEADH@Z"(ptr %a0, i32 %a1) {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %a0, ptr %v76, align 8
  store i32 %a1, ptr %v77, align 4
  ret i32 1
}

define dso_local i32 @"?m@@YAHPEBDUCo@@@Z"(ptr %a0, i8 %a1) {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v79, align 8
  store i8 %a1, ptr %v80, align 1
  ret i32 2
}

define dso_local void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  %v84 = alloca [1 x i8], align 1
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@Ob@@QEBAHPEBX@Z"(ptr %v83, ptr @.str.0)
  %t1 = call i32 @"??H@YAHAEBUOb@@PEBX@Z"(ptr %v83, ptr @.str.1)
  %t2 = call i32 @"??AOb@@QEBAHPEBX@Z"(ptr %v83, ptr @.str.2)
  call void @"??$show@HHH@@YAXHHH@Z"(i32 %t2, i32 %t1, i32 %t0)
  %t3 = call ptr @"??$?6$$BY01D@@YAAEAUOb@@AEAU0@AEAY01$$CBD@Z"(ptr %v83, ptr @.str.3)
  %t4 = call i32 (ptr, ...) @"?k3@@YAHPEBDZZ"(ptr @.str.5, ptr @.str.4)
  %t5 = call i32 @"?k@@YAHPEBDJ@Z"(ptr @.str.6, i32 1)
  call void @"??$show@HH@@YAXHH@Z"(i32 %t5, i32 %t4)
  %t6 = call ptr @"??0S@@QEAA@PEBXJ@Z"(ptr %v84, ptr @.str.7, i32 1)
  %t7 = call ptr @"??$?0$01@T2@@QEAA@AEAY01$$CBD@Z"(ptr %v85, ptr @.str.8)
  %t8 = call ptr @"??0S@@QEAA@PEBXJ@Z"(ptr %v86, ptr @.str.9, i32 1)
  %t9 = load i8, ptr %m0, align 1
  %t10 = call i32 @"?m@@YAHPEBDUCo@@@Z"(ptr @.str.10, i8 %t9)
  call void @"??$show@H@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?k3@@YAHPEAD0@Z"(ptr @.str.12, ptr @.str.11)
  call void @"??$show@H@@YAXH@Z"(i32 %t11)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?f@Ob@@QEBAHPEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 2
}

$"?f@Ob@@QEBAHPEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"??AOb@@QEBAHPEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 2
}

$"??AOb@@QEBAHPEBX@Z" = comdat any

define linkonce_odr dso_local void @"??$show@HHH@@YAXHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v89 = alloca i32, align 4
  %v90 = alloca i32, align 4
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  store i32 %a1, ptr %v90, align 4
  store i32 %a2, ptr %v91, align 4
  %t0 = load i32, ptr %v89, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v90, align 4
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v91, align 4
  call void @"?told@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$show@HHH@@YAXHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6$$BY01D@@YAAEAUOb@@AEAU0@AEAY01$$CBD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = sext i8 116 to i32
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = load ptr, ptr %v36, align 8
  ret ptr %t1
}

$"??$?6$$BY01D@@YAAEAUOb@@AEAU0@AEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local void @"??$show@HH@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v89 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  store i32 %a1, ptr %v90, align 4
  %t0 = load i32, ptr %v89, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v90, align 4
  call void @"?told@@YAXH@Z"(i32 %t1)
  ret void
}

$"??$show@HH@@YAXHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEBXJ@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  store i32 %a1, ptr %v63, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i8 50 to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@PEBXJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$01@T2@@QEAA@AEAY01$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i8 52 to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$01@T2@@QEAA@AEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local void @"??$show@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  ret void
}

$"??$show@H@@YAXH@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.11 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"x\00", align 1

