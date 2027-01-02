target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?id@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?val@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

define internal double @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr @.const.0, align 4
  %t1 = getelementptr inbounds i8, ptr @.const.0, i64 8
  %t2 = load i32, ptr %v39, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t0, %t6
  %t8 = getelementptr inbounds i8, ptr @.const.0, i64 24
  %t9 = load double, ptr %t8, align 8
  %t10 = sitofp i32 %t7 to double
  %t11 = fadd double %t10, %t9
  %t12 = getelementptr inbounds i8, ptr @.const.0, i64 32
  %t13 = load ptr, ptr %t12, align 8
  %t14 = sext i32 1 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sitofp i8 %t16 to double
  %t18 = fadd double %t11, %t17
  ret double %t18
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v38 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 @.const.1, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_0@@YAHXZ@@@YAHV<lambda_1>@?1??c_0@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %v43, align 8
  %t5 = load ptr, ptr %v43, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v42, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v41 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v41, ptr align 8 @.const.2, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v41, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t0 = call i32 @"??$size@V<lambda_1>@?1??c_2@@YAHXZ@@@YAHV<lambda_1>@?1??c_2@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = call i32 @"?id@@YAHAEBH@Z"(ptr %t4)
  %t6 = load i32, ptr %v46, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v45 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 @.const.3, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v45, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t0 = call i32 @"??$size@V<lambda_1>@?1??c_3@@YAHXZ@@@YAHV<lambda_1>@?1??c_3@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call i32 @"?sum@P@@QEBAHXZ"(ptr %t0)
  %t2 = load i32, ptr %v49, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v48 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 @.const.4, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v48, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t0 = call i32 @"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v51, align 8
  store i32 %a0, ptr %v52, align 4
  store i32 0, ptr %v53, align 4
  %t0 = load ptr, ptr %v51, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = load i32, ptr %v53, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v53, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v53, align 4
  %t14 = load i32, ptr %v52, align 4
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v51 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v51, ptr align 8 @.const.5, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v51, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t0 = call i32 @"??$size@V<lambda_1>@?1??c_7@@YAHXZ@@@YAHV<lambda_1>@?1??c_7@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t1, ptr %v58, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v57, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v56 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v56, ptr align 8 @.const.6, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v56, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t0 = call i32 @"??$size@V<lambda_1>@?1??c_9@@YAHXZ@@@YAHV<lambda_1>@?1??c_9@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = getelementptr inbounds i8, ptr @.const.0, i64 8
  %t1 = load i32, ptr %v61, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr @.const.0, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 @.const.7, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_11@@YAHXZ@@@YAHV<lambda_1>@?1??c_11@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = getelementptr inbounds i8, ptr @.const.0, i64 8
  %t1 = load ptr, ptr %v64, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v65, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v63 = alloca [40 x i8], align 8
  %v64 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v63, ptr align 8 @.const.8, i64 40, i1 false)
  store i32 1, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$size@V<lambda_1>@?1??c_14@@YAHXZ@@@YAHV<lambda_1>@?1??c_14@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i8 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v67, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v69, align 8
  %t1 = load ptr, ptr %v69, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %v68, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  ret i8 %t6
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v67 = alloca ptr, align 8
  store ptr @.str.0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$size@V<lambda_1>@?1??c_16@@YAHXZ@@@YAHV<lambda_1>@?1??c_16@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i64 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.const.10, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i64
  %t5 = add i64 %t4, 4
  ret i64 %t5
}

define dso_local i32 @"?c_18@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v71 = alloca [4 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v71, ptr align 1 @.str.0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_18@@YAHXZ@@@YAHV<lambda_1>@?1??c_18@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v75, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_20@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v74 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 @.const.11, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v74, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t0 = call i32 @"??$size@V<lambda_1>@?1??c_20@@YAHXZ@@@YAHV<lambda_1>@?1??c_20@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v78 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %t0 = load i32, ptr @.const.0, align 4
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.12"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_22@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v77 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v77, ptr align 8 @.const.12, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_22@@YAHXZ@@@YAHV<lambda_1>@?1??c_22@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v80, align 8
  store i32 %a0, ptr %v81, align 4
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v81, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_24@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v80 = alloca [40 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v80, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 8, i1 false)
  store i32 1, ptr %v80, align 4
  %t0 = getelementptr inbounds i8, ptr %v80, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v80, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v80, i64 24
  store double 0x4004000000000000, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v80, i64 32
  store ptr @.str.0, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v80, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 40, i1 false)
  %t6 = call i32 @"??$size@V<lambda_1>@?1??c_24@@YAHXZ@@@YAHV<lambda_1>@?1??c_24@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t6
}

define dso_local i32 @"?c_28@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f28@H@@YAHXZ"()
  %t1 = call i32 @"??$f28@D@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_29@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f29@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$f29@D@@YAHD@Z"(i8 97)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_30@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v97 = alloca i32, align 4
  %v98 = alloca i32, align 4
  store i32 3, ptr %v97, align 4
  store i32 1, ptr %v98, align 4
  store ptr %v98, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = load i32, ptr %v97, align 4
  store i32 %t1, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call i32 @"??$size@V<lambda_1>@?1??c_30@@YAHXZ@@@YAHV<lambda_1>@?1??c_30@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v101 = alloca i32, align 4
  store i32 0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v101, align 4
  %t4 = load i32, ptr %v101, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v101, align 4
  %t8 = load i32, ptr %v101, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v101, align 4
  %t12 = load i32, ptr %v101, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_5@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v101, align 4
  %t16 = load i32, ptr %v101, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_7@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v101, align 4
  %t20 = load i32, ptr %v101, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_9@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v101, align 4
  %t24 = load i32, ptr %v101, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_11@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v101, align 4
  %t28 = load i32, ptr %v101, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_14@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v101, align 4
  %t32 = load i32, ptr %v101, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_16@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v101, align 4
  %t36 = load i32, ptr %v101, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_18@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v101, align 4
  %t40 = load i32, ptr %v101, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_20@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v101, align 4
  %t44 = load i32, ptr %v101, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_22@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v101, align 4
  %t48 = load i32, ptr %v101, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_24@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v101, align 4
  %t52 = load i32, ptr %v101, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_28@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v101, align 4
  %t56 = load i32, ptr %v101, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_29@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v101, align 4
  %t60 = load i32, ptr %v101, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_30@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v101, align 4
  %t64 = load i32, ptr %v101, align 4
  %t65 = and i32 %t64, 2147483647
  ret i32 %t65
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_0@@YAHXZ@@@YAHV<lambda_1>@?1??c_0@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call double @"lambda.0"(ptr %v30, i32 2)
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_0@@YAHXZ@@@YAHV<lambda_1>@?1??c_0@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_2@@YAHXZ@@@YAHV<lambda_1>@?1??c_2@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.1"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_2@@YAHXZ@@@YAHV<lambda_1>@?1??c_2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_3@@YAHXZ@@@YAHV<lambda_1>@?1??c_3@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.2"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_3@@YAHXZ@@@YAHV<lambda_1>@?1??c_3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@P@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@P@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.3"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_7@@YAHXZ@@@YAHV<lambda_1>@?1??c_7@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.4"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_7@@YAHXZ@@@YAHV<lambda_1>@?1??c_7@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_9@@YAHXZ@@@YAHV<lambda_1>@?1??c_9@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.5"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_9@@YAHXZ@@@YAHV<lambda_1>@?1??c_9@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_11@@YAHXZ@@@YAHV<lambda_1>@?1??c_11@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.6"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_11@@YAHXZ@@@YAHV<lambda_1>@?1??c_11@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_14@@YAHXZ@@@YAHV<lambda_1>@?1??c_14@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.7"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_14@@YAHXZ@@@YAHV<lambda_1>@?1??c_14@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_16@@YAHXZ@@@YAHV<lambda_1>@?1??c_16@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v30 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v30, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i8 @"lambda.8"(ptr %v30, i32 2)
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_16@@YAHXZ@@@YAHV<lambda_1>@?1??c_16@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_18@@YAHXZ@@@YAHV<lambda_1>@?1??c_18@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i64 @"lambda.9"(ptr %v30, i32 2)
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_18@@YAHXZ@@@YAHV<lambda_1>@?1??c_18@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_20@@YAHXZ@@@YAHV<lambda_1>@?1??c_20@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.10"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_20@@YAHXZ@@@YAHV<lambda_1>@?1??c_20@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_22@@YAHXZ@@@YAHV<lambda_1>@?1??c_22@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.11"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_22@@YAHXZ@@@YAHV<lambda_1>@?1??c_22@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_24@@YAHXZ@@@YAHV<lambda_1>@?1??c_24@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 40 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.13"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_24@@YAHXZ@@@YAHV<lambda_1>@?1??c_24@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = getelementptr inbounds i8, ptr @.const.14, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v86, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f28@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v85 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v85, ptr align 8 @.const.13, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1???$f28@H@@YAHXZ@@@YAHV<lambda_1>@?1???$f28@H@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$f28@H@@YAHXZ" = comdat any

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = getelementptr inbounds i8, ptr @.const.16, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v86, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f28@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v85 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v85, ptr align 8 @.const.15, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1???$f28@D@@YAHXZ@@@YAHV<lambda_1>@?1???$f28@D@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$f28@D@@YAHXZ" = comdat any

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v89 = alloca ptr, align 8
  %v94 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v89, align 8
  store i32 %a0, ptr %v94, align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @.const.17, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v89, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$f29@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v89 = alloca i32, align 4
  %v92 = alloca [2 x i32], align 4
  store i32 %a0, ptr %v89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v92, ptr align 4 @.const.18, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1???$f29@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$f29@H@@YAHH@Z@@Z"(i8 %t0)
  %t2 = load i32, ptr %v89, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  %t4 = call i32 @"??$size@V<lambda_2>@?1???$f29@H@@YAHH@Z@@@YAHV<lambda_2>@?1???$f29@H@@YAHH@Z@@Z"(i32 %t3)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$f29@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i8 %a0) {
L0:
  %v89 = alloca ptr, align 8
  %v94 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v89, align 8
  store i8 %a0, ptr %v94, align 1
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @.const.19, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %v89, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t2 to i32
  %t6 = sext i8 %t4 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$f29@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v89 = alloca i8, align 1
  %v92 = alloca [2 x i8], align 1
  store i8 %a0, ptr %v89, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v92, ptr align 1 @.const.20, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1???$f29@D@@YAHD@Z@@@YAHV<lambda_1>@?1???$f29@D@@YAHD@Z@@Z"(i8 %t0)
  %t2 = load i8, ptr %v89, align 1
  store i8 %t2, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"??$size@V<lambda_2>@?1???$f29@D@@YAHD@Z@@@YAHV<lambda_2>@?1???$f29@D@@YAHD@Z@@Z"(i8 %t3)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$f29@D@@YAHD@Z" = comdat any

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  ret i32 3
}

define internal i32 @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v98 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v99 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v98, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v97, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = call i32 @"lambda.22"(ptr %m0)
  %t1 = load ptr, ptr %v97, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 3
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  %t6 = load ptr, ptr %v98, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_30@@YAHXZ@@@YAHV<lambda_1>@?1??c_30@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = trunc i64 16 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"lambda.21"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_1>@?1??c_30@@YAHXZ@@@YAHV<lambda_1>@?1??c_30@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1???$f28@H@@YAHXZ@@@YAHV<lambda_1>@?1???$f28@H@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.15"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1???$f28@H@@YAHXZ@@@YAHV<lambda_1>@?1???$f28@H@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1???$f28@D@@YAHXZ@@@YAHV<lambda_1>@?1???$f28@D@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.16"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1???$f28@D@@YAHXZ@@@YAHV<lambda_1>@?1???$f28@D@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @.const.17, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v93, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1???$f29@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$f29@H@@YAHH@Z@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.23"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1???$f29@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$f29@H@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_2>@?1???$f29@H@@YAHH@Z@@@YAHV<lambda_2>@?1???$f29@H@@YAHH@Z@@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.17"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_2>@?1???$f29@H@@YAHH@Z@@@YAHV<lambda_2>@?1???$f29@H@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.24"(ptr %closure, i32 %a0) {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @.const.19, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = load i32, ptr %v93, align 4
  %t4 = sext i8 %t2 to i32
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1???$f29@D@@YAHD@Z@@@YAHV<lambda_1>@?1???$f29@D@@YAHD@Z@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.24"(ptr %v30, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1???$f29@D@@YAHD@Z@@@YAHV<lambda_1>@?1???$f29@D@@YAHD@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_2>@?1???$f29@D@@YAHD@Z@@@YAHV<lambda_2>@?1???$f29@D@@YAHD@Z@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i32 2 to i8
  %t3 = call i32 @"lambda.19"(ptr %v30, i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$size@V<lambda_2>@?1???$f29@D@@YAHD@Z@@@YAHV<lambda_2>@?1???$f29@D@@YAHD@Z@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.const.0 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.1 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.2 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.3 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.4 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.5 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.6 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.7 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.8 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.9 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@.const.10 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.const.11 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.12 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.13 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\04\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.14 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\04\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.15 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.16 = private unnamed_addr constant <{ [32 x i8], ptr }> <{ [32 x i8] c"\01\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", ptr @.str.0 }>, align 8

@.const.17 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.const.18 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.const.19 = private unnamed_addr constant [2 x i8] c"\01\02", align 1

@.const.20 = private unnamed_addr constant [2 x i8] c"\01\02", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

