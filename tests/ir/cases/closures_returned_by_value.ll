target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v32, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v33, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v33, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?go@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [24 x i8], align 8
  %m8 = alloca [24 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %v32 = alloca i64, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca [1 x i8], align 1
  %v36 = alloca [4 x i8], align 4
  %v38 = alloca [24 x i8], align 8
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store i32 4, ptr %v31, align 4
  %t0 = sext i32 10 to i64
  store i64 %t0, ptr %v32, align 8
  store ptr %v31, ptr %v33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i32, ptr %v31, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v36, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %m2, align 4
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  %t4 = load i64, ptr %v32, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 16
  %t6 = load ptr, ptr %v33, align 8
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m2, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 2, ptr %v40, align 4
  call void @"??$Proj@AEAV<lambda_2>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %v36)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m4, i64 4, i1 false)
  %t7 = load i32, ptr %m3, align 4
  %t8 = call i32 @"??$sortby@V<lambda_2>@?0??go@@YAHXZ@@@YAHV<lambda_2>@?0??go@@YAHXZ@@Z"(i32 %t7)
  %t9 = call i8 @"??$Proj@AEAV<lambda_1>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %v34)
  store i8 %t9, ptr %m6, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %m6, i64 1, i1 false)
  %t10 = load i8, ptr %m5, align 1
  %t11 = call i32 @"??$sortby@V<lambda_1>@?0??go@@YAHXZ@@@YAHV<lambda_1>@?0??go@@YAHXZ@@Z"(i8 %t10)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t8, %t12
  call void @"??$Proj@AEAV<lambda_3>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_3>@?0??go@@YAHXZ@@Z"(ptr sret([24 x i8]) align 8 %m8, ptr %v38)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m8, i64 24, i1 false)
  %t14 = call i32 @"??$sortby@V<lambda_3>@?0??go@@YAHXZ@@@YAHV<lambda_3>@?0??go@@YAHXZ@@Z"(ptr %m7)
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v41, align 4
  call void @"??$Copy@V<lambda_2>@?0??go@@YAHXZ@@@YA?A_PAEBV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m9, ptr %v36)
  %t17 = call i32 @"lambda.1"(ptr %m9, i32 5)
  %t18 = mul nsw i32 %t17, 1000
  %t19 = call i8 @"??$Copy@V<lambda_1>@?0??go@@YAHXZ@@@YA?A_PAEBV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %v34)
  store i8 %t19, ptr %m10, align 1
  %t20 = call i32 @"lambda.0"(ptr %m10, i32 6)
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t18, %t21
  %t23 = load i32, ptr %v41, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v41, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 %v36, i64 4, i1 false)
  %t25 = load i32, ptr %m11, align 4
  call void @"??$keep@V<lambda_2>@?0??go@@YAHXZ@@Holder@@QEBA?A_PV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr %v40, ptr sret([4 x i8]) align 4 %m12, i32 %t25)
  %t26 = call i32 @"lambda.1"(ptr %m12, i32 1)
  %t27 = mul nsw i32 %t26, 100000
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m13, ptr align 1 %v34, i64 1, i1 false)
  %t28 = load i8, ptr %m13, align 1
  call void @"??$keep@V<lambda_1>@?0??go@@YAHXZ@@Holder@@QEBA?A_PV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %v40, ptr sret([1 x i8]) align 1 %m14, i8 %t28)
  %t29 = call i32 @"lambda.0"(ptr %m14, i32 1)
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t27, %t30
  %t32 = load i32, ptr %v41, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v41, align 4
  %t34 = load i32, ptr %v41, align 4
  ret i32 %t34
}

$"?go@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$Proj@AEAV<lambda_2>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$Proj@AEAV<lambda_2>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_2>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sortby@V<lambda_2>@?0??go@@YAHXZ@@@YAHV<lambda_2>@?0??go@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = call i32 @"lambda.1"(ptr %v20, i32 3)
  ret i32 %t0
}

$"??$sortby@V<lambda_2>@?0??go@@YAHXZ@@@YAHV<lambda_2>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$Proj@AEAV<lambda_1>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

$"??$Proj@AEAV<lambda_1>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sortby@V<lambda_1>@?0??go@@YAHXZ@@@YAHV<lambda_1>@?0??go@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  %t0 = call i32 @"lambda.0"(ptr %v20, i32 3)
  ret i32 %t0
}

$"??$sortby@V<lambda_1>@?0??go@@YAHXZ@@@YAHV<lambda_1>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$Proj@AEAV<lambda_3>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_3>@?0??go@@YAHXZ@@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 24, i1 false)
  ret void
}

$"??$Proj@AEAV<lambda_3>@?0??go@@YAHXZ@@@YA?A_PAEAV<lambda_3>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sortby@V<lambda_3>@?0??go@@YAHXZ@@@YAHV<lambda_3>@?0??go@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 3)
  ret i32 %t1
}

$"??$sortby@V<lambda_3>@?0??go@@YAHXZ@@@YAHV<lambda_3>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$Copy@V<lambda_2>@?0??go@@YAHXZ@@@YA?A_PAEBV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$Copy@V<lambda_2>@?0??go@@YAHXZ@@@YA?A_PAEBV<lambda_2>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$Copy@V<lambda_1>@?0??go@@YAHXZ@@@YA?A_PAEBV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

$"??$Copy@V<lambda_1>@?0??go@@YAHXZ@@@YA?A_PAEBV<lambda_1>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$keep@V<lambda_2>@?0??go@@YAHXZ@@Holder@@QEBA?A_PV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v27, i64 4, i1 false)
  ret void
}

$"??$keep@V<lambda_2>@?0??go@@YAHXZ@@Holder@@QEBA?A_PV<lambda_2>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$keep@V<lambda_1>@?0??go@@YAHXZ@@Holder@@QEBA?A_PV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v27, i64 1, i1 false)
  ret void
}

$"??$keep@V<lambda_1>@?0??go@@YAHXZ@@Holder@@QEBA?A_PV<lambda_1>@?0??go@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

