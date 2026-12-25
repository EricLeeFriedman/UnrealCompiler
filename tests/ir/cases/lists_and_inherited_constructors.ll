target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@ta@@3HA" = internal global i32 0, align 4

@"?n@tb@@3HA" = internal global i32 0, align 4

@"?n@tc@@3HA" = internal global i32 0, align 4

@"?n@td@@3HA" = internal global i32 0, align 4

@"?n@te@@3HA" = internal global i32 0, align 4

@"?n@tf@@3HA" = internal global i32 0, align 4

@"?n@tg@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?t0@ta@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v50 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v50, ptr %m2)
  %t5 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 7, ptr %t5, align 4
  %t6 = load i32, ptr %v50, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = getelementptr inbounds i8, ptr %v50, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr @"?n@ta@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define dso_local i32 @"?t1@ta@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v52 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store i32 1, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v52, ptr %m2)
  %t3 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 7, ptr %t3, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v52, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr @"?n@ta@@3HA", align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?t2@ta@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v54 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v54, ptr %m2)
  %t5 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 7, ptr %t5, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = getelementptr inbounds i8, ptr %v54, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr @"?n@ta@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define dso_local i32 @"?t3@ta@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  %v57 = alloca ptr, align 8
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %t4, ptr %m2)
  store ptr @"??_7V@ta@@6B@", ptr %v56, align 8
  %t6 = getelementptr inbounds i8, ptr %v56, i64 12
  store i32 7, ptr %t6, align 4
  store ptr %v56, ptr %v57, align 8
  %t7 = getelementptr inbounds i8, ptr %v56, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = load ptr, ptr %v57, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds ptr, ptr %t11, i64 0
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call i32 %t13(ptr %t10)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t9, %t15
  %t17 = load i32, ptr @"?n@ta@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define dso_local i32 @"?t4@ta@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v59 = alloca [16 x i8], align 4
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v59, ptr %m2)
  %t5 = getelementptr inbounds i8, ptr %v59, i64 4
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v59, i64 8
  %t7 = call ptr @"??0M@ta@@QEAA@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %v59, i64 12
  store i32 5, ptr %t8, align 4
  %t9 = load i32, ptr %v59, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = getelementptr inbounds i8, ptr %v59, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v59, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v59, i64 12
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t10, %t19
  %t21 = load i32, ptr @"?n@ta@@3HA", align 4
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

define dso_local i32 @"?t5@ta@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v61 = alloca ptr, align 8
  store i32 0, ptr @"?n@ta@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  store i32 1, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store i32 4, ptr %t3, align 4
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t5, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m2)
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 7, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 8
  %t9 = call ptr @"??0M@ta@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t0, i64 12
  store i32 5, ptr %t10, align 4
  store ptr %t0, ptr %v61, align 8
  %t11 = load ptr, ptr %v61, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = load ptr, ptr %v61, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = load ptr, ptr %v61, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v61, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 12
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t20, %t23
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t13, %t25
  %t27 = load i32, ptr @"?n@ta@@3HA", align 4
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define dso_local i32 @"?t6@ta@@YAHXZ"() {
L0:
  %v63 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@ta@@3HA", align 4
  %t0 = call ptr @"??0A@ta@@QEAA@H@Z"(ptr %v63, i32 4)
  %t1 = getelementptr inbounds i8, ptr %v63, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr %v63, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = getelementptr inbounds i8, ptr %v63, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr @"?n@ta@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?f@ta@@YAHAEBUK@1@@Z"(ptr %a0) {
L0:
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@ta@@YAH$$QEAUK@1@@Z"(ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t7@ta@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@ta@@QEAA@XZ"(ptr %v85)
  store i32 0, ptr @"?n@ta@@3HA", align 4
  %t1 = load i32, ptr %v85, align 4
  store i32 %t1, ptr %v85, align 4
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?t8@ta@@YAHXZ"() {
L0:
  %v87 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@ta@@QEAA@XZ"(ptr %v87)
  store i32 0, ptr @"?n@ta@@3HA", align 4
  %t1 = call i32 @"?f@ta@@YAHAEBUK@1@@Z"(ptr %v87)
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?t9@ta@@YAHXZ"() {
L0:
  %v89 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@ta@@QEAA@XZ"(ptr %v89)
  store i32 0, ptr @"?n@ta@@3HA", align 4
  %t1 = call i32 @"?g@ta@@YAH$$QEAUK@1@@Z"(ptr %v89)
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?t10@ta@@YAHXZ"() {
L0:
  %v91 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K2@ta@@QEAA@XZ"(ptr %v91)
  store i32 0, ptr @"?n@ta@@3HA", align 4
  %t1 = call ptr @"??4K2@ta@@QEAAAEAU01@AEBU01@@Z"(ptr %v91, ptr %v91)
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?t11@ta@@YAHXZ"() {
L0:
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca ptr, align 8
  %t0 = call ptr @"??0K@ta@@QEAA@XZ"(ptr %v93)
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store ptr %v93, ptr %v94, align 8
  %t1 = load i32, ptr @"?n@ta@@3HA", align 4
  %t2 = load ptr, ptr %v94, align 8
  %t3 = icmp eq ptr %t2, %v93
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define dso_local i32 @"?t12@ta@@YAHXZ"() {
L0:
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca ptr, align 8
  %t0 = call ptr @"??0K@ta@@QEAA@XZ"(ptr %v96)
  store i32 0, ptr @"?n@ta@@3HA", align 4
  store ptr %v96, ptr %v97, align 8
  %t1 = load i32, ptr @"?n@ta@@3HA", align 4
  %t2 = load ptr, ptr %v97, align 8
  %t3 = icmp eq ptr %t2, %v96
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define dso_local void @"?mk@tb@@YA?AUK@1@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0K@tb@@QEAA@H@Z"(ptr %ret, i32 5)
  ret void
}

define dso_local i32 @"?t0@tb@@YAHXZ"() {
L0:
  %v154 = alloca [4 x i8], align 4
  %v155 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@tb@@QEAA@XZ"(ptr %v154)
  %t1 = call ptr @"??0K@tb@@QEAA@H@Z"(ptr %v155, i32 7)
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t2 = load i32, ptr %v155, align 4
  store i32 %t2, ptr %v154, align 4
  %t3 = load i32, ptr @"?n@tb@@3HA", align 4
  %t4 = load i32, ptr %v154, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t1@tb@@YAHXZ"() {
L0:
  %v157 = alloca [4 x i8], align 4
  %v158 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0K@tb@@QEAA@XZ"(ptr %v157)
  %t1 = call ptr @"??0D@tb@@QEAA@XZ"(ptr %v158)
  store i32 9, ptr %v158, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t2 = load i32, ptr %v158, align 4
  store i32 %t2, ptr %v157, align 4
  %t3 = load i32, ptr @"?n@tb@@3HA", align 4
  %t4 = load i32, ptr %v157, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t2@tb@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v160 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@tb@@QEAA@XZ"(ptr %v160)
  store i32 0, ptr @"?n@tb@@3HA", align 4
  call void @"?mk@tb@@YA?AUK@1@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  store i32 %t1, ptr %v160, align 4
  %t2 = load i32, ptr @"?n@tb@@3HA", align 4
  %t3 = load i32, ptr %v160, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?t3@tb@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v162 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@tb@@QEAA@XZ"(ptr %v162)
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t1 = call ptr @"??0K@tb@@QEAA@H@Z"(ptr %m0, i32 6)
  %t2 = load i32, ptr %m0, align 4
  store i32 %t2, ptr %v162, align 4
  %t3 = load i32, ptr @"?n@tb@@3HA", align 4
  %t4 = load i32, ptr %v162, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t4@tb@@YAHXZ"() {
L0:
  %v164 = alloca [4 x i8], align 4
  %v165 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0P@tb@@QEAA@XZ"(ptr %v164)
  %t1 = call ptr @"??0P@tb@@QEAA@XZ"(ptr %v165)
  store i32 8, ptr %v165, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t2 = load i32, ptr %v165, align 4
  store i32 %t2, ptr %v164, align 4
  %t3 = load i32, ptr @"?n@tb@@3HA", align 4
  %t4 = load i32, ptr %v164, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t5@tb@@YAHXZ"() {
L0:
  %v167 = alloca [4 x i8], align 4
  %v168 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0P@tb@@QEAA@XZ"(ptr %v167)
  %t1 = call ptr @"??0P@tb@@QEAA@XZ"(ptr %v168)
  store i32 8, ptr %v168, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t2 = load i32, ptr %v168, align 4
  store i32 %t2, ptr %v167, align 4
  %t3 = load i32, ptr @"?n@tb@@3HA", align 4
  %t4 = load i32, ptr %v167, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t6@tb@@YAHXZ"() {
L0:
  %v170 = alloca [24 x i8], align 8
  %v171 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0H@tb@@QEAA@XZ"(ptr %v170)
  %t1 = call ptr @"??0H@tb@@QEAA@XZ"(ptr %v171)
  %t2 = getelementptr inbounds i8, ptr %v171, i64 16
  store i32 8, ptr %t2, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t3 = call ptr @"??4S@tb@@QEAAAEAU01@AEBU01@@Z"(ptr %v170, ptr %v171)
  %t4 = getelementptr inbounds i8, ptr %v170, i64 16
  %t5 = getelementptr inbounds i8, ptr %v171, i64 16
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"?n@tb@@3HA", align 4
  %t8 = getelementptr inbounds i8, ptr %v170, i64 16
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v170, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?t7@tb@@YAHXZ"() {
L0:
  %v173 = alloca [24 x i8], align 8
  %v174 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0H@tb@@QEAA@XZ"(ptr %v173)
  %t1 = call ptr @"??0H@tb@@QEAA@XZ"(ptr %v174)
  %t2 = getelementptr inbounds i8, ptr %v174, i64 16
  store i32 8, ptr %t2, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t3 = call ptr @"??4S@tb@@QEAAAEAU01@$$QEAU01@@Z"(ptr %v173, ptr %v174)
  %t4 = getelementptr inbounds i8, ptr %v173, i64 16
  %t5 = getelementptr inbounds i8, ptr %v174, i64 16
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"?n@tb@@3HA", align 4
  %t8 = getelementptr inbounds i8, ptr %v173, i64 16
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v173, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?t8@tb@@YAHXZ"() {
L0:
  %v176 = alloca [24 x i8], align 8
  %v177 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v176, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %v176)
  call void @llvm.memset.p0.i64(ptr align 8 %v177, i8 0, i64 24, i1 false)
  %t1 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %v177)
  %t2 = getelementptr inbounds i8, ptr %v177, i64 16
  store i32 8, ptr %t2, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t3 = call ptr @"??4S@tb@@QEAAAEAU01@AEBU01@@Z"(ptr %v176, ptr %v177)
  %t4 = getelementptr inbounds i8, ptr %v176, i64 16
  %t5 = getelementptr inbounds i8, ptr %v177, i64 16
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"?n@tb@@3HA", align 4
  %t8 = getelementptr inbounds i8, ptr %v176, i64 16
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v176, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?t9@tb@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v179 = alloca [24 x i8], align 8
  %v180 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v179, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %v179)
  call void @llvm.memset.p0.i64(ptr align 8 %v180, i8 0, i64 24, i1 false)
  %t1 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %v180)
  %t2 = getelementptr inbounds i8, ptr %v180, i64 16
  store i32 5, ptr %t2, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t3 = call ptr @"??4S@tb@@QEAAAEAU01@AEBU01@@Z"(ptr %v179, ptr %v180)
  %t4 = getelementptr inbounds i8, ptr %v179, i64 16
  %t5 = getelementptr inbounds i8, ptr %v180, i64 16
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t7 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %m0)
  %t8 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 6, ptr %t8, align 4
  %t9 = call ptr @"??4S@tb@@QEAAAEAU01@$$QEAU01@@Z"(ptr %v179, ptr %m0)
  %t10 = getelementptr inbounds i8, ptr %v179, i64 16
  %t11 = getelementptr inbounds i8, ptr %m0, i64 16
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = load i32, ptr @"?n@tb@@3HA", align 4
  %t14 = getelementptr inbounds i8, ptr %v179, i64 16
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v179, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define dso_local i32 @"?t10@tb@@YAHXZ"() {
L0:
  %v182 = alloca [24 x i8], align 8
  %v183 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v182, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %v182)
  call void @llvm.memset.p0.i64(ptr align 8 %v183, i8 0, i64 24, i1 false)
  %t1 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %v183)
  %t2 = getelementptr inbounds i8, ptr %v183, i64 16
  store i32 8, ptr %t2, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t3 = call ptr @"??4S@tb@@QEAAAEAU01@$$QEAU01@@Z"(ptr %v182, ptr %v183)
  %t4 = getelementptr inbounds i8, ptr %v182, i64 16
  %t5 = getelementptr inbounds i8, ptr %v183, i64 16
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"?n@tb@@3HA", align 4
  %t8 = getelementptr inbounds i8, ptr %v182, i64 16
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v182, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?t11@tb@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v185 = alloca [4 x i8], align 4
  %v186 = alloca i32, align 4
  %t0 = call ptr @"??0K@tb@@QEAA@XZ"(ptr %v185)
  store i32 1, ptr %v186, align 4
  store i32 0, ptr @"?n@tb@@3HA", align 4
  %t1 = load atomic volatile i32, ptr %v186 acquire, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  %t4 = call ptr @"??0K@tb@@QEAA@H@Z"(ptr %m0, i32 %t3)
  %t5 = load i32, ptr %m0, align 4
  store i32 %t5, ptr %v185, align 4
  %t6 = load i32, ptr @"?n@tb@@3HA", align 4
  %t7 = load i32, ptr %v185, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?t0@tc@@YAHXZ"() {
L0:
  %v229 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@H@Z"(ptr %v229, i32 0)
  %t1 = load i32, ptr %v229, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v229)
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t1@tc@@YAHXZ"() {
L0:
  %v231 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@HH@Z"(ptr %v231, i32 1, i32 2)
  %t1 = load i32, ptr %v231, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v231)
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t2@tc@@YAHXZ"() {
L0:
  %v233 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0B@tc@@QEAA@HH@Z"(ptr %v233, i32 1, i32 2)
  %t1 = load i32, ptr %v233, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t3@tc@@YAHXZ"() {
L0:
  %v235 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0B@tc@@QEAA@XZ"(ptr %v235)
  %t1 = load i32, ptr %v235, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t4@tc@@YAHXZ"() {
L0:
  %v237 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0C@tc@@QEAA@XZ"(ptr %v237)
  %t1 = load i32, ptr %v237, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t5@tc@@YAHXZ"() {
L0:
  %v239 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0M@tc@@QEAA@XZ"(ptr %v239)
  %t1 = load i32, ptr %v239, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v239)
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t6@tc@@YAHXZ"() {
L0:
  %v241 = alloca ptr, align 8
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0A@tc@@QEAA@HH@Z"(ptr %t0, i32 1, i32 2)
  store ptr %t0, ptr %v241, align 8
  %t2 = load ptr, ptr %v241, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100000
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?n@tc@@3HA", align 4
  %t7 = load ptr, ptr %v241, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  call void @"??1A@tc@@QEAA@XZ"(ptr %t7)
  call void @"??3@YAXPEAX_K@Z"(ptr %t7, i64 4)
  br label %L2
L2:
  %t9 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t9
}

define dso_local i32 @"?t7@tc@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %m0)
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t8@tc@@YAHXZ"() {
L0:
  %v244 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@H@Z"(ptr %v244, i32 5)
  %t1 = load i32, ptr %v244, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v244)
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t9@tc@@YAHXZ"() {
L0:
  %v246 = alloca [4 x i8], align 4
  %v247 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@XZ"(ptr %v246)
  %t1 = call ptr @"??0A@tc@@QEAA@AEBU01@@Z"(ptr %v247, ptr %v246)
  %t2 = load i32, ptr %v247, align 4
  %t3 = mul nsw i32 %t2, 100000
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v247)
  call void @"??1A@tc@@QEAA@XZ"(ptr %v246)
  %t6 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t6
}

define dso_local i32 @"?t10@tc@@YAHXZ"() {
L0:
  %v249 = alloca [4 x i8], align 4
  %v250 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0B@tc@@QEAA@XZ"(ptr %v249)
  %t1 = call ptr @"??0B@tc@@QEAA@AEBU01@@Z"(ptr %v250, ptr %v249)
  %t2 = load i32, ptr %v250, align 4
  %t3 = mul nsw i32 %t2, 100000
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?n@tc@@3HA", align 4
  %t6 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t6
}

define dso_local i32 @"?t11@tc@@YAHXZ"() {
L0:
  %v252 = alloca [4 x i8], align 4
  %v253 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0C@tc@@QEAA@XZ"(ptr %v252)
  %t1 = call ptr @"??0C@tc@@QEAA@AEBU01@@Z"(ptr %v253, ptr %v252)
  %t2 = load i32, ptr %v253, align 4
  %t3 = mul nsw i32 %t2, 100000
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?n@tc@@3HA", align 4
  %t6 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t6
}

define dso_local i32 @"?t12@tc@@YAHXZ"() {
L0:
  %v255 = alloca [4 x i8], align 4
  %v256 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@XZ"(ptr %v255)
  %t1 = call ptr @"??0A@tc@@QEAA@$$QEAU01@@Z"(ptr %v256, ptr %v255)
  %t2 = load i32, ptr %v256, align 4
  %t3 = mul nsw i32 %t2, 100000
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v256)
  call void @"??1A@tc@@QEAA@XZ"(ptr %v255)
  %t6 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t6
}

define dso_local i32 @"?t13@tc@@YAHXZ"() {
L0:
  %v261 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0D@tc@@QEAA@XZ"(ptr %v261)
  %t1 = load i32, ptr %v261, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v261)
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t5
}

define dso_local i32 @"?t14@tc@@YAHXZ"() {
L0:
  %v263 = alloca [4 x i8], align 4
  %v264 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tc@@3HA", align 4
  %t0 = call ptr @"??0A@tc@@QEAA@XZ"(ptr %v263)
  %t1 = call ptr @"??0A@tc@@QEAA@AEBU01@@Z"(ptr %v264, ptr %v263)
  %t2 = load i32, ptr %v264, align 4
  %t3 = mul nsw i32 %t2, 100000
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?n@tc@@3HA", align 4
  call void @"??1A@tc@@QEAA@XZ"(ptr %v264)
  call void @"??1A@tc@@QEAA@XZ"(ptr %v263)
  %t6 = load i32, ptr @"?n@tc@@3HA", align 4
  ret i32 %t6
}

define dso_local i32 @"?q@td@@YAHH@Z"(i32 %a0) {
L0:
  %v308 = alloca i32, align 4
  store i32 %a0, ptr %v308, align 4
  ret i32 1
}

define dso_local i32 @"?q@td@@YAHN@Z"(double %a0) {
L0:
  %v310 = alloca double, align 8
  store double %a0, ptr %v310, align 8
  ret i32 2
}

define dso_local i32 @"?q@td@@YAHJ@Z"(i32 %a0) {
L0:
  %v312 = alloca i32, align 4
  store i32 %a0, ptr %v312, align 4
  ret i32 3
}

define dso_local i32 @"?q@td@@YAHAEBUA@1@@Z"(ptr %a0) {
L0:
  %v314 = alloca ptr, align 8
  store ptr %a0, ptr %v314, align 8
  ret i32 4
}

define dso_local i32 @"?t0@td@@YAHXZ"() {
L0:
  %v317 = alloca [4 x i8], align 4
  %v318 = alloca i8, align 1
  store i32 2, ptr %v317, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v318, align 1
  store i32 0, ptr @"?n@td@@3HA", align 4
  %t1 = load i8, ptr %v318, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call double @"??BB@td@@QEBANXZ"(ptr %v317)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi double [ %t3, %L1 ], [ 0x4004000000000000, %L2 ]
  %t5 = call i32 @"?q@td@@YAHN@Z"(double %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr @"?n@td@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?t2@td@@YAHXZ"() {
L0:
  %v320 = alloca [4 x i8], align 4
  %v321 = alloca i8, align 1
  store i32 3, ptr %v320, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v321, align 1
  store i32 0, ptr @"?n@td@@3HA", align 4
  %t1 = load i8, ptr %v321, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i8 @"??$?BD@C@td@@QEBADXZ"(ptr %v320)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i8 [ %t3, %L1 ], [ 97, %L2 ]
  %t5 = sext i8 %t4 to i32
  %t6 = call i32 @"?q@td@@YAHH@Z"(i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr @"?n@td@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?t3@td@@YAHXZ"() {
L0:
  %v323 = alloca [4 x i8], align 4
  %v324 = alloca i8, align 1
  store i32 3, ptr %v323, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v324, align 1
  store i32 0, ptr @"?n@td@@3HA", align 4
  %t1 = load i8, ptr %v324, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = call i32 @"??$?BJ@C@td@@QEBAJXZ"(ptr %v323)
  br label %L3
L3:
  %t4 = phi i32 [ 7, %L1 ], [ %t3, %L2 ]
  %t5 = call i32 @"?q@td@@YAHJ@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr @"?n@td@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?t4@td@@YAHXZ"() {
L0:
  %v326 = alloca [4 x i8], align 4
  %v327 = alloca i8, align 1
  %t0 = call ptr @"??0E@td@@QEAA@XZ"(ptr %v326)
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %v327, align 1
  store i32 0, ptr @"?n@td@@3HA", align 4
  %t2 = load i8, ptr %v327, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  %t4 = call i32 @"??BE@td@@QEBAHXZ"(ptr %v326)
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ %t4, %L2 ]
  %t6 = call i32 @"?q@td@@YAHH@Z"(i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr @"?n@td@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?t5@td@@YAHXZ"() {
L0:
  %v329 = alloca [4 x i8], align 4
  %v330 = alloca i8, align 1
  store i32 3, ptr %v329, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v330, align 1
  store i32 0, ptr @"?n@td@@3HA", align 4
  %t1 = load i8, ptr %v330, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i32 @"??BG@td@@QEBAJXZ"(ptr %v329)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 1, %L2 ]
  %t5 = call i32 @"?q@td@@YAHH@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr @"?n@td@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?t6@td@@YAHXZ"() {
L0:
  %v332 = alloca [4 x i8], align 4
  %v333 = alloca i8, align 1
  store i32 3, ptr %v332, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v333, align 1
  store i32 0, ptr @"?n@td@@3HA", align 4
  %t1 = load i8, ptr %v333, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i32 @"??$?BH@C@td@@QEBAHXZ"(ptr %v332)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 1, %L2 ]
  %t5 = call i32 @"?q@td@@YAHH@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr @"?n@td@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?q@te@@YAHH@Z"(i32 %a0) {
L0:
  %v387 = alloca i32, align 4
  store i32 %a0, ptr %v387, align 4
  ret i32 1
}

define dso_local i32 @"?q@te@@YAHJ@Z"(i32 %a0) {
L0:
  %v389 = alloca i32, align 4
  store i32 %a0, ptr %v389, align 4
  ret i32 2
}

define dso_local i32 @"?q@te@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v391 = alloca ptr, align 8
  store ptr %a0, ptr %v391, align 8
  ret i32 3
}

define dso_local i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %a0) {
L0:
  %v393 = alloca ptr, align 8
  store ptr %a0, ptr %v393, align 8
  ret i32 4
}

define dso_local i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %a0) {
L0:
  %v395 = alloca ptr, align 8
  store ptr %a0, ptr %v395, align 8
  ret i32 5
}

define dso_local i32 @"?q@te@@YAHAEBUR@1@@Z"(ptr %a0) {
L0:
  %v397 = alloca ptr, align 8
  store ptr %a0, ptr %v397, align 8
  ret i32 6
}

define dso_local i32 @"?q@te@@YAHAEBUS@1@@Z"(ptr %a0) {
L0:
  %v399 = alloca ptr, align 8
  store ptr %a0, ptr %v399, align 8
  ret i32 7
}

define dso_local i32 @"?q@te@@YAHAEBUU@1@@Z"(ptr %a0) {
L0:
  %v401 = alloca ptr, align 8
  store ptr %a0, ptr %v401, align 8
  ret i32 8
}

define dso_local i32 @"?t0@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v404 = alloca [4 x i8], align 4
  %v405 = alloca [4 x i8], align 4
  %v406 = alloca [4 x i8], align 4
  %v407 = alloca [4 x i8], align 4
  %v408 = alloca [4 x i8], align 4
  %v409 = alloca [4 x i8], align 4
  %v410 = alloca [4 x i8], align 4
  %v411 = alloca [4 x i8], align 4
  %v412 = alloca i8, align 1
  %v413 = alloca i8, align 1
  %v414 = alloca i32, align 4
  %v415 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v404)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v405)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v406)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v407)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v408)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v409)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v410)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v411)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v412, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v413, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v412 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = sitofp i32 7 to double
  %t13 = call ptr @"??0P@te@@QEAA@N@Z"(ptr %m0, double %t12)
  br label %L3
L2:
  %t14 = call ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v404)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v414, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v415, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v414, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v413 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = sitofp i32 7 to double
  %t22 = call ptr @"??0P@te@@QEAA@N@Z"(ptr %m1, double %t21)
  br label %L6
L5:
  %t23 = call ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v404)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v414, align 4
  %t26 = load i32, ptr %v414, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v415, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?t1@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v417 = alloca [4 x i8], align 4
  %v418 = alloca [4 x i8], align 4
  %v419 = alloca [4 x i8], align 4
  %v420 = alloca [4 x i8], align 4
  %v421 = alloca [4 x i8], align 4
  %v422 = alloca [4 x i8], align 4
  %v423 = alloca [4 x i8], align 4
  %v424 = alloca [4 x i8], align 4
  %v425 = alloca i8, align 1
  %v426 = alloca i8, align 1
  %v427 = alloca i32, align 4
  %v428 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v417)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v418)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v419)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v420)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v421)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v422)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v423)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v424)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v425, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v426, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v425 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = sitofp i32 1 to double
  %t13 = call ptr @"??0P@te@@QEAA@N@Z"(ptr %m0, double %t12)
  br label %L3
L2:
  %t14 = call ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v417)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v427, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v428, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v427, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v426 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = sitofp i32 1 to double
  %t22 = call ptr @"??0P@te@@QEAA@N@Z"(ptr %m1, double %t21)
  br label %L6
L5:
  %t23 = call ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v417)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v427, align 4
  %t26 = load i32, ptr %v427, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v428, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?t2@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v430 = alloca [4 x i8], align 4
  %v431 = alloca [4 x i8], align 4
  %v432 = alloca [4 x i8], align 4
  %v433 = alloca [4 x i8], align 4
  %v434 = alloca [4 x i8], align 4
  %v435 = alloca [4 x i8], align 4
  %v436 = alloca [4 x i8], align 4
  %v437 = alloca [4 x i8], align 4
  %v438 = alloca i8, align 1
  %v439 = alloca i8, align 1
  %v440 = alloca i32, align 4
  %v441 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v430)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v431)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v432)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v433)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v434)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v435)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v436)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v437)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v438, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v439, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v438 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v431)
  br label %L3
L2:
  %t13 = sitofp i32 1 to double
  %t14 = call ptr @"??0P@te@@QEAA@N@Z"(ptr %m0, double %t13)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v440, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v441, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v440, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v439 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = call ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v431)
  br label %L6
L5:
  %t22 = sitofp i32 1 to double
  %t23 = call ptr @"??0P@te@@QEAA@N@Z"(ptr %m1, double %t22)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUP@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v440, align 4
  %t26 = load i32, ptr %v440, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v441, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?t3@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v443 = alloca [4 x i8], align 4
  %v444 = alloca [4 x i8], align 4
  %v445 = alloca [4 x i8], align 4
  %v446 = alloca [4 x i8], align 4
  %v447 = alloca [4 x i8], align 4
  %v448 = alloca [4 x i8], align 4
  %v449 = alloca [4 x i8], align 4
  %v450 = alloca [4 x i8], align 4
  %v451 = alloca i8, align 1
  %v452 = alloca i8, align 1
  %v453 = alloca i32, align 4
  %v454 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v443)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v444)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v445)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v446)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v447)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v448)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v449)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v450)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v451, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v452, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v451 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??$?0D@Q@te@@QEAA@D@Z"(ptr %m0, i8 97)
  br label %L3
L2:
  %t13 = call ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v445)
  br label %L3
L3:
  %t14 = call i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %m0)
  store i32 %t14, ptr %v453, align 4
  %t15 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t15, ptr %v454, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t16 = load i32, ptr %v453, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = load atomic volatile i8, ptr %v452 acquire, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = call ptr @"??$?0D@Q@te@@QEAA@D@Z"(ptr %m1, i8 97)
  br label %L6
L5:
  %t21 = call ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v445)
  br label %L6
L6:
  %t22 = call i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %m1)
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v453, align 4
  %t24 = load i32, ptr %v453, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = load i32, ptr %v454, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr @"?n@te@@3HA", align 4
  %t30 = add nsw i32 %t28, %t29
  ret i32 %t30
}

define dso_local i32 @"?t4@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v456 = alloca [4 x i8], align 4
  %v457 = alloca [4 x i8], align 4
  %v458 = alloca [4 x i8], align 4
  %v459 = alloca [4 x i8], align 4
  %v460 = alloca [4 x i8], align 4
  %v461 = alloca [4 x i8], align 4
  %v462 = alloca [4 x i8], align 4
  %v463 = alloca [4 x i8], align 4
  %v464 = alloca i8, align 1
  %v465 = alloca i8, align 1
  %v466 = alloca i32, align 4
  %v467 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v456)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v457)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v458)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v459)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v460)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v461)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v462)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v463)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v464, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v465, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v464 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??$?0D@Q@te@@QEAA@D@Z"(ptr %m0, i8 97)
  br label %L3
L2:
  %t13 = call ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v458)
  br label %L3
L3:
  %t14 = call i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %m0)
  store i32 %t14, ptr %v466, align 4
  %t15 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t15, ptr %v467, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t16 = load i32, ptr %v466, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = load atomic volatile i8, ptr %v465 acquire, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = call ptr @"??$?0D@Q@te@@QEAA@D@Z"(ptr %m1, i8 97)
  br label %L6
L5:
  %t21 = call ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v458)
  br label %L6
L6:
  %t22 = call i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %m1)
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v466, align 4
  %t24 = load i32, ptr %v466, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = load i32, ptr %v467, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr @"?n@te@@3HA", align 4
  %t30 = add nsw i32 %t28, %t29
  ret i32 %t30
}

define dso_local i32 @"?t5@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v469 = alloca [4 x i8], align 4
  %v470 = alloca [4 x i8], align 4
  %v471 = alloca [4 x i8], align 4
  %v472 = alloca [4 x i8], align 4
  %v473 = alloca [4 x i8], align 4
  %v474 = alloca [4 x i8], align 4
  %v475 = alloca [4 x i8], align 4
  %v476 = alloca [4 x i8], align 4
  %v477 = alloca i8, align 1
  %v478 = alloca i8, align 1
  %v479 = alloca i32, align 4
  %v480 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v469)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v470)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v471)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v472)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v473)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v474)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v475)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v476)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v477, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v478, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v477 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v472)
  br label %L3
L2:
  %t13 = call ptr @"??$?0H@Q@te@@QEAA@H@Z"(ptr %m0, i32 1)
  br label %L3
L3:
  %t14 = call i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %m0)
  store i32 %t14, ptr %v479, align 4
  %t15 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t15, ptr %v480, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t16 = load i32, ptr %v479, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = load atomic volatile i8, ptr %v478 acquire, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = call ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v472)
  br label %L6
L5:
  %t21 = call ptr @"??$?0H@Q@te@@QEAA@H@Z"(ptr %m1, i32 1)
  br label %L6
L6:
  %t22 = call i32 @"?q@te@@YAHAEBUQ@1@@Z"(ptr %m1)
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v479, align 4
  %t24 = load i32, ptr %v479, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = load i32, ptr %v480, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr @"?n@te@@3HA", align 4
  %t30 = add nsw i32 %t28, %t29
  ret i32 %t30
}

define dso_local i32 @"?t6@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v482 = alloca [4 x i8], align 4
  %v483 = alloca [4 x i8], align 4
  %v484 = alloca [4 x i8], align 4
  %v485 = alloca [4 x i8], align 4
  %v486 = alloca [4 x i8], align 4
  %v487 = alloca [4 x i8], align 4
  %v488 = alloca [4 x i8], align 4
  %v489 = alloca [4 x i8], align 4
  %v490 = alloca i8, align 1
  %v491 = alloca i8, align 1
  %v492 = alloca i32, align 4
  %v493 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v482)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v483)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v484)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v485)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v486)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v487)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v488)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v489)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v490, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v491, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v490 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??0R@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v486)
  br label %L3
L2:
  %t13 = call ptr @"??0R@te@@QEAA@N@Z"(ptr %m0, double 0x4004000000000000)
  br label %L3
L3:
  %t14 = call i32 @"?q@te@@YAHAEBUR@1@@Z"(ptr %m0)
  store i32 %t14, ptr %v492, align 4
  %t15 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t15, ptr %v493, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t16 = load i32, ptr %v492, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = load atomic volatile i8, ptr %v491 acquire, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = call ptr @"??0R@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v486)
  br label %L6
L5:
  %t21 = call ptr @"??0R@te@@QEAA@N@Z"(ptr %m1, double 0x4004000000000000)
  br label %L6
L6:
  %t22 = call i32 @"?q@te@@YAHAEBUR@1@@Z"(ptr %m1)
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v492, align 4
  %t24 = load i32, ptr %v492, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = load i32, ptr %v493, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr @"?n@te@@3HA", align 4
  %t30 = add nsw i32 %t28, %t29
  ret i32 %t30
}

define dso_local i32 @"?t7@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v495 = alloca [4 x i8], align 4
  %v496 = alloca [4 x i8], align 4
  %v497 = alloca [4 x i8], align 4
  %v498 = alloca [4 x i8], align 4
  %v499 = alloca [4 x i8], align 4
  %v500 = alloca [4 x i8], align 4
  %v501 = alloca [4 x i8], align 4
  %v502 = alloca [4 x i8], align 4
  %v503 = alloca i8, align 1
  %v504 = alloca i8, align 1
  %v505 = alloca i32, align 4
  %v506 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v495)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v496)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v497)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v498)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v499)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v500)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v501)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v502)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v503, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v504, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v503 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = sitofp i8 97 to double
  %t13 = call ptr @"??0S@te@@QEAA@N@Z"(ptr %m0, double %t12)
  br label %L3
L2:
  %t14 = call ptr @"??0S@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v500)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUS@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v505, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v506, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v505, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v504 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = sitofp i8 97 to double
  %t22 = call ptr @"??0S@te@@QEAA@N@Z"(ptr %m1, double %t21)
  br label %L6
L5:
  %t23 = call ptr @"??0S@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v500)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUS@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v505, align 4
  %t26 = load i32, ptr %v505, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v506, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?t8@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v508 = alloca [4 x i8], align 4
  %v509 = alloca [4 x i8], align 4
  %v510 = alloca [4 x i8], align 4
  %v511 = alloca [4 x i8], align 4
  %v512 = alloca [4 x i8], align 4
  %v513 = alloca [4 x i8], align 4
  %v514 = alloca [4 x i8], align 4
  %v515 = alloca [4 x i8], align 4
  %v516 = alloca i8, align 1
  %v517 = alloca i8, align 1
  %v518 = alloca i32, align 4
  %v519 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v508)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v509)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v510)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v511)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v512)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v513)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v514)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v515)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v516, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v517, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v516 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??0U@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v514)
  br label %L3
L2:
  %t13 = zext i1 true to i32
  %t14 = call ptr @"??0U@te@@QEAA@H@Z"(ptr %m0, i32 %t13)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUU@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v518, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v519, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v518, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v517 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = call ptr @"??0U@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v514)
  br label %L6
L5:
  %t22 = zext i1 true to i32
  %t23 = call ptr @"??0U@te@@QEAA@H@Z"(ptr %m1, i32 %t22)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUU@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v518, align 4
  %t26 = load i32, ptr %v518, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v519, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?t9@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v521 = alloca [4 x i8], align 4
  %v522 = alloca [4 x i8], align 4
  %v523 = alloca [4 x i8], align 4
  %v524 = alloca [4 x i8], align 4
  %v525 = alloca [4 x i8], align 4
  %v526 = alloca [4 x i8], align 4
  %v527 = alloca [4 x i8], align 4
  %v528 = alloca [4 x i8], align 4
  %v529 = alloca i8, align 1
  %v530 = alloca i8, align 1
  %v531 = alloca i32, align 4
  %v532 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v521)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v522)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v523)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v524)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v525)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v526)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v527)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v528)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v529, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v530, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v529 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??0U@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v528)
  br label %L3
L2:
  %t13 = zext i1 true to i32
  %t14 = call ptr @"??0U@te@@QEAA@H@Z"(ptr %m0, i32 %t13)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUU@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v531, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v532, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v531, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v530 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = call ptr @"??0U@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v528)
  br label %L6
L5:
  %t22 = zext i1 true to i32
  %t23 = call ptr @"??0U@te@@QEAA@H@Z"(ptr %m1, i32 %t22)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUU@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v531, align 4
  %t26 = load i32, ptr %v531, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v532, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?t10@te@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v534 = alloca [4 x i8], align 4
  %v535 = alloca [4 x i8], align 4
  %v536 = alloca [4 x i8], align 4
  %v537 = alloca [4 x i8], align 4
  %v538 = alloca [4 x i8], align 4
  %v539 = alloca [4 x i8], align 4
  %v540 = alloca [4 x i8], align 4
  %v541 = alloca [4 x i8], align 4
  %v542 = alloca i8, align 1
  %v543 = alloca i8, align 1
  %v544 = alloca i32, align 4
  %v545 = alloca i32, align 4
  %t0 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v534)
  %t1 = call ptr @"??0P@te@@QEAA@XZ"(ptr %v535)
  %t2 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v536)
  %t3 = call ptr @"??0Q@te@@QEAA@XZ"(ptr %v537)
  %t4 = call ptr @"??0R@te@@QEAA@XZ"(ptr %v538)
  %t5 = call ptr @"??0S@te@@QEAA@XZ"(ptr %v539)
  %t6 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v540)
  %t7 = call ptr @"??0U@te@@QEAA@XZ"(ptr %v541)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v542, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v543, align 1
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t10 = load atomic volatile i8, ptr %v542 acquire, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = call ptr @"??0R@te@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v538)
  br label %L3
L2:
  %t13 = sitofp i32 1 to double
  %t14 = call ptr @"??0R@te@@QEAA@N@Z"(ptr %m0, double %t13)
  br label %L3
L3:
  %t15 = call i32 @"?q@te@@YAHAEBUR@1@@Z"(ptr %m0)
  store i32 %t15, ptr %v544, align 4
  %t16 = load i32, ptr @"?n@te@@3HA", align 4
  store i32 %t16, ptr %v545, align 4
  store i32 0, ptr @"?n@te@@3HA", align 4
  %t17 = load i32, ptr %v544, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load atomic volatile i8, ptr %v543 acquire, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = call ptr @"??0R@te@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v538)
  br label %L6
L5:
  %t22 = sitofp i32 1 to double
  %t23 = call ptr @"??0R@te@@QEAA@N@Z"(ptr %m1, double %t22)
  br label %L6
L6:
  %t24 = call i32 @"?q@te@@YAHAEBUR@1@@Z"(ptr %m1)
  %t25 = add nsw i32 %t18, %t24
  store i32 %t25, ptr %v544, align 4
  %t26 = load i32, ptr %v544, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v545, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?n@te@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?f@tf@@YAHUB@1@@Z"(ptr %a0) {
L0:
  %v585 = alloca ptr, align 8
  store ptr %a0, ptr %v585, align 8
  ret i32 1
}

define dso_local i32 @"?g@tf@@YAHUC@1@@Z"(ptr %a0) {
L0:
  %v587 = alloca ptr, align 8
  store ptr %a0, ptr %v587, align 8
  ret i32 1
}

define dso_local i32 @"?t0@tf@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = uitofp i1 true to double
  %t1 = call ptr @"??0B@tf@@QEAA@N@Z"(ptr %m0, double %t0)
  %t2 = call i32 @"?f@tf@@YAHUB@1@@Z"(ptr %m0)
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t3
}

define dso_local i32 @"?t1@tf@@YAHXZ"() {
L0:
  %v591 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = call ptr @"??0A@tf@@QEAA@D@Z"(ptr %v591, i8 97)
  %t1 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t1
}

define dso_local i32 @"?t2@tf@@YAHXZ"() {
L0:
  %v593 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = trunc i32 3 to i16
  %t1 = sitofp i16 %t0 to double
  %t2 = call ptr @"??0B@tf@@QEAA@N@Z"(ptr %v593, double %t1)
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t3
}

define dso_local i32 @"?t3@tf@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = uitofp i1 true to double
  %t1 = call ptr @"??0C@tf@@QEAA@N@Z"(ptr %m0, double %t0)
  %t2 = call i32 @"?g@tf@@YAHUC@1@@Z"(ptr %m0)
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t3
}

define dso_local i32 @"?t4@tf@@YAHXZ"() {
L0:
  %v596 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = trunc i32 3 to i16
  %t1 = sitofp i16 %t0 to double
  %t2 = call ptr @"??0C@tf@@QEAA@N@Z"(ptr %v596, double %t1)
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t3
}

define dso_local i32 @"?t5@tf@@YAHXZ"() {
L0:
  %v598 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = call ptr @"??0B@tf@@QEAA@H@Z"(ptr %v598, i32 1)
  %t1 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t1
}

define dso_local i32 @"?t6@tf@@YAHXZ"() {
L0:
  %v600 = alloca [4 x i8], align 4
  %v601 = alloca [4 x i8], align 4
  %v602 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@tf@@3HA", align 4
  %t0 = call ptr @"??0A@tf@@QEAA@D@Z"(ptr %v600, i8 97)
  %t1 = call ptr @"??0D@tf@@QEAA@J@Z"(ptr %v601, i32 5)
  %t2 = call ptr @"??$?0M@D@tf@@QEAA@M@Z"(ptr %v602, float 0x4004000000000000)
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  ret i32 %t3
}

define dso_local i32 @"?qa@tg@@YAHAEBUA@1@@Z"(ptr %a0) {
L0:
  %v642 = alloca ptr, align 8
  store ptr %a0, ptr %v642, align 8
  ret i32 1
}

define dso_local i32 @"?qa@tg@@YAHH@Z"(i32 %a0) {
L0:
  %v644 = alloca i32, align 4
  store i32 %a0, ptr %v644, align 4
  ret i32 2
}

define dso_local i32 @"?qb@tg@@YAHAEBUB@1@@Z"(ptr %a0) {
L0:
  %v646 = alloca ptr, align 8
  store ptr %a0, ptr %v646, align 8
  ret i32 1
}

define dso_local i32 @"?qb@tg@@YAHH@Z"(i32 %a0) {
L0:
  %v648 = alloca i32, align 4
  store i32 %a0, ptr %v648, align 4
  ret i32 2
}

define dso_local i32 @"?qc@tg@@YAHUC@1@@Z"(ptr %a0) {
L0:
  %v650 = alloca ptr, align 8
  store ptr %a0, ptr %v650, align 8
  ret i32 1
}

define dso_local i32 @"?qc@tg@@YAHH@Z"(i32 %a0) {
L0:
  %v652 = alloca i32, align 4
  store i32 %a0, ptr %v652, align 4
  ret i32 2
}

define dso_local i32 @"?qd@tg@@YAHAEBUD@1@@Z"(ptr %a0) {
L0:
  %v654 = alloca ptr, align 8
  store ptr %a0, ptr %v654, align 8
  ret i32 1
}

define dso_local i32 @"?qd@tg@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v656 = alloca i32, align 4
  %v657 = alloca i32, align 4
  store i32 %a0, ptr %v656, align 4
  store i32 %a1, ptr %v657, align 4
  ret i32 2
}

define dso_local i32 @"?qe@tg@@YAHUD@1@@Z"(ptr %a0) {
L0:
  %v659 = alloca ptr, align 8
  store ptr %a0, ptr %v659, align 8
  ret i32 1
}

define dso_local i32 @"?qe@tg@@YAH$$QEAUA@1@@Z"(ptr %a0) {
L0:
  %v661 = alloca ptr, align 8
  store ptr %a0, ptr %v661, align 8
  ret i32 2
}

define dso_local i32 @"?qf@tg@@YAHUA@1@@Z"(ptr %a0) {
L0:
  %v663 = alloca ptr, align 8
  store ptr %a0, ptr %v663, align 8
  ret i32 1
}

define dso_local i32 @"?qf@tg@@YAHAEBUC@1@@Z"(ptr %a0) {
L0:
  %v665 = alloca ptr, align 8
  store ptr %a0, ptr %v665, align 8
  ret i32 2
}

define dso_local i32 @"?t0@tg@@YAHXZ"() {
L0:
  %v668 = alloca [4 x i8], align 4
  %v669 = alloca i32, align 4
  %t0 = call ptr @"??0A@tg@@QEAA@XZ"(ptr %v668)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call i32 @"?qa@tg@@YAHAEBUA@1@@Z"(ptr %v668)
  store i32 %t1, ptr %v669, align 4
  %t2 = load i32, ptr %v669, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t1@tg@@YAHXZ"() {
L0:
  %v671 = alloca [4 x i8], align 4
  %v672 = alloca i32, align 4
  %t0 = call ptr @"??0B@tg@@QEAA@XZ"(ptr %v671)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call i32 @"?qb@tg@@YAHAEBUB@1@@Z"(ptr %v671)
  store i32 %t1, ptr %v672, align 4
  %t2 = load i32, ptr %v672, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t2@tg@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v674 = alloca [4 x i8], align 4
  %v675 = alloca i32, align 4
  %t0 = call ptr @"??0C@tg@@QEAA@XZ"(ptr %v674)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call ptr @"??0C@tg@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v674)
  %t2 = call i32 @"?qc@tg@@YAHUC@1@@Z"(ptr %m0)
  store i32 %t2, ptr %v675, align 4
  %t3 = load i32, ptr %v675, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?n@tg@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?t4@tg@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v677 = alloca [4 x i8], align 4
  %v678 = alloca i32, align 4
  %t0 = call ptr @"??0A@tg@@QEAA@XZ"(ptr %v677)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call ptr @"??0D@tg@@QEAA@AEBUA@1@@Z"(ptr %m0, ptr %v677)
  %t2 = call i32 @"?qe@tg@@YAHUD@1@@Z"(ptr %m0)
  store i32 %t2, ptr %v678, align 4
  %t3 = load i32, ptr %v678, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?n@tg@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?t5@tg@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v680 = alloca [4 x i8], align 4
  %v681 = alloca i32, align 4
  %t0 = call ptr @"??0A@tg@@QEAA@XZ"(ptr %v680)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call ptr @"??0A@tg@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v680)
  %t2 = call i32 @"?qf@tg@@YAHUA@1@@Z"(ptr %m0)
  store i32 %t2, ptr %v681, align 4
  %t3 = load i32, ptr %v681, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?n@tg@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?t6@tg@@YAHXZ"() {
L0:
  %v683 = alloca [4 x i8], align 4
  %v684 = alloca i32, align 4
  %t0 = call ptr @"??0C@tg@@QEAA@XZ"(ptr %v683)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call i32 @"?qf@tg@@YAHAEBUC@1@@Z"(ptr %v683)
  store i32 %t1, ptr %v684, align 4
  %t2 = load i32, ptr %v684, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t7@tg@@YAHXZ"() {
L0:
  %v686 = alloca [4 x i8], align 4
  %v687 = alloca i32, align 4
  %t0 = call ptr @"??0D@tg@@QEAA@XZ"(ptr %v686)
  store i32 0, ptr @"?n@tg@@3HA", align 4
  %t1 = call i32 @"?qd@tg@@YAHAEBUD@1@@Z"(ptr %v686)
  store i32 %t1, ptr %v687, align 4
  %t2 = load i32, ptr %v687, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@ta@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 7302
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@ta@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 7102
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@ta@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 7302
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@ta@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 7302
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@ta@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 21324
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@ta@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 21424
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@ta@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 7403
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t7@ta@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t8@ta@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 0
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t9@ta@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 0
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t10@ta@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 5
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t11@ta@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 100
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t12@ta@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 100
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t0@tb@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 700
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t1@tb@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 900
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t2@tb@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 504
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t3@tb@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 604
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t4@tb@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 800
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  %t36 = call i32 @"?t5@tb@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 800
  br i1 %t37, label %L37, label %L38
L37:
  ret i32 19
L38:
  %t38 = call i32 @"?t6@tb@@YAHXZ"()
  %t39 = icmp ne i32 %t38, 10800
  br i1 %t39, label %L39, label %L40
L39:
  ret i32 20
L40:
  %t40 = call i32 @"?t7@tb@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 20800
  br i1 %t41, label %L41, label %L42
L41:
  ret i32 21
L42:
  %t42 = call i32 @"?t8@tb@@YAHXZ"()
  %t43 = icmp ne i32 %t42, 10800
  br i1 %t43, label %L43, label %L44
L43:
  ret i32 22
L44:
  %t44 = call i32 @"?t9@tb@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 20600
  br i1 %t45, label %L45, label %L46
L45:
  ret i32 23
L46:
  %t46 = call i32 @"?t10@tb@@YAHXZ"()
  %t47 = icmp ne i32 %t46, 20800
  br i1 %t47, label %L47, label %L48
L47:
  ret i32 24
L48:
  %t48 = call i32 @"?t11@tb@@YAHXZ"()
  %t49 = icmp ne i32 %t48, 304
  br i1 %t49, label %L49, label %L50
L49:
  ret i32 25
L50:
  %t50 = call i32 @"?t0@tc@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 59
  br i1 %t51, label %L51, label %L52
L51:
  ret i32 26
L52:
  %t52 = call i32 @"?t1@tc@@YAHXZ"()
  %t53 = icmp ne i32 %t52, 3000049
  br i1 %t53, label %L53, label %L54
L53:
  ret i32 27
L54:
  %t54 = call i32 @"?t2@tc@@YAHXZ"()
  %t55 = icmp ne i32 %t54, 300004
  br i1 %t55, label %L55, label %L56
L55:
  ret i32 28
L56:
  %t56 = call i32 @"?t3@tc@@YAHXZ"()
  %t57 = icmp ne i32 %t56, 200001
  br i1 %t57, label %L57, label %L58
L57:
  ret i32 29
L58:
  %t58 = call i32 @"?t4@tc@@YAHXZ"()
  %t59 = icmp ne i32 %t58, 200001
  br i1 %t59, label %L59, label %L60
L59:
  ret i32 30
L60:
  %t60 = call i32 @"?t5@tc@@YAHXZ"()
  %t61 = icmp ne i32 %t60, 7000049
  br i1 %t61, label %L61, label %L62
L61:
  ret i32 31
L62:
  %t62 = call i32 @"?t6@tc@@YAHXZ"()
  %t63 = icmp ne i32 %t62, 3000049
  br i1 %t63, label %L63, label %L64
L63:
  ret i32 32
L64:
  %t64 = call i32 @"?t7@tc@@YAHXZ"()
  %t65 = icmp ne i32 %t64, 3000049
  br i1 %t65, label %L65, label %L66
L65:
  ret i32 33
L66:
  %t66 = call i32 @"?t8@tc@@YAHXZ"()
  %t67 = icmp ne i32 %t66, 5000059
  br i1 %t67, label %L67, label %L68
L67:
  ret i32 34
L68:
  %t68 = call i32 @"?t9@tc@@YAHXZ"()
  %t69 = icmp ne i32 %t68, 20001299
  br i1 %t69, label %L69, label %L70
L69:
  ret i32 35
L70:
  %t70 = call i32 @"?t10@tc@@YAHXZ"()
  %t71 = icmp ne i32 %t70, 200012
  br i1 %t71, label %L71, label %L72
L71:
  ret i32 36
L72:
  %t72 = call i32 @"?t11@tc@@YAHXZ"()
  %t73 = icmp ne i32 %t72, 200012
  br i1 %t73, label %L73, label %L74
L73:
  ret i32 37
L74:
  %t74 = call i32 @"?t12@tc@@YAHXZ"()
  %t75 = icmp ne i32 %t74, 30001399
  br i1 %t75, label %L75, label %L76
L75:
  ret i32 38
L76:
  %t76 = call i32 @"?t13@tc@@YAHXZ"()
  %t77 = icmp ne i32 %t76, 4004399
  br i1 %t77, label %L77, label %L78
L77:
  ret i32 39
L78:
  %t78 = call i32 @"?t14@tc@@YAHXZ"()
  %t79 = icmp ne i32 %t78, 20001299
  br i1 %t79, label %L79, label %L80
L79:
  ret i32 40
L80:
  %t80 = call i32 @"?t0@td@@YAHXZ"()
  %t81 = icmp ne i32 %t80, 207
  br i1 %t81, label %L81, label %L82
L81:
  ret i32 41
L82:
  %t82 = call i32 @"?t2@td@@YAHXZ"()
  %t83 = icmp ne i32 %t82, 101
  br i1 %t83, label %L83, label %L84
L83:
  ret i32 42
L84:
  %t84 = call i32 @"?t3@td@@YAHXZ"()
  %t85 = icmp ne i32 %t84, 300
  br i1 %t85, label %L85, label %L86
L85:
  ret i32 43
L86:
  %t86 = call i32 @"?t4@td@@YAHXZ"()
  %t87 = icmp ne i32 %t86, 100
  br i1 %t87, label %L87, label %L88
L87:
  ret i32 44
L88:
  %t88 = call i32 @"?t5@td@@YAHXZ"()
  %t89 = icmp ne i32 %t88, 107
  br i1 %t89, label %L89, label %L90
L89:
  ret i32 45
L90:
  %t90 = call i32 @"?t6@td@@YAHXZ"()
  %t91 = icmp ne i32 %t90, 104
  br i1 %t91, label %L91, label %L92
L91:
  ret i32 46
L92:
  %t92 = call i32 @"?t0@te@@YAHXZ"()
  %t93 = icmp ne i32 %t92, 404052
  br i1 %t93, label %L93, label %L94
L93:
  ret i32 47
L94:
  %t94 = call i32 @"?t1@te@@YAHXZ"()
  %t95 = icmp ne i32 %t94, 404052
  br i1 %t95, label %L95, label %L96
L95:
  ret i32 48
L96:
  %t96 = call i32 @"?t2@te@@YAHXZ"()
  %t97 = icmp ne i32 %t96, 404025
  br i1 %t97, label %L97, label %L98
L97:
  ret i32 49
L98:
  %t98 = call i32 @"?t3@te@@YAHXZ"()
  %t99 = icmp ne i32 %t98, 505052
  br i1 %t99, label %L99, label %L100
L99:
  ret i32 50
L100:
  %t100 = call i32 @"?t4@te@@YAHXZ"()
  %t101 = icmp ne i32 %t100, 505052
  br i1 %t101, label %L101, label %L102
L101:
  ret i32 51
L102:
  %t102 = call i32 @"?t5@te@@YAHXZ"()
  %t103 = icmp ne i32 %t102, 505025
  br i1 %t103, label %L103, label %L104
L103:
  ret i32 52
L104:
  %t104 = call i32 @"?t6@te@@YAHXZ"()
  %t105 = icmp ne i32 %t104, 606025
  br i1 %t105, label %L105, label %L106
L105:
  ret i32 53
L106:
  %t106 = call i32 @"?t7@te@@YAHXZ"()
  %t107 = icmp ne i32 %t106, 707052
  br i1 %t107, label %L107, label %L108
L107:
  ret i32 54
L108:
  %t108 = call i32 @"?t8@te@@YAHXZ"()
  %t109 = icmp ne i32 %t108, 808025
  br i1 %t109, label %L109, label %L110
L109:
  ret i32 55
L110:
  %t110 = call i32 @"?t9@te@@YAHXZ"()
  %t111 = icmp ne i32 %t110, 808025
  br i1 %t111, label %L111, label %L112
L111:
  ret i32 56
L112:
  %t112 = call i32 @"?t10@te@@YAHXZ"()
  %t113 = icmp ne i32 %t112, 606025
  br i1 %t113, label %L113, label %L114
L113:
  ret i32 57
L114:
  %t114 = call i32 @"?t0@tf@@YAHXZ"()
  %t115 = icmp ne i32 %t114, 7
  br i1 %t115, label %L115, label %L116
L115:
  ret i32 58
L116:
  %t116 = call i32 @"?t1@tf@@YAHXZ"()
  %t117 = icmp ne i32 %t116, 3
  br i1 %t117, label %L117, label %L118
L117:
  ret i32 59
L118:
  %t118 = call i32 @"?t2@tf@@YAHXZ"()
  %t119 = icmp ne i32 %t118, 7
  br i1 %t119, label %L119, label %L120
L119:
  ret i32 60
L120:
  %t120 = call i32 @"?t3@tf@@YAHXZ"()
  %t121 = icmp ne i32 %t120, 9
  br i1 %t121, label %L121, label %L122
L121:
  ret i32 61
L122:
  %t122 = call i32 @"?t4@tf@@YAHXZ"()
  %t123 = icmp ne i32 %t122, 9
  br i1 %t123, label %L123, label %L124
L123:
  ret i32 62
L124:
  %t124 = call i32 @"?t5@tf@@YAHXZ"()
  %t125 = icmp ne i32 %t124, 6
  br i1 %t125, label %L125, label %L126
L125:
  ret i32 63
L126:
  %t126 = call i32 @"?t6@tf@@YAHXZ"()
  %t127 = icmp ne i32 %t126, 367
  br i1 %t127, label %L127, label %L128
L127:
  ret i32 64
L128:
  %t128 = call i32 @"?t0@tg@@YAHXZ"()
  %t129 = icmp ne i32 %t128, 1000
  br i1 %t129, label %L129, label %L130
L129:
  ret i32 65
L130:
  %t130 = call i32 @"?t1@tg@@YAHXZ"()
  %t131 = icmp ne i32 %t130, 1000
  br i1 %t131, label %L131, label %L132
L131:
  ret i32 66
L132:
  %t132 = call i32 @"?t2@tg@@YAHXZ"()
  %t133 = icmp ne i32 %t132, 1002
  br i1 %t133, label %L133, label %L134
L133:
  ret i32 67
L134:
  %t134 = call i32 @"?t4@tg@@YAHXZ"()
  %t135 = icmp ne i32 %t134, 1005
  br i1 %t135, label %L135, label %L136
L135:
  ret i32 68
L136:
  %t136 = call i32 @"?t5@tg@@YAHXZ"()
  %t137 = icmp ne i32 %t136, 1002
  br i1 %t137, label %L137, label %L138
L137:
  ret i32 69
L138:
  %t138 = call i32 @"?t6@tg@@YAHXZ"()
  %t139 = icmp ne i32 %t138, 2000
  br i1 %t139, label %L139, label %L140
L139:
  ret i32 70
L140:
  %t140 = call i32 @"?t7@tg@@YAHXZ"()
  %t141 = icmp ne i32 %t140, 1000
  br i1 %t141, label %L141, label %L142
L141:
  ret i32 71
L142:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?n@ta@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr @"?n@ta@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0A@ta@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@ta@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?n@ta@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@ta@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@ta@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@ta@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 3
  store i32 %t5, ptr @"?n@ta@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@ta@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@ta@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@ta@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@ta@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0K2@ta@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@ta@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@ta@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K2@ta@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4K2@ta@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load i32, ptr @"?n@ta@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@ta@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4K2@ta@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@tb@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v106, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v106, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@tb@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr @"?n@tb@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0K@tb@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@tb@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@tb@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@tb@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@tb@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@tb@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0K@tb@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@tb@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@tb@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@tb@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0H@tb@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0S@tb@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 4, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0H@tb@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4S@tb@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4S@tb@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4S@tb@@QEAAAEAU01@$$QEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 20
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4S@tb@@QEAAAEAU01@$$QEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@tb@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@tb@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@tc@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v200 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v200, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v200, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@tc@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@tc@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@tc@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1A@tc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@tc@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 9
  store i32 %t2, ptr @"?n@tc@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@tc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@tc@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v197 = alloca i32, align 4
  %v198 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v197, align 4
  store i32 %a1, ptr %v198, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v197, align 4
  %t3 = load i32, ptr %v198, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 4
  store i32 %t7, ptr @"?n@tc@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0A@tc@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@tc@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v209 = alloca i32, align 4
  %v210 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v209, align 4
  store i32 %a1, ptr %v210, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v209, align 4
  %t3 = load i32, ptr %v210, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 4
  store i32 %t7, ptr @"?n@tc@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0B@tc@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@tc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@tc@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@tc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@tc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@tc@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@tc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@tc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0A@tc@@QEAA@HH@Z"(ptr %t1, i32 3, i32 4)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@tc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@tc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@tc@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@tc@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@tc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@tc@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v193 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v193, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v193, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@tc@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@tc@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@tc@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v207 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v207, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v207, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@tc@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0B@tc@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@tc@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v216 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v216, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v216, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tc@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@tc@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@tc@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@tc@@QEAA@$$QEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v195 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v195, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v195, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?n@tc@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 3
  store i32 %t7, ptr @"?n@tc@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0A@tc@@QEAA@$$QEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@tc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@tc@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t2 = call ptr @"??0A@tc@@QEAA@$$QEAU01@@Z"(ptr %t0, ptr %m0)
  call void @"??1A@tc@@QEAA@XZ"(ptr %m0)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@tc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local double @"??BB@td@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@td@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?n@td@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sitofp i32 %t4 to double
  ret double %t5
}

$"??BB@td@@QEBANXZ" = comdat any

define linkonce_odr dso_local i8 @"??$?BD@C@td@@QEBADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@td@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 1
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr @"?n@td@@3HA", align 4
  ret i8 0
}

$"??$?BD@C@td@@QEBADXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BJ@C@td@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@td@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr @"?n@td@@3HA", align 4
  ret i32 0
}

$"??$?BJ@C@td@@QEBAJXZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@td@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0E@td@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BE@td@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@td@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 6
  store i32 %t2, ptr @"?n@td@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??BE@td@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BG@td@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@td@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?n@td@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??BG@td@@QEBAJXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@C@td@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@td@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr @"?n@td@@3HA", align 4
  ret i32 0
}

$"??$?BH@C@td@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@te@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@te@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@te@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Q@te@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@te@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@te@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@te@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@te@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0U@te@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0U@te@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@te@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v342 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v342, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v342, align 8
  %t3 = fptosi double %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@te@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 5
  store i32 %t6, ptr @"?n@te@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0P@te@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@te@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v340 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v340, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v340, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@te@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@te@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0P@te@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@Q@te@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v354 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v354, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@te@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@te@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0D@Q@te@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@te@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v351 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v351, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v351, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@te@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@te@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Q@te@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Q@te@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v354 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v354, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@te@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@te@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0H@Q@te@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@te@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v364 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v364, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v364, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@te@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@te@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0R@te@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@te@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v366 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v366, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@te@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@te@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0R@te@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@te@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v375 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v375, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@te@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@te@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0S@te@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@te@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v373 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v373, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v373, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@te@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@te@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@te@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0U@te@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v382 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v382, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v382, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@te@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@te@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0U@te@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0U@te@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v384 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v384, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@te@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr @"?n@te@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0U@te@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@tf@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v566 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v566, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@tf@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 7
  store i32 %t5, ptr @"?n@tf@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0B@tf@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@tf@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v556 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v556, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v556, align 1
  %t3 = sext i8 %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tf@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 3
  store i32 %t6, ptr @"?n@tf@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@tf@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@tf@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v574 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v574, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@tf@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 9
  store i32 %t5, ptr @"?n@tf@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@tf@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@tf@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v564 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v564, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@tf@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 6
  store i32 %t5, ptr @"?n@tf@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0B@tf@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@tf@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v579 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v579, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@tf@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 6
  store i32 %t5, ptr @"?n@tf@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0D@tf@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0M@D@tf@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v582 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v582, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@tf@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr @"?n@tf@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 7
  store i32 %t5, ptr @"?n@tf@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0M@D@tf@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@tg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@tg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@tg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@tg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@tg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@tg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@tg@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v629 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v629, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v629, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@tg@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@tg@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@tg@@QEAA@AEBUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v640 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v640, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v640, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 5
  store i32 %t6, ptr @"?n@tg@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0D@tg@@QEAA@AEBUA@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@tg@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v609 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v609, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v609, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@tg@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@tg@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@tg@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@tg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0D@tg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@tf@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@tf@@QEAA@XZ" = comdat any

@"??_7V@ta@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@ta@@UEAAHXZ"], comdat, align 8

$"??_7V@ta@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@V@ta@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@V@ta@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

