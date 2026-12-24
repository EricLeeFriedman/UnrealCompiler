target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca [8 x i8], align 1
  %t0 = call i32 @"??$f@$$BY07D@M@@QEAAHAEAY07$$CBD@Z"(ptr %v44, ptr %v45)
  ret i32 %t0
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %v47 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@$$BY03D@M@@QEAAHAEAY03$$CBD@Z"(ptr %v47, ptr @.str.0)
  ret i32 %t0
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca [8 x i8], align 1
  %t0 = call i32 @"??$f@$$BY07D@N@@QEAAHAEAY07$$CBD@Z"(ptr %v49, ptr %v50)
  ret i32 %t0
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@$$BY03D@N@@QEAAHAEAY03$$CBD@Z"(ptr %v52, ptr @.str.1)
  ret i32 %t0
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 1
  %t0 = call i32 @"??$g@$$BY07D@@YAHAEAY07$$CBD@Z"(ptr %v54)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 5
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 25
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 125
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?a5@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 625
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$f@$$BY07D@M@@QEAAHAEAY07$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

$"??$f@$$BY07D@M@@QEAAHAEAY07$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$BY03D@M@@QEAAHAEAY03$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

$"??$f@$$BY03D@M@@QEAAHAEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$BY07D@N@@QEAAHAEAY07$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 1
}

$"??$f@$$BY07D@N@@QEAAHAEAY07$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$BY03D@N@@QEAAHAEAY03$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 1
}

$"??$f@$$BY03D@N@@QEAAHAEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$$BY07D@@YAHAEAY07$$CBD@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

$"??$g@$$BY07D@@YAHAEAY07$$CBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

