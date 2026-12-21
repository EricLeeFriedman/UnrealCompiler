target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read@@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  store ptr %t0, ptr %v20, align 8
  %t1 = load ptr, ptr %v20, align 8
  store ptr %t1, ptr %v21, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %v22, align 8
  %t3 = load ptr, ptr %v20, align 8
  store ptr %t3, ptr %v23, align 8
  %t4 = load ptr, ptr %v21, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = lshr i8 %t5, 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = load ptr, ptr %v22, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = lshr i8 %t10, 2
  %t12 = trunc i8 %t11 to i2
  %t13 = zext i2 %t12 to i32
  %t14 = add nsw i32 %t8, %t13
  %t15 = load ptr, ptr %v23, align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = lshr i8 %t16, 5
  %t18 = trunc i8 %t17 to i3
  %t19 = zext i3 %t18 to i32
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}

define dso_local void @"?write@@YAXAEAUA@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  store ptr %t0, ptr %v26, align 8
  %t1 = load ptr, ptr %v26, align 8
  store ptr %t1, ptr %v27, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %v28, align 8
  %t3 = load ptr, ptr %v26, align 8
  store ptr %t3, ptr %v29, align 8
  %t4 = load ptr, ptr %v27, align 8
  %t5 = trunc i32 1 to i8
  %t6 = load i8, ptr %t4, align 1
  %t7 = and i8 %t6, -3
  %t8 = and i8 %t5, 1
  %t9 = shl i8 %t8, 1
  %t10 = or i8 %t7, %t9
  store i8 %t10, ptr %t4, align 1
  %t11 = load ptr, ptr %v28, align 8
  %t12 = trunc i32 2 to i8
  %t13 = load i8, ptr %t11, align 1
  %t14 = and i8 %t13, -13
  %t15 = and i8 %t12, 3
  %t16 = shl i8 %t15, 2
  %t17 = or i8 %t14, %t16
  store i8 %t17, ptr %t11, align 1
  %t18 = load ptr, ptr %v29, align 8
  %t19 = trunc i32 3 to i8
  %t20 = load i8, ptr %t18, align 1
  %t21 = and i8 %t20, -225
  %t22 = and i8 %t19, 7
  %t23 = shl i8 %t22, 5
  %t24 = or i8 %t21, %t23
  store i8 %t24, ptr %t18, align 1
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v31, i8 0, i64 1, i1 false)
  call void @"?write@@YAXAEAUA@@@Z"(ptr %v31)
  %t0 = call i32 @"?read@@YAHAEBUA@@@Z"(ptr %v31)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %v31, align 1
  %t3 = lshr i8 %t2, 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  %t7 = load i8, ptr %v31, align 1
  %t8 = lshr i8 %t7, 2
  %t9 = trunc i8 %t8 to i2
  %t10 = zext i2 %t9 to i32
  %t11 = mul nsw i32 %t10, 2
  %t12 = add nsw i32 %t6, %t11
  %t13 = load i8, ptr %v31, align 1
  %t14 = lshr i8 %t13, 5
  %t15 = trunc i8 %t14 to i3
  %t16 = zext i3 %t15 to i32
  %t17 = mul nsw i32 %t16, 4
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

