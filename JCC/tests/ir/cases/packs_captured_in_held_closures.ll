target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$n8@HH@@YA?A_PHH@Z"(i32 1, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca i32, align 4
  store i32 0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v75, align 4
  %t4 = load i32, ptr %v75, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v75, align 4
  %t8 = load i32, ptr %v75, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v75, align 4
  %t12 = load i32, ptr %v75, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v75, align 4
  %t16 = load i32, ptr %v75, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v75, align 4
  %t20 = load i32, ptr %v75, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v75, align 4
  %t24 = load i32, ptr %v75, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v75, align 4
  %t28 = load i32, ptr %v75, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v75, align 4
  %t32 = load i32, ptr %v75, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local void @"??$n1@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n1@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$n2@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n2@HH@@YA?A_PHH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal void @"lambda.2"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v77, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v35, i64 12, i1 false)
  ret void
}

define linkonce_odr dso_local void @"??$n3@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n3@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$n4@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n4@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$n5@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n5@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$n6@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v77, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v78, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n6@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$n7@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  %t0 = load i32, ptr %v77, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v78, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$n7@HH@@YA?A_PHH@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v71 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v71, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v71, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal void @"lambda.9"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %v72 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v78, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v77, align 8
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v72, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v72, i64 12, i1 false)
  ret void
}

define linkonce_odr dso_local i32 @"??$n8@HH@@YA?A_PHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  store ptr %v78, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v77, ptr %t0, align 8
  call void @"lambda.9"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t1 = call i32 @"lambda.10"(ptr %m1)
  ret i32 %t1
}

$"??$n8@HH@@YA?A_PHH@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal void @"lambda.11"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v77, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v21, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v21, i64 12, i1 false)
  ret void
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @"??$n1@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  call void @"lambda.11"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t0 = call i32 @"lambda.12"(ptr %m1)
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal void @"lambda.13"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = getelementptr inbounds i8, ptr %ret, i64 0
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v77, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v28, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @"??$n2@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  call void @"lambda.13"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t0 = call i32 @"lambda.14"(ptr %m1)
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @"??$n3@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  call void @"lambda.2"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t0 = call i32 @"lambda.3"(ptr %m1)
  ret i32 %t0
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v77, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %m0, i64 12, i1 false)
  %t7 = call i32 @"lambda.16"(ptr %v42)
  ret i32 %t7
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"??$n4@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  %t0 = call i32 @"lambda.15"(ptr %m0, i32 3)
  ret i32 %t0
}

define internal void @"lambda.17"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v77, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v49, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  %t8 = load i32, ptr %v50, align 4
  %t9 = mul nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @"??$n5@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  call void @"lambda.17"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t0 = call i32 @"lambda.19"(ptr %m1, i32 5)
  ret i32 %t0
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal void @"lambda.20"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v57, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v57, i64 12, i1 false)
  ret void
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @"??$n6@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  call void @"lambda.20"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t0 = call i32 @"lambda.21"(ptr %m1)
  ret i32 %t0
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v64 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = load i32, ptr %t1, align 4
  %t4 = load i32, ptr %t2, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %t0, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal void @"lambda.22"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %v65 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v78, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v65, i64 12, i1 false)
  ret void
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @"??$n7@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1, i32 2)
  call void @"lambda.22"(ptr %m0, ptr sret([12 x i8]) align 4 %m1, i32 3)
  %t0 = call i32 @"lambda.23"(ptr %m1)
  ret i32 %t0
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

