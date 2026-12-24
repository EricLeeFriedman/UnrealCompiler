target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v99 = alloca i32, align 4
  store i32 7, ptr %v99, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v99, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v99, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v99, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v99, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v99, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v99, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v99, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v99, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v99, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v99, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v99, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v99, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v99, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v99, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v99, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v99, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v99, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v99, align 4
  %t27 = call i32 @"?t10@n0@@YAHXZ"()
  %t28 = load i32, ptr %v99, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v99, align 4
  %t30 = call i32 @"?t11@n0@@YAHXZ"()
  %t31 = load i32, ptr %v99, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v99, align 4
  %t33 = call i32 @"?t12@n0@@YAHXZ"()
  %t34 = load i32, ptr %v99, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v99, align 4
  %t36 = load i32, ptr %v99, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  store i32 1, ptr %v58, align 4
  %t0 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %v59, ptr %v58)
  %t2 = load i32, ptr %v59, align 4
  ret i32 %t2
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  store i32 %a1, ptr %v96, align 4
  %t0 = load i32, ptr %v95, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v96, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v61 = alloca [8 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  store i32 1, ptr %v61, align 4
  %t0 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %v62, ptr %v61)
  %t2 = load i32, ptr %v62, align 4
  ret i32 %t2
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v64 = alloca [8 x i8], align 4
  %v65 = alloca [8 x i8], align 4
  store i32 1, ptr %v64, align 4
  %t0 = getelementptr inbounds i8, ptr %v64, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %v65, ptr %v64)
  %t2 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load i32, ptr %v65, align 4
  ret i32 %t3
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  store i32 1, ptr %v67, align 4
  %t0 = getelementptr inbounds i8, ptr %v67, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %v68, ptr %v67)
  %t2 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load i32, ptr %v68, align 4
  ret i32 %t3
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  store i32 1, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 2, ptr %t0, align 4
  store i32 5, ptr %v70, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v70, align 4
  store i32 %t1, ptr %v71, align 4
  %t2 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load i32, ptr %v71, align 4
  %t4 = getelementptr inbounds i8, ptr %v71, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v71)
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v70)
  ret i32 %t6
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  store i32 1, ptr %v73, align 4
  %t0 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 2, ptr %t0, align 4
  store i32 5, ptr %v73, align 4
  %t1 = call ptr @"??0K@n0@@QEAA@AEBUT1@1@@Z"(ptr %v74, ptr %v73)
  %t2 = load i32, ptr %v74, align 4
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v74)
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v73)
  ret i32 %t2
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  store i32 1, ptr %v76, align 4
  %t0 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0K2@n0@@QEAA@AEBUD@1@@Z"(ptr %v77, ptr %v76)
  %t2 = load i32, ptr %v77, align 4
  ret i32 %t2
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %v79 = alloca [8 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 4, i1 false)
  store i32 4, ptr %v79, align 4
  %t0 = getelementptr inbounds i8, ptr %v79, i64 4
  store i32 5, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v80, ptr align 4 %v79, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v81, ptr align 4 %v79, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v81, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v79, i64 4, i1 false)
  %t2 = load i32, ptr %v80, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v81, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t2, %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v81, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t8, %t13
  ret i32 %t14
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v83 = alloca [8 x i8], align 4
  %v84 = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store i32 1, ptr %v83, align 4
  %t0 = getelementptr inbounds i8, ptr %v83, i64 4
  store i32 2, ptr %t0, align 4
  store i32 6, ptr %v83, align 4
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t2 = load i32, ptr %v83, align 4
  store i32 %t2, ptr %t1, align 4
  store ptr %t1, ptr %v84, align 8
  %t3 = load ptr, ptr %v84, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v85, align 4
  %t5 = load ptr, ptr %v84, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @"??1T0@n0@@QEAA@XZ"(ptr %t5)
  call void @"??3@YAXPEAX_K@Z"(ptr %t5, i64 4)
  br label %L2
L2:
  %t7 = load i32, ptr %v85, align 4
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v83)
  ret i32 %t7
}

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 7, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 8, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v90 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v90)
  ret i32 %t0
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v88 = alloca [8 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  store i32 1, ptr %v88, align 4
  %t0 = getelementptr inbounds i8, ptr %v88, i64 4
  store i32 2, ptr %t0, align 4
  store i32 6, ptr %v88, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v89, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i32, ptr %v88, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"lambda.0"(ptr %v89, i32 %t2)
  call void @"??1T0@n0@@QEAA@XZ"(ptr %v88)
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t12@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v92 = alloca [8 x i8], align 4
  %v93 = alloca [1 x i8], align 1
  store i32 1, ptr %v92, align 4
  %t0 = getelementptr inbounds i8, ptr %v92, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v93, ptr align 1 %m0, i64 1, i1 false)
  %t1 = call ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %m1, ptr %v92)
  %t2 = call i32 @"lambda.1"(ptr %v93, ptr %m1)
  ret i32 %t2
}

define linkonce_odr dso_local void @"??1T0@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T0@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@n0@@QEAA@AEBUT1@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0K@n0@@QEAA@AEBUT1@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K2@n0@@QEAA@AEBUD@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = call ptr @"??0B@n0@@QEAA@AEBUD@1@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0K2@n0@@QEAA@AEBUD@1@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

