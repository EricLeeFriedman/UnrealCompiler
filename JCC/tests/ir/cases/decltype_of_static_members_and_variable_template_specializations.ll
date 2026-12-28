target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @"?v1@?$tr@HUP@@@@SA?BUow@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  call void @"?v2@?$tr@HUP@@@@SA?BUow@@XZ"(ptr sret([4 x i8]) align 4 %m1)
  %t1 = load i32, ptr %m1, align 4
  %t2 = add nsw i32 %t0, %t1
  call void @"?v3@?$tr3@H@@SA?BUow@@XZ"(ptr sret([4 x i8]) align 4 %m2)
  %t3 = load i32, ptr %m2, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 10, 1
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 100, 1
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"?v1@?$tr@HUP@@@@SA?BUow@@XZ"(ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 @"?x@P@@2Uow@@B", i64 4, i1 false)
  ret void
}

$"?v1@?$tr@HUP@@@@SA?BUow@@XZ" = comdat any

define linkonce_odr dso_local void @"?v2@?$tr@HUP@@@@SA?BUow@@XZ"(ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 @"??$sq@H@P@@2Uow@@B", i64 4, i1 false)
  ret void
}

$"?v2@?$tr@HUP@@@@SA?BUow@@XZ" = comdat any

define linkonce_odr dso_local void @"?v3@?$tr3@H@@SA?BUow@@XZ"(ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 @"??$gsq@H@@3Uow@@B", i64 4, i1 false)
  ret void
}

$"?v3@?$tr3@H@@SA?BUow@@XZ" = comdat any

$"?x@P@@2Uow@@B" = comdat any

@"?x@P@@2Uow@@B" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$sq@H@P@@2Uow@@B" = comdat any

@"??$sq@H@P@@2Uow@@B" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$gsq@H@@3Uow@@B" = comdat any

@"??$gsq@H@@3Uow@@B" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

