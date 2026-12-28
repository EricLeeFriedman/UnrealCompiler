target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?all@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?live@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v55, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v55, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?all@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [8 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca [1 x i8], align 1
  %v58 = alloca [4 x i8], align 4
  %v60 = alloca [16 x i8], align 8
  %v62 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr %v53)
  store i32 1, ptr %v54, align 4
  store i32 2, ptr %v55, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v56, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i32, ptr %v54, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %m1, i64 4, i1 false)
  store ptr %v54, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  %t3 = load i32, ptr %v55, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v62, ptr %v53)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v56, i64 1, i1 false)
  %t5 = load i8, ptr %m3, align 1
  %t6 = call i32 @"??$both@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z"(i8 %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v58, i64 4, i1 false)
  %t7 = load i32, ptr %m4, align 4
  %t8 = call i32 @"??$both@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z"(i32 %t7)
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t6, %t9
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %v60, i64 16, i1 false)
  %t11 = call i32 @"??$both@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %m5)
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m6, ptr %v62)
  %t15 = call i32 @"??$both@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %m6)
  %t16 = mul nsw i32 %t15, 7
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v64, align 4
  %t18 = load i32, ptr %v64, align 4
  %t19 = mul nsw i32 %t18, 31
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %v56, i64 1, i1 false)
  %t20 = load i8, ptr %m8, align 1
  %t21 = call ptr @"??0?$H@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@V<lambda_1>@?1??all@@YAHXZ@@Z"(ptr %m7, i8 %t20)
  %t22 = load i8, ptr %m7, align 1
  %t23 = call i32 @"??$both@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %t22)
  %t24 = add nsw i32 %t19, %t23
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v58, i64 4, i1 false)
  %t25 = load i32, ptr %m10, align 4
  %t26 = call ptr @"??0?$H@V<lambda_2>@?1??all@@YAHXZ@@@QEAA@V<lambda_2>@?1??all@@YAHXZ@@Z"(ptr %m9, i32 %t25)
  %t27 = load i32, ptr %m9, align 4
  %t28 = call i32 @"??$both@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %t27)
  %t29 = mul nsw i32 %t28, 3
  %t30 = add nsw i32 %t24, %t29
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %v60, i64 16, i1 false)
  %t31 = call ptr @"??0?$H@V<lambda_3>@?1??all@@YAHXZ@@@QEAA@V<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %m11, ptr %m12)
  %t32 = call i32 @"??$both@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z"(ptr %m11)
  %t33 = mul nsw i32 %t32, 5
  %t34 = add nsw i32 %t30, %t33
  %t35 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m14, ptr %v62)
  %t36 = call ptr @"??0?$H@V<lambda_4>@?1??all@@YAHXZ@@@QEAA@V<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %m13, ptr %m14)
  %t37 = call i32 @"??$both@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %m13)
  %t38 = mul nsw i32 %t37, 7
  %t39 = add nsw i32 %t34, %t38
  store i32 %t39, ptr %v64, align 4
  %t40 = load i32, ptr %v64, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = load i8, ptr %m15, align 1
  %t43 = call i32 @"??$both@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %t42)
  %t44 = add nsw i32 %t41, %t43
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m16, ptr align 1 %v58, i64 4, i1 false)
  %t45 = load i32, ptr %m16, align 4
  %t46 = call i32 @"??$both@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %t45)
  %t47 = mul nsw i32 %t46, 3
  %t48 = add nsw i32 %t44, %t47
  call void @llvm.memset.p0.i64(ptr align 4 %m17, i8 0, i64 4, i1 false)
  %t49 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m17, ptr %v62)
  %t50 = call i32 @"??$both@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %m17)
  %t51 = mul nsw i32 %t50, 5
  %t52 = add nsw i32 %t48, %t51
  %t53 = sext i32 %t52 to i64
  %t54 = add i64 %t53, 4
  %t55 = trunc i64 %t54 to i32
  store i32 %t55, ptr %v64, align 4
  %t56 = load i32, ptr %v64, align 4
  %t57 = mul nsw i32 %t56, 31
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 4, i1 false)
  store i32 1, ptr %m18, align 4
  %t58 = load i32, ptr %m18, align 4
  %t59 = call i32 @"??$both@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %t58)
  %t60 = add nsw i32 %t57, %t59
  call void @llvm.memset.p0.i64(ptr align 4 %m19, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m19, ptr align 1 %v58, i64 4, i1 false)
  %t61 = getelementptr inbounds i8, ptr %m19, i64 4
  store i32 1, ptr %t61, align 4
  %t62 = load i64, ptr %m19, align 4
  %t63 = call i32 @"??$both@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i64 %t62)
  %t64 = mul nsw i32 %t63, 3
  %t65 = add nsw i32 %t60, %t64
  call void @llvm.memset.p0.i64(ptr align 4 %m20, i8 0, i64 4, i1 false)
  store i32 1, ptr %m20, align 4
  %t66 = load i32, ptr %m20, align 4
  %t67 = call i32 @"??$both@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %t66)
  %t68 = mul nsw i32 %t67, 5
  %t69 = add nsw i32 %t65, %t68
  store i32 %t69, ptr %v64, align 4
  %t70 = load i32, ptr %v64, align 4
  call void @"??1C@@QEAA@XZ"(ptr %v62)
  call void @"??1C@@QEAA@XZ"(ptr %v53)
  ret i32 %t70
}

$"?all@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load i32, ptr @"?live@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?live@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?live@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?live@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v49, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$take@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i8 @"??$give@V<lambda_1>@?1??all@@YAHXZ@@@YA?AV<lambda_1>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v49)
  store i8 %t3, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"??$take@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z"(i8 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$both@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v49, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$take@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@V<lambda_2>@?1??all@@YAHXZ@@@YA?AV<lambda_2>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %v49)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??$take@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z"(i32 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = call i32 @"??$take@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %v49, align 8
  call void @"??$give@V<lambda_3>@?1??all@@YAHXZ@@@YA?AV<lambda_3>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %m2, ptr %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call i32 @"??$take@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"??$take@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 3
  %t4 = load ptr, ptr %v49, align 8
  call void @"??$give@V<lambda_4>@?1??all@@YAHXZ@@@YA?AV<lambda_4>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %t4)
  %t5 = call i32 @"??$take@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t6
}

$"??$both@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@V<lambda_1>@?1??all@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$H@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@V<lambda_1>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$take@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([1 x i8]) align 1 %m1, ptr %v49)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$take@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@V<lambda_2>@?1??all@@YAHXZ@@@QEAA@V<lambda_2>@?1??all@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v23, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$H@V<lambda_2>@?1??all@@YAHXZ@@@QEAA@V<lambda_2>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v49, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$take@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v49)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??$take@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@V<lambda_3>@?1??all@@YAHXZ@@@QEAA@V<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 16, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$H@V<lambda_3>@?1??all@@YAHXZ@@@QEAA@V<lambda_3>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = call i32 @"??$take@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %v49, align 8
  call void @"??$give@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_3>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %t3)
  %t4 = call i32 @"??$take@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@V<lambda_4>@?1??all@@YAHXZ@@@QEAA@V<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v23, align 8
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$H@V<lambda_4>@?1??all@@YAHXZ@@@QEAA@V<lambda_4>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"??$take@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 3
  %t4 = load ptr, ptr %v49, align 8
  call void @"??$give@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_4>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %t4)
  %t5 = call i32 @"??$take@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t6
}

$"??$both@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$take@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([1 x i8]) align 1 %m1, ptr %v49)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$take@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v49, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$take@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v49)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??$take@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"??$take@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 3
  %t4 = load ptr, ptr %v49, align 8
  call void @"??$give@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_4>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %t4)
  %t5 = call i32 @"??$take@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t6
}

$"??$both@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v49, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$take@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$I@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v49)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??$take@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v49, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"??$take@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i64 %t0)
  %t2 = mul nsw i32 %t1, 3
  call void @"??$give@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$I@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([8 x i8]) align 4 %m1, ptr %v49)
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"??$take@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i64 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$take@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %t1)
  %t3 = mul nsw i32 %t2, 3
  call void @"??$give@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$U@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v49)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"??$take@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %t4)
  %t6 = add nsw i32 %t3, %t5
  call void @"??1?$U@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@XZ"(ptr %v49)
  ret i32 %t6
}

$"??$both@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$take@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v41, align 1
  %t0 = call i32 @"lambda.0"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 1, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@V<lambda_1>@?1??all@@YAHXZ@@@YAHV<lambda_1>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$give@V<lambda_1>@?1??all@@YAHXZ@@@YA?AV<lambda_1>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

$"??$give@V<lambda_1>@?1??all@@YAHXZ@@@YA?AV<lambda_1>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call i32 @"lambda.1"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@V<lambda_2>@?1??all@@YAHXZ@@@YAHV<lambda_2>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@V<lambda_2>@?1??all@@YAHXZ@@@YA?AV<lambda_2>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$give@V<lambda_2>@?1??all@@YAHXZ@@@YA?AV<lambda_2>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 2)
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 16, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$take@V<lambda_3>@?1??all@@YAHXZ@@@YAHV<lambda_3>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@V<lambda_3>@?1??all@@YAHXZ@@@YA?AV<lambda_3>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 16, i1 false)
  ret void
}

$"??$give@V<lambda_3>@?1??all@@YAHXZ@@@YA?AV<lambda_3>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0, i32 2)
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t4
}

$"??$take@V<lambda_4>@?1??all@@YAHXZ@@@YAHV<lambda_4>@?1??all@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@V<lambda_4>@?1??all@@YAHXZ@@@YA?AV<lambda_4>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$give@V<lambda_4>@?1??all@@YAHXZ@@@YA?AV<lambda_4>@?1??all@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %a0) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v41, align 1
  %t0 = call i32 @"lambda.0"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 1, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  ret void
}

$"??$give@U?$H@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call i32 @"lambda.1"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_2>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$give@U?$H@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 2)
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 16, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$take@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_3>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_3>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 16, i1 false)
  ret void
}

$"??$give@U?$H@V<lambda_3>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_3>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0, i32 2)
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t4
}

$"??$take@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$H@V<lambda_4>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_4>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$give@U?$H@V<lambda_4>@?1??all@@YAHXZ@@@@@YA?AU?$H@V<lambda_4>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i8 %a0) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v41, align 1
  %t0 = call i32 @"lambda.0"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 1, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  ret void
}

$"??$give@U?$O@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call i32 @"lambda.1"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_2>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$give@U?$O@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0, i32 2)
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t4
}

$"??$take@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YAHU?$O@V<lambda_4>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_4>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$give@U?$O@V<lambda_4>@?1??all@@YAHXZ@@@@@YA?AU?$O@V<lambda_4>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call i32 @"lambda.0"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$I@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$give@U?$I@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$I@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z"(i64 %a0) comdat {
L0:
  %v41 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v41, align 4
  %t0 = call i32 @"lambda.1"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 8, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$take@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YAHU?$I@V<lambda_2>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$I@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 8, i1 false)
  ret void
}

$"??$give@U?$I@V<lambda_2>@?1??all@@YAHXZ@@@@@YA?AU?$I@V<lambda_2>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call i32 @"lambda.0"(ptr %v41, i32 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  call void @"??1?$U@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@XZ"(ptr %v41)
  ret i32 %t3
}

$"??$take@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YAHU?$U@V<lambda_1>@?1??all@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$U@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"??$give@U?$U@V<lambda_1>@?1??all@@YAHXZ@@@@@YA?AU?$U@V<lambda_1>@?1??all@@YAHXZ@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$U@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$U@V<lambda_1>@?1??all@@YAHXZ@@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

