target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?h@@YA@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$p@V<lambda_1>@?1??h@@YA@H@Z@@@YAHV<lambda_1>@?1??h@@YA@H@Z@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v72 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v72, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v75, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v74, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c3, ptr %v73, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v75, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v74, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v73, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v76, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  %v74 = alloca double, align 8
  %v75 = alloca i8, align 1
  store i32 %a0, ptr %v72, align 4
  store i32 1, ptr %v73, align 4
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %v74, align 8
  %t1 = trunc i32 3 to i8
  store i8 %t1, ptr %v75, align 1
  %t2 = load i32, ptr %v72, align 4
  store i32 %t2, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = load i8, ptr %v75, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = load double, ptr %v74, align 8
  store double %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 16
  %t8 = load i32, ptr %v73, align 4
  store i32 %t8, ptr %t7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  %t9 = call i32 @"??$q@V<lambda_1>@?1???R<lambda_2>@?1??run@@YAHXZ@QEBA@H@Z@@@YAHV<lambda_1>@?1???R<lambda_2>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr %m0)
  ret i32 %t9
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v79 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v79, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v78, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v80, align 8
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v80, align 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v79, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v78 = alloca i32, align 4
  %v79 = alloca i8, align 1
  %v80 = alloca double, align 8
  store i32 %a0, ptr %v78, align 4
  store i8 120, ptr %v79, align 1
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %v80, align 8
  store ptr %v79, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load i32, ptr %v78, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  %t4 = load double, ptr %v80, align 8
  store double %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  %t5 = call i32 @"??$apply@V<lambda_1>@?1???R<lambda_3>@?1??run@@YAHXZ@QEBA@H@Z@$0BI@@@YAHV<lambda_1>@?1???R<lambda_3>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr %m0)
  ret i32 %t5
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v83 = alloca ptr, align 8
  %v85 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load i32, ptr %v85, align 4
  %t1 = load ptr, ptr %v83, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v83 = alloca i32, align 4
  %v84 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$make@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?AU?$Box@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %v84, i32 %t1)
  %t2 = call i32 @"lambda.11"(ptr %v84, i32 1)
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v87 = alloca ptr, align 8
  %v89 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v87, align 8
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  %t1 = load ptr, ptr %v87, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?AU?$Held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@$00@@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  %t2 = call i32 @"?size@?$Held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@$00@@QEAAHXZ"(ptr %m2)
  store i32 %t2, ptr %v88, align 4
  %t3 = load i32, ptr %v88, align 4
  ret i32 %t3
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v91, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v92, align 8
  store i32 %a0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = load ptr, ptr %v91, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v92, align 8
  %t5 = load i16, ptr %t4, align 2
  %t6 = sext i16 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i64 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v91 = alloca i32, align 4
  %v92 = alloca i16, align 2
  store i32 %a0, ptr %v91, align 4
  %t0 = trunc i32 2 to i16
  store i16 %t0, ptr %v92, align 2
  %t1 = load i32, ptr %v91, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i16, ptr %v92, align 2
  store i16 %t3, ptr %t2, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  %t5 = call i64 @"??$pick@V<lambda_1>@?1???R<lambda_6>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R<lambda_6>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(i64 %t4)
  ret i64 %t5
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v95 = alloca ptr, align 8
  %v96 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v95, align 8
  store i32 %a0, ptr %v96, align 4
  %t0 = load i32, ptr %v96, align 4
  %t1 = load ptr, ptr %v95, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$pick@V<lambda_1>@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v100 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v101 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v100, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v97, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v98, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = load ptr, ptr %v100, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v97, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v98, align 8
  %t8 = load double, ptr %t7, align 8
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v100 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v98, align 8
  store i32 %a0, ptr %v100, align 4
  store ptr %v100, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = load ptr, ptr %v97, align 8
  store ptr %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  %t3 = load ptr, ptr %v98, align 8
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  %t4 = call i32 @"??$apply@V<lambda_1>@?1???R<lambda_8>@?1??run@@YAHXZ@QEBA@H@Z@$0BI@@@YAHV<lambda_1>@?1???R<lambda_8>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr %m0)
  ret i32 %t4
}

define internal double @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v68, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v69, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %v68, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v69, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = sitofp i32 %t1 to double
  %t5 = fadd double %t4, %t3
  ret double %t5
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v68 = alloca i32, align 4
  %v69 = alloca double, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v69, align 8
  %t1 = load i32, ptr %v68, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = load double, ptr %v69, align 8
  store double %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call i32 @"??$p@V<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YAJV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [16 x i8], align 8
  %v67 = alloca [1 x i8], align 1
  %v71 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %v90 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v97 = alloca i32, align 4
  %v98 = alloca double, align 8
  %v99 = alloca [16 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v71, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v77, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v82, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v86, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v90, ptr align 1 %m5, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v94, ptr align 1 %m6, i64 1, i1 false)
  store i32 5, ptr %v97, align 4
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v98, align 8
  store ptr %v97, ptr %m7, align 8
  %t1 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %v98, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v99, ptr align 8 %m7, i64 16, i1 false)
  %t2 = call i32 @"?h@@YA@H@Z"(i32 1)
  %t3 = call i32 @"lambda.16"(ptr %v67, i32 2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"lambda.2"(ptr %v71, i32 2)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"lambda.3"(ptr %v77, i32 3)
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"lambda.4"(ptr %v82, i32 2)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"lambda.5"(ptr %v86, i32 3)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i64 @"lambda.6"(ptr %v90, i32 2)
  %t17 = trunc i64 %t16 to i32
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t15, %t18
  %t20 = call i32 @"lambda.7"(ptr %v94, i32 2)
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"lambda.8"(ptr %v99, i32 4)
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"??$p@V<lambda_1>@?1??h@@YA@H@Z@@@YAHV<lambda_1>@?1??h@@YA@H@Z@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  ret i32 1
}

$"??$p@V<lambda_1>@?1??h@@YA@H@Z@@@YAHV<lambda_1>@?1??h@@YA@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@V<lambda_1>@?1???R<lambda_2>@?1??run@@YAHXZ@QEBA@H@Z@@@YAHV<lambda_1>@?1???R<lambda_2>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.9"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$q@V<lambda_1>@?1???R<lambda_2>@?1??run@@YAHXZ@QEBA@H@Z@@@YAHV<lambda_1>@?1???R<lambda_2>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_1>@?1???R<lambda_3>@?1??run@@YAHXZ@QEBA@H@Z@$0BI@@@YAHV<lambda_1>@?1???R<lambda_3>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call i32 @"lambda.10"(ptr %t0, i32 1)
  %t2 = trunc i64 24 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$apply@V<lambda_1>@?1???R<lambda_3>@?1??run@@YAHXZ@QEBA@H@Z@$0BI@@@YAHV<lambda_1>@?1???R<lambda_3>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?AU?$Box@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v35 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v35, i64 4, i1 false)
  ret void
}

$"??$make@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?AU?$Box@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@@V<lambda_1>@?1???R<lambda_4>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?AU?$Held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@$00@@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v51 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v51, i64 4, i1 false)
  ret void
}

$"??$held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?AU?$Held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@$00@@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.12"(ptr %t0, i32 1)
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = sext i32 %t1 to i64
  %t5 = add i64 %t4, %t3
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 1000
  %t8 = sext i32 %t7 to i64
  %t9 = add i64 %t5, %t8
  %t10 = trunc i64 %t9 to i32
  ret i32 %t10
}

$"?size@?$Held@V<lambda_1>@?1???R<lambda_5>@?1??run@@YAHXZ@QEBA@H@Z@$00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$pick@V<lambda_1>@?1???R<lambda_6>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R<lambda_6>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(i64 %a0) comdat {
L0:
  %v55 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v55, align 4
  %t0 = sext i32 7 to i64
  %t1 = add i64 %t0, 8
  ret i64 %t1
}

$"??$pick@V<lambda_1>@?1???R<lambda_6>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R<lambda_6>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@V<lambda_1>@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(i32 %a0) comdat {
L0:
  %v55 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = call i32 @"lambda.14"(ptr %v55, i32 1)
  ret i32 %t0
}

$"??$pick@V<lambda_1>@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_1>@?1???R<lambda_8>@?1??run@@YAHXZ@QEBA@H@Z@$0BI@@@YAHV<lambda_1>@?1???R<lambda_8>@?1??run@@YAHXZ@QEBA@H@Z@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call i32 @"lambda.15"(ptr %t0, i32 1)
  %t2 = trunc i64 24 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$apply@V<lambda_1>@?1???R<lambda_8>@?1??run@@YAHXZ@QEBA@H@Z@$0BI@@@YAHV<lambda_1>@?1???R<lambda_8>@?1??run@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p@V<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YAJV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i32 2
}

$"??$p@V<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YAJV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

