target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport zeroext i1 @"?SpinBox@SlateIM@@YA_NAEAMHH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  store i32 %a2, ptr %v35, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = sitofp i32 %t2 to float
  %t4 = fcmp ogt float %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v33, align 8
  %t6 = load float, ptr %t5, align 4
  %t7 = load i32, ptr %v35, align 4
  %t8 = sitofp i32 %t7 to float
  %t9 = fcmp olt float %t6, %t8
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  ret i1 %t10
}

define dso_local dllexport zeroext i1 @"??$SpinBox@M@SlateIM@@YA_NAEAMAEBU?$FParams@M@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fcmp ogt float %t1, %t3
  ret i1 %t4
}

define dso_local dllexport zeroext i1 @"??$SpinBox@H@SlateIM@@YA_NAEAHAEBU?$FParams@H@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v44 = alloca float, align 4
  %v45 = alloca i32, align 4
  store float 0x4000000000000000, ptr %v44, align 4
  store i32 3, ptr %v45, align 4
  %t0 = call zeroext i1 @"?SpinBox@SlateIM@@YA_NAEAMHH@Z"(ptr %v44, i32 0, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store float 0x3FF0000000000000, ptr %m0, align 4
  %t1 = call zeroext i1 @"??$SpinBox@M@SlateIM@@YA_NAEAMAEBU?$FParams@M@@@Z"(ptr %v44, ptr %m0)
  %t2 = zext i1 %t0 to i32
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t5 = call zeroext i1 @"??$SpinBox@H@SlateIM@@YA_NAEAHAEBU?$FParams@H@@@Z"(ptr %v45, ptr %m1)
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

