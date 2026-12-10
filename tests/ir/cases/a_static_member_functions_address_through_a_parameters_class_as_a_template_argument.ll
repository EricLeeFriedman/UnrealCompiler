target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$creates@UA@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$creates@UB@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$through@UA@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$creates@UA@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?Create@A@@SA?AUMeta@@XZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$creates@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$creates@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$creates@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$through@UA@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$call@$1?Create@A@@SA?AUMeta@@XZ@@YAHXZ"()
  ret i32 %t0
}

$"??$through@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Create@A@@SA?AUMeta@@XZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"?Create@A@@SA?AUMeta@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$1?Create@A@@SA?AUMeta@@XZ@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?Create@A@@SA?AUMeta@@XZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$call@$1?Create@A@@SA?AUMeta@@XZ@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

