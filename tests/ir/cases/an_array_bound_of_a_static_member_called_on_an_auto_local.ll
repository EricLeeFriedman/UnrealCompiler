target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?get@@YA?AU?$TD@$02$03@@XZ"(ptr sret([12 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [12 x i8], align 4
  %v22 = alloca [4 x float], align 4
  call void @"?get@@YA?AU?$TD@$02$03@@XZ"(ptr sret([12 x i8]) align 4 %v21)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 16, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v22, i64 %t1
  %t3 = sitofp i32 2 to float
  store float %t3, ptr %t2, align 4
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v22, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fptosi float %t7 to i32
  %t9 = trunc i64 16 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

