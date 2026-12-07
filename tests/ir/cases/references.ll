target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?set@@YAXAEAHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 %a1, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load ptr, ptr %v11, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

define dso_local ptr @"?pick@@YAAEAH_NAEAH1@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v14 = alloca i8, align 1
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v14, align 1
  store ptr %a1, ptr %v15, align 8
  store ptr %a2, ptr %v16, align 8
  %t1 = load i8, ptr %v14, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v15, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v16, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  ret ptr %t5
}

define dso_local i32 @"?twice@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local void @"?bump@@YAXAEA_JAEAF@Z"(ptr %a0, ptr %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %v21, align 8
  %t5 = load i16, ptr %t4, align 2
  %t6 = sext i16 %t5 to i32
  %t7 = sub nsw i32 %t6, 1
  %t8 = trunc i32 %t7 to i16
  store i16 %t8, ptr %t4, align 2
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i64, align 8
  %v29 = alloca i16, align 2
  store i32 1, ptr %v24, align 4
  store i32 2, ptr %v25, align 4
  %t0 = call ptr @"?pick@@YAAEAH_NAEAH1@Z"(i1 zeroext false, ptr %v24, ptr %v25)
  call void @"?set@@YAXAEAHH@Z"(ptr %t0, i32 40)
  store ptr %v24, ptr %v26, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 5
  store i32 %t3, ptr %t1, align 4
  %t4 = call ptr @"?pick@@YAAEAH_NAEAH1@Z"(i1 zeroext true, ptr %v24, ptr %v25)
  store ptr %t4, ptr %v27, align 8
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = sext i32 100 to i64
  store i64 %t8, ptr %v28, align 8
  %t9 = trunc i32 7 to i16
  store i16 %t9, ptr %v29, align 2
  call void @"?bump@@YAXAEA_JAEAF@Z"(ptr %v28, ptr %v29)
  %t10 = load i32, ptr %v24, align 4
  %t11 = load i32, ptr %v25, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %v26, align 8
  %t14 = call i32 @"?twice@@YAHAEBH@Z"(ptr %t13)
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i64, ptr %v28, align 8
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i16, ptr %v29, align 2
  %t20 = sext i16 %t19 to i32
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

