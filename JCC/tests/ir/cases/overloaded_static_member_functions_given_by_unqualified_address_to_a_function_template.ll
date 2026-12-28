target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Extend@Ext@@SAXPEAUMenu@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local void @"?Extend@Ext@@SAXAEAUSection@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

define dso_local i32 @"?Run@Ext@@SAHXZ"() {
L0:
  %v55 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call i64 @"??$CreateStatic@$$V@?$Delegate@$$A6AXPEAUMenu@@@Z@@SA?AU0@P6AXPEAUMenu@@@Z@Z"(ptr @"?Extend@Ext@@SAXPEAUMenu@@@Z")
  store i64 %t0, ptr %v55, align 8
  %t1 = call i64 @"??$CreateStatic@$$V@?$Delegate@$$A6AXAEAUSection@@H@Z@@SA?AU0@P6AXAEAUSection@@H@Z@Z"(ptr @"?Extend@Ext@@SAXAEAUSection@@H@Z")
  store i64 %t1, ptr %v57, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 1, ptr %v60, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  store i32 2, ptr %v61, align 4
  %t2 = load ptr, ptr %v55, align 8
  call void %t2(ptr %v60)
  %t3 = load ptr, ptr %v57, align 8
  call void %t3(ptr %v61, i32 30)
  %t4 = load i32, ptr %v60, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v61, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Run@Ext@@SAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i64 @"??$CreateStatic@$$V@?$Delegate@$$A6AXPEAUMenu@@@Z@@SA?AU0@P6AXPEAUMenu@@@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  store ptr %t0, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v39, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$CreateStatic@$$V@?$Delegate@$$A6AXPEAUMenu@@@Z@@SA?AU0@P6AXPEAUMenu@@@Z@Z" = comdat any

define linkonce_odr dso_local i64 @"??$CreateStatic@$$V@?$Delegate@$$A6AXAEAUSection@@H@Z@@SA?AU0@P6AXAEAUSection@@H@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  store ptr %t0, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v39, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$CreateStatic@$$V@?$Delegate@$$A6AXAEAUSection@@H@Z@@SA?AU0@P6AXAEAUSection@@H@Z@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

