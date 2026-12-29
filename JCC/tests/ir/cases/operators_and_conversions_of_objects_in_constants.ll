target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?given@@3QBHB" = internal constant [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 102, i32 41, i32 1, i32 10777)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 111624, i32 33, i32 43, i32 9)
  %t2 = call i32 @"?referred@@YAHXZ"()
  %t3 = icmp eq i32 %t2, 9
  %t4 = zext i1 %t3 to i32
  %t5 = call i32 @"?written@@YAHXZ"()
  %t6 = icmp eq i32 %t5, 111624
  %t7 = zext i1 %t6 to i32
  %t8 = call i32 @"?made@@YAHXZ"()
  %t9 = icmp eq i32 %t8, 10777
  %t10 = zext i1 %t9 to i32
  %t11 = call i32 @"?plus@@YAHXZ"()
  %t12 = icmp eq i32 %t11, 1
  %t13 = zext i1 %t12 to i32
  %t14 = call i32 @"?sums@@YAHXZ"()
  %t15 = icmp eq i32 %t14, 102
  %t16 = zext i1 %t15 to i32
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t16, i32 %t13, i32 %t10, i32 %t7, i32 %t4)
  ret i32 0
}

define linkonce_odr dso_local i32 @"?referred@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  store i32 3, ptr %v78, align 4
  %t0 = call i32 @"??BExplicit@@QEBAHXZ"(ptr %v78)
  store i32 %t0, ptr %m0, align 4
  store ptr %m0, ptr %v79, align 8
  %t1 = load ptr, ptr %v79, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?referred@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?written@@YAHXZ"() comdat {
L0:
  %v68 = alloca [4 x i32], align 4
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 16, i1 false)
  store i32 1, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v68, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v68, i64 12
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v69, i8 0, i64 8, i1 false)
  store ptr %v68, ptr %v69, align 8
  %t3 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  store i32 7, ptr %t3, align 4
  %t4 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  call void @"?increase@@YAXAEAHH@Z"(ptr %t4, i32 3)
  %t5 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  store i32 5, ptr %t11, align 4
  %t12 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, -1
  store i32 %t14, ptr %t12, align 4
  %t15 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  call void @"?increase@@YAXAEAHH@Z"(ptr %t18, i32 %t13)
  %t19 = call ptr @"??BInto@@QEBAPEAHXZ"(ptr %v69)
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  store ptr %t22, ptr %v70, align 8
  %t23 = load ptr, ptr %v70, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t24, 20
  store i32 %t25, ptr %t23, align 4
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %v68, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 100000
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %v68, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t30, %t35
  %t37 = sext i32 2 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %v68, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 100
  %t42 = add nsw i32 %t36, %t41
  %t43 = sext i32 3 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v68, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t42, %t46
  ret i32 %t47
}

$"?written@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?made@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 7, ptr %v64, align 4
  %t0 = call i32 @"??BBoth@@QEBAHXZ"(ptr %v64)
  %t1 = call ptr @"??0Made@@QEAA@H@Z"(ptr %v65, i32 %t0)
  %t2 = call i32 @"??BBoth@@QEBAHXZ"(ptr %v64)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v64, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call ptr @"??0Pair@@QEAA@UBoth@@H@Z"(ptr %v66, i32 %t3, i32 %t2)
  %t5 = load i32, ptr %v65, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v66, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v66, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?made@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?plus@@YAHXZ"() comdat {
L0:
  %v62 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 1, ptr %v62, align 4
  %t0 = getelementptr inbounds i8, ptr %v62, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v62, i64 %t2
  %t4 = call zeroext i1 @"??BKinds@@QEAA_NXZ"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v62, i64 %t8
  %t10 = call zeroext i1 @"??BKinds@@QEAA_NXZ"(ptr %t9)
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?plus@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sums@@YAHXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 1, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 2, ptr %v58, align 4
  %t0 = call i32 @"??H@YAHAEBUBoth@@0@Z"(ptr %v57, ptr %v58)
  ret i32 %t0
}

$"?sums@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BExplicit@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 6
  ret i32 %t2
}

$"??BExplicit@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BInto@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  ret ptr %t4
}

$"??BInto@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local void @"?increase@@YAXAEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %a0, ptr %v53, align 8
  store i32 %a1, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?increase@@YAXAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??BBoth@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BBoth@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Made@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@UBoth@@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v46, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v47, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pair@@QEAA@UBoth@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BKinds@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 1
  ret i1 %t2
}

$"??BKinds@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??H@YAHAEBUBoth@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??H@YAHAEBUBoth@@0@Z" = comdat any

@.str.0 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [16 x i8] c"%d %d %d %d %d\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

