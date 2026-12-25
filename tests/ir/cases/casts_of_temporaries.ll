target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@sc@@3HA" = internal global i32 0, align 4

@"?n@sd@@3HA" = internal global i32 0, align 4

@"?n@se@@3HA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr @"?sa@se@@3UA@1@A")
  ret void
}

@"?sa@se@@3UA@1@A" = internal global [4 x i8] zeroinitializer, align 4

@"?n@so@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?t0@sc@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  store i32 0, ptr @"?n@sc@@3HA", align 4
  %t0 = call ptr @"??0A@sc@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"??BA@sc@@QEHAAHXZ"(ptr %m0)
  store i32 %t1, ptr %v34, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@sc@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t1@sc@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  store i32 0, ptr @"?n@sc@@3HA", align 4
  %t0 = call ptr @"??0B@sc@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"??BB@sc@@QEHAAHXZ"(ptr %m0)
  store i32 %t1, ptr %v36, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@sc@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t2@sc@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sc@@3HA", align 4
  %t0 = call ptr @"??0B@sc@@QEAA@XZ"(ptr %v38)
  %t1 = load i32, ptr %v38, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sc@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t3@sc@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sc@@3HA", align 4
  %t0 = call ptr @"??0B@sc@@QEAA@XZ"(ptr %v40)
  %t1 = load i32, ptr %v40, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sc@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t4@sc@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  store i32 0, ptr @"?n@sc@@3HA", align 4
  %t0 = call ptr @"??0B@sc@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"??BB@sc@@QEHAAHXZ"(ptr %m0)
  store i32 %t1, ptr %v42, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr @"?n@sc@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?t0@sd@@YAHXZ"() {
L0:
  %v54 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sd@@3HA", align 4
  %t0 = call ptr @"??0A@sd@@QEAA@XZ"(ptr %v54)
  %t1 = load i32, ptr %v54, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sd@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t1@sd@@YAHXZ"() {
L0:
  %v56 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sd@@3HA", align 4
  %t0 = call ptr @"??0A@sd@@QEAA@XZ"(ptr %v56)
  %t1 = load i32, ptr %v56, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sd@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t2@sd@@YAHXZ"() {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sd@@3HA", align 4
  %t0 = call ptr @"??0A@sd@@QEAA@XZ"(ptr %v58)
  %t1 = load i32, ptr %v58, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sd@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t3@sd@@YAHXZ"() {
L0:
  %v60 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sd@@3HA", align 4
  %t0 = call ptr @"??0A@sd@@QEAA@XZ"(ptr %v60)
  %t1 = load i32, ptr %v60, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sd@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t4@sd@@YAHXZ"() {
L0:
  %v62 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@sd@@3HA", align 4
  %t0 = call ptr @"??0A@sd@@QEAA@H@Z"(ptr %v62, i32 3)
  %t1 = load i32, ptr %v62, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@sd@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t5@sd@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca ptr, align 8
  store i32 0, ptr @"?n@sd@@3HA", align 4
  %t0 = call ptr @"??0A@sd@@QEAA@XZ"(ptr %m0)
  store ptr %m0, ptr %v64, align 8
  %t1 = load i32, ptr @"?n@sd@@3HA", align 4
  ret i32 %t1
}

define dso_local i32 @"?t0@se@@YAHXZ"() {
L0:
  %v83 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v83)
  %t1 = load i32, ptr %v83, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t1@se@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0B@se@@QEAA@XZ"(ptr %v85)
  %t1 = load i32, ptr %v85, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t2@se@@YAHXZ"() {
L0:
  %v87 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0C@se@@QEAA@XZ"(ptr %v87)
  %t1 = load i32, ptr %v87, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  call void @"??1C@se@@QEAA@XZ"(ptr %v87)
  ret i32 %t4
}

define dso_local void @"?mk@se@@YA?AUA@1@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local i32 @"?t3@se@@YAHXZ"() {
L0:
  %v90 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  call void @"?mk@se@@YA?AUA@1@XZ"(ptr sret([4 x i8]) align 4 %v90)
  %t0 = load i32, ptr %v90, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr @"?n@se@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t4@se@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t5@se@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v93 = alloca ptr, align 8
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0A@se@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0A@se@@QEAA@AEBU01@@Z"(ptr %t0, ptr %m0)
  store ptr %t0, ptr %v93, align 8
  %t3 = load ptr, ptr %v93, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr @"?n@se@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?t6@se@@YAHXZ"() {
L0:
  %v100 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0M@se@@QEAA@XZ"(ptr %v100)
  %t1 = load i32, ptr %v100, align 4
  %t2 = getelementptr inbounds i8, ptr %v100, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr @"?n@se@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?t7@se@@YAHXZ"() {
L0:
  %v102 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v102)
  %t1 = load i32, ptr %v102, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t8@se@@YAHXZ"() {
L0:
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v104)
  %t1 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v105)
  %t2 = load i32, ptr %v105, align 4
  %t3 = load i32, ptr %v104, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr @"?n@se@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?t9@se@@YAHXZ"() {
L0:
  %v107 = alloca ptr, align 8
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0A@se@@QEAA@XZ"(ptr %t0)
  store ptr %t0, ptr %v107, align 8
  %t2 = load ptr, ptr %v107, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?n@se@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?t10@se@@YAHXZ"() {
L0:
  %v113 = alloca [8 x i8], align 4
  %v114 = alloca [8 x i8], align 4
  %v115 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v113, i8 0, i64 8, i1 false)
  store i32 3, ptr %v113, align 4
  %t0 = getelementptr inbounds i8, ptr %v113, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 8, i1 false)
  store i32 5, ptr %v114, align 4
  %t1 = getelementptr inbounds i8, ptr %v114, i64 4
  store i32 4, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v115, i8 0, i64 8, i1 false)
  store i32 3, ptr %v115, align 4
  %t2 = getelementptr inbounds i8, ptr %v115, i64 4
  store i32 6, ptr %t2, align 4
  %t3 = load i32, ptr %v113, align 4
  %t4 = getelementptr inbounds i8, ptr %v113, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr %v114, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr %v114, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  %t15 = getelementptr inbounds i8, ptr %v115, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define dso_local i32 @"?t11@se@@YAHXZ"() {
L0:
  %v117 = alloca [2 x [4 x i8]], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v117, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v117)
  %t1 = getelementptr inbounds i8, ptr %v117, i64 4
  %t2 = call ptr @"??0A@se@@QEAA@XZ"(ptr %t1)
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v117, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v117, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t6, %t10
  %t12 = mul nsw i32 %t11, 1000
  %t13 = load i32, ptr @"?n@se@@3HA", align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?by@se@@YAHUA@1@@Z"(ptr %a0) {
L0:
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t12@se@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"?by@se@@YAHUA@1@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t13@se@@YAHXZ"() {
L0:
  %v122 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = load i32, ptr @"?n@se@@3HA", align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v122)
  br label %L3
L2:
  %t3 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v122)
  br label %L3
L3:
  %t4 = load i32, ptr %v122, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr @"?n@se@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v125 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v125, align 8
  %t0 = load ptr, ptr %v125, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t14@se@@YAHXZ"() {
L0:
  %v124 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v124)
  %t1 = call i32 @"lambda.0"(ptr %v124)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t15@se@@YAHXZ"() {
L0:
  %v131 = alloca [16 x i8], align 8
  %v132 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v131, i8 0, i64 16, i1 false)
  store ptr @"??_7V@se@@6B@", ptr %v131, align 8
  %t0 = getelementptr inbounds i8, ptr %v131, i64 8
  store i32 2, ptr %t0, align 4
  store ptr %v131, ptr %v132, align 8
  %t1 = load ptr, ptr %v132, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = getelementptr inbounds i8, ptr %v131, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?t16@se@@YAHXZ"() {
L0:
  %v138 = alloca [8 x i8], align 4
  %v139 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v138, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v138)
  %t1 = getelementptr inbounds i8, ptr %v138, i64 4
  store i32 2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v139, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v139)
  %t3 = getelementptr inbounds i8, ptr %v139, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = load i32, ptr %v138, align 4
  %t5 = load i32, ptr %v139, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr %v139, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = mul nsw i32 %t9, 1000
  %t11 = load i32, ptr @"?n@se@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?t17@se@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?sa@se@@3UA@1@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?t18@se@@YAHXZ"() {
L0:
  %v146 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0D@se@@QEAA@XZ"(ptr %v146)
  %t1 = load i32, ptr %v146, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t19@se@@YAHXZ"() {
L0:
  %v148 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@se@@3HA", align 4
  %t0 = call ptr @"??0A@se@@QEAA@XZ"(ptr %v148)
  %t1 = load i32, ptr %v148, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@se@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t0@so@@YAHXZ"() {
L0:
  %v165 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %v165)
  %t1 = load i32, ptr %v165, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@so@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t1@so@@YAHXZ"() {
L0:
  %v167 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %v167)
  %t1 = load i32, ptr %v167, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@so@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t2@so@@YAHXZ"() {
L0:
  %v169 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  %t0 = call ptr @"??0A@so@@QEAA@HH@Z"(ptr %v169, i32 1, i32 2)
  %t1 = load i32, ptr %v169, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@so@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t3@so@@YAHXZ"() {
L0:
  %v171 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v171, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %v171)
  %t1 = getelementptr inbounds i8, ptr %v171, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr %v171, align 4
  %t3 = getelementptr inbounds i8, ptr %v171, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr @"?n@so@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?t4@so@@YAHXZ"() {
L0:
  %v173 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v173, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %v173)
  %t1 = getelementptr inbounds i8, ptr %v173, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = load i32, ptr %v173, align 4
  %t3 = getelementptr inbounds i8, ptr %v173, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr @"?n@so@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?t5@so@@YAHXZ"() {
L0:
  %v175 = alloca ptr, align 8
  store i32 0, ptr @"?n@so@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0A@so@@QEAA@XZ"(ptr %t0)
  store ptr %t0, ptr %v175, align 8
  %t2 = load ptr, ptr %v175, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?n@so@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?by@so@@YAHUA@1@@Z"(ptr %a0) {
L0:
  %v176 = alloca ptr, align 8
  store ptr %a0, ptr %v176, align 8
  %t0 = load ptr, ptr %v176, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t6@so@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"?by@so@@YAHUA@1@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@so@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t7@so@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"?by@so@@YAHUA@1@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?n@so@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?t8@so@@YAHXZ"() {
L0:
  %v181 = alloca [8 x i8], align 4
  store i32 0, ptr @"?n@so@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v181, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@so@@QEAA@XZ"(ptr %v181)
  %t1 = getelementptr inbounds i8, ptr %v181, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = load i32, ptr %v181, align 4
  %t3 = getelementptr inbounds i8, ptr %v181, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr @"?n@so@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@sc@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 8015
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@sc@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 8015
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@sc@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 7001
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@sc@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 7001
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@sc@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 8015
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t0@sd@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 7001
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t1@sd@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 7001
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t2@sd@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 7001
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t3@sd@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 7001
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t4@sd@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 3004
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t5@sd@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 1
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t0@se@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 7001
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t1@se@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 7001
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t2@se@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 7001
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t3@se@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 7001
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t4@se@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 7001
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t5@se@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 7012
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t6@se@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 14011
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  %t36 = call i32 @"?t7@se@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 7001
  br i1 %t37, label %L37, label %L38
L37:
  ret i32 19
L38:
  %t38 = call i32 @"?t8@se@@YAHXZ"()
  %t39 = icmp ne i32 %t38, 14011
  br i1 %t39, label %L39, label %L40
L39:
  ret i32 20
L40:
  %t40 = call i32 @"?t9@se@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 7001
  br i1 %t41, label %L41, label %L42
L41:
  ret i32 21
L42:
  %t42 = call i32 @"?t10@se@@YAHXZ"()
  %t43 = icmp ne i32 %t42, 64543
  br i1 %t43, label %L43, label %L44
L43:
  ret i32 22
L44:
  %t44 = call i32 @"?t11@se@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 14011
  br i1 %t45, label %L45, label %L46
L45:
  ret i32 23
L46:
  %t46 = call i32 @"?t12@se@@YAHXZ"()
  %t47 = icmp ne i32 %t46, 7001
  br i1 %t47, label %L47, label %L48
L47:
  ret i32 24
L48:
  %t48 = call i32 @"?t13@se@@YAHXZ"()
  %t49 = icmp ne i32 %t48, 7001
  br i1 %t49, label %L49, label %L50
L49:
  ret i32 25
L50:
  %t50 = call i32 @"?t14@se@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 7001
  br i1 %t51, label %L51, label %L52
L51:
  ret i32 26
L52:
  %t52 = call i32 @"?t15@se@@YAHXZ"()
  %t53 = icmp ne i32 %t52, 42
  br i1 %t53, label %L53, label %L54
L53:
  ret i32 27
L54:
  %t54 = call i32 @"?t16@se@@YAHXZ"()
  %t55 = icmp ne i32 %t54, 17011
  br i1 %t55, label %L55, label %L56
L55:
  ret i32 28
L56:
  %t56 = call i32 @"?t17@se@@YAHXZ"()
  %t57 = icmp ne i32 %t56, 7
  br i1 %t57, label %L57, label %L58
L57:
  ret i32 29
L58:
  %t58 = call i32 @"?t18@se@@YAHXZ"()
  %t59 = icmp ne i32 %t58, 7012
  br i1 %t59, label %L59, label %L60
L59:
  ret i32 30
L60:
  %t60 = call i32 @"?t19@se@@YAHXZ"()
  %t61 = icmp ne i32 %t60, 7001
  br i1 %t61, label %L61, label %L62
L61:
  ret i32 31
L62:
  %t62 = call i32 @"?t0@so@@YAHXZ"()
  %t63 = icmp ne i32 %t62, 7001
  br i1 %t63, label %L63, label %L64
L63:
  ret i32 32
L64:
  %t64 = call i32 @"?t1@so@@YAHXZ"()
  %t65 = icmp ne i32 %t64, 7001
  br i1 %t65, label %L65, label %L66
L65:
  ret i32 33
L66:
  %t66 = call i32 @"?t2@so@@YAHXZ"()
  %t67 = icmp ne i32 %t66, 7003
  br i1 %t67, label %L67, label %L68
L67:
  ret i32 34
L68:
  %t68 = call i32 @"?t3@so@@YAHXZ"()
  %t69 = icmp ne i32 %t68, 9001
  br i1 %t69, label %L69, label %L70
L69:
  ret i32 35
L70:
  %t70 = call i32 @"?t4@so@@YAHXZ"()
  %t71 = icmp ne i32 %t70, 12001
  br i1 %t71, label %L71, label %L72
L71:
  ret i32 36
L72:
  %t72 = call i32 @"?t5@so@@YAHXZ"()
  %t73 = icmp ne i32 %t72, 7001
  br i1 %t73, label %L73, label %L74
L73:
  ret i32 37
L74:
  %t74 = call i32 @"?t6@so@@YAHXZ"()
  %t75 = icmp ne i32 %t74, 7001
  br i1 %t75, label %L75, label %L76
L75:
  ret i32 38
L76:
  %t76 = call i32 @"?t7@so@@YAHXZ"()
  %t77 = icmp ne i32 %t76, 7001
  br i1 %t77, label %L77, label %L78
L77:
  ret i32 39
L78:
  %t78 = call i32 @"?t8@so@@YAHXZ"()
  %t79 = icmp ne i32 %t78, 10001
  br i1 %t79, label %L79, label %L80
L79:
  ret i32 40
L80:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0A@se@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@se@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@se@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@se@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@sc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@sc@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@sc@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@sc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BA@sc@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@sc@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr @"?n@sc@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"??BA@sc@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@sc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@sc@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@sc@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@sc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@sc@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@sc@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr @"?n@sc@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"??BB@sc@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@sd@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@sd@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@sd@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@sd@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@sd@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@sd@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr @"?n@sd@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@sd@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@se@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@se@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@se@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@se@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@se@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@se@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@se@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@se@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C@se@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@se@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@se@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v71, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@se@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?n@se@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@se@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@se@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0A@se@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0A@se@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@se@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@se@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@se@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0A@se@@QEAA@AEBU01@@Z"(ptr %t0, ptr %m0)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@se@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@so@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@so@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@so@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@so@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@so@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v157 = alloca i32, align 4
  %v158 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v157, align 4
  store i32 %a1, ptr %v158, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@so@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr @"?n@so@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@so@@QEAA@HH@Z" = comdat any

@"??_7V@se@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@se@@UEAAHXZ"], comdat, align 8

$"??_7V@se@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@V@se@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?f@V@se@@UEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

