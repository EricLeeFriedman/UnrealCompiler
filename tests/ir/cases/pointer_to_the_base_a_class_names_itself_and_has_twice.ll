target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"a_from_d"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = select i1 %t1, ptr null, ptr %t2
  ret ptr %t3
}

define dso_local ptr @"a_from_c"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [12 x i8], align 4
  %v27 = alloca [12 x i8], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 8
  %t1 = getelementptr inbounds i8, ptr %v27, i64 4
  %t2 = call ptr @"a_from_d"(ptr %v26)
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = ptrtoint ptr %v26 to i64
  %t5 = sub i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %v28, align 4
  %t7 = call ptr @"a_from_c"(ptr %v27)
  %t8 = ptrtoint ptr %t7 to i64
  %t9 = ptrtoint ptr %v27 to i64
  %t10 = sub i64 %t8, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %v29, align 4
  %t12 = load i32, ptr %v28, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v29, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = call ptr @"a_from_d"(ptr null)
  %t17 = icmp eq ptr %t16, null
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

