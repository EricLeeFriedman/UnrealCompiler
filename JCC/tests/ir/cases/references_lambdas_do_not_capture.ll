target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sm@D@@2HA" = dso_local global i32 4, align 4

@"?sp@D@@2UP@@A" = dso_local global [8 x i8] c"\05\00\00\00\06\00\00\00", align 4

@"?g@@3HA" = dso_local global i32 5, align 4

@"?gp@@3UP@@A" = dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@"?ga@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?gd@@3UD@@A" = dso_local global <{ [24 x i8], ptr }> <{ [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00", ptr @"?g@@3HA" }>, align 8

define dso_local i32 @"?fn@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local ptr @"?given@@YAAEAHXZ"() {
L0:
  ret ptr @"?g@@3HA"
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = call i32 @"?fn@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v39 = alloca ptr, align 8
  store ptr @"?fn@@YAHH@Z", ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_0@@YAHXZ@@@YAHV<lambda_1>@?1??c_0@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr @"?sm@D@@2HA", align 4
  %t1 = load i32, ptr %v43, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  store ptr @"?sm@D@@2HA", ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_1@@YAHXZ@@@YAHV<lambda_1>@?1??c_1@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr getelementptr inbounds (i8, ptr @"?gd@@3UD@@A", i64 12), align 4
  %t1 = load i32, ptr %v46, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v45 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?gd@@3UD@@A", i64 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$size@V<lambda_1>@?1??c_2@@YAHXZ@@@YAHV<lambda_1>@?1??c_2@@YAHXZ@@Z"(i8 %t4)
  ret i32 %t5
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v49, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v48 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?gd@@3UD@@A", i64 24
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v48, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call i32 @"??$size@V<lambda_1>@?1??c_3@@YAHXZ@@@YAHV<lambda_1>@?1??c_3@@YAHXZ@@Z"(i32 %t4)
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = call i32 @"?sum@P@@QEBAHXZ"(ptr @"?sp@D@@2UP@@A")
  %t1 = load i32, ptr @"?sp@D@@2UP@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v52, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v51 = alloca ptr, align 8
  store ptr @"?sp@D@@2UP@@A", ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_4@@YAHXZ@@@YAHV<lambda_1>@?1??c_4@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  store i32 0, ptr %v56, align 4
  store ptr @"?ga@@3PAHA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?ga@@3PAHA", i64 12
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v57, align 4
  %t6 = load i32, ptr %v57, align 4
  %t7 = load i32, ptr %v56, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v56, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store ptr %t10, ptr %m0, align 8
  br label %L1
L4:
  %t11 = load i32, ptr %v56, align 4
  %t12 = load i32, ptr %v55, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v54 = alloca ptr, align 8
  store ptr @"?ga@@3PAHA", ptr %v54, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = load i32, ptr %v60, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v59 = alloca ptr, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = sitofp i32 %t0 to double
  store double %t1, ptr %m0, align 8
  store ptr %m0, ptr %v59, align 8
  %t2 = load ptr, ptr %v59, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"??$size@V<lambda_1>@?1??c_6@@YAHXZ@@@YAHV<lambda_1>@?1??c_6@@YAHXZ@@Z"(i64 %t4)
  ret i32 %t5
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.str.0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load i32, ptr %v63, align 4
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v62 = alloca ptr, align 8
  store ptr @.str.0, ptr %v62, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_7@@YAHXZ@@@YAHV<lambda_1>@?1??c_7@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr @"?gp@@3UP@@A", align 4
  %t1 = load i32, ptr %v67, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr @"?gp@@3UP@@A", ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  store ptr %t0, ptr %v66, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$size@V<lambda_1>@?1??c_8@@YAHXZ@@@YAHV<lambda_1>@?1??c_8@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v72, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v69 = alloca ptr, align 8
  %v70 = alloca [1 x i8], align 1
  store ptr @"?g@@3HA", ptr %v69, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v70, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v70, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_9@@YAHXZ@@@YAHV<lambda_1>@?1??c_9@@YAHXZ@@Z"(i8 %t0)
  %t2 = call i32 @"lambda.10"(ptr %v70, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca [4 x i8], align 4
  store ptr @"?g@@3HA", ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v75, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v75, i64 4, i1 false)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"??$size@V<lambda_1>@?1??c_10@@YAHXZ@@@YAHV<lambda_1>@?1??c_10@@YAHXZ@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v78 = alloca ptr, align 8
  store ptr @"?g@@3HA", ptr %v78, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"?g@@3HA", ptr %m0, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = call i32 @"?m@L@?1??c_11@@YAHXZ@QEAAHH@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?s@L@?1??c_11@@YAHXZ@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  store i32 %a0, ptr %v87, align 4
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v87, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v86 = alloca ptr, align 8
  %t0 = call ptr @"?given@@YAAEAHXZ"()
  store ptr %t0, ptr %v86, align 8
  %t1 = load ptr, ptr %v86, align 8
  store ptr %t1, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call i32 @"??$size@V<lambda_1>@?1??c_12@@YAHXZ@@@YAHV<lambda_1>@?1??c_12@@YAHXZ@@Z"(i64 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v89 = alloca ptr, align 8
  %v90 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v89, align 8
  store i32 %a0, ptr %v90, align 4
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v90, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v89 = alloca ptr, align 8
  store ptr @"?g@@3HA", ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$size@V<lambda_1>@?1??c_13@@YAHXZ@@@YAHV<lambda_1>@?1??c_13@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$of@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$of@D@@YAHD@Z"(i8 97)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v101 = alloca ptr, align 8
  %v102 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v101, align 8
  store i32 %a0, ptr %v102, align 4
  %t0 = load ptr, ptr %v101, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v102, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v100 = alloca i32, align 4
  %v101 = alloca ptr, align 8
  store i32 3, ptr %v100, align 4
  store ptr %v100, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$size@V<lambda_1>@?1??c_15@@YAHXZ@@@YAHV<lambda_1>@?1??c_15@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v104 = alloca i32, align 4
  store i32 0, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v104, align 4
  %t4 = load i32, ptr %v104, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v104, align 4
  %t8 = load i32, ptr %v104, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v104, align 4
  %t12 = load i32, ptr %v104, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v104, align 4
  %t16 = load i32, ptr %v104, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v104, align 4
  %t20 = load i32, ptr %v104, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v104, align 4
  %t24 = load i32, ptr %v104, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v104, align 4
  %t28 = load i32, ptr %v104, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v104, align 4
  %t32 = load i32, ptr %v104, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v104, align 4
  %t36 = load i32, ptr %v104, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v104, align 4
  %t40 = load i32, ptr %v104, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v104, align 4
  %t44 = load i32, ptr %v104, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v104, align 4
  %t48 = load i32, ptr %v104, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v104, align 4
  %t52 = load i32, ptr %v104, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v104, align 4
  %t56 = load i32, ptr %v104, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v104, align 4
  %t60 = load i32, ptr %v104, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v104, align 4
  %t64 = load i32, ptr %v104, align 4
  %t65 = and i32 %t64, 2147483647
  ret i32 %t65
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_0@@YAHXZ@@@YAHV<lambda_1>@?1??c_0@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.0"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_0@@YAHXZ@@@YAHV<lambda_1>@?1??c_0@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_1@@YAHXZ@@@YAHV<lambda_1>@?1??c_1@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.1"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_1@@YAHXZ@@@YAHV<lambda_1>@?1??c_1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_2@@YAHXZ@@@YAHV<lambda_1>@?1??c_2@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.2"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_2@@YAHXZ@@@YAHV<lambda_1>@?1??c_2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_3@@YAHXZ@@@YAHV<lambda_1>@?1??c_3@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.3"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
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

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_4@@YAHXZ@@@YAHV<lambda_1>@?1??c_4@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.4"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_4@@YAHXZ@@@YAHV<lambda_1>@?1??c_4@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.5"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_6@@YAHXZ@@@YAHV<lambda_1>@?1??c_6@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.6"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_6@@YAHXZ@@@YAHV<lambda_1>@?1??c_6@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_7@@YAHXZ@@@YAHV<lambda_1>@?1??c_7@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.7"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_7@@YAHXZ@@@YAHV<lambda_1>@?1??c_7@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_8@@YAHXZ@@@YAHV<lambda_1>@?1??c_8@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.8"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_8@@YAHXZ@@@YAHV<lambda_1>@?1??c_8@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = load i32, ptr %v72, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_9@@YAHXZ@@@YAHV<lambda_1>@?1??c_9@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.15"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_9@@YAHXZ@@@YAHV<lambda_1>@?1??c_9@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_10@@YAHXZ@@@YAHV<lambda_1>@?1??c_10@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.11"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_10@@YAHXZ@@@YAHV<lambda_1>@?1??c_10@@YAHXZ@@Z" = comdat any

define internal i32 @"?m@L@?1??c_11@@YAHXZ@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v82, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"?s@L@?1??c_11@@YAHXZ@SAHXZ"() {
L0:
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_12@@YAHXZ@@@YAHV<lambda_1>@?1??c_12@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.12"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_12@@YAHXZ@@@YAHV<lambda_1>@?1??c_12@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_13@@YAHXZ@@@YAHV<lambda_1>@?1??c_13@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.13"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_13@@YAHXZ@@@YAHV<lambda_1>@?1??c_13@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  %v96 = alloca ptr, align 8
  store i32 %a0, ptr %v92, align 4
  store ptr @"?t@?1???$of@H@@YAHH@Z@4HA", ptr %v96, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1???$of@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$of@H@@YAHH@Z@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$of@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v92 = alloca i8, align 1
  %v96 = alloca ptr, align 8
  store i8 %a0, ptr %v92, align 1
  store ptr @"?t@?1???$of@D@@YAHD@Z@4DA", ptr %v96, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1???$of@D@@YAHD@Z@@@YAHV<lambda_1>@?1???$of@D@@YAHD@Z@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$of@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_15@@YAHXZ@@@YAHV<lambda_1>@?1??c_15@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.14"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_15@@YAHXZ@@@YAHV<lambda_1>@?1??c_15@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  %t0 = load i32, ptr @"?t@?1???$of@H@@YAHH@Z@4HA", align 4
  %t1 = load i32, ptr %v97, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1???$of@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$of@H@@YAHH@Z@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.18"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1???$of@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$of@H@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  %t0 = load i8, ptr @"?t@?1???$of@D@@YAHD@Z@4DA", align 1
  %t1 = load i32, ptr %v97, align 4
  %t2 = sext i8 %t0 to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1???$of@D@@YAHD@Z@@@YAHV<lambda_1>@?1???$of@D@@YAHD@Z@@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.19"(ptr %v26, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1???$of@D@@YAHD@Z@@@YAHV<lambda_1>@?1???$of@D@@YAHD@Z@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

$"?t@?1???$of@H@@YAHH@Z@4HA" = comdat any

@"?t@?1???$of@H@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?t@?1???$of@D@@YAHD@Z@4DA" = comdat any

@"?t@?1???$of@D@@YAHD@Z@4DA" = linkonce_odr dso_local global i8 3, comdat, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

