target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = add nsw i32 %t0, 7
  %t2 = call i32 @"?sink@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@g1@?A0x74C3D617@@@@YAHV<lambda_1>@g1@?A0x74C3D617@@@Z"(i8 %t0)
  store i32 %t1, ptr @"?g1@@3HA", align 4
  ret void
}

@"?g1@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = add nsw i32 %t0, 8
  %t2 = call i32 @"?sink@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local void @"??__Eg2@@3HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@g2@@@@YAHV<lambda_1>@g2@@@Z"(i8 %t0)
  store i32 %t1, ptr @"?g2@@3HA", align 4
  ret void
}

$"??__Eg2@@3HA@@YAXXZ" = comdat any

$"?g2@@3HA" = comdat any

@"?g2@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?sink@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3HA", align 4
  %t4 = load i32, ptr @"?total@@3HA", align 4
  %t5 = and i32 %t4, 65535
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?sink@@YAHH@Z"(i32 %t6)
  ret i32 %t7
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v39, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = call i32 @"?sink@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?out@S@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call i32 @"??$call@V<lambda_1>@?1??out@S@@QEAAHH@Z@@@YAHV<lambda_1>@?1??out@S@@QEAAHH@Z@@Z"(ptr %m0)
  %t4 = load i32, ptr %v36, align 4
  store i32 %t4, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t5 = load i32, ptr %m2, align 4
  call void @"??$box@V<lambda_2>@?1??out@S@@QEAAHH@Z@@@YA?AU?$Box@V<lambda_2>@?1??out@S@@QEAAHH@Z@@@V<lambda_2>@?1??out@S@@QEAAHH@Z@@Z"(ptr sret([4 x i8]) align 4 %m4, i32 %t5)
  %t6 = call i32 @"?go@?$Box@V<lambda_2>@?1??out@S@@QEAAHH@Z@@@QEAAHXZ"(ptr %m4)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = load ptr, ptr %v40, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 1
  %t5 = call i32 @"?sink@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?1??plain@@YAHH@Z@@@YAHV<lambda_1>@?1??plain@@YAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t0, %t3
  %t5 = add nsw i32 %t4, 5
  %t6 = call i32 @"?sink@@YAHH@Z"(i32 %t5)
  ret i32 %t6
}

define dso_local i32 @"??$tm@D@@YAHD@Z"(i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v54 = alloca i8, align 1
  store i8 %a0, ptr %v54, align 1
  %t0 = load i8, ptr %v54, align 1
  store i8 %t0, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$call@V<lambda_1>@?1??tm@@YAHD@Z@@@YAHV<lambda_1>@?1??tm@@YAHD@Z@@Z"(i8 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = add nsw i32 %t0, 6
  %t2 = call i32 @"?sink@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i8 @"?ret@@YA@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v61, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v61, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v62, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?sink@@YAHH@Z"(i32 %t6)
  ret i32 %t7
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v59 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i32, ptr %v61, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  %t5 = call i32 @"??$call@V<lambda_1>@?1???R1?1??nest@@YAHH@Z@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??nest@@YAHH@Z@QEBA@H@Z@@Z"(i64 %t4)
  ret i32 %t5
}

define dso_local i32 @"?nest@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?1??nest@@YAHH@Z@@@YAHV<lambda_1>@?1??nest@@YAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v66, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v67, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?sink@@YAHH@Z"(i32 %t6)
  ret i32 %t7
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v63 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i32, ptr %v66, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  %t5 = call i32 @"??$call@V<lambda_2_8d2e32824d274ce3>@?1??gen@@YAHH@Z@@@YAHV<lambda_2_8d2e32824d274ce3>@?1??gen@@YAHH@Z@@Z"(i64 %t4)
  ret i32 %t5
}

define dso_local i32 @"?gen@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v63 = alloca i32, align 4
  %v65 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.10"(ptr %v65, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v65, i64 4, i1 false)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"??$call@V<lambda_1>@?1??gen@@YAHH@Z@@@YAHV<lambda_1>@?1??gen@@YAHH@Z@@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?with_class@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v72, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@UL@?1??with_class@@YAHH@Z@@@YAHUL@?1??with_class@@YAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?use@@YAHAEAUS@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = call i32 @"?in@S@@QEAAHH@Z"(ptr %t0, i32 1)
  %t2 = call i32 @"?inl@@YAHH@Z"(i32 2)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?st@@YAHH@Z"(i32 3)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"??$tm@H@@YAHH@Z"(i32 4)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i8 @"?ret@@YA@XZ"()
  store i8 %t8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t9 = load i8, ptr %m0, align 1
  %t10 = call i32 @"??$call@V<lambda_1>@?1??ret@@YA@XZ@@@YAHV<lambda_1>@?1??ret@@YA@XZ@@Z"(i8 %t9)
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?def@@YAHH@Z"(i32 %a0) {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  %t0 = load i32, ptr %v85, align 4
  ret i32 %t0
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = add nsw i32 %t0, 9
  %t2 = call i32 @"?sink@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = add nsw i32 %t0, 11
  %t2 = call i32 @"?sink@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?use2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v89 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@v@D@@@@YAHV<lambda_1>@v@D@@@Z"(i8 %t0)
  store i32 %t1, ptr %v89, align 4
  %t2 = load i32, ptr %v89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"??$call@V<lambda_0>@?1??def@@YAHH@Z@@@YAHV<lambda_0>@?1??def@@YAHH@Z@@Z"(i8 %t3)
  %t5 = call i32 @"?def@@YAHH@Z"(i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v91 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  store i32 3, ptr %v91, align 4
  %t0 = call i32 @"?use@@YAHAEAUS@@@Z"(ptr %v91)
  %t1 = call i32 @"?out@S@@QEAAHH@Z"(ptr %v91, i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?plain@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i32 1 to i8
  %t6 = call i32 @"??$tm@D@@YAHD@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?nest@@YAHH@Z"(i32 2)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?gen@@YAHH@Z"(i32 3)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?with_class@@YAHH@Z"(i32 4)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?use2@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr @"?g1@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr @"?g2@@3HA", align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define internal i32 @"??$call@V<lambda_1>@g1@?A0x74C3D617@@@@YAHV<lambda_1>@g1@?A0x74C3D617@@@Z"(i8 %a0) noinline {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  %t0 = call i32 @"lambda.0"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@g2@@@@YAHV<lambda_1>@g2@@@Z"(i8 %a0) noinline comdat {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  %t0 = call i32 @"lambda.1"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$call@V<lambda_1>@g2@@@@YAHV<lambda_1>@g2@@@Z" = comdat any

define internal i32 @"??$call@V<lambda_1>@?1??out@S@@QEAAHH@Z@@@YAHV<lambda_1>@?1??out@S@@QEAAHH@Z@@Z"(ptr %a0) noinline {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 1)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal void @"??$box@V<lambda_2>@?1??out@S@@QEAAHH@Z@@@YA?AU?$Box@V<lambda_2>@?1??out@S@@QEAAHH@Z@@@V<lambda_2>@?1??out@S@@QEAAHH@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v25, i64 4, i1 false)
  ret void
}

define internal i32 @"?go@?$Box@V<lambda_2>@?1??out@S@@QEAAHH@Z@@@QEAAHXZ"(ptr %this) noinline {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0, i32 2)
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_1>@?1??plain@@YAHH@Z@@@YAHV<lambda_1>@?1??plain@@YAHH@Z@@Z"(i32 %a0) noinline {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.4"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_1>@?1??tm@@YAHD@Z@@@YAHV<lambda_1>@?1??tm@@YAHD@Z@@Z"(i8 %a0) noinline {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  %t0 = call i32 @"lambda.5"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_1>@?1???R1?1??nest@@YAHH@Z@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??nest@@YAHH@Z@QEBA@H@Z@@Z"(i64 %a0) noinline {
L0:
  %v15 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.8"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_1>@?1??nest@@YAHH@Z@@@YAHV<lambda_1>@?1??nest@@YAHH@Z@@Z"(i32 %a0) noinline {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.7"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_2_8d2e32824d274ce3>@?1??gen@@YAHH@Z@@@YAHV<lambda_2_8d2e32824d274ce3>@?1??gen@@YAHH@Z@@Z"(i64 %a0) noinline {
L0:
  %v15 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.11"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_1>@?1??gen@@YAHH@Z@@@YAHV<lambda_1>@?1??gen@@YAHH@Z@@Z"(i32 %a0) noinline {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.10"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$call@UL@?1??with_class@@YAHH@Z@@@YAHUL@?1??with_class@@YAHH@Z@@Z"(i32 %a0) noinline {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"??RL@?1??with_class@@YAHH@Z@QEAAHH@Z"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 10
  %t5 = call i32 @"?sink@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?in@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?1??in@S@@QEAAHH@Z@@@YAHV<lambda_1>@?1??in@S@@QEAAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

$"?in@S@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 2
  %t5 = call i32 @"?sink@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?inl@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?1??inl@@YAHH@Z@@@YAHV<lambda_1>@?1??inl@@YAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

$"?inl@@YAHH@Z" = comdat any

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v46, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 3
  %t5 = call i32 @"?sink@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

define internal i32 @"?st@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?1??st@?A0x74C3D617@@YAHH@Z@@@YAHV<lambda_1>@?1??st@?A0x74C3D617@@YAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 4
  %t5 = call i32 @"?sink@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$tm@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$call@V<lambda_1>@?1???$tm@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tm@H@@YAHH@Z@@Z"(i32 %t1)
  ret i32 %t2
}

$"??$tm@H@@YAHH@Z" = comdat any

define internal i32 @"??$call@V<lambda_1>@?1??ret@@YA@XZ@@@YAHV<lambda_1>@?1??ret@@YA@XZ@@Z"(i8 %a0) noinline {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  %t0 = call i32 @"lambda.6"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@v@D@@@@YAHV<lambda_1>@v@D@@@Z"(i8 %a0) noinline comdat {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  %t0 = call i32 @"lambda.12"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$call@V<lambda_1>@v@D@@@@YAHV<lambda_1>@v@D@@@Z" = comdat any

define internal i32 @"??$call@V<lambda_0>@?1??def@@YAHH@Z@@@YAHV<lambda_0>@?1??def@@YAHH@Z@@Z"(i8 %a0) noinline {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  %t0 = call i32 @"lambda.13"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??RL@?1??with_class@@YAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?sink@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1??in@S@@QEAAHH@Z@@@YAHV<lambda_1>@?1??in@S@@QEAAHH@Z@@Z"(i32 %a0) noinline comdat {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.14"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$call@V<lambda_1>@?1??in@S@@QEAAHH@Z@@@YAHV<lambda_1>@?1??in@S@@QEAAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1??inl@@YAHH@Z@@@YAHV<lambda_1>@?1??inl@@YAHH@Z@@Z"(i32 %a0) noinline comdat {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.15"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$call@V<lambda_1>@?1??inl@@YAHH@Z@@@YAHV<lambda_1>@?1??inl@@YAHH@Z@@Z" = comdat any

define internal i32 @"??$call@V<lambda_1>@?1??st@?A0x74C3D617@@YAHH@Z@@@YAHV<lambda_1>@?1??st@?A0x74C3D617@@YAHH@Z@@Z"(i32 %a0) noinline {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.16"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1???$tm@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tm@H@@YAHH@Z@@Z"(i32 %a0) noinline comdat {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"lambda.17"(ptr %v15, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$call@V<lambda_1>@?1???$tm@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tm@H@@YAHH@Z@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Eg2@@3HA@@YAXXZ", ptr @"?g2@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?g2@@3HA"], section "llvm.metadata"

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

