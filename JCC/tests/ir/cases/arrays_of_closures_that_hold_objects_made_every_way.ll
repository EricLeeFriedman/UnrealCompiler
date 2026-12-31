target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lg@@3HA" = dso_local global i32 0, align 4

@"?live@@3HA" = dso_local global i32 0, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?t@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = srem i32 %t0, 100003
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr %v23, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?live@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v25, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  %t8 = load i32, ptr %v25, align 4
  ret i32 %t8
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [12 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v31, i32 3)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v32, ptr %v31)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v33, ptr %v32)
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v32)
  %t5 = getelementptr inbounds i8, ptr %v33, i64 8
  %t6 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t5, ptr %v32)
  store i32 0, ptr %v34, align 4
  store ptr %v33, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %v33, i64 12
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  store ptr %t11, ptr %v35, align 8
  %t12 = load i32, ptr %v34, align 4
  %t13 = mul nsw i32 %t12, 5
  %t14 = load ptr, ptr %v35, align 8
  %t15 = call i32 @"lambda.0"(ptr %t14)
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v34, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v34, align 4
  %t20 = load i32, ptr @"?lg@@3HA", align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr @"?lg@@3HA", align 4
  %t22 = getelementptr inbounds i8, ptr %v33, i64 8
  call void @"??1C@@QEAA@XZ"(ptr %t22)
  %t23 = getelementptr inbounds i8, ptr %v33, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t23)
  call void @"??1C@@QEAA@XZ"(ptr %v33)
  %t24 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v32)
  call void @"??1C@@QEAA@XZ"(ptr %v31)
  ret i32 %t24
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = call i32 @"lambda.1"(ptr %t4)
  ret i32 %t5
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v37, i32 2)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v38, ptr %v37)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v39, ptr %v38)
  %t3 = getelementptr inbounds i8, ptr %v39, i64 4
  %t4 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %v38)
  store ptr %v39, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %m0, i64 8, i1 false)
  %t5 = call i32 @"lambda.2"(ptr %v40)
  %t6 = load i32, ptr @"?lg@@3HA", align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr @"?lg@@3HA", align 4
  %t8 = getelementptr inbounds i8, ptr %v39, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t8)
  call void @"??1C@@QEAA@XZ"(ptr %v39)
  %t9 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v38)
  call void @"??1C@@QEAA@XZ"(ptr %v37)
  ret i32 %t9
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = call i32 @"lambda.3"(ptr %t3)
  ret i32 %t4
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v43, i32 2)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v44, ptr %v43)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v45, ptr %v44)
  %t3 = getelementptr inbounds i8, ptr %v45, i64 4
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v44)
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v46, ptr %v45)
  %t6 = getelementptr inbounds i8, ptr %v46, i64 4
  %t7 = getelementptr inbounds i8, ptr %v45, i64 4
  %t8 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  %t9 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v47, ptr %v46)
  %t10 = getelementptr inbounds i8, ptr %v47, i64 4
  %t11 = getelementptr inbounds i8, ptr %v46, i64 4
  %t12 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t10, ptr %t11)
  %t13 = call i32 @"lambda.4"(ptr %v47)
  %t14 = call i32 @"lambda.4"(ptr %v46)
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr @"?lg@@3HA", align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr @"?lg@@3HA", align 4
  %t18 = getelementptr inbounds i8, ptr %v47, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t18)
  call void @"??1C@@QEAA@XZ"(ptr %v47)
  %t19 = getelementptr inbounds i8, ptr %v46, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t19)
  call void @"??1C@@QEAA@XZ"(ptr %v46)
  %t20 = getelementptr inbounds i8, ptr %v45, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t20)
  call void @"??1C@@QEAA@XZ"(ptr %v45)
  %t21 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v44)
  call void @"??1C@@QEAA@XZ"(ptr %v43)
  ret i32 %t21
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v49 = alloca i32, align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [8 x i8], align 8
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [16 x i8], align 8
  store i32 5, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v50, ptr align 4 %m0, i64 4, i1 false)
  store ptr %v49, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v51, ptr align 8 %m1, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %v50, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v52, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v50, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v53, ptr align 1 %v51, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v53, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %v51, i64 8, i1 false)
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %v53, i64 %t4
  %t6 = call i32 @"lambda.6"(ptr %t5)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v52, i64 %t8
  %t10 = call i32 @"lambda.5"(ptr %t9)
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %v53, i64 %t12
  %t14 = call i32 @"lambda.6"(ptr %t13)
  %t15 = add nsw i32 %t10, %t14
  %t16 = call i32 @"?t@@YAHH@Z"(i32 %t15)
  ret i32 %t16
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v55 = alloca [1 x i8], align 1
  %v57 = alloca [3 x i8], align 1
  %v58 = alloca [2 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v55, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v57, i8 0, i64 3, i1 false)
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr %v57, i64 %t0
  %t2 = call i32 @"lambda.7"(ptr %t1, i32 1)
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %v58, i64 %t3
  %t5 = call i32 @"lambda.7"(ptr %t4, i32 2)
  %t6 = add nsw i32 %t2, %t5
  %t7 = trunc i64 3 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?t@@YAHH@Z"(i32 %t8)
  ret i32 %t9
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  ret i32 4
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v63 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v60, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 3)
  store ptr %t1, ptr %v61, align 8
  %t2 = load ptr, ptr %v61, align 8
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = call i32 @"lambda.8"(ptr %t4)
  store i32 %t5, ptr %v62, align 4
  %t6 = load ptr, ptr %v61, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t6)
  br label %L2
L2:
  %t8 = sext i32 2 to i64
  %t9 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 2)
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 2, i1 false)
  store ptr %t9, ptr %v63, align 8
  %t10 = load ptr, ptr %v63, align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = call i32 @"lambda.8"(ptr %t12)
  %t14 = load i32, ptr %v62, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v62, align 4
  %t16 = load ptr, ptr %v63, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t16)
  br label %L4
L4:
  %t18 = load i32, ptr %v62, align 4
  %t19 = call i32 @"?t@@YAHH@Z"(i32 %t18)
  ret i32 %t19
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca i32, align 4
  %v68 = alloca ptr, align 8
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v65, i32 2)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v66, ptr %v65)
  store i32 3, ptr %v67, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  %t2 = sext i32 2 to i64
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t4, ptr %v66)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  %t7 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t6, ptr %v66)
  store ptr %t4, ptr %v68, align 8
  %t8 = load ptr, ptr %v68, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = call i32 @"lambda.9"(ptr %t11)
  %t13 = load i32, ptr @"?lg@@3HA", align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr @"?lg@@3HA", align 4
  %t15 = load ptr, ptr %v68, align 8
  %t16 = icmp ne ptr %t15, null
  br i1 %t16, label %L1, label %L2
L1:
  %t17 = getelementptr inbounds i8, ptr %t15, i64 -8
  %t18 = load i64, ptr %t17, align 8
  store i64 %t18, ptr %m0, align 8
  br label %L3
L3:
  %t19 = load i64, ptr %m0, align 8
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = sub i64 %t19, 1
  store i64 %t21, ptr %m0, align 8
  %t22 = getelementptr inbounds [4 x i8], ptr %t15, i64 %t21
  call void @"??1C@@QEAA@XZ"(ptr %t22)
  br label %L3
L5:
  %t23 = mul i64 %t18, 4
  %t24 = add i64 %t23, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t17, i64 %t24)
  br label %L2
L2:
  %t25 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v66)
  call void @"??1C@@QEAA@XZ"(ptr %v65)
  ret i32 %t25
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v76 = alloca [12 x i8], align 4
  %v77 = alloca [12 x i8], align 4
  %v78 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v70, i32 2)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v71, ptr %v70)
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v76, ptr %v71)
  %t3 = getelementptr inbounds i8, ptr %v76, i64 4
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v71)
  %t5 = getelementptr inbounds i8, ptr %v76, i64 8
  store i32 3, ptr %t5, align 4
  %t6 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v77, ptr %v76)
  %t7 = getelementptr inbounds i8, ptr %v77, i64 4
  %t8 = getelementptr inbounds i8, ptr %v76, i64 4
  %t9 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %v77, i64 8
  %t11 = getelementptr inbounds i8, ptr %v76, i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v78, ptr %v77)
  %t14 = getelementptr inbounds i8, ptr %v78, i64 4
  %t15 = getelementptr inbounds i8, ptr %v77, i64 4
  %t16 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %v78, i64 8
  %t18 = getelementptr inbounds i8, ptr %v77, i64 8
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %t17, align 4
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %v78, i64 %t21
  %t23 = call i32 @"lambda.10"(ptr %t22)
  %t24 = getelementptr inbounds i8, ptr %v78, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr @"?lg@@3HA", align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr @"?lg@@3HA", align 4
  %t29 = getelementptr inbounds i8, ptr %v78, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t29)
  call void @"??1C@@QEAA@XZ"(ptr %v78)
  %t30 = getelementptr inbounds i8, ptr %v77, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t30)
  call void @"??1C@@QEAA@XZ"(ptr %v77)
  %t31 = getelementptr inbounds i8, ptr %v76, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t31)
  call void @"??1C@@QEAA@XZ"(ptr %v76)
  %t32 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v71)
  call void @"??1C@@QEAA@XZ"(ptr %v70)
  ret i32 %t32
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v80 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [8 x i8], align 4
  %v83 = alloca [8 x i8], align 4
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca [8 x i8], align 4
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v80, i32 2)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v82, ptr %v81)
  %t3 = getelementptr inbounds i8, ptr %v82, i64 4
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v81)
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v83, ptr %v82)
  %t6 = getelementptr inbounds i8, ptr %v83, i64 4
  %t7 = getelementptr inbounds i8, ptr %v82, i64 4
  %t8 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  store ptr %v83, ptr %v84, align 8
  %t9 = getelementptr inbounds i8, ptr %v83, i64 4
  store ptr %t9, ptr %v85, align 8
  %t10 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v86, ptr %v82)
  %t11 = getelementptr inbounds i8, ptr %v86, i64 4
  %t12 = getelementptr inbounds i8, ptr %v82, i64 4
  %t13 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t11, ptr %t12)
  store ptr %v86, ptr %v87, align 8
  %t14 = getelementptr inbounds i8, ptr %v86, i64 4
  store ptr %t14, ptr %v88, align 8
  store ptr %v82, ptr %v89, align 8
  %t15 = load ptr, ptr %v89, align 8
  store ptr %t15, ptr %v90, align 8
  %t16 = load ptr, ptr %v89, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store ptr %t17, ptr %v91, align 8
  %t18 = load ptr, ptr %v84, align 8
  %t19 = call i32 @"lambda.11"(ptr %t18)
  %t20 = load ptr, ptr %v88, align 8
  %t21 = call i32 @"lambda.11"(ptr %t20)
  %t22 = mul nsw i32 %t21, 2
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr %v90, align 8
  %t25 = call i32 @"lambda.11"(ptr %t24)
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr @"?lg@@3HA", align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr @"?lg@@3HA", align 4
  %t29 = getelementptr inbounds i8, ptr %v86, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t29)
  call void @"??1C@@QEAA@XZ"(ptr %v86)
  %t30 = getelementptr inbounds i8, ptr %v83, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t30)
  call void @"??1C@@QEAA@XZ"(ptr %v83)
  %t31 = getelementptr inbounds i8, ptr %v82, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t31)
  call void @"??1C@@QEAA@XZ"(ptr %v82)
  %t32 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v81)
  call void @"??1C@@QEAA@XZ"(ptr %v80)
  ret i32 %t32
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?cnt@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v92 = alloca i32, align 4
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v92, align 4
  %t0 = load i32, ptr %v92, align 4
  %t1 = call ptr @"??0C@@QEAA@H@Z"(ptr %v94, i32 %t0)
  %t2 = load i32, ptr %v92, align 4
  store i32 %t2, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v95, ptr align 4 %m0, i64 4, i1 false)
  %t3 = load atomic i32, ptr @"static.96.0.guard" unordered, align 4
  %t4 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp sgt i32 %t3, %t5
  br i1 %t6, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.96.0.guard")
  %t7 = load atomic i32, ptr @"static.96.0.guard" unordered, align 4
  %t8 = icmp eq i32 %t7, -1
  br i1 %t8, label %L2, label %L3
L2:
  %v96 = getelementptr inbounds i8, ptr @"static.96.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v96, ptr align 1 %v95, i64 4, i1 false)
  %t9 = getelementptr inbounds i8, ptr %v96, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t9, ptr align 1 %v95, i64 4, i1 false)
  call void @_Init_thread_footer(ptr @"static.96.0.guard")
  br label %L3
L3:
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"static.96.0", i64 %t11
  %t13 = call i32 @"lambda.12"(ptr %t12)
  call void @"??1C@@QEAA@XZ"(ptr %v94)
  ret i32 %t13
}

define dso_local i32 @"?b4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?cnt@@YAHH@Z"(i32 3)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?cnt@@YAHH@Z"(i32 4)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?t@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  ret i32 7
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v100 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = call i32 @"lambda.13"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?b5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 1
  %v99 = alloca [1 x i8], align 1
  %v100 = alloca [4 x i8], align 1
  %v101 = alloca [4 x i8], align 1
  %v102 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v99, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v100, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v100, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v101, ptr align 1 %m1, i64 4, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 2
  %t2 = getelementptr inbounds i8, ptr %v100, i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v102, ptr align 1 %t4, i64 1, i1 false)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %v100, i64 %t6
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = call i32 @"lambda.14"(ptr %v101)
  %t11 = call i32 @"lambda.13"(ptr %v102)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?t@@YAHH@Z"(i32 %t12)
  ret i32 %t13
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v104 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v104, align 8
  %t0 = load ptr, ptr %v104, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v106 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = call i32 @"lambda.15"(ptr %t6)
  ret i32 %t7
}

define dso_local i32 @"?b6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [16 x i8], align 4
  %v107 = alloca [16 x i8], align 4
  %v108 = alloca ptr, align 8
  %v109 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v104, i32 2)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v105, ptr %v104)
  call void @llvm.memset.p0.i64(ptr align 4 %v106, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v106, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v106, ptr %v105)
  %t3 = getelementptr inbounds i8, ptr %v106, i64 4
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v105)
  %t5 = getelementptr inbounds i8, ptr %v106, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  %t6 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t5, ptr %v105)
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  %t8 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t7, ptr %v105)
  %t9 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v107, ptr %v106)
  %t10 = getelementptr inbounds i8, ptr %v107, i64 4
  %t11 = getelementptr inbounds i8, ptr %v106, i64 4
  %t12 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %v107, i64 8
  %t14 = getelementptr inbounds i8, ptr %v106, i64 8
  %t15 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %t13, i64 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 4
  %t18 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t16, ptr %t17)
  %t19 = call i32 @"lambda.16"(ptr %v107)
  %t20 = load i32, ptr @"?lg@@3HA", align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr @"?lg@@3HA", align 4
  store ptr %v106, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %v106, i64 16
  store ptr %t22, ptr %m1, align 8
  br label %L1
L1:
  %t23 = load ptr, ptr %m0, align 8
  %t24 = load ptr, ptr %m1, align 8
  %t25 = icmp ne ptr %t23, %t24
  br i1 %t25, label %L2, label %L4
L2:
  %t26 = load ptr, ptr %m0, align 8
  store ptr %t26, ptr %v108, align 8
  %t27 = load ptr, ptr %v108, align 8
  store ptr %t27, ptr %m2, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  store ptr %t28, ptr %m3, align 8
  br label %L5
L5:
  %t29 = load ptr, ptr %m2, align 8
  %t30 = load ptr, ptr %m3, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L6, label %L8
L6:
  %t32 = load ptr, ptr %m2, align 8
  %t33 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v109, ptr %t32)
  %t34 = call i32 @"lambda.15"(ptr %v109)
  %t35 = load i32, ptr @"?lg@@3HA", align 4
  %t36 = add nsw i32 %t35, %t34
  store i32 %t36, ptr @"?lg@@3HA", align 4
  call void @"??1C@@QEAA@XZ"(ptr %v109)
  br label %L7
L7:
  %t37 = load ptr, ptr %m2, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  store ptr %t38, ptr %m2, align 8
  br label %L5
L8:
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 8
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = getelementptr inbounds i8, ptr %v107, i64 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t42)
  call void @"??1C@@QEAA@XZ"(ptr %t41)
  %t43 = getelementptr inbounds i8, ptr %v107, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t43)
  call void @"??1C@@QEAA@XZ"(ptr %v107)
  %t44 = getelementptr inbounds i8, ptr %v106, i64 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t45)
  call void @"??1C@@QEAA@XZ"(ptr %t44)
  %t46 = getelementptr inbounds i8, ptr %v106, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t46)
  call void @"??1C@@QEAA@XZ"(ptr %v106)
  %t47 = call i32 @"?t@@YAHH@Z"(i32 1)
  call void @"??1C@@QEAA@XZ"(ptr %v105)
  call void @"??1C@@QEAA@XZ"(ptr %v104)
  ret i32 %t47
}

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %v111 = alloca ptr, align 8
  %v113 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v111, align 8
  store i32 %a0, ptr %v113, align 4
  %t0 = load i32, ptr %v113, align 4
  %t1 = load ptr, ptr %v111, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define internal double @"lambda.19"(ptr %closure, double %a0) {
L0:
  %v111 = alloca ptr, align 8
  %v113 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v111, align 8
  store double %a0, ptr %v113, align 8
  %t0 = load double, ptr %v113, align 8
  %t1 = load ptr, ptr %v111, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sitofp i32 %t2 to double
  %t4 = fmul double %t0, %t3
  ret double %t4
}

define dso_local i32 @"?b7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  %v112 = alloca [4 x i8], align 4
  %v114 = alloca [8 x i8], align 4
  store i32 2, ptr %v111, align 4
  %t0 = load i32, ptr %v111, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v112, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v114, ptr align 1 %v112, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v114, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v112, i64 4, i1 false)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v114, i64 %t3
  %t5 = call i32 @"lambda.18"(ptr %t4, i32 3)
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v114, i64 %t7
  %t9 = call double @"lambda.19"(ptr %t8, double 0x3FF8000000000000)
  %t10 = fptosi double %t9 to i32
  %t11 = add nsw i32 %t5, %t10
  %t12 = call i32 @"?t@@YAHH@Z"(i32 %t11)
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load i32, ptr @"?lg@@3HA", align 4
  %t7 = mul nsw i32 %t6, 3
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?lg@@3HA", align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  %t2 = load i32, ptr @"?lg@@3HA", align 4
  %t3 = mul nsw i32 %t2, 5
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?lg@@3HA", align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load ptr, ptr %v20, align 8
  store i32 0, ptr %t6, align 4
  %t7 = load i32, ptr @"?lg@@3HA", align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t8, 2
  store i32 %t9, ptr @"?lg@@3HA", align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0C@@QEAA@$$QEAU0@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?a2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?a3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?a4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?a5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?a6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?a7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?a8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?a9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?b4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?b5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?b6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?b7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v116 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v116, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@"static.96.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.96.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

