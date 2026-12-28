target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca i64, align 8
  %v66 = alloca [16 x i8], align 8
  %v67 = alloca i32, align 4
  store ptr @.str.0, ptr %v64, align 8
  %t0 = sext i32 3 to i64
  store i64 %t0, ptr %v65, align 8
  %t1 = call ptr @"??0?$AR@D@@QEAA@XZ"(ptr %v66)
  %t2 = load i64, ptr %v65, align 8
  %t3 = icmp ne i64 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v64, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ %t4, %L1 ], [ null, %L2 ]
  %t6 = load i64, ptr %v65, align 8
  %t7 = call ptr @"??0?$AR@D@@QEAA@PEBD_K@Z"(ptr %m0, ptr %t5, i64 %t6)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %m0, i64 16, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v66, i64 8
  %t9 = load i64, ptr %t8, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v66, align 8
  %t13 = sext i32 2 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  store i32 %t17, ptr %v67, align 4
  %t18 = load ptr, ptr %v64, align 8
  %t19 = load ptr, ptr %v64, align 8
  %t20 = sext i32 5 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = call ptr @"??0?$AR@D@@QEAA@PEBD0@Z"(ptr %m1, ptr %t18, ptr %t21)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %m1, i64 16, i1 false)
  %t23 = load i32, ptr %v67, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = getelementptr inbounds i8, ptr %v66, i64 8
  %t26 = load i64, ptr %t25, align 8
  %t27 = trunc i64 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0?$AR@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$AR@D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@D@@QEAA@PEBD_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  store i64 %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v48, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$AR@D@@QEAA@PEBD_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@D@@QEAA@PEBD0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v50, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v51, align 8
  %t5 = load ptr, ptr %v50, align 8
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  store i64 %t8, ptr %t3, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$AR@D@@QEAA@PEBD0@Z" = comdat any

@.str.0 = private unnamed_addr constant [8 x i8] c"abcdefg\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

