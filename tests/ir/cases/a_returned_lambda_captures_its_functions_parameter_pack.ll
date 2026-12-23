target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v41, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v42, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v42, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"??$sum@HHH@@YAHHHH@Z"(i32 %t1, i32 %t3, i32 %t5)
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$by_value@HHH@@YA?A_PHHH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  store i32 %a2, ptr %v42, align 4
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v42, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

$"??$by_value@HHH@@YA?A_PHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  store i32 %a2, ptr %v42, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v42, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$sum@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$by_reference@AEAHAEAH@@YA?A_PAEAH0@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v41, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??$by_reference@AEAHAEAH@@YA?A_PAEAH0@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = call i32 @"??$sum@DN@@YAHDN@Z"(i8 %t1, double %t3)
  %t5 = mul nsw i32 %t4, 2
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$named@DN@@YA?A_PDN@Z"(ptr sret([16 x i8]) align 8 %ret, i8 %a0, double %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v40 = alloca i8, align 1
  %v41 = alloca double, align 8
  store i8 %a0, ptr %v40, align 1
  store double %a1, ptr %v41, align 8
  %t0 = load i8, ptr %v40, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load double, ptr %v41, align 8
  store double %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??$named@DN@@YA?A_PDN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@DN@@YAHDN@Z"(i8 %a0, double %a1) comdat {
L0:
  %v40 = alloca i8, align 1
  %v41 = alloca double, align 8
  store i8 %a0, ptr %v40, align 1
  store double %a1, ptr %v41, align 8
  %t0 = load i8, ptr %v40, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 0, %t1
  %t3 = load double, ptr %v41, align 8
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$sum@DN@@YAHDN@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = call i32 @"??$count@AEAHAEAH@@YAHAEAH0@Z"(ptr %t0, ptr %t1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v40, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v41, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 @"??$sum@HH@@YAHHH@Z"(i32 %t5, i32 %t7)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t3, %t9
  %t11 = load i32, ptr %v27, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca [12 x i8], align 4
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca i32, align 4
  store i32 1, ptr %v33, align 4
  store i32 2, ptr %v34, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = load i32, ptr %v34, align 4
  call void @"??$by_value@HHH@@YA?A_PHHH@Z"(ptr sret([12 x i8]) align 4 %m0, i32 %t0, i32 %t1, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %m0, i64 12, i1 false)
  call void @"??$by_reference@AEAHAEAH@@YA?A_PAEAH0@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %v33, ptr %v34)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m1, i64 16, i1 false)
  call void @"??$named@DN@@YA?A_PDN@Z"(ptr sret([16 x i8]) align 8 %m2, i8 97, double 0x3FF8000000000000)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v35)
  %t3 = call i32 @"lambda.3"(ptr %v36, i32 5)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"lambda.2"(ptr %v37)
  %t7 = mul nsw i32 %t6, 100000
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v38, align 4
  store i32 9, ptr %v33, align 4
  %t9 = load i32, ptr %v38, align 4
  %t10 = call i32 @"lambda.3"(ptr %v36, i32 5)
  %t11 = add nsw i32 %t9, %t10
  %t12 = trunc i64 12 to i32
  %t13 = mul nsw i32 %t12, 10000000
  %t14 = add nsw i32 %t11, %t13
  %t15 = trunc i64 16 to i32
  %t16 = mul nsw i32 %t15, 100000000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$count@AEAHAEAH@@YAHAEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$count@AEAHAEAH@@YAHAEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@@YAHHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

