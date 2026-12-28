target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  call void @"??$set@UOuter@@PEQ1@UInner@@PEQ2@H@@YAXAEAUOuter@@HPEQ0@UInner@@PEQ1@H@Z"(ptr %v38, i32 7, i32 4, i32 0)
  %t1 = call i32 @"??$get@UOuter@@PEQ1@UInner@@PEQ2@H@@YAHAEAUOuter@@PEQ0@UInner@@PEQ1@H@Z"(ptr %v38, i32 4, i32 0)
  store i32 %t1, ptr %v39, align 4
  %t2 = call i32 @"??$get@UOuter@@PEQ1@H@@YAHAEAUOuter@@PEQ0@H@Z"(ptr %v38, i32 0)
  store i32 %t2, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 5, ptr %v41, align 4
  %t3 = call i32 @"??$through@UInner@@PEQ1@H@@YAHPEAUInner@@PEQ0@H@Z"(ptr %v41, i32 0)
  store i32 %t3, ptr %v42, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v40, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v42, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"??$set@UOuter@@PEQ1@UInner@@PEQ2@H@@YAXAEAUOuter@@HPEQ0@UInner@@PEQ1@H@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  store i32 %a2, ptr %v44, align 4
  store i32 %a3, ptr %v45, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %v44, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %v45, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 %t0, ptr %t7, align 4
  ret void
}

$"??$set@UOuter@@PEQ1@UInner@@PEQ2@H@@YAXAEAUOuter@@HPEQ0@UInner@@PEQ1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@UOuter@@PEQ1@UInner@@PEQ2@H@@YAHAEAUOuter@@PEQ0@UInner@@PEQ1@H@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v44, align 4
  store i32 %a2, ptr %v45, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %v44, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %v45, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"??$get@UOuter@@PEQ1@UInner@@PEQ2@H@@YAHAEAUOuter@@PEQ0@UInner@@PEQ1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@UOuter@@PEQ1@H@@YAHAEAUOuter@@PEQ0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %v44, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@UOuter@@PEQ1@H@@YAHAEAUOuter@@PEQ0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$through@UInner@@PEQ1@H@@YAHPEAUInner@@PEQ0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %v44, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$through@UInner@@PEQ1@H@@YAHPEAUInner@@PEQ0@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

