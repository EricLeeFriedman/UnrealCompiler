target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca [2 x i32], align 4
  store i32 0, ptr %v43, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = load i32, ptr %v43, align 4
  %t2 = or i32 %t1, %t0
  store i32 %t2, ptr %v43, align 4
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v43, align 4
  %t5 = or i32 %t4, %t3
  store i32 %t5, ptr %v43, align 4
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v43, align 4
  %t8 = or i32 %t7, %t6
  store i32 %t8, ptr %v43, align 4
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t10 = load i32, ptr %v43, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v43, align 4
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t13 = load i32, ptr %v43, align 4
  %t14 = or i32 %t13, %t12
  store i32 %t14, ptr %v43, align 4
  br i1 true, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t16 = load i32, ptr %v43, align 4
  %t17 = or i32 %t16, %t15
  store i32 %t17, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 100, ptr %v44, align 4
  %t18 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 200, ptr %t18, align 4
  %t19 = call ptr @"??$first_of@AEAH@@YAAEAHPEAH@Z"(ptr %v44)
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, 1000
  store i32 %t21, ptr %t19, align 4
  %t22 = call ptr @"??$second_of@AEAH@@YAAEAHPEAH@Z"(ptr %v44)
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t23, 2000
  store i32 %t24, ptr %t22, align 4
  %t25 = load i32, ptr %v43, align 4
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %v44, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t25, %t29
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %v44, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t30, %t34
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??$first_of@AEAH@@YAAEAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$first_of@AEAH@@YAAEAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$second_of@AEAH@@YAAEAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$second_of@AEAH@@YAAEAHPEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

