target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store ptr @"?id@?$S@D@@2HA", ptr @"?address@@3PEAHEA", align 8
  ret void
}

@"?address@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?address@@3PEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"?id@?$S@H@@2HA", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?in@?$S@D@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 4
  ret i32 %t7
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?id@?$S@H@@2HA" = comdat any

@"?id@?$S@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

@"?id@?$S@D@@2HA" = external dllimport global i32, align 4

@"?in@?$S@D@@2HA" = external dllimport global i32, align 4

