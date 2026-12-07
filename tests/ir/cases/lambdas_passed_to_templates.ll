target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?q1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  store i32 3, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"??$call@V<lambda_1>@?0??q1@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??q1@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?q2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"??$call2@V<lambda_1>@?0??q2@@YAHXZ@@@YAHAEBV<lambda_1>@?0??q2@@YAHXZ@H@Z"(ptr %v42, i32 4)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v45, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v45, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load i32, ptr %v50, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?q3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 8
  %v48 = alloca i32, align 4
  store i32 1, ptr %v45, align 4
  store ptr %v45, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"??$call@AEAV<lambda_1>@?0??q3@@YAHXZ@@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@@Z"(ptr %v46)
  store i32 %t0, ptr %v48, align 4
  %t1 = load i32, ptr %v48, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$both@AEAV<lambda_1>@?0??q3@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@AEBV<lambda_2>@?0??1@YAHXZ@@Z"(ptr %v46, ptr %m1)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal void @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v53, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = load i32, ptr %v54, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v53, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?q4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 10, ptr %v52, align 4
  store i32 0, ptr %v53, align 4
  store ptr %v53, ptr %m0, align 8
  call void @"??$each@V<lambda_1>@?0??q4@@YAHXZ@@@YAXH$$QEAV<lambda_1>@?0??q4@@YAHXZ@@Z"(i32 4, ptr %m0)
  %t0 = call i32 @"?sum@Acc@@QEAAHH@Z"(ptr %v52, i32 5)
  %t1 = load i32, ptr %v53, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?q1@@YAHXZ"()
  %t1 = call i32 @"?q2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?q3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?q4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??q1@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??q1@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 2)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??q1@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??q1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call2@V<lambda_1>@?0??q2@@YAHXZ@@@YAHAEBV<lambda_1>@?0??q2@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??$call2@V<lambda_1>@?0??q2@@YAHXZ@@@YAHAEBV<lambda_1>@?0??q2@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEAV<lambda_1>@?0??q3@@YAHXZ@@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 2)
  ret i32 %t1
}

$"??$call@AEAV<lambda_1>@?0??q3@@YAHXZ@@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@AEAV<lambda_1>@?0??q3@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@AEBV<lambda_2>@?0??1@YAHXZ@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v23, align 8
  %t4 = call i32 @"lambda.3"(ptr %t3, i32 1, i32 2)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@AEAV<lambda_1>@?0??q3@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@AEBV<lambda_2>@?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$each@V<lambda_1>@?0??q4@@YAHXZ@@@YAXH$$QEAV<lambda_1>@?0??q4@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  store i32 0, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %v31, align 4
  call void @"lambda.4"(ptr %t3, i32 %t4)
  br label %L3
L3:
  %t5 = load i32, ptr %v31, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v31, align 4
  br label %L1
L4:
  ret void
}

$"??$each@V<lambda_1>@?0??q4@@YAHXZ@@@YAXH$$QEAV<lambda_1>@?0??q4@@YAHXZ@@Z" = comdat any

define internal void @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?sum@Acc@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @"??$each@V<lambda_1>@?0??sum@Acc@@QEAAHH@Z@@@YAXH$$QEAV<lambda_1>@?0??sum@Acc@@QEAAHH@Z@@Z"(i32 %t0, ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?sum@Acc@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$each@V<lambda_1>@?0??sum@Acc@@QEAAHH@Z@@@YAXH$$QEAV<lambda_1>@?0??sum@Acc@@QEAAHH@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  store i32 0, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %v31, align 4
  call void @"lambda.5"(ptr %t3, i32 %t4)
  br label %L3
L3:
  %t5 = load i32, ptr %v31, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v31, align 4
  br label %L1
L4:
  ret void
}

$"??$each@V<lambda_1>@?0??sum@Acc@@QEAAHH@Z@@@YAXH$$QEAV<lambda_1>@?0??sum@Acc@@QEAAHH@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

