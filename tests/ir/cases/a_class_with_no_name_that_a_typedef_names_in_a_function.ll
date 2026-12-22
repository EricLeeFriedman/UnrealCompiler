target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v31, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$f@UB@?1??one@@YAHXZ@@@YAHUB@?1??one@@YAHXZ@@Z"(i32 %t0)
  %t2 = load i32, ptr %v32, align 4
  %t3 = call i32 @"??$f@W4E@?1??one@@YAHXZ@@@YAHW4E@?1??one@@YAHXZ@@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v33, i64 4, i1 false)
  %t5 = load i32, ptr %m1, align 4
  %t6 = call i32 @"??$f@TU@?1??one@@YAHXZ@@@YAHTU@?1??one@@YAHXZ@@Z"(i32 %t5)
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v34, i64 4, i1 false)
  %t8 = load i32, ptr %m2, align 4
  %t9 = call i32 @"??$f@UGlobal@@@@YAHUGlobal@@@Z"(i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$f@W4GlobalEnum@@@@YAHW4GlobalEnum@@@Z"(i32 0)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHXZ"()
  %t1 = call i32 @"??$two@H@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$f@UB@?1??one@@YAHXZ@@@YAHUB@?1??one@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@UB@?1??one@@YAHXZ@@@YAHUB@?1??one@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@W4E@?1??one@@YAHXZ@@@YAHW4E@?1??one@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@W4E@?1??one@@YAHXZ@@@YAHW4E@?1??one@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@TU@?1??one@@YAHXZ@@@YAHTU@?1??one@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@TU@?1??one@@YAHXZ@@@YAHTU@?1??one@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UGlobal@@@@YAHUGlobal@@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@UGlobal@@@@YAHUGlobal@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@W4GlobalEnum@@@@YAHW4GlobalEnum@@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@W4GlobalEnum@@@@YAHW4GlobalEnum@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v42, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$f@UInner@?1???$two@H@@YAHH@Z@@@YAHUInner@?1???$two@H@@YAHH@Z@@Z"(i32 %t0)
  %t2 = load i32, ptr %v36, align 4
  %t3 = call i32 @"??$f@H@@YAHH@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$two@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UInner@?1???$two@H@@YAHH@Z@@@YAHUInner@?1???$two@H@@YAHH@Z@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@UInner@?1???$two@H@@YAHH@Z@@@YAHUInner@?1???$two@H@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$f@H@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

