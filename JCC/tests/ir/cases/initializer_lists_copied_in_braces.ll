target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ga@@3V?$initializer_list@H@std@@A" = internal global <{ ptr, ptr }> <{ ptr @"?$RT1@ga@@3V?$initializer_list@H@std@@A", ptr getelementptr (i8, ptr @"?$RT1@ga@@3V?$initializer_list@H@std@@A", i64 8) }>, align 8

define internal void @"global.init.0"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?gb@@3V?$initializer_list@H@std@@A", ptr align 8 @"?ga@@3V?$initializer_list@H@std@@A", i64 16, i1 false)
  ret void
}

@"?gb@@3V?$initializer_list@H@std@@A" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v43 = alloca [16 x i8], align 8
  %v44 = alloca [16 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v43, align 8
  %t1 = getelementptr inbounds i8, ptr %v43, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %v43, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v44, i64 16, i1 false)
  %t3 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v46 = alloca [16 x i8], align 8
  %v47 = alloca [16 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v46, align 8
  %t1 = getelementptr inbounds i8, ptr %v46, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 %v46, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v47, i64 16, i1 false)
  %t3 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v49, align 8
  %t1 = getelementptr inbounds i8, ptr %v49, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  store ptr %v49, ptr %v50, align 8
  %t3 = load ptr, ptr %v50, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t3, i64 16, i1 false)
  %t4 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  %t5 = load ptr, ptr %v50, align 8
  %t6 = icmp eq ptr %t5, %v49
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v52 = alloca [16 x i8], align 8
  %v53 = alloca [16 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v52, align 8
  %t1 = getelementptr inbounds i8, ptr %v52, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %v52, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v53, i64 16, i1 false)
  %t3 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v55, align 8
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v55, i64 16, i1 false)
  %t3 = call ptr @"??0H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v56, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v56, i64 16, i1 false)
  %t4 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  ret i32 %t4
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v58 = alloca [16 x i8], align 8
  %v59 = alloca [24 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v58, align 8
  %t1 = getelementptr inbounds i8, ptr %v58, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %v58, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v59, i64 16
  store i32 3, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v59, i64 16, i1 false)
  %t4 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  %t5 = getelementptr inbounds i8, ptr %v59, i64 16
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?t7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v61 = alloca [16 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v61, align 8
  %t1 = getelementptr inbounds i8, ptr %v61, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v61, i64 16, i1 false)
  call void @"?pass@@YA?AV?$initializer_list@H@std@@V12@@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %m2)
  %t3 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v61, i64 16, i1 false)
  %t4 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m3)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 @"?gb@@3V?$initializer_list@H@std@@A", i64 16, i1 false)
  %t0 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca [16 x i8], align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v64, align 8
  %t1 = getelementptr inbounds i8, ptr %v64, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 %v64, i64 16, i1 false)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %v64, i64 16, i1 false)
  store ptr %t3, ptr %v66, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v65, i64 16, i1 false)
  %t4 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v66, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %t6, i64 16, i1 false)
  %t7 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v67, align 4
  %t9 = load ptr, ptr %v66, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t9, i64 16)
  br label %L2
L2:
  %t11 = load i32, ptr %v67, align 4
  ret i32 %t11
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v69 = alloca [16 x i8], align 8
  %v70 = alloca [16 x i8], align 8
  %v71 = alloca [2 x [16 x i8]], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v69, align 8
  %t1 = getelementptr inbounds i8, ptr %v69, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v70, ptr align 8 %v69, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v71, ptr align 8 %v69, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v71, i64 16
  store i32 3, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t4, align 4
  store ptr %m1, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v70, i64 16, i1 false)
  %t7 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 16
  %t10 = getelementptr inbounds i8, ptr %v71, i64 %t9
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %t10, i64 16, i1 false)
  %t11 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m3)
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 16
  %t15 = getelementptr inbounds i8, ptr %v71, i64 %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %t15, i64 16, i1 false)
  %t16 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m4)
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define dso_local i32 @"?t11@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v73 = alloca [16 x i8], align 8
  %v74 = alloca [16 x i8], align 8
  %v75 = alloca i32, align 4
  %v76 = alloca [16 x i8], align 8
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 3, ptr %m2, align 4
  store ptr %m2, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t5, ptr %t4, align 8
  store ptr %m0, ptr %v73, align 8
  %t6 = getelementptr inbounds i8, ptr %v73, i64 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 32
  store ptr %t7, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 %v73, i64 16, i1 false)
  store i32 0, ptr %v75, align 4
  %t8 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %v74)
  store ptr %t8, ptr %m3, align 8
  %t9 = call ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %v74)
  store ptr %t9, ptr %m4, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %m3, align 8
  %t11 = load ptr, ptr %m4, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v76, ptr align 8 %t13, i64 16, i1 false)
  %t14 = load i32, ptr %v75, align 4
  %t15 = mul nsw i32 %t14, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %v76, i64 16, i1 false)
  %t16 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m5)
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v75, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m3, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  store ptr %t19, ptr %m3, align 8
  br label %L1
L4:
  %t20 = load i32, ptr %v75, align 4
  ret i32 %t20
}

define dso_local i32 @"?t12@@YAHXZ"() {
L0:
  %v81 = alloca i32, align 4
  store i32 2, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?t13@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v83 = alloca [16 x i8], align 8
  %v84 = alloca [16 x i8], align 8
  %v86 = alloca [24 x i8], align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v83, align 8
  %t1 = getelementptr inbounds i8, ptr %v83, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v83, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v84, ptr align 8 %m1, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v86, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v86, ptr align 8 %v83, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v86, i64 16
  store i32 5, ptr %t3, align 4
  store ptr %v86, ptr %v87, align 8
  %t4 = getelementptr inbounds i8, ptr %v86, i64 16
  store ptr %t4, ptr %v88, align 8
  %t5 = call i32 @"lambda.0"(ptr %v84)
  %t6 = load ptr, ptr %v87, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %t6, i64 16, i1 false)
  %t7 = call i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v88, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v90 = alloca [13 x i32], align 4
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 52, i1 false)
  %t0 = call i32 @"?t1@@YAHXZ"()
  store i32 %t0, ptr %v90, align 4
  %t1 = getelementptr inbounds i8, ptr %v90, i64 4
  %t2 = call i32 @"?t2@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v90, i64 8
  %t4 = call i32 @"?t3@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v90, i64 12
  %t6 = call i32 @"?t4@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v90, i64 16
  %t8 = call i32 @"?t5@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v90, i64 20
  %t10 = call i32 @"?t6@@YAHXZ"()
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v90, i64 24
  %t12 = call i32 @"?t7@@YAHXZ"()
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v90, i64 28
  %t14 = call i32 @"?t8@@YAHXZ"()
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v90, i64 32
  %t16 = call i32 @"?t9@@YAHXZ"()
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v90, i64 36
  %t18 = call i32 @"?t10@@YAHXZ"()
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v90, i64 40
  %t20 = call i32 @"?t11@@YAHXZ"()
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v90, i64 44
  %t22 = call i32 @"?t12@@YAHXZ"()
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v90, i64 48
  %t24 = call i32 @"?t13@@YAHXZ"()
  store i32 %t24, ptr %t23, align 4
  store i32 0, ptr %v91, align 4
  store ptr %v90, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v90, i64 52
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %v92, align 4
  %t31 = load i32, ptr %v91, align 4
  %t32 = mul nsw i32 %t31, 31
  %t33 = load i32, ptr %v92, align 4
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v91, align 4
  br label %L3
L3:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store ptr %t36, ptr %m0, align 8
  br label %L1
L4:
  %t37 = load i32, ptr %v91, align 4
  %t38 = and i32 %t37, 16777215
  ret i32 %t38
}

define internal i32 @"??$sum@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v24 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 0, ptr %v27, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v28, align 8
  %t7 = load i32, ptr %v27, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v28, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v27, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v27, align 4
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define internal void @"?pass@@YA?AV?$initializer_list@H@std@@V12@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 16, i1 false)
  ret void
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@"?$RT1@ga@@3V?$initializer_list@H@std@@A" = internal global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

