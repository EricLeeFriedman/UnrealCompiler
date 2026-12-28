target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHAEAY03$$CBM@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 1, %t5
  ret i32 %t6
}

define dso_local i32 @"?f@@YAHAEAY03$$CBI@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 2, %t4
  ret i32 %t5
}

define dso_local i32 @"?f@@YAHAEBUV4@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 3
}

define dso_local i32 @"?f@@YAHAEBUU4@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 4
}

define dso_local i32 @"?f@@YAHM@Z"(float %a0) {
L0:
  %v41 = alloca float, align 4
  store float %a0, ptr %v41, align 4
  ret i32 5
}

define dso_local i32 @"?g@@YAHI@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v43, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v43, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v43, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 12
  %t6 = load i32, ptr %v43, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = call i32 @"?f@@YAHAEAY03$$CBI@Z"(ptr %m0)
  ret i32 %t7
}

define dso_local i32 @"?h@@YAHM@Z"(float %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v45 = alloca float, align 4
  store float %a0, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  %t0 = load float, ptr %v45, align 4
  store float %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load float, ptr %v45, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load float, ptr %v45, align 4
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 12
  %t6 = load float, ptr %v45, align 4
  store float %t6, ptr %t5, align 4
  %t7 = call i32 @"?f@@YAHAEAY03$$CBM@Z"(ptr %m0)
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@@YAHI@Z"(i32 10)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?h@@YAHM@Z"(float 0x4000000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

