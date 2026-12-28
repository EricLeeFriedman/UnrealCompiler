target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport zeroext i1 @"??$Spin@M@IM@@YA_NAEAMAEBU?$Params@M@0@@Z"(ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fcmp ogt float %t1, %t3
  ret i1 %t4
}

define dso_local dllexport zeroext i1 @"??$Spin@H@IM@@YA_NAEAHAEBU?$Params@H@0@@Z"(ptr %a0, ptr %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v40 = alloca float, align 4
  %v41 = alloca i32, align 4
  store float 0x4000000000000000, ptr %v40, align 4
  store i32 3, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store float 0x3FF0000000000000, ptr %m0, align 4
  %t0 = call zeroext i1 @"??$Spin@M@IM@@YA_NAEAMAEBU?$Params@M@0@@Z"(ptr %v40, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  %t1 = call zeroext i1 @"??$Spin@H@IM@@YA_NAEAHAEBU?$Params@H@0@@Z"(ptr %v41, ptr %m1)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t6 = call zeroext i1 @"??$Spin@H@IM@@YA_NAEAHAEBU?$Params@H@0@@Z"(ptr %v41, ptr %m2)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

