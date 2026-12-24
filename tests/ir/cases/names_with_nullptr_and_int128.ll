target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gi@n1@@3_LA" = dso_local global i128 7, align 16

define dso_local i32 @"?f@n0@@YAHU?$X@$M$$T0A@@1@@Z"(i32 %a0) {
L0:
  %v20 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$a@$M$$T0A@@n0@@YAHXZ"()
  %t1 = call i32 @"??$a@$0A@@n0@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$h@$$T$0A@@n0@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$p@$M$$T0A@$MH00$M$$T0A@@n0@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$o@$0A@@n0@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t9 = load i32, ptr %m0, align 4
  %t10 = call i32 @"?f@n0@@YAHU?$X@$M$$T0A@@1@@Z"(i32 %t9)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define dso_local i32 @"?f6@n1@@YAH_L_M@Z"(ptr %a0, ptr %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i128, ptr %t0, align 16
  %t2 = sext i32 65 to i128
  %t3 = ashr i128 %t1, %t2
  %t4 = trunc i128 %t3 to i32
  %t5 = load ptr, ptr %v36, align 8
  %t6 = load i128, ptr %t5, align 16
  %t7 = trunc i128 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?v@n1@@YAHAEA_LPEAY01_M@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i128, ptr %t0, align 16
  %t2 = sext i32 1 to i128
  %t3 = add nsw i128 %t1, %t2
  store i128 %t3, ptr %t0, align 16
  %t4 = load ptr, ptr %v42, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i128, ptr %t7, align 16
  %t9 = trunc i128 %t8 to i32
  ret i32 %t9
}

define dso_local <2 x i64> @"?h@n1@@YA_L_L@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 16
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i128, ptr %t0, align 16
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i128, ptr %t2, align 16
  %t4 = mul nsw i128 %t1, %t3
  store i128 %t4, ptr %m0, align 16
  %t5 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t5
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 16
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [16 x i8], align 16
  %m3 = alloca [16 x i8], align 16
  %v48 = alloca i128, align 16
  %v49 = alloca [2 x i128], align 16
  %v50 = alloca i32, align 4
  %t0 = sext i32 5 to i128
  store i128 %t0, ptr %v48, align 16
  call void @llvm.memset.p0.i64(ptr align 16 %v49, i8 0, i64 32, i1 false)
  %t1 = sext i32 1 to i128
  store i128 %t1, ptr %v49, align 16
  %t2 = getelementptr inbounds i8, ptr %v49, i64 16
  %t3 = sext i32 2 to i128
  store i128 %t3, ptr %t2, align 16
  %t4 = sext i32 4 to i128
  store i128 %t4, ptr %m0, align 16
  %t5 = sext i32 3 to i128
  %t6 = sext i32 65 to i128
  %t7 = shl i128 %t5, %t6
  store i128 %t7, ptr %m1, align 16
  %t8 = call i32 @"?f6@n1@@YAH_L_M@Z"(ptr %m1, ptr %m0)
  %t9 = call i32 @"??$g@_L@n1@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$g@PEA_M@n1@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?v@n1@@YAHAEA_LPEAY01_M@Z"(ptr %v48, ptr %v49)
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v50, align 4
  %t15 = load i32, ptr %v50, align 4
  %t16 = load i128, ptr %v48, align 16
  %t17 = trunc i128 %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i128, ptr @"?gi@n1@@3_LA", align 16
  %t21 = trunc i128 %t20 to i32
  %t22 = add nsw i32 %t19, %t21
  %t23 = sext i32 1 to i128
  %t24 = sext i32 33 to i128
  %t25 = shl i128 %t23, %t24
  store i128 %t25, ptr %m2, align 16
  %t26 = call <2 x i64> @"?h@n1@@YA_L_L@Z"(ptr %m2)
  store <2 x i64> %t26, ptr %m3, align 16
  %t27 = load i128, ptr %m3, align 16
  %t28 = sext i32 60 to i128
  %t29 = ashr i128 %t27, %t28
  %t30 = trunc i128 %t29 to i32
  %t31 = add nsw i32 %t22, %t30
  ret i32 %t31
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@_L$0?0@n2@@YAHXZ"()
  %t1 = call i32 @"??$h@_M$06@n2@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$a@$M_L04@n2@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$1?s@?A0x74C3D617@n3@@3QEBDEB@n3@@YAHXZ"()
  %t1 = call i32 @"??$g@$1?k@?A0x74C3D617@n3@@3HB@n3@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca i32, align 4
  store i32 0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v71, align 4
  %t4 = load i32, ptr %v71, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v71, align 4
  %t8 = load i32, ptr %v71, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v71, align 4
  %t12 = load i32, ptr %v71, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v71, align 4
  %t16 = load i32, ptr %v71, align 4
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$a@$M$$T0A@@n0@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr null, null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

$"??$a@$M$$T0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$0A@@n0@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr null, null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

$"??$a@$0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$$T$0A@@n0@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$h@$$T$0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$M$$T0A@$MH00$M$$T0A@@n0@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$p@$M$$T0A@$MH00$M$$T0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@$0A@@n0@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr null, null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

$"??$o@$0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@_L@n1@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"??$g@_L@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@PEA_M@n1@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$g@PEA_M@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@_L$0?0@n2@@YAHXZ"() comdat {
L0:
  %t0 = trunc i128 -1 to i32
  ret i32 %t0
}

$"??$h@_L$0?0@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@_M$06@n2@@YAHXZ"() comdat {
L0:
  %t0 = trunc i128 7 to i32
  ret i32 %t0
}

$"??$h@_M$06@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$M_L04@n2@@YAHXZ"() comdat {
L0:
  %t0 = trunc i128 5 to i32
  ret i32 %t0
}

$"??$a@$M_L04@n2@@YAHXZ" = comdat any

define internal i32 @"??$f@$1?s@?A0x74C3D617@n3@@3QEBDEB@n3@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?s@n3@@3QEBDEB", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define internal i32 @"??$g@$1?k@?A0x74C3D617@n3@@3HB@n3@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?k@n3@@3HB", align 4
  ret i32 %t0
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@"?s@n3@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?k@n3@@3HB" = internal constant [4 x i8] c"\09\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

