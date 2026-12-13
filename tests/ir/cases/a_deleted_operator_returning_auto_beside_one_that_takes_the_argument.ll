target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"??0FSpan@@QEAA@_J@Z"(ptr %v27, i64 %t0)
  %t2 = call i64 @"?Now@FTime@@SA?AU1@XZ"()
  store i64 %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v27, i64 8, i1 false)
  %t3 = load i64, ptr %m1, align 8
  call void @"??HFTime@@QEBA?AU0@UFSpan@@@Z"(ptr %m0, ptr sret([8 x i8]) align 8 %v28, i64 %t3)
  %t4 = load i64, ptr %v28, align 8
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0FSpan@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v14, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FSpan@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local i64 @"?Now@FTime@@SA?AU1@XZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = sext i32 5 to i64
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?Now@FTime@@SA?AU1@XZ" = comdat any

define linkonce_odr dso_local void @"??HFTime@@QEBA?AU0@UFSpan@@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load i64, ptr %v24, align 8
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr %ret, align 8
  ret void
}

$"??HFTime@@QEBA?AU0@UFSpan@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

