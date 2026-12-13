target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 2, ptr %v31, align 4
  store i32 5, ptr %v32, align 4
  %t0 = call i32 @"??$Bound@USphere@@UCapsule@@@@YAHAEBUSphere@@AEBUCapsule@@@Z"(ptr %v31, ptr %v32)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$Bound@USphere@@UCapsule@@@@YAHAEBUSphere@@AEBUCapsule@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @"?BoundingBox@Sphere@@QEBA?AUBox@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = call i32 @"?Max@Box@@QEBAHXZ"(ptr %m0)
  store i32 %t1, ptr %v28, align 4
  %t2 = load ptr, ptr %v25, align 8
  call void @"?BoundingBox@Capsule@@QEBA?AUBox@@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %m1)
  %t3 = call i32 @"?Max@Box@@QEBAHXZ"(ptr %m1)
  store i32 %t3, ptr %v29, align 4
  %t4 = load i32, ptr %v28, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v29, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$Bound@USphere@@UCapsule@@@@YAHAEBUSphere@@AEBUCapsule@@@Z" = comdat any

define linkonce_odr dso_local void @"?BoundingBox@Sphere@@QEBA?AUBox@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"?BoundingBox@Sphere@@QEBA?AUBox@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Max@Box@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Max@Box@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?BoundingBox@Capsule@@QEBA?AUBox@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"?BoundingBox@Capsule@@QEBA?AUBox@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

