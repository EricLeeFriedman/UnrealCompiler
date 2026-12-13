target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?use1@@YAXXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"??$Fill@U?$It@H@N@@@@YAXU?$It@H@N@@0_N@Z"(i64 %t0, i64 %t1, i1 zeroext true)
  ret void
}

define dso_local void @"?use2@@YAXXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"??$Fill@U?$It@H@N@@@@YAXU?$It@H@N@@0_N@Z"(i64 %t0, i64 %t1, i1 zeroext true)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?use1@@YAXXZ"()
  call void @"?use2@@YAXXZ"()
  ret i32 1
}

define linkonce_odr dso_local void @"??$Fill@U?$It@H@N@@@@YAXU?$It@H@N@@0_N@Z"(i64 %a0, i64 %a1, i1 zeroext %a2) comdat {
L0:
  %v25 = alloca [8 x i8], align 8
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca i8, align 1
  store i64 %a0, ptr %v25, align 8
  store i64 %a1, ptr %v26, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v27, align 1
  ret void
}

$"??$Fill@U?$It@H@N@@@@YAXU?$It@H@N@@0_N@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

