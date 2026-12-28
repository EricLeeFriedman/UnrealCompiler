target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??$?0$00@L@@QEAA@AEAY00$$CBD@Z"(ptr @"?Empty@@3UL@@B", ptr @.str.0)
  ret void
}

@"?Empty@@3UL@@B" = internal global [16 x i8] zeroinitializer, align 8

@"?One@@3UL@@B" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?Copy@@3UL@@B", ptr align 8 @"?Name@M@@2UL@@B", i64 16, i1 false)
  ret void
}

@"?Copy@@3UL@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  store i32 0, ptr %v38, align 4
  %t0 = load ptr, ptr @"?Empty@@3UL@@B", align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = getelementptr inbounds i8, ptr @"?Empty@@3UL@@B", i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 0
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load i32, ptr %v38, align 4
  %t11 = or i32 %t10, 1
  store i32 %t11, ptr %v38, align 4
  br label %L4
L4:
  %t12 = load ptr, ptr @"?Copy@@3UL@@B", align 8
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = sext i8 77 to i32
  %t18 = icmp eq i32 %t16, %t17
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = load i32, ptr %v38, align 4
  %t20 = or i32 %t19, 2
  store i32 %t20, ptr %v38, align 4
  br label %L6
L6:
  %t21 = getelementptr inbounds i8, ptr @"?One@@3UL@@B", i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp eq i32 %t22, 1
  br i1 %t23, label %L7, label %L8
L7:
  %t24 = load i32, ptr %v38, align 4
  %t25 = or i32 %t24, 4
  store i32 %t25, ptr %v38, align 4
  br label %L8
L8:
  %t26 = load i32, ptr %v38, align 4
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??$?0$00@L@@QEAA@AEAY00$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sub nsw i32 1, 1
  %t5 = load ptr, ptr %v26, align 8
  %t6 = call i32 @"??$Parse@D@@YAIPEBDH@Z"(ptr %t5, i32 %t4)
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0$00@L@@QEAA@AEAY00$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Parse@D@@YAIPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  store i32 %a1, ptr %v13, align 4
  store i32 0, ptr %v16, align 4
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %v13, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 1 to i64
  %t5 = sub i64 0, %t4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store ptr %t6, ptr %v17, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %v17, align 8
  %t8 = load ptr, ptr %v12, align 8
  %t9 = icmp uge ptr %t7, %t8
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load ptr, ptr %v17, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 48 to i32
  %t14 = icmp sge i32 %t12, %t13
  br label %L6
L6:
  %t15 = phi i1 [ false, %L1 ], [ %t14, %L5 ]
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = load ptr, ptr %v17, align 8
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = sext i8 57 to i32
  %t20 = icmp sle i32 %t18, %t19
  br label %L8
L8:
  %t21 = phi i1 [ false, %L6 ], [ %t20, %L7 ]
  br i1 %t21, label %L2, label %L4
L2:
  %t22 = load i32, ptr %v16, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v16, align 4
  br label %L3
L3:
  %t24 = load ptr, ptr %v17, align 8
  %t25 = sub i64 0, 1
  %t26 = getelementptr inbounds i8, ptr %t24, i64 %t25
  store ptr %t26, ptr %v17, align 8
  br label %L1
L4:
  %t27 = load i32, ptr %v16, align 4
  ret i32 %t27
}

$"??$Parse@D@@YAIPEBDH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"a_1\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"Mod\00", align 1

$"?Name@M@@2UL@@B" = comdat any

@"?Name@M@@2UL@@B" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

