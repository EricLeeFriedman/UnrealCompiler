target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?count@@YAHPEBH@Z"(ptr @"?by_address@@3HB")
  store i32 %t0, ptr @"?by_address@@3HB", align 4
  ret void
}

@"?by_address@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?count@@YAHPEBH@Z"(ptr @"?unnamed@?A0x74C3D617@@3HB")
  store i32 %t0, ptr @"?unnamed@?A0x74C3D617@@3HB", align 4
  ret void
}

@"?unnamed@?A0x74C3D617@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?count@@YAHAEBHH@Z"(ptr @"?by_reference@?A0x74C3D617@@3HB", i32 0)
  store i32 %t0, ptr @"?by_reference@?A0x74C3D617@@3HB", align 4
  ret void
}

@"?by_reference@?A0x74C3D617@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr @"?by_address@@3HB", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?unnamed@?A0x74C3D617@@3HB", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?by_reference@?A0x74C3D617@@3HB", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define internal i32 @"?count@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  %t3 = load ptr, ptr %v12, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"?count@@YAHAEBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  %t3 = load ptr, ptr %v14, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

