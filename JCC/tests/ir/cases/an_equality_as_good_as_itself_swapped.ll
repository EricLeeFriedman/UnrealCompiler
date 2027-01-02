target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = load i32, ptr %v19, align 4
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

define dso_local zeroext i1 @"??8@YA_NAEBUB@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  %t3 = load i32, ptr %v30, align 4
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 1, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 9, ptr %v50, align 4
  %t0 = call i32 @"??$?BH@A@@QEBAHXZ"(ptr %v49)
  %t1 = call zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %v49, i32 %t0)
  %t2 = call i32 @"??$?BH@A@@QEBAHXZ"(ptr %v50)
  %t3 = call zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %v49, i32 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call i32 @"??$?BH@A@@QEBAHXZ"(ptr %v49)
  %t9 = call zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %v50, i32 %t8)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 1, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 1, ptr %v53, align 4
  %t0 = call i32 @"??BB@@QEAAHXZ"(ptr %v53)
  %t1 = call zeroext i1 @"??8@YA_NAEBUB@@H@Z"(ptr %v52, i32 %t0)
  %t2 = call i32 @"??BB@@QEAAHXZ"(ptr %v52)
  %t3 = call zeroext i1 @"??8@YA_NAEBUB@@H@Z"(ptr %v52, i32 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 1, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 4, ptr %v56, align 4
  %t0 = call i32 @"??BB@@QEBAHXZ"(ptr %v56)
  %t1 = call zeroext i1 @"??8@YA_NAEBUB@@H@Z"(ptr %v55, i32 %t0)
  %t2 = call i32 @"??BB@@QEBAHXZ"(ptr %v55)
  %t3 = call zeroext i1 @"??8@YA_NAEBUB@@H@Z"(ptr %v56, i32 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call i32 @"??BB@@QEBAHXZ"(ptr %v55)
  %t9 = call zeroext i1 @"??8@YA_NAEBUB@@H@Z"(ptr %v55, i32 %t8)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 2, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 1, ptr %v60, align 4
  %t0 = call i32 @"??BC@@QEBAHXZ"(ptr %v60)
  %t1 = call zeroext i1 @"??8C@@QEBA_NH@Z"(ptr %v59, i32 %t0)
  %t2 = call i32 @"??BC@@QEBAHXZ"(ptr %v59)
  %t3 = call zeroext i1 @"??8C@@QEBA_NH@Z"(ptr %v60, i32 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call zeroext i1 @"??8C@@QEBA_NH@Z"(ptr %v59, i32 1)
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 4, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = call zeroext i1 @"??8C@@QEBA_NH@Z"(ptr %v59, i32 1)
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 8, %t13
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v62 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 1, ptr %v62, align 4
  %t0 = call i32 @"??$?BH@A@@QEBAHXZ"(ptr %v62)
  %t1 = call zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %v62, i32 %t0)
  %t2 = xor i1 %t1, true
  %t3 = call zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %v62, i32 11)
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 2, %t5
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = call zeroext i1 @"??8@YA_NAEBUA@@H@Z"(ptr %v62, i32 11)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v64, align 4
  %t8 = load i32, ptr %v64, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v64, align 4
  %t12 = load i32, ptr %v64, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v64, align 4
  %t16 = load i32, ptr %v64, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load i32, ptr %v64, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$?BH@A@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??$?BH@A@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BB@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

$"??BB@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BC@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BC@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8C@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8C@@QEBA_NH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

