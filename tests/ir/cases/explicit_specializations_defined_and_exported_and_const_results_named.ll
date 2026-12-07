target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_enum@@3UUEnum@@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

define dso_local dllexport ptr @"??$StaticEnum@W4EColor@@@@YAPEAUUEnum@@XZ"() {
L0:
  ret ptr @"?g_enum@@3UUEnum@@A"
}

define dso_local i32 @"??$Twice@N@@YAHN@Z"(double %a0) {
L0:
  %v27 = alloca double, align 8
  store double %a0, ptr %v27, align 8
  %t0 = load double, ptr %v27, align 8
  %t1 = sitofp i32 3 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?Count@FVol@@QEBA?BHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 5, ptr %v43, align 4
  %t0 = call ptr @"??$StaticEnum@W4EColor@@@@YAPEAUUEnum@@XZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$Twice@N@@YAHN@Z"(double 0x4000000000000000)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?Count@FVol@@QEBA?BHXZ"(ptr %v43)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call ptr @"??$Owner@H@FVol@@QEBAPEAHH@Z"(ptr %v43, i32 1)
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local dllexport ptr @"??$Owner@H@FVol@@QEBAPEAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %t2, %L1 ], [ null, %L2 ]
  ret ptr %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

