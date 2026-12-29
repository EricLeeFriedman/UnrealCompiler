target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHAEBQEAX@Z"(ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  ret i32 1
}

define dso_local i32 @"?one@@YAH$$QEAPEBX@Z"(ptr %a0) {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  ret i32 2
}

define dso_local i32 @"?two@@YAH$$QEAPEAX@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  ret i32 1
}

define dso_local i32 @"?two@@YAHAEBQEAUBase@@@Z"(ptr %a0) {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  ret i32 2
}

define dso_local i32 @"?three@@YAH$$QEA_N@Z"(ptr %a0) {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  ret i32 1
}

define dso_local i32 @"?three@@YAHAEBQEAX@Z"(ptr %a0) {
L0:
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  ret i32 2
}

define dso_local i32 @"?four@@YAH$$QEAPEDX@Z"(ptr %a0) {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  ret i32 1
}

define dso_local i32 @"?four@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %v90 = alloca [1 x i8], align 1
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v90, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  store i32 7, ptr %v91, align 4
  %t1 = call i32 @"??$g@UBoth@@@b@@YAHAEBUBoth@@@Z"(ptr %v90)
  %t2 = call i32 @"??$in_template@$$CBUBoth@@@@YAHAEBUBoth@@@Z"(ptr %v90)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v92, align 4
  %t5 = load i32, ptr %v92, align 4
  %t6 = mul nsw i32 %t5, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t7 = call i32 @"?go@Plain@@QEAAHAEAUArg@b@@@Z"(ptr %m0, ptr %v91)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v92, align 4
  %t9 = load i32, ptr %v92, align 4
  %t10 = mul nsw i32 %t9, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t11 = call i32 @"?go@Inherits@@QEAAHAEAUArg@b@@@Z"(ptr %m1, ptr %v91)
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v92, align 4
  %t13 = load i32, ptr %v92, align 4
  %t14 = mul nsw i32 %t13, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t15 = call i32 @"?go@?$Dependent@UArg@b@@@@QEAAHAEAUArg@b@@@Z"(ptr %m2, ptr %v91)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v92, align 4
  %t17 = load i32, ptr %v92, align 4
  %t18 = mul nsw i32 %t17, 16
  %t19 = call ptr @"??BGives@@QEBAPEAUDerived@@XZ"(ptr %m3)
  store ptr %t19, ptr %m4, align 8
  %t20 = call i32 @"?one@@YAHAEBQEAX@Z"(ptr %m4)
  %t21 = add nsw i32 %t18, %t20
  %t22 = call ptr @"??BGives@@QEBAPEAUDerived@@XZ"(ptr %m5)
  store ptr %t22, ptr %m6, align 8
  %t23 = call i32 @"?two@@YAHAEBQEAUBase@@@Z"(ptr %m6)
  %t24 = mul nsw i32 %t23, 2
  %t25 = add nsw i32 %t21, %t24
  %t26 = call ptr @"??BGives@@QEBAPEAUDerived@@XZ"(ptr %m7)
  store ptr %t26, ptr %m8, align 8
  %t27 = call i32 @"?three@@YAHAEBQEAX@Z"(ptr %m8)
  %t28 = mul nsw i32 %t27, 4
  %t29 = add nsw i32 %t25, %t28
  %t30 = call ptr @"??BGives@@QEBAPEAUDerived@@XZ"(ptr %m9)
  %t31 = call i32 @"?four@@YAHPEBX@Z"(ptr %t30)
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$g@UBoth@@@b@@YAHAEBUBoth@@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 3
}

$"??$g@UBoth@@@b@@YAHAEBUBoth@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@$$CBUBoth@@@@YAHAEBUBoth@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 @"??$g@UBoth@@@b@@YAHAEBUBoth@@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$in_template@$$CBUBoth@@@@YAHAEBUBoth@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@Plain@@QEAAHAEAUArg@b@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i32 @"??$f@H@b@@YAHAEAUArg@0@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?f@Plain@@QEAAHH@Z"(ptr %t3, i32 1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?go@Plain@@QEAAHAEAUArg@b@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@Inherits@@QEAAHAEAUArg@b@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call i32 @"??$f@D@b@@YAHAEAUArg@0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?f@Base@@QEAAHH@Z"(ptr %t2, i32 5)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?go@Inherits@@QEAAHAEAUArg@b@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Dependent@UArg@b@@@@QEAAHAEAUArg@b@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = call i32 @"??$f@F@b@@YAHAEAUArg@0@@Z"(ptr %t0)
  ret i32 %t1
}

$"?go@?$Dependent@UArg@b@@@@QEAAHAEAUArg@b@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BGives@@QEBAPEAUDerived@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BGives@@QEBAPEAUDerived@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@b@@YAHAEAUArg@0@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$f@H@b@@YAHAEAUArg@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Plain@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@Plain@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@b@@YAHAEAUArg@0@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 1
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$f@D@b@@YAHAEAUArg@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  ret i32 %t0
}

$"?f@Base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@F@b@@YAHAEAUArg@0@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$f@F@b@@YAHAEAUArg@0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

