target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHXZ"() comdat {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %t0 = call i32 @"?now@hrc@@SA?AUtp@1@XZ"()
  store i32 %t0, ptr %v28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %v28, i64 4, i1 false)
  store ptr %v28, ptr %v30, align 8
  store ptr %v28, ptr %v31, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v31, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$f@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?now@hrc@@SA?AUtp@1@XZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"?now@hrc@@SA?AUtp@1@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

