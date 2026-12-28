target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 5, ptr %v26, align 4
  call void @"??$?BUOut@@@Src@@QEGBA?AUOut@@XZ"(ptr %v26, ptr sret([4 x i8]) align 4 %v27)
  call void @"??$?BUOut@@@Src@@QEHAA?AUOut@@XZ"(ptr %v26, ptr sret([4 x i8]) align 4 %v28)
  %t0 = load i32, ptr %v27, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$?BUOut@@@Src@@QEGBA?AUOut@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  store i32 1, ptr %v23, align 4
  ret void
}

$"??$?BUOut@@@Src@@QEGBA?AUOut@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUOut@@@Src@@QEHAA?AUOut@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 2, ptr %v24, align 4
  ret void
}

$"??$?BUOut@@@Src@@QEHAA?AUOut@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

