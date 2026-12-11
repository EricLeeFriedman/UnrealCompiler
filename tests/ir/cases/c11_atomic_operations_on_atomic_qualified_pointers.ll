target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca i8, align 1
  %v27 = alloca i32, align 4
  %v28 = alloca i8, align 1
  %v29 = alloca i8, align 1
  %v30 = alloca i8, align 1
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v26, align 1
  store i32 7, ptr %v27, align 4
  %t1 = trunc i32 9 to i8
  call void @"?store8@@YAXPEAEE@Z"(ptr %v26, i8 %t1)
  %t2 = trunc i32 9 to i8
  %t3 = trunc i32 4 to i8
  %t4 = call zeroext i1 @"?cas8@@YA_NPEAEEE@Z"(ptr %v26, i8 %t2, i8 %t3)
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v28, align 1
  %t6 = call zeroext i1 @"?cas32@@YA_NPEAIII@Z"(ptr %v27, i32 6, i32 1)
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %v29, align 1
  %t8 = call zeroext i1 @"?cas32@@YA_NPEAIII@Z"(ptr %v27, i32 7, i32 2)
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %v30, align 1
  %t10 = load i8, ptr %v26, align 1
  %t11 = call i32 @"?load32@@YAIPEAI@Z"(ptr %v27)
  %t12 = mul i32 %t11, 10
  %t13 = zext i8 %t10 to i32
  %t14 = add i32 %t13, %t12
  %t15 = load i8, ptr %v28, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 100
  %t19 = add i32 %t14, %t18
  %t20 = load i8, ptr %v29, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 %t22, 1000
  %t24 = add i32 %t19, %t23
  %t25 = load i8, ptr %v30, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 10000
  %t29 = add i32 %t24, %t28
  ret i32 %t29
}

define internal void @"?store8@@YAXPEAEE@Z"(ptr %a0, i8 %a1) {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca i8, align 1
  store ptr %a0, ptr %v12, align 8
  store i8 %a1, ptr %v13, align 1
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %v13, align 1
  store atomic i8 %t1, ptr %t0 seq_cst, align 1
  ret void
}

define internal zeroext i1 @"?cas8@@YA_NPEAEEE@Z"(ptr %a0, i8 %a1, i8 %a2) {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca i8, align 1
  %v17 = alloca i8, align 1
  store ptr %a0, ptr %v15, align 8
  store i8 %a1, ptr %v16, align 1
  store i8 %a2, ptr %v17, align 1
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i8, ptr %v17, align 1
  %t2 = load i8, ptr %v16, align 1
  %t3 = cmpxchg ptr %t0, i8 %t2, i8 %t1 seq_cst seq_cst, align 1
  %t4 = extractvalue { i8, i1 } %t3, 0
  %t5 = extractvalue { i8, i1 } %t3, 1
  br i1 %t5, label %L2, label %L1
L1:
  store i8 %t4, ptr %v16, align 1
  br label %L2
L2:
  ret i1 %t5
}

define internal zeroext i1 @"?cas32@@YA_NPEAIII@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  store i32 %a2, ptr %v23, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = cmpxchg ptr %t0, i32 %t2, i32 %t1 seq_cst seq_cst, align 4
  %t4 = extractvalue { i32, i1 } %t3, 0
  %t5 = extractvalue { i32, i1 } %t3, 1
  br i1 %t5, label %L2, label %L1
L1:
  store i32 %t4, ptr %v22, align 4
  br label %L2
L2:
  ret i1 %t5
}

define internal i32 @"?load32@@YAIPEAI@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load atomic i32, ptr %t0 seq_cst, align 4
  ret i32 %t1
}

