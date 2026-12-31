target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v75, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 11 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load i32, ptr %v77, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = add nsw i64 %t3, %t5
  %t7 = load ptr, ptr %v75, align 8
  store i64 %t6, ptr %t7, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [16 x i8], align 4
  %v69 = alloca [16 x i8], align 4
  %v70 = alloca [12 x i8], align 4
  %v71 = alloca [12 x i8], align 4
  %v72 = alloca [16 x i8], align 4
  %v73 = alloca [16 x i8], align 4
  %v74 = alloca [16 x i8], align 4
  %v75 = alloca i64, align 8
  %v76 = alloca [8 x i8], align 8
  call void @"??$a@HH@@YA?AUB2@@HH@Z"(ptr sret([8 x i8]) align 4 %v67, i32 1, i32 2)
  call void @"??$b@HH@@YA?AUB2m@@HH@Z"(ptr sret([16 x i8]) align 4 %v68, i32 3, i32 4)
  call void @"??$c@HH@@YA?AUB2m@@HH@Z"(ptr sret([16 x i8]) align 4 %v69, i32 5, i32 6)
  call void @"??$d@HH@@YA?AUB3@@HHH@Z"(ptr sret([12 x i8]) align 4 %v70, i32 1, i32 2, i32 3)
  call void @"??$e@HH@@YA?AUB3@@HH@Z"(ptr sret([12 x i8]) align 4 %v71, i32 1, i32 2)
  call void @"??$f@HH@@YA?AUB2m@@HH@Z"(ptr sret([16 x i8]) align 4 %v72, i32 8, i32 9)
  call void @"??$g@$$V@@YA?AUB2m@@XZ"(ptr sret([16 x i8]) align 4 %v73)
  call void @"??$b@$$V@@YA?AUB2m@@XZ"(ptr sret([16 x i8]) align 4 %v74)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v75, align 8
  store ptr %v75, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v76, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v67, align 4
  call void @"lambda.0"(ptr %v76, i32 %t1)
  %t2 = getelementptr inbounds i8, ptr %v67, i64 4
  %t3 = load i32, ptr %t2, align 4
  call void @"lambda.0"(ptr %v76, i32 %t3)
  %t4 = load i32, ptr %v68, align 4
  call void @"lambda.0"(ptr %v76, i32 %t4)
  %t5 = getelementptr inbounds i8, ptr %v68, i64 4
  %t6 = load i32, ptr %t5, align 4
  call void @"lambda.0"(ptr %v76, i32 %t6)
  %t7 = getelementptr inbounds i8, ptr %v68, i64 8
  %t8 = load i32, ptr %t7, align 4
  call void @"lambda.0"(ptr %v76, i32 %t8)
  %t9 = getelementptr inbounds i8, ptr %v69, i64 4
  %t10 = load i32, ptr %t9, align 4
  call void @"lambda.0"(ptr %v76, i32 %t10)
  %t11 = getelementptr inbounds i8, ptr %v69, i64 8
  %t12 = load i32, ptr %t11, align 4
  call void @"lambda.0"(ptr %v76, i32 %t12)
  %t13 = getelementptr inbounds i8, ptr %v69, i64 12
  %t14 = load i32, ptr %t13, align 4
  call void @"lambda.0"(ptr %v76, i32 %t14)
  %t15 = load i32, ptr %v70, align 4
  call void @"lambda.0"(ptr %v76, i32 %t15)
  %t16 = getelementptr inbounds i8, ptr %v70, i64 4
  %t17 = load i32, ptr %t16, align 4
  call void @"lambda.0"(ptr %v76, i32 %t17)
  %t18 = getelementptr inbounds i8, ptr %v70, i64 8
  %t19 = load i32, ptr %t18, align 4
  call void @"lambda.0"(ptr %v76, i32 %t19)
  %t20 = getelementptr inbounds i8, ptr %v71, i64 8
  %t21 = load i32, ptr %t20, align 4
  call void @"lambda.0"(ptr %v76, i32 %t21)
  %t22 = getelementptr inbounds i8, ptr %v71, i64 4
  %t23 = load i32, ptr %t22, align 4
  call void @"lambda.0"(ptr %v76, i32 %t23)
  %t24 = getelementptr inbounds i8, ptr %v72, i64 8
  %t25 = load i32, ptr %t24, align 4
  call void @"lambda.0"(ptr %v76, i32 %t25)
  %t26 = getelementptr inbounds i8, ptr %v72, i64 12
  %t27 = load i32, ptr %t26, align 4
  call void @"lambda.0"(ptr %v76, i32 %t27)
  %t28 = getelementptr inbounds i8, ptr %v73, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v73, i64 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  call void @"lambda.0"(ptr %v76, i32 %t32)
  %t33 = getelementptr inbounds i8, ptr %v74, i64 8
  %t34 = load i32, ptr %t33, align 4
  call void @"lambda.0"(ptr %v76, i32 %t34)
  %t35 = load i32, ptr %v74, align 4
  call void @"lambda.0"(ptr %v76, i32 %t35)
  %t36 = load i64, ptr %v75, align 8
  %t37 = sext i32 1000000007 to i64
  %t38 = srem i64 %t36, %t37
  %t39 = trunc i64 %t38 to i32
  ret i32 %t39
}

define linkonce_odr dso_local void @"??$a@HH@@YA?AUB2@@HH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v79, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v80, align 4
  store i32 %t2, ptr %t1, align 4
  ret void
}

$"??$a@HH@@YA?AUB2@@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$b@HH@@YA?AUB2m@@HH@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v79, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v80, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 7, ptr %t3, align 4
  ret void
}

$"??$b@HH@@YA?AUB2m@@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$c@HH@@YA?AUB2m@@HH@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v79, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v80, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = load i32, ptr %v79, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 12
  %t6 = load i32, ptr %v80, align 4
  store i32 %t6, ptr %t5, align 4
  ret void
}

$"??$c@HH@@YA?AUB2m@@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$d@HH@@YA?AUB3@@HHH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v41 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v79, align 4
  store i32 %a2, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v41, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v79, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 4, i1 false)
  %t5 = load i32, ptr %v80, align 4
  %t6 = mul nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$d@HH@@YA?AUB3@@HHH@Z" = comdat any

define linkonce_odr dso_local void @"??$e@HH@@YA?AUB3@@HH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v79, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v80, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 50, ptr %t3, align 4
  ret void
}

$"??$e@HH@@YA?AUB3@@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@HH@@YA?AUB2m@@HH@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load i32, ptr %v79, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 12
  %t4 = load i32, ptr %v80, align 4
  store i32 %t4, ptr %t3, align 4
  ret void
}

$"??$f@HH@@YA?AUB2m@@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$g@$$V@@YA?AUB2m@@XZ"(ptr sret([16 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  ret void
}

$"??$g@$$V@@YA?AUB2m@@XZ" = comdat any

define linkonce_odr dso_local void @"??$b@$$V@@YA?AUB2m@@XZ"(ptr sret([16 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 7, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  ret void
}

$"??$b@$$V@@YA?AUB2m@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

