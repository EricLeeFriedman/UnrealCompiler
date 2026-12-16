target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cpo@@3UCpo@@B" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 5, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 7, ptr %v41, align 4
  %t0 = call i32 @"??$?RUFromQuiet@@@Cpo@@SAHAEBUFromQuiet@@@Z"(ptr %v40)
  %t1 = call i32 @"??$?RUFromLoud@@@Cpo@@SAHAEBUFromLoud@@@Z"(ptr %v41)
  %t2 = add nsw i32 %t0, %t1
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 %t6, 50
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$?RUFromQuiet@@@Cpo@@SAHAEBUFromQuiet@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  call void @"??BFromQuiet@@QEBA?AUTo@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 1, 10
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$?RUFromQuiet@@@Cpo@@SAHAEBUFromQuiet@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RUFromLoud@@@Cpo@@SAHAEBUFromLoud@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  call void @"??BFromLoud@@QEBA?AUTo@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 0, 10
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$?RUFromLoud@@@Cpo@@SAHAEBUFromLoud@@@Z" = comdat any

define linkonce_odr dso_local void @"??BFromQuiet@@QEBA?AUTo@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0To@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??BFromQuiet@@QEBA?AUTo@@XZ" = comdat any

define linkonce_odr dso_local void @"??BFromLoud@@QEBA?AUTo@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  %t3 = call ptr @"??0To@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??BFromLoud@@QEBA?AUTo@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0To@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0To@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

