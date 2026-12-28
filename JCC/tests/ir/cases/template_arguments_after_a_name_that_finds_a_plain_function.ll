target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run2@PyUtil@@YAHXZ"() {
L0:
  %v36 = alloca ptr, align 8
  %t0 = call i32 @"??U@YA?AW4EFlags@@W40@0@Z"(i32 1, i32 2)
  %t1 = call ptr @"??$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z"(ptr null, ptr @.str.0, i32 %t0)
  store ptr %t1, ptr %v36, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run2@PyUtil@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??U@YA?AW4EFlags@@W40@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load i32, ptr %v21, align 4
  %t2 = or i32 %t0, %t1
  ret i32 %t2
}

$"??U@YA?AW4EFlags@@W40@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  store i32 %a2, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr @"?t@?1???$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z@4U1@A", align 4
  ret ptr @"?t@?1???$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z@4U1@A"
}

$"??$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

$"?t@?1???$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z@4U1@A" = comdat any

@"?t@?1???$NewObject@UUPackage@@@@YAPEAUUPackage@@PEAXPEBDW4EFlags@@@Z@4U1@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

