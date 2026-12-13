target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca i64, align 8
  %v35 = alloca i16, align 2
  %t0 = sext i32 3 to i64
  store i64 %t0, ptr %v34, align 8
  %t1 = trunc i32 4 to i16
  store i16 %t1, ptr %v35, align 2
  store i32 2, ptr %m0, align 4
  %t2 = call i32 @"??$Sum@HAEA_JAEAF@@YAHH$$QEAHAEA_JAEAF@Z"(i32 1, ptr %m0, ptr %v34, ptr %v35)
  ret i32 %t2
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v29, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v37, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  %r3 = load ptr, ptr %c3, align 8
  store ptr %r3, ptr %v38, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 32
  %r4 = load ptr, ptr %c4, align 8
  store ptr %r4, ptr %v39, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v32, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = load ptr, ptr %v30, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = mul nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v29, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %v30, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v32 = alloca i64, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v29, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v37, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  %r3 = load ptr, ptr %c3, align 8
  store ptr %r3, ptr %v38, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 32
  %r4 = load ptr, ptr %c4, align 8
  store ptr %r4, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i64, ptr %t0, align 8
  store i64 %t1, ptr %v32, align 8
  %t2 = load i64, ptr %v32, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = load ptr, ptr %v30, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v29, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  %t11 = load ptr, ptr %v30, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v32 = alloca i16, align 2
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v29, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v37, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  %r3 = load ptr, ptr %c3, align 8
  store ptr %r3, ptr %v38, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 32
  %r4 = load ptr, ptr %c4, align 8
  store ptr %r4, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i16, ptr %t0, align 2
  store i16 %t1, ptr %v32, align 2
  %t2 = load i16, ptr %v32, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = load ptr, ptr %v30, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v29, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  %t11 = load ptr, ptr %v30, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$Sum@HAEA_JAEAF@@YAHH$$QEAHAEA_JAEAF@Z"(i32 %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %m2 = alloca [40 x i8], align 8
  %v25 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store ptr %a1, ptr %v37, align 8
  store ptr %a2, ptr %v38, align 8
  store ptr %a3, ptr %v39, align 8
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %v29, align 4
  store i32 0, ptr %v30, align 4
  store ptr %v30, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v29, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  %t3 = load ptr, ptr %v37, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 24
  %t5 = load ptr, ptr %v38, align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 32
  %t7 = load ptr, ptr %v39, align 8
  store ptr %t7, ptr %t6, align 8
  call void @"lambda.0"(ptr %m0)
  store ptr %v30, ptr %m1, align 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v29, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %m1, i64 16
  %t10 = load ptr, ptr %v37, align 8
  store ptr %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %m1, i64 24
  %t12 = load ptr, ptr %v38, align 8
  store ptr %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %m1, i64 32
  %t14 = load ptr, ptr %v39, align 8
  store ptr %t14, ptr %t13, align 8
  call void @"lambda.1"(ptr %m1)
  store ptr %v30, ptr %m2, align 8
  %t15 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v29, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %m2, i64 16
  %t17 = load ptr, ptr %v37, align 8
  store ptr %t17, ptr %t16, align 8
  %t18 = getelementptr inbounds i8, ptr %m2, i64 24
  %t19 = load ptr, ptr %v38, align 8
  store ptr %t19, ptr %t18, align 8
  %t20 = getelementptr inbounds i8, ptr %m2, i64 32
  %t21 = load ptr, ptr %v39, align 8
  store ptr %t21, ptr %t20, align 8
  call void @"lambda.2"(ptr %m2)
  %t22 = load i32, ptr %v29, align 4
  ret i32 %t22
}

$"??$Sum@HAEA_JAEAF@@YAHH$$QEAHAEA_JAEAF@Z" = comdat any

