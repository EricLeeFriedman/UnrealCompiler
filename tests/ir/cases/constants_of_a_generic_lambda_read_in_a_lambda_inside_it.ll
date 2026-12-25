target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define internal void @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v21 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v23)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v24, align 1
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"??$cl@V<lambda_2_3bd59637b0f693d3>@?1??h1@@YAHXZ@@@YAHV<lambda_2_3bd59637b0f693d3>@?1??h1@@YAHXZ@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v21, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define internal void @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v21 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v23)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v24, align 1
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"??$cl@V<lambda_2_97cd7602386a21e1>@?1??h1@@YAHXZ@@@YAHV<lambda_2_97cd7602386a21e1>@?1??h1@@YAHXZ@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v21, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?h1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v21 = alloca i32, align 4
  %v22 = alloca [8 x i8], align 8
  store i32 0, ptr %v21, align 4
  store ptr %v21, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.1"(ptr %v22, i8 %t0)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.3"(ptr %v22, i8 %t1)
  %t2 = load i32, ptr %v21, align 4
  ret i32 %t2
}

define internal void @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i8 %a0, ptr %v30, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v30)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v31, align 4
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"??$cl@V<lambda_2_3bd59637b0f693d3>@?1??h2@@YAHXZ@@@YAHV<lambda_2_3bd59637b0f693d3>@?1??h2@@YAHXZ@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v28, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i8 %a0, ptr %v30, align 1
  %t0 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v30)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v31, align 4
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"??$cl@V<lambda_2_97cd7602386a21e1>@?1??h2@@YAHXZ@@@YAHV<lambda_2_97cd7602386a21e1>@?1??h2@@YAHXZ@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v28, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?h2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  %v29 = alloca [8 x i8], align 8
  store i32 0, ptr %v28, align 4
  store ptr %v28, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v29, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.6"(ptr %v29, i8 %t0)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.8"(ptr %v29, i8 %t1)
  %t2 = load i32, ptr %v28, align 4
  ret i32 %t2
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 5, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = load i32, ptr %v40, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"lambda.11"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca ptr, align 8
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  %v39 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  store i8 %a0, ptr %v37, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v37)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v38, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.13"(ptr %v39, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v35, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 6, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = load i32, ptr %v40, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"lambda.14"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca ptr, align 8
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  %v39 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  store i8 %a0, ptr %v37, align 1
  %t0 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v37)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v38, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.16"(ptr %v39, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v35, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?h3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %v36 = alloca [8 x i8], align 8
  store i32 0, ptr %v35, align 4
  store ptr %v35, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.11"(ptr %v36, i8 %t0)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.14"(ptr %v36, i8 %t1)
  %t2 = load i32, ptr %v35, align 4
  ret i32 %t2
}

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v49, align 4
  %t2 = load i32, ptr %v49, align 4
  %t3 = load i32, ptr %v48, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.18"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca i32, align 4
  %v47 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  store i8 %a0, ptr %v45, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v45)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v46, align 4
  store ptr %v46, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.20"(ptr %v47, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v43, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v49, align 4
  %t2 = load i32, ptr %v49, align 4
  %t3 = load i32, ptr %v48, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.21"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca i32, align 4
  %v47 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  store i8 %a0, ptr %v45, align 1
  %t0 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v45)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v46, align 4
  store ptr %v46, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.23"(ptr %v47, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v43, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?h4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  %v44 = alloca [8 x i8], align 8
  store i32 0, ptr %v43, align 4
  store ptr %v43, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.18"(ptr %v44, i8 %t0)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.21"(ptr %v44, i8 %t1)
  %t2 = load i32, ptr %v43, align 4
  ret i32 %t2
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 5, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load i32, ptr %v56, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.25"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca ptr, align 8
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca i32, align 4
  %v55 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v51, align 8
  store i8 %a0, ptr %v53, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v53)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v54, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v55, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load ptr, ptr %v51, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.27"(ptr %v55, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v51, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 6, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load i32, ptr %v56, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.28"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca ptr, align 8
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca i32, align 4
  %v55 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v51, align 8
  store i8 %a0, ptr %v53, align 1
  %t0 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v53)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v54, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v55, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load ptr, ptr %v51, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.30"(ptr %v55, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v51, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?h5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  store i32 0, ptr %v51, align 4
  store ptr %v51, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v52, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.25"(ptr %v52, i8 %t0)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.28"(ptr %v52, i8 %t1)
  %t2 = load i32, ptr %v51, align 4
  ret i32 %t2
}

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  %v64 = alloca i32, align 4
  store i32 5, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

define internal void @"lambda.32"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v59 = alloca ptr, align 8
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  %v63 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v59, align 8
  store i8 %a0, ptr %v61, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v61)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v62, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load ptr, ptr %v59, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.33"(ptr %v63)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v59, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define internal i32 @"lambda.35"(ptr %closure) {
L0:
  %v64 = alloca i32, align 4
  store i32 6, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

define internal void @"lambda.34"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v59 = alloca ptr, align 8
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  %v63 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v59, align 8
  store i8 %a0, ptr %v61, align 1
  %t0 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v61)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v62, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load ptr, ptr %v59, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.35"(ptr %v63)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v59, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?h6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v59 = alloca i32, align 4
  %v60 = alloca [8 x i8], align 8
  store i32 0, ptr %v59, align 4
  store ptr %v59, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.32"(ptr %v60, i8 %t0)
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.34"(ptr %v60, i8 %t1)
  %t2 = load i32, ptr %v59, align 4
  ret i32 %t2
}

define internal i32 @"lambda.38"(ptr %closure, i32 %a0) {
L0:
  %v69 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v69, align 8
  store i32 %a0, ptr %v71, align 4
  %t0 = load ptr, ptr %v69, align 8
  store ptr %t0, ptr %v72, align 8
  %t1 = load ptr, ptr %v72, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v71, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.37"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v66 = alloca ptr, align 8
  %v68 = alloca [1 x i8], align 1
  %v69 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v66, align 8
  store i8 %a0, ptr %v68, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v68)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v69, align 4
  store ptr %v69, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v70, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.38"(ptr %v70, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v66, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?h7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v66 = alloca i32, align 4
  %v67 = alloca [8 x i8], align 8
  store i32 0, ptr %v66, align 4
  store ptr %v66, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v67, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.37"(ptr %v67, i8 %t0)
  %t1 = load i32, ptr %v66, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??B?$IC@$00@@QEBA_NXZ" = comdat any

define internal i32 @"lambda.39"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = load i8, ptr %v26, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define internal i32 @"lambda.40"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = load i8, ptr %v26, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$cl@V<lambda_2_3bd59637b0f693d3>@?1??h1@@YAHXZ@@@YAHV<lambda_2_3bd59637b0f693d3>@?1??h1@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"lambda.39"(ptr %v17, i8 %t0)
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"lambda.40"(ptr %v17, i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$cl@V<lambda_2_3bd59637b0f693d3>@?1??h1@@YAHXZ@@@YAHV<lambda_2_3bd59637b0f693d3>@?1??h1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??B?$IC@$0A@@@QEBA_NXZ" = comdat any

define internal i32 @"lambda.41"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = load i8, ptr %v26, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define internal i32 @"lambda.42"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = load i8, ptr %v26, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$cl@V<lambda_2_97cd7602386a21e1>@?1??h1@@YAHXZ@@@YAHV<lambda_2_97cd7602386a21e1>@?1??h1@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"lambda.41"(ptr %v17, i8 %t0)
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"lambda.42"(ptr %v17, i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$cl@V<lambda_2_97cd7602386a21e1>@?1??h1@@YAHXZ@@@YAHV<lambda_2_97cd7602386a21e1>@?1??h1@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.43"(ptr %closure, i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i8 %a0, ptr %v32, align 1
  store i32 5, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v32)
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.44"(ptr %closure, i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i8 %a0, ptr %v32, align 1
  store i32 5, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v32)
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$cl@V<lambda_2_3bd59637b0f693d3>@?1??h2@@YAHXZ@@@YAHV<lambda_2_3bd59637b0f693d3>@?1??h2@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"lambda.43"(ptr %v17, i8 %t0)
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"lambda.44"(ptr %v17, i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$cl@V<lambda_2_3bd59637b0f693d3>@?1??h2@@YAHXZ@@@YAHV<lambda_2_3bd59637b0f693d3>@?1??h2@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.45"(ptr %closure, i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i8 %a0, ptr %v32, align 1
  store i32 6, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v32)
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.46"(ptr %closure, i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i8 %a0, ptr %v32, align 1
  store i32 6, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = call zeroext i1 @"??B?$IC@$0A@@@QEBA_NXZ"(ptr %v32)
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$cl@V<lambda_2_97cd7602386a21e1>@?1??h2@@YAHXZ@@@YAHV<lambda_2_97cd7602386a21e1>@?1??h2@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"lambda.45"(ptr %v17, i8 %t0)
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"lambda.46"(ptr %v17, i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$cl@V<lambda_2_97cd7602386a21e1>@?1??h2@@YAHXZ@@@YAHV<lambda_2_97cd7602386a21e1>@?1??h2@@YAHXZ@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?h1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?h2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?h3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?h4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?h5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?h6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?h7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v74, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

