target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$b@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HD@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca i32, align 4
  store i32 0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v73, align 4
  %t4 = load i32, ptr %v73, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v73, align 4
  %t8 = load i32, ptr %v73, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v73, align 4
  %t12 = load i32, ptr %v73, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v73, align 4
  %t16 = load i32, ptr %v73, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_6@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v73, align 4
  %t20 = load i32, ptr %v73, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_7@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v73, align 4
  %t24 = load i32, ptr %v73, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0, i32 %a1, i8 %a2, i8 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  %v75 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  store i32 %a1, ptr %v26, align 4
  store i8 %a2, ptr %v75, align 1
  store i8 %a3, ptr %v76, align 1
  %t0 = load i32, ptr %v26, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  store i8 97, ptr %m0, align 1
  %t6 = load i8, ptr %m0, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  store i8 97, ptr %m1, align 1
  %t7 = load i8, ptr %m1, align 1
  %t8 = load i32, ptr %v26, align 4
  %t9 = sub nsw i32 %t8, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v25, i64 1, i1 false)
  %t10 = load i8, ptr %m2, align 1
  %t11 = call i32 @"lambda.2"(ptr %v25, i8 %t10, i32 %t9, i8 %t7, i8 %t6)
  %t12 = mul nsw i32 %t11, 100
  %t13 = trunc i64 1 to i32
  %t14 = add nsw i32 0, %t13
  %t15 = trunc i64 1 to i32
  %t16 = add nsw i32 %t14, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
L3:
  unreachable
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0, i32 %a1, i32 %a2, i64 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [8 x i8], align 8
  store i8 %a0, ptr %v25, align 1
  store i32 %a1, ptr %v26, align 4
  store i32 %a2, ptr %v75, align 4
  store i64 %a3, ptr %v76, align 8
  %t0 = load i32, ptr %v26, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  store i8 97, ptr %m0, align 1
  %t6 = load i8, ptr %m0, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  store i8 97, ptr %m1, align 1
  %t7 = load i8, ptr %m1, align 1
  %t8 = load i32, ptr %v26, align 4
  %t9 = sub nsw i32 %t8, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v25, i64 1, i1 false)
  %t10 = load i8, ptr %m2, align 1
  %t11 = call i32 @"lambda.2"(ptr %v25, i8 %t10, i32 %t9, i8 %t7, i8 %t6)
  %t12 = mul nsw i32 %t11, 100
  %t13 = trunc i64 4 to i32
  %t14 = add nsw i32 0, %t13
  %t15 = trunc i64 8 to i32
  %t16 = add nsw i32 %t14, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
L3:
  unreachable
}

define linkonce_odr dso_local i32 @"??$a@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %m1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v23, i64 1, i1 false)
  %t2 = load i8, ptr %m3, align 1
  %t3 = call i32 @"lambda.1"(ptr %v23, i8 %t2, i32 1, i32 %t1, i64 %t0)
  ret i32 %t3
}

$"??$a@H@@YAHXZ" = comdat any

define internal i32 @"lambda.5"(ptr %closure, i8 %a0, i32 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %v36 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  store i32 %a1, ptr %v35, align 4
  store i8 %a2, ptr %v36, align 1
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 1 to i32
  ret i32 %t2
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  store i8 97, ptr %m0, align 1
  %t3 = load i8, ptr %m0, align 1
  %t4 = load i32, ptr %v35, align 4
  %t5 = sub nsw i32 %t4, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v34, i64 1, i1 false)
  %t6 = load i8, ptr %m1, align 1
  %t7 = call i32 @"lambda.5"(ptr %v34, i8 %t6, i32 %t5, i8 %t3)
  %t8 = mul nsw i32 %t7, 100
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t9, 1
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
L3:
  unreachable
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %v36 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v34, align 1
  store i32 %a1, ptr %v35, align 4
  store i32 %a2, ptr %v36, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 4 to i32
  ret i32 %t2
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  store i8 97, ptr %m0, align 1
  %t3 = load i8, ptr %m0, align 1
  %t4 = load i32, ptr %v35, align 4
  %t5 = sub nsw i32 %t4, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v34, i64 1, i1 false)
  %t6 = load i8, ptr %m1, align 1
  %t7 = call i32 @"lambda.5"(ptr %v34, i8 %t6, i32 %t5, i8 %t3)
  %t8 = mul nsw i32 %t7, 100
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t9, 4
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
L3:
  unreachable
}

define linkonce_odr dso_local i32 @"??$b@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v32, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.4"(ptr %v32, i8 %t1, i32 1, i32 %t0)
  ret i32 %t2
}

$"??$b@H@@YAHXZ" = comdat any

define internal i32 @"lambda.8"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca [1 x i8], align 1
  %v75 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v75, align 1
  ret i32 9
}

define internal i32 @"lambda.7"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v75 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v75, align 1
  store i8 %a2, ptr %v76, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v43, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.8"(ptr %v43, i8 %t1, i8 %t0)
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$c@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v41, i64 1, i1 false)
  %t2 = load i8, ptr %m3, align 1
  %t3 = call i32 @"lambda.7"(ptr %v41, i8 %t2, i8 %t1, i8 %t0)
  ret i32 %t3
}

$"??$c@H@@YAHXZ" = comdat any

define internal i32 @"lambda.12"(ptr %closure, i8 %a0, i8 %a1, i8 %a2, i8 %a3, i8 %a4, double %a5) {
L0:
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v75 = alloca i8, align 1
  %v76 = alloca i8, align 1
  %v77 = alloca i8, align 1
  %v78 = alloca double, align 8
  store i8 %a0, ptr %v52, align 1
  store i8 %a1, ptr %v53, align 1
  store i8 %a2, ptr %v75, align 1
  store i8 %a3, ptr %v76, align 1
  store i8 %a4, ptr %v77, align 1
  store double %a5, ptr %v78, align 8
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0, i8 %a1, i8 %a2, i8 %a3, double %a4) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v75 = alloca i8, align 1
  %v76 = alloca i8, align 1
  %v77 = alloca double, align 8
  store i8 %a0, ptr %v52, align 1
  store i8 %a1, ptr %v53, align 1
  store i8 %a2, ptr %v75, align 1
  store i8 %a3, ptr %v76, align 1
  store double %a4, ptr %v77, align 8
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v52, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.12"(ptr %v52, i8 %t1, i8 %t0, i8 97, i8 97, i8 97, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 3
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, i32 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  store i8 %a0, ptr %v52, align 1
  store i8 %a1, ptr %v53, align 1
  store i32 %a2, ptr %v75, align 4
  store i32 %a3, ptr %v76, align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v52, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.11"(ptr %v52, i8 %t1, i8 %t0, i8 97, i8 97, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 2
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$d@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v49, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.10"(ptr %v49, i8 %t1, i8 %t0, i32 7, i32 8)
  ret i32 %t2
}

$"??$d@H@@YAHXZ" = comdat any

define internal i32 @"lambda.14"(ptr %closure, i8 %a0, i32 %a1, i32 %a2, i8 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %v76 = alloca i8, align 1
  store i8 %a0, ptr %v60, align 1
  store i32 %a1, ptr %v61, align 4
  store i32 %a2, ptr %v75, align 4
  store i8 %a3, ptr %v76, align 1
  %t0 = load i32, ptr %v61, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  br label %L3
L2:
  %t6 = sext i8 97 to i32
  %t7 = load i32, ptr %v61, align 4
  %t8 = sub nsw i32 %t7, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v60, i64 1, i1 false)
  %t9 = load i8, ptr %m0, align 1
  %t10 = call i32 @"lambda.14"(ptr %v60, i8 %t9, i32 %t8, i32 %t6, i8 97)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t11, 1
  br label %L3
L3:
  %t13 = phi i32 [ %t5, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$f@HD@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v59, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.14"(ptr %v59, i8 %t0, i32 1, i32 0, i8 0)
  ret i32 %t1
}

$"??$f@HD@@YAHXZ" = comdat any

define internal i32 @"lambda.17"(ptr %closure, i8 %a0, i32 %a1, i8 %a2, i8 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v68 = alloca [1 x i8], align 1
  %v69 = alloca i32, align 4
  %v75 = alloca i8, align 1
  %v76 = alloca i8, align 1
  store i8 %a0, ptr %v68, align 1
  store i32 %a1, ptr %v69, align 4
  store i8 %a2, ptr %v75, align 1
  store i8 %a3, ptr %v76, align 1
  %t0 = load i32, ptr %v69, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
L2:
  %t6 = load i32, ptr %v69, align 4
  %t7 = sub nsw i32 %t6, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v68, i64 1, i1 false)
  %t8 = load i8, ptr %m0, align 1
  %t9 = call i32 @"lambda.17"(ptr %v68, i8 %t8, i32 %t7, i8 97, i8 97)
  %t10 = mul nsw i32 %t9, 100
  %t11 = trunc i64 1 to i32
  %t12 = add nsw i32 0, %t11
  %t13 = trunc i64 1 to i32
  %t14 = add nsw i32 %t12, %t13
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
L3:
  unreachable
}

define internal i32 @"lambda.16"(ptr %closure, i8 %a0, i32 %a1, i32 %a2, double %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v68 = alloca [1 x i8], align 1
  %v69 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %v76 = alloca double, align 8
  store i8 %a0, ptr %v68, align 1
  store i32 %a1, ptr %v69, align 4
  store i32 %a2, ptr %v75, align 4
  store double %a3, ptr %v76, align 8
  %t0 = load i32, ptr %v69, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
L2:
  %t6 = load i32, ptr %v69, align 4
  %t7 = sub nsw i32 %t6, 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v68, i64 1, i1 false)
  %t8 = load i8, ptr %m0, align 1
  %t9 = call i32 @"lambda.17"(ptr %v68, i8 %t8, i32 %t7, i8 97, i8 97)
  %t10 = mul nsw i32 %t9, 100
  %t11 = trunc i64 4 to i32
  %t12 = add nsw i32 0, %t11
  %t13 = trunc i64 8 to i32
  %t14 = add nsw i32 %t12, %t13
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
L3:
  unreachable
}

define linkonce_odr dso_local i32 @"??$h@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v67, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.16"(ptr %v67, i8 %t0, i32 1, i32 1, double 0x4000000000000000)
  ret i32 %t1
}

$"??$h@H@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

