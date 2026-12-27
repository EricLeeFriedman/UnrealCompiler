target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Whole@@QEAA@HH@Z"(ptr @"?kept@@3UWhole@@B", i32 0, i32 9)
  ret void
}

@"?kept@@3UWhole@@B" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?by_function@@YAH$$QEAUBase@@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 1
}

define dso_local i32 @"?by_function@@YAHAEBUBase@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 2
}

define dso_local void @"??BFar@@QEBA?AUMid@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?by_nearer@@YAHUPart@@@Z"(i32 %a0) {
L0:
  %v50 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?by_nearer@@YAHUWhole@@@Z"(i32 %a0) {
L0:
  %v52 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 200
  ret i32 %t1
}

define dso_local void @"?warm@@YAXUWhole@@@Z"(i32 %a0) {
L0:
  %v54 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v54, align 4
  ret void
}

define dso_local void @"??BGiver@@QEBA?AUHeir@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Taker@@QEAA@HH@Z"(ptr %ret, i32 0, i32 2)
  ret void
}

define dso_local i32 @"?way_of@@YAHUHeir@@@Z"(i32 %a0) {
L0:
  %v72 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  ret i32 %t0
}

define dso_local i32 @"?by_end@@YAH$$QEAUTwo@@@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?by_end@@YAHUOne@@@Z"(i32 %a0) {
L0:
  %v95 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  ret i32 %t0
}

define dso_local i32 @"?how_made@@YAHUOnly@@@Z"(ptr %a0) {
L0:
  %v107 = alloca ptr, align 8
  store ptr %a0, ptr %v107, align 8
  %t0 = load ptr, ptr %v107, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v110 = alloca [1 x i8], align 1
  %v111 = alloca [1 x i8], align 1
  %v112 = alloca [1 x i8], align 1
  %v113 = alloca [1 x i8], align 1
  %v114 = alloca [4 x i8], align 4
  %v115 = alloca [4 x i8], align 4
  call void @"??$?BUBase@@@Far@@QEBA?AUBase@@XZ"(ptr %v110, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call i32 @"?by_function@@YAH$$QEAUBase@@@Z"(ptr %m0)
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call ptr @"??0Source@@QEAA@XZ"(ptr %v111)
  %t3 = call ptr @"??BSource@@QEGAAAEBUWhole@@XZ"(ptr %v111)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t3, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  call void @"?warm@@YAXUWhole@@@Z"(i32 %t4)
  %t5 = call ptr @"??BSource@@QEGAAAEBUWhole@@XZ"(ptr %v111)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t5, i64 4, i1 false)
  %t6 = load i32, ptr %m2, align 4
  %t7 = call i32 @"?by_nearer@@YAHUWhole@@@Z"(i32 %t6)
  %t8 = icmp ne i32 %t7, 209
  br i1 %t8, label %L3, label %L4
L3:
  ret i32 2
L4:
  call void @"??BGiver@@QEBA?AUHeir@@XZ"(ptr %v112, ptr sret([4 x i8]) align 4 %m3)
  %t9 = load i32, ptr %m3, align 4
  %t10 = call i32 @"?way_of@@YAHUHeir@@@Z"(i32 %t9)
  %t11 = icmp ne i32 %t10, 2
  br i1 %t11, label %L5, label %L6
L5:
  ret i32 3
L6:
  call void @"??BGiver@@QEBA?AUHeir@@XZ"(ptr %v113, ptr sret([4 x i8]) align 4 %m4)
  %t12 = load i32, ptr %m4, align 4
  %t13 = call i32 @"?way_of@@YAHUHeir@@@Z"(i32 %t12)
  %t14 = icmp ne i32 %t13, 2
  br i1 %t14, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t15 = load i8, ptr %m6, align 1
  %t16 = call ptr @"??0Taker@@QEAA@UGiver@@@Z"(ptr %m5, i8 %t15)
  %t17 = load i32, ptr %m5, align 4
  %t18 = icmp ne i32 %t17, 1
  br i1 %t18, label %L9, label %L10
L9:
  ret i32 5
L10:
  call void @"??BEnds@@QEHAA?AUTwo@@XZ"(ptr %m8, ptr sret([4 x i8]) align 4 %m7)
  %t19 = call i32 @"?by_end@@YAH$$QEAUTwo@@@Z"(ptr %m7)
  %t20 = icmp ne i32 %t19, 2
  br i1 %t20, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t21 = call ptr @"??0Only@@QEAA@XZ"(ptr %v114)
  %t22 = call ptr @"??0Only@@QEAA@XZ"(ptr %v115)
  %t23 = call ptr @"??$?0AEAUOnly@@@Only@@QEAA@AEAU0@@Z"(ptr %m9, ptr %v115)
  %t24 = call i32 @"?how_made@@YAHUOnly@@@Z"(ptr %m9)
  %t25 = icmp ne i32 %t24, 7
  br i1 %t25, label %L14, label %L13
L13:
  %t26 = call ptr @"??$?0$$CBUOnly@@@Only@@QEAA@$$QEBU0@@Z"(ptr %m10, ptr %v114)
  %t27 = call i32 @"?how_made@@YAHUOnly@@@Z"(ptr %m10)
  %t28 = icmp ne i32 %t27, 7
  br label %L14
L14:
  %t29 = phi i1 [ true, %L12 ], [ %t28, %L13 ]
  br i1 %t29, label %L16, label %L15
L15:
  %t30 = call ptr @"??0Only@@QEAA@$$QEAU0@@Z"(ptr %m11, ptr %v115)
  %t31 = call i32 @"?how_made@@YAHUOnly@@@Z"(ptr %m11)
  %t32 = icmp ne i32 %t31, 1
  br label %L16
L16:
  %t33 = phi i1 [ true, %L14 ], [ %t32, %L15 ]
  br i1 %t33, label %L17, label %L18
L17:
  ret i32 7
L18:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0Whole@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Whole@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Taker@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Taker@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$?BUBase@@@Far@@QEBA?AUBase@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??$?BUBase@@@Far@@QEBA?AUBase@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Source@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Source@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BSource@@QEGAAAEBUWhole@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?kept@@3UWhole@@B"
}

$"??BSource@@QEGAAAEBUWhole@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Taker@@QEAA@UGiver@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v63, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Taker@@QEAA@UGiver@@@Z" = comdat any

define linkonce_odr dso_local void @"??BEnds@@QEHAA?AUTwo@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Two@@QEAA@HH@Z"(ptr %ret, i32 0, i32 0)
  ret void
}

$"??BEnds@@QEHAA?AUTwo@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Only@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Only@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUOnly@@@Only@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v104, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0AEAUOnly@@@Only@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$CBUOnly@@@Only@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v104, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$$CBUOnly@@@Only@@QEAA@$$QEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Only@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v101, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v101, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Only@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Two@@QEAA@HH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

