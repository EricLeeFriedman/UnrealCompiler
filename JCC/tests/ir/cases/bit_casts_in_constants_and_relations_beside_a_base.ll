target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?minus_three@@3Usigned_wide@@B" = internal constant [16 x i8] c"\FD\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF", align 8

@"?three@@3Usmall@@B" = internal constant [1 x i8] c"\03", align 1

$"?copied@@3Usmall@@B" = comdat any

@"?copied@@3Usmall@@B" = linkonce_odr dso_local constant [1 x i8] c"\03", comdat, align 1

define dso_local i32 @"?below@@YAHUsigned_wide@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = call ptr @"??0wide@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = load ptr, ptr %v70, align 8
  %t2 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUsigned_wide@@0@Z"(ptr %t1, ptr %m0)
  store i8 %t2, ptr %m1, align 1
  %t4 = load i8, ptr %m1, align 1
  %t3 = icmp eq i8 %t4, -1
  %t5 = zext i1 %t3 to i32
  ret i32 %t5
}

define dso_local i32 @"?above@@YAHUsigned_wide@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = call ptr @"??0wide@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = load ptr, ptr %v72, align 8
  %t2 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUsigned_wide@@0@Z"(ptr %t1, ptr %m0)
  store i8 %t2, ptr %m1, align 1
  %t4 = load i8, ptr %m1, align 1
  %t3 = icmp eq i8 %t4, 1
  %t5 = zext i1 %t3 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %t0 = sub nsw i32 0, 5
  %t1 = call ptr @"??0wide@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?below@@YAHUsigned_wide@@@Z"(ptr %m0)
  %t3 = sub nsw i32 0, 5
  %t4 = call ptr @"??0wide@@QEAA@H@Z"(ptr %m1, i32 %t3)
  %t5 = call i32 @"?above@@YAHUsigned_wide@@@Z"(ptr %m1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = call ptr @"??0wide@@QEAA@H@Z"(ptr %m2, i32 7)
  %t9 = call i32 @"?above@@YAHUsigned_wide@@@Z"(ptr %m2)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 @"?greater@strong_ordering@std@@2U12@B", i64 1, i1 false)
  %t12 = load i8, ptr %m3, align 1
  %t13 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t12, i32 0)
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t11, %t15
  %t17 = load i8, ptr @"?copied@@3Usmall@@B", align 1
  %t18 = sext i8 %t17 to i32
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0wide@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  %t3 = sext i32 %t2 to i64
  store i64 %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v48, align 4
  %t6 = icmp slt i32 %t5, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = xor i64 0, -1
  br label %L3
L2:
  %t8 = sext i32 0 to i64
  br label %L3
L3:
  %t9 = phi i64 [ %t7, %L1 ], [ %t8, %L2 ]
  store i64 %t9, ptr %t4, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0wide@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA?AUstrong_ordering@std@@AEBUsigned_wide@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v62 = alloca i64, align 8
  %v63 = alloca i64, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  store i64 %t2, ptr %v62, align 8
  %t3 = load ptr, ptr %v60, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i64, ptr %t4, align 8
  store i64 %t5, ptr %v63, align 8
  %t6 = load i64, ptr %v62, align 8
  %t7 = load i64, ptr %v63, align 8
  %t8 = icmp ne i64 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i64, ptr %v62, align 8
  %t10 = load i64, ptr %v63, align 8
  %t11 = icmp slt i64 %t9, %t10
  br i1 %t11, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t12 = phi ptr [ @"?less@strong_ordering@std@@2U12@B", %L3 ], [ @"?greater@strong_ordering@std@@2U12@B", %L4 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t12, i64 1, i1 false)
  %t13 = load i8, ptr %m0, align 1
  ret i8 %t13
L2:
  %t14 = load ptr, ptr %v59, align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = load ptr, ptr %v60, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = icmp ult i64 %t15, %t17
  br i1 %t18, label %L6, label %L7
L6:
  br label %L8
L7:
  %t19 = load ptr, ptr %v59, align 8
  %t20 = load i64, ptr %t19, align 8
  %t21 = load ptr, ptr %v60, align 8
  %t22 = load i64, ptr %t21, align 8
  %t23 = icmp ugt i64 %t20, %t22
  br i1 %t23, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t24 = phi ptr [ @"?greater@strong_ordering@std@@2U12@B", %L9 ], [ @"?equal@strong_ordering@std@@2U12@B", %L10 ]
  br label %L8
L8:
  %t25 = phi ptr [ @"?less@strong_ordering@std@@2U12@B", %L6 ], [ %t24, %L11 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t25, i64 1, i1 false)
  %t26 = load i8, ptr %m1, align 1
  ret i8 %t26
}

$"??__M@YA?AUstrong_ordering@std@@AEBUsigned_wide@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  store i8 %a0, ptr %v36, align 1
  store i32 %a1, ptr %v37, align 4
  %t0 = load i8, ptr %v36, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp sgt i32 %t1, 0
  ret i1 %t2
}

$"??Ostd@@YA_NUstrong_ordering@0@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

