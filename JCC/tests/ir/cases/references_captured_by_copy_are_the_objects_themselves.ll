target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

@"?gs@@3US@@A" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?ar@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Z@@QEAA@H@Z"(ptr @"?gz@@3UZ@@A", i32 1)
  ret void
}

@"?gz@@3UZ@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?f0@@YAHXZ"() {
L0:
  ret i32 6
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v21, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.0"(ptr %v21)
  store i32 %t2, ptr %v22, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v22, align 4
  ret i32 %t3
}

define internal zeroext i1 @"lambda.1"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %t0 = icmp eq ptr @"?g@@3HA", @"?g@@3HA"
  ret i1 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca [4 x i8], align 4
  store ptr @"?g@@3HA", ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call zeroext i1 @"lambda.1"(ptr %v25)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store i32 3, ptr @"?g@@3HA", align 4
  ret void
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v28, ptr align 4 %m0, i64 4, i1 false)
  call void @"lambda.2"(ptr %v28)
  %t2 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t2, ptr %v29, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v29, align 4
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %t0 = load i32, ptr @"?gs@@3US@@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store ptr @"?gs@@3US@@A", ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v32, ptr align 4 %m0, i64 4, i1 false)
  store i32 7, ptr @"?gs@@3US@@A", align 4
  %t1 = call i32 @"lambda.3"(ptr %v32)
  store i32 %t1, ptr %v33, align 4
  store i32 4, ptr @"?gs@@3US@@A", align 4
  %t2 = load i32, ptr %v33, align 4
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %t0 = call i32 @"?m@S@@QEBAHXZ"(ptr @"?gs@@3US@@A")
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store ptr @"?gs@@3US@@A", ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v36, ptr align 4 %m0, i64 4, i1 false)
  store i32 7, ptr @"?gs@@3US@@A", align 4
  %t1 = call i32 @"lambda.4"(ptr %v36)
  store i32 %t1, ptr %v37, align 4
  store i32 4, ptr @"?gs@@3US@@A", align 4
  %t2 = load i32, ptr %v37, align 4
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.5"(ptr %v40)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 4
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %v41, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t6 = load i32, ptr %v41, align 4
  ret i32 %t6
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?ar@@3PAHA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca [12 x i8], align 4
  %v45 = alloca i32, align 4
  store ptr @"?ar@@3PAHA", ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %m0, i64 12, i1 false)
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?ar@@3PAHA", i64 %t2
  store i32 8, ptr %t3, align 4
  %t4 = call i32 @"lambda.6"(ptr %v44)
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 12
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v45, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr @"?ar@@3PAHA", i64 %t9
  store i32 2, ptr %t10, align 4
  %t11 = load i32, ptr %v45, align 4
  ret i32 %t11
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v49, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.8"(ptr %v48, i32 1)
  store i32 %t2, ptr %v50, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v50, align 4
  ret i32 %t3
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca [4 x i8], align 4
  %v55 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.10"(ptr %v53, i32 1)
  store i32 %t2, ptr %v55, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v55, align 4
  ret i32 %t3
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define internal void @"lambda.12"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v57 = alloca ptr, align 8
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  call void @"lambda.12"(ptr %v58, ptr sret([4 x i8]) align 4 %m1)
  %t2 = call i32 @"lambda.13"(ptr %m1)
  store i32 %t2, ptr %v59, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v59, align 4
  ret i32 %t3
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v61, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 8, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t1 = call i32 @"lambda.14"(ptr %v62)
  store i32 %t1, ptr %v63, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t2 = load i32, ptr %v63, align 4
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v67 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v65 = alloca ptr, align 8
  %v66 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v66, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.15"(ptr %v66)
  store i32 %t2, ptr %v68, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v68, align 4
  ret i32 %t3
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v71 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v71, align 8
  %t0 = load i32, ptr @"static.70.0", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca i32, align 4
  store ptr @"static.70.0", ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v72, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"static.70.0", align 4
  %t2 = call i32 @"lambda.16"(ptr %v72)
  store i32 %t2, ptr %v73, align 4
  store i32 2, ptr @"static.70.0", align 4
  %t3 = load i32, ptr %v73, align 4
  ret i32 %t3
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %v76 = alloca ptr, align 8
  %v77 = alloca [4 x i8], align 4
  store i32 2, ptr %v75, align 4
  store ptr %v75, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v77, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr %v75, align 4
  %t2 = call i32 @"lambda.17"(ptr %v77)
  ret i32 %t2
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v79 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v79, align 8
  %t0 = load i32, ptr @"?gs@@3US@@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v79 = alloca ptr, align 8
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca i32, align 4
  store ptr @"?gs@@3US@@A", ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v80, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?gs@@3US@@A", align 4
  %t2 = call i32 @"lambda.18"(ptr %v80)
  store i32 %t2, ptr %v81, align 4
  store i32 4, ptr @"?gs@@3US@@A", align 4
  %t3 = load i32, ptr %v81, align 4
  ret i32 %t3
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load i32, ptr getelementptr inbounds (i8, ptr @"?ar@@3PAHA", i64 8), align 4
  ret i32 %t0
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v83 = alloca ptr, align 8
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca i32, align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?ar@@3PAHA", i64 %t1
  store ptr %t2, ptr %v83, align 8
  %t3 = load ptr, ptr %v83, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v84, ptr align 4 %m0, i64 4, i1 false)
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?ar@@3PAHA", i64 %t6
  store i32 9, ptr %t7, align 4
  %t8 = call i32 @"lambda.19"(ptr %v84)
  store i32 %t8, ptr %v85, align 4
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?ar@@3PAHA", i64 %t10
  store i32 3, ptr %t11, align 4
  %t12 = load i32, ptr %v85, align 4
  ret i32 %t12
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  %v87 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v87, align 8
  %t0 = call i32 @"?f0@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca [8 x i8], align 8
  store ptr @"?f0@@YAHXZ", ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v88, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.20"(ptr %v88)
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 8
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_18@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t1@H@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v97 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v99, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load ptr, ptr %v99, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_19@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v97 = alloca ptr, align 8
  %v98 = alloca [8 x i8], align 4
  %v100 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 1, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v98, ptr align 4 %m0, i64 8, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t3 = call i32 @"lambda.21"(ptr %v98)
  store i32 %t3, ptr %v100, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t4 = load i32, ptr %v100, align 4
  ret i32 %t4
}

define internal i64 @"lambda.22"(ptr %closure) {
L0:
  %v102 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v102, align 8
  %t0 = zext i1 true to i64
  %t1 = add i64 %t0, 4
  %t2 = load i32, ptr @"?g@@3HA", align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t1, %t5
  %t7 = trunc i64 4 to i32
  %t8 = sext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  ret i64 %t9
}

define dso_local i32 @"?c_20@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v102 = alloca ptr, align 8
  %v103 = alloca [4 x i8], align 4
  store ptr @"?g@@3HA", ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v103, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i64 @"lambda.22"(ptr %v103)
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v105 = alloca ptr, align 8
  %v110 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v105, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t0, ptr %v110, align 4
  %t1 = load i32, ptr %v110, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_21@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v105 = alloca ptr, align 8
  %v106 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v105, align 8
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v106, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.23"(ptr %v106)
  store i32 %t2, ptr %v111, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v111, align 4
  ret i32 %t3
}

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %v114 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v114, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_22@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v113 = alloca ptr, align 8
  %v114 = alloca ptr, align 8
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  store ptr %t0, ptr %v114, align 8
  %t1 = load ptr, ptr %v114, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v115, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t3 = call i32 @"lambda.24"(ptr %v115)
  store i32 %t3, ptr %v116, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t4 = load i32, ptr %v116, align 4
  ret i32 %t4
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %v118 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v118, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?g@@3HA", align 4
  %t2 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?c_23@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v118 = alloca ptr, align 8
  %v119 = alloca [4 x i8], align 4
  %v120 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v119, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.25"(ptr %v119)
  %t3 = mul nsw i32 %t2, 100
  store i32 %t3, ptr %v120, align 4
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = load i32, ptr %v120, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v120, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t7 = load i32, ptr %v120, align 4
  ret i32 %t7
}

define internal zeroext i1 @"lambda.26"(ptr %closure) {
L0:
  %v122 = alloca ptr, align 8
  %v124 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v122, align 8
  store ptr @"?g@@3HA", ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = icmp eq ptr %t0, @"?g@@3HA"
  ret i1 %t1
}

define dso_local i32 @"?c_24@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v122 = alloca ptr, align 8
  %v123 = alloca [4 x i8], align 4
  store ptr @"?g@@3HA", ptr %v122, align 8
  %t0 = load ptr, ptr %v122, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v123, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call zeroext i1 @"lambda.26"(ptr %v123)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define internal i32 @"lambda.27"(ptr %closure) {
L0:
  %v126 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_25@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v126 = alloca ptr, align 8
  %v127 = alloca [4 x i8], align 4
  store i32 5, ptr %m0, align 4
  store ptr %m0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v127, ptr align 4 %m1, i64 4, i1 false)
  %t2 = call i32 @"lambda.27"(ptr %v127)
  ret i32 %t2
}

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %v129 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v129, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_26@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v129 = alloca ptr, align 8
  %v130 = alloca [4 x i8], align 4
  %v131 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v129, align 8
  %t0 = load ptr, ptr %v129, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v130, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.28"(ptr %v130)
  store i32 %t2, ptr %v131, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v131, align 4
  ret i32 %t3
}

define internal i32 @"lambda.29"(ptr %closure) {
L0:
  %v135 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_27@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v133 = alloca ptr, align 8
  %v134 = alloca [8 x i8], align 8
  %v136 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v134, ptr align 8 %m0, i64 8, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t1 = call i32 @"lambda.29"(ptr %v134)
  store i32 %t1, ptr %v136, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t2 = load i32, ptr %v136, align 4
  ret i32 %t2
}

define internal i32 @"lambda.30"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_28@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v138 = alloca ptr, align 8
  %v139 = alloca [4 x i8], align 4
  %v141 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v138, align 8
  %t0 = load ptr, ptr %v138, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v139, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.30"(ptr %v139)
  store i32 %t2, ptr %v141, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v141, align 4
  ret i32 %t3
}

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_29@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v143 = alloca ptr, align 8
  %v144 = alloca [1 x i8], align 1
  %v145 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v143, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v144, ptr align 1 %m0, i64 1, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t0 = call i32 @"lambda.31"(ptr %v144)
  store i32 %t0, ptr %v145, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v145, align 4
  ret i32 %t1
}

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v155 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v155, align 8
  %t0 = load i32, ptr @"?gz@@3UZ@@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_30@@YAHXZ"() {
L0:
  %v155 = alloca ptr, align 8
  %v156 = alloca [4 x i8], align 4
  %v157 = alloca i32, align 4
  store ptr @"?gz@@3UZ@@A", ptr %v155, align 8
  %t0 = load ptr, ptr %v155, align 8
  %t1 = call ptr @"??0Z@@QEAA@AEBU0@@Z"(ptr %v156, ptr %t0)
  store i32 2, ptr @"?gz@@3UZ@@A", align 4
  %t2 = call i32 @"lambda.32"(ptr %v156)
  store i32 %t2, ptr %v157, align 4
  store i32 1, ptr @"?gz@@3UZ@@A", align 4
  %t3 = load i32, ptr %v157, align 4
  ret i32 %t3
}

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  %v159 = alloca ptr, align 8
  %v161 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v159, align 8
  %t0 = call ptr @"??0Z@@QEAA@AEBU0@@Z"(ptr %v161, ptr @"?gz@@3UZ@@A")
  %t1 = load i32, ptr %v161, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_31@@YAHXZ"() {
L0:
  %v159 = alloca ptr, align 8
  %v160 = alloca [4 x i8], align 4
  %v162 = alloca i32, align 4
  store ptr @"?gz@@3UZ@@A", ptr %v159, align 8
  %t0 = load ptr, ptr %v159, align 8
  %t1 = call ptr @"??0Z@@QEAA@AEBU0@@Z"(ptr %v160, ptr %t0)
  store i32 2, ptr @"?gz@@3UZ@@A", align 4
  %t2 = call i32 @"lambda.33"(ptr %v160)
  store i32 %t2, ptr %v162, align 4
  store i32 1, ptr @"?gz@@3UZ@@A", align 4
  %t3 = load i32, ptr %v162, align 4
  ret i32 %t3
}

define internal i32 @"lambda.35"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v164 = alloca ptr, align 8
  %v227 = alloca i32, align 4
  %v228 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v164, align 8
  store i32 %a0, ptr %v227, align 4
  store i32 %a1, ptr %v228, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v227, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v228, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_32@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v164 = alloca ptr, align 8
  %v165 = alloca [4 x i8], align 4
  %v167 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v164, align 8
  %t0 = load ptr, ptr %v164, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v165, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.35"(ptr %v165, i32 1, i32 2)
  store i32 %t2, ptr %v167, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v167, align 4
  ret i32 %t3
}

define internal i32 @"lambda.37"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define internal i32 @"lambda.36"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v169 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v169, align 8
  %t0 = call i32 @"lambda.37"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_33@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v169 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v169, align 8
  %t0 = load ptr, ptr %v169, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v170, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.36"(ptr %v170)
  store i32 %t2, ptr %v171, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v171, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_34@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"?m@H@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_35@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t2@HH@@YAHHH@Z"(i32 1, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.39"(ptr %closure, i32 %a0) {
L0:
  %v189 = alloca ptr, align 8
  %v191 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v189, align 8
  store i32 %a0, ptr %v191, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_36@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v189 = alloca ptr, align 8
  %v190 = alloca [4 x i8], align 4
  %v192 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v190, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.39"(ptr %v190, i32 1)
  store i32 %t2, ptr %v192, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v192, align 4
  ret i32 %t3
}

define internal i32 @"lambda.41"(ptr %closure) {
L0:
  %v194 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v194, align 8
  store i32 8, ptr @"?g@@3HA", align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define internal i32 @"lambda.40"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v194 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v194, align 8
  %t0 = load ptr, ptr %v194, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.41"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_37@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v194 = alloca ptr, align 8
  %v195 = alloca [4 x i8], align 4
  %v196 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v194, align 8
  %t0 = load ptr, ptr %v194, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v195, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.40"(ptr %v195)
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v196, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t6 = load i32, ptr %v196, align 4
  ret i32 %t6
}

define internal i32 @"lambda.43"(ptr %closure, i32 %a0) {
L0:
  %v200 = alloca i32, align 4
  store i32 %a0, ptr %v200, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v200, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_38@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v198 = alloca ptr, align 8
  %v199 = alloca [1 x i8], align 1
  %v201 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v198, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v199, ptr align 1 %m0, i64 1, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t0 = call i32 @"lambda.43"(ptr %v199, i32 1)
  store i32 %t0, ptr %v201, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v201, align 4
  ret i32 %t1
}

define internal i64 @"lambda.45"(ptr %closure, i32 %a0) {
L0:
  %v205 = alloca i32, align 4
  store i32 %a0, ptr %v205, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 4, %t1
  ret i64 %t2
}

define dso_local i32 @"?c_39@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v203 = alloca ptr, align 8
  %v204 = alloca [1 x i8], align 1
  %v206 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v203, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v204, ptr align 1 %m0, i64 1, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t0 = call i64 @"lambda.45"(ptr %v204, i32 1)
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, ptr %v206, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t2 = load i32, ptr %v206, align 4
  ret i32 %t2
}

define internal i32 @"lambda.47"(ptr %closure, i32 %a0) {
L0:
  %v208 = alloca ptr, align 8
  %v210 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v208, align 8
  store i32 %a0, ptr %v210, align 4
  %t0 = call i32 @"?m@S@@QEBAHXZ"(ptr @"?gs@@3US@@A")
  %t1 = load i32, ptr %v210, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_40@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v208 = alloca ptr, align 8
  %v209 = alloca [4 x i8], align 4
  %v211 = alloca i32, align 4
  store ptr @"?gs@@3US@@A", ptr %v208, align 8
  %t0 = load ptr, ptr %v208, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v209, ptr align 4 %m0, i64 4, i1 false)
  store i32 7, ptr @"?gs@@3US@@A", align 4
  %t1 = call i32 @"lambda.47"(ptr %v209, i32 1)
  store i32 %t1, ptr %v211, align 4
  store i32 4, ptr @"?gs@@3US@@A", align 4
  %t2 = load i32, ptr %v211, align 4
  ret i32 %t2
}

define dso_local i32 @"?take@@YAHHAEBH@Z"(i32 %a0, ptr %a1) {
L0:
  %v212 = alloca i32, align 4
  %v213 = alloca ptr, align 8
  store i32 %a0, ptr %v212, align 4
  store ptr %a1, ptr %v213, align 8
  %t0 = load i32, ptr %v212, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v213, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.49"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v216 = alloca ptr, align 8
  %v227 = alloca i32, align 4
  %v228 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v216, align 8
  store i32 %a0, ptr %v227, align 4
  store i32 %a1, ptr %v228, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = call i32 @"?take@@YAHHAEBH@Z"(i32 %t0, ptr @"?g@@3HA")
  %t2 = load i32, ptr %v227, align 4
  %t3 = call i32 @"?take@@YAHHAEBH@Z"(i32 %t2, ptr @"?g@@3HA")
  %t4 = load i32, ptr %v228, align 4
  %t5 = call i32 @"?take@@YAHHAEBH@Z"(i32 %t4, ptr @"?g@@3HA")
  %t6 = add nsw i32 %t3, %t5
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_41@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v216 = alloca ptr, align 8
  %v217 = alloca [4 x i8], align 4
  %v219 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v216, align 8
  %t0 = load ptr, ptr %v216, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v217, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.49"(ptr %v217, i32 1, i32 2)
  store i32 %t2, ptr %v219, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v219, align 4
  ret i32 %t3
}

define internal i32 @"lambda.50"(ptr %closure) {
L0:
  %v221 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v221, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = call i32 @"?take@@YAHHAEBH@Z"(i32 %t0, ptr @"?g@@3HA")
  ret i32 %t1
}

define dso_local i32 @"?c_42@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v221 = alloca ptr, align 8
  %v222 = alloca [4 x i8], align 4
  %v223 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v221, align 8
  %t0 = load ptr, ptr %v221, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v222, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.50"(ptr %v222)
  store i32 %t2, ptr %v223, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v223, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v225 = alloca i32, align 4
  store i32 0, ptr %v225, align 4
  %t0 = load i32, ptr %v225, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v225, align 4
  %t4 = load i32, ptr %v225, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v225, align 4
  %t8 = load i32, ptr %v225, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v225, align 4
  %t12 = load i32, ptr %v225, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v225, align 4
  %t16 = load i32, ptr %v225, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v225, align 4
  %t20 = load i32, ptr %v225, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v225, align 4
  %t24 = load i32, ptr %v225, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v225, align 4
  %t28 = load i32, ptr %v225, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v225, align 4
  %t32 = load i32, ptr %v225, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v225, align 4
  %t36 = load i32, ptr %v225, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v225, align 4
  %t40 = load i32, ptr %v225, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v225, align 4
  %t44 = load i32, ptr %v225, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v225, align 4
  %t48 = load i32, ptr %v225, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_13@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v225, align 4
  %t52 = load i32, ptr %v225, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_14@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v225, align 4
  %t56 = load i32, ptr %v225, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_15@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v225, align 4
  %t60 = load i32, ptr %v225, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_16@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v225, align 4
  %t64 = load i32, ptr %v225, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_17@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v225, align 4
  %t68 = load i32, ptr %v225, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_18@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v225, align 4
  %t72 = load i32, ptr %v225, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_19@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v225, align 4
  %t76 = load i32, ptr %v225, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c_20@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v225, align 4
  %t80 = load i32, ptr %v225, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?c_21@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v225, align 4
  %t84 = load i32, ptr %v225, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?c_22@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v225, align 4
  %t88 = load i32, ptr %v225, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?c_23@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v225, align 4
  %t92 = load i32, ptr %v225, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?c_24@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v225, align 4
  %t96 = load i32, ptr %v225, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?c_25@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v225, align 4
  %t100 = load i32, ptr %v225, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?c_26@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v225, align 4
  %t104 = load i32, ptr %v225, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c_27@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v225, align 4
  %t108 = load i32, ptr %v225, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?c_28@@YAHXZ"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v225, align 4
  %t112 = load i32, ptr %v225, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?c_29@@YAHXZ"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v225, align 4
  %t116 = load i32, ptr %v225, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"?c_30@@YAHXZ"()
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v225, align 4
  %t120 = load i32, ptr %v225, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"?c_31@@YAHXZ"()
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v225, align 4
  %t124 = load i32, ptr %v225, align 4
  %t125 = mul i32 %t124, 31
  %t126 = call i32 @"?c_32@@YAHXZ"()
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v225, align 4
  %t128 = load i32, ptr %v225, align 4
  %t129 = mul i32 %t128, 31
  %t130 = call i32 @"?c_33@@YAHXZ"()
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v225, align 4
  %t132 = load i32, ptr %v225, align 4
  %t133 = mul i32 %t132, 31
  %t134 = call i32 @"?c_34@@YAHXZ"()
  %t135 = add i32 %t133, %t134
  store i32 %t135, ptr %v225, align 4
  %t136 = load i32, ptr %v225, align 4
  %t137 = mul i32 %t136, 31
  %t138 = call i32 @"?c_35@@YAHXZ"()
  %t139 = add i32 %t137, %t138
  store i32 %t139, ptr %v225, align 4
  %t140 = load i32, ptr %v225, align 4
  %t141 = mul i32 %t140, 31
  %t142 = call i32 @"?c_36@@YAHXZ"()
  %t143 = add i32 %t141, %t142
  store i32 %t143, ptr %v225, align 4
  %t144 = load i32, ptr %v225, align 4
  %t145 = mul i32 %t144, 31
  %t146 = call i32 @"?c_37@@YAHXZ"()
  %t147 = add i32 %t145, %t146
  store i32 %t147, ptr %v225, align 4
  %t148 = load i32, ptr %v225, align 4
  %t149 = mul i32 %t148, 31
  %t150 = call i32 @"?c_38@@YAHXZ"()
  %t151 = add i32 %t149, %t150
  store i32 %t151, ptr %v225, align 4
  %t152 = load i32, ptr %v225, align 4
  %t153 = mul i32 %t152, 31
  %t154 = call i32 @"?c_39@@YAHXZ"()
  %t155 = add i32 %t153, %t154
  store i32 %t155, ptr %v225, align 4
  %t156 = load i32, ptr %v225, align 4
  %t157 = mul i32 %t156, 31
  %t158 = call i32 @"?c_40@@YAHXZ"()
  %t159 = add i32 %t157, %t158
  store i32 %t159, ptr %v225, align 4
  %t160 = load i32, ptr %v225, align 4
  %t161 = mul i32 %t160, 31
  %t162 = call i32 @"?c_41@@YAHXZ"()
  %t163 = add i32 %t161, %t162
  store i32 %t163, ptr %v225, align 4
  %t164 = load i32, ptr %v225, align 4
  %t165 = mul i32 %t164, 31
  %t166 = call i32 @"?c_42@@YAHXZ"()
  %t167 = add i32 %t165, %t166
  store i32 %t167, ptr %v225, align 4
  %t168 = load i32, ptr %v225, align 4
  %t169 = and i32 %t168, 2147483647
  ret i32 %t169
}

define linkonce_odr dso_local ptr @"??0Z@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v149 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v149, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v149, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Z@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?m@S@@QEBAHXZ" = comdat any

define internal i32 @"lambda.51"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v92, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$t1@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v92 = alloca ptr, align 8
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca i32, align 4
  store ptr @"?g@@3HA", ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v93, ptr align 4 %m0, i64 4, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t2 = call i32 @"lambda.51"(ptr %v93)
  store i32 %t2, ptr %v94, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t3 = load i32, ptr %v94, align 4
  ret i32 %t3
}

$"??$t1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Z@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v151 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v151, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v151, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Z@@QEAA@AEBU0@@Z" = comdat any

define internal i32 @"lambda.52"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v176 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v176, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?g@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?m@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v176 = alloca ptr, align 8
  %v177 = alloca [16 x i8], align 8
  %v178 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr @"?g@@3HA", ptr %v176, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v176, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v177, ptr align 8 %m0, i64 16, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t4 = call i32 @"lambda.52"(ptr %v177)
  store i32 %t4, ptr %v178, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t5 = load i32, ptr %v178, align 4
  ret i32 %t5
}

$"?m@H@@QEAAHXZ" = comdat any

define internal i32 @"lambda.53"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %v227 = alloca ptr, align 8
  %v228 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v184, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v227, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v228, align 8
  %t0 = load ptr, ptr %v227, align 8
  %t1 = load i32, ptr @"?g@@3HA", align 4
  %t2 = load i32, ptr %t0, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v228, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$t2@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v227 = alloca i32, align 4
  %v228 = alloca i32, align 4
  %v184 = alloca ptr, align 8
  %v185 = alloca [12 x i8], align 4
  %v186 = alloca i32, align 4
  store i32 %a0, ptr %v227, align 4
  store i32 %a1, ptr %v228, align 4
  store ptr @"?g@@3HA", ptr %v184, align 8
  %t0 = load ptr, ptr %v184, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v227, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load i32, ptr %v228, align 4
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v185, ptr align 4 %m0, i64 12, i1 false)
  store i32 9, ptr @"?g@@3HA", align 4
  %t6 = call i32 @"lambda.53"(ptr %v185)
  store i32 %t6, ptr %v186, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  %t7 = load i32, ptr %v186, align 4
  ret i32 %t7
}

$"??$t2@HH@@YAHHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.70.0" = internal global i32 2, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

