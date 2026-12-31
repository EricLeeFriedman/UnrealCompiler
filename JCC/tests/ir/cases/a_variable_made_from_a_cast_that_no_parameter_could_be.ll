target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v31 = alloca [8 x i8], align 8
  %v32 = alloca [8 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0W@@QEAA@P6AHH@Z@Z"(ptr %v31, ptr @"??$mul@$04@@YAHH@Z")
  %t1 = call ptr @"??0W@@QEAA@P6AHH@Z@Z"(ptr %v32, ptr @"??$mul@$06@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v37, ptr align 4 @"??$b@H@@3U?$B@H@@A", i64 4, i1 false)
  %t2 = load ptr, ptr %v31, align 8
  %t3 = call i32 %t2(i32 3)
  %t4 = load ptr, ptr %v32, align 8
  %t5 = call i32 %t4(i32 100)
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v37, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 6, ptr %m1, align 4
  %t9 = load i32, ptr %m1, align 4
  %t10 = call i32 @"?h@Q@?1??run@@YAHXZ@QEAAHU?$B@H@@@Z"(ptr %m0, i32 %t9)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$mul@$04@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

$"??$mul@$04@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0W@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mul@$06@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 7
  ret i32 %t1
}

$"??$mul@$06@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@Q@?1??run@@YAHXZ@QEAAHU?$B@H@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

$"?h@Q@?1??run@@YAHXZ@QEAAHU?$B@H@@@Z" = comdat any

$"??$b@H@@3U?$B@H@@A" = comdat any

@"??$b@H@@3U?$B@H@@A" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

