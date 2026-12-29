target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [3 x i32], align 4
  %v55 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 1, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 3, ptr %v53, align 4
  %t0 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 12, i1 false)
  store i32 5, ptr %v54, align 4
  %t1 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v54, i64 8
  store i32 9, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 1, ptr %v55, align 4
  %t3 = call i32 @"??$ask@AEAU?$Own@H@@@@YAHAEAU?$Own@H@@@Z"(ptr %v55)
  %t4 = mul nsw i32 %t3, 100000
  %t5 = call i32 @"??$ask_by@AEAU?$Own@H@@@@YAHAEAU?$Own@H@@PEBH@Z"(ptr %v55, ptr %v54)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$ask@AEAU?$Wrap@H@@@@YAHAEAU?$Wrap@H@@@Z"(ptr %v52)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$ask@AEAU?$Points@H@@@@YAHAEAU?$Points@H@@@Z"(ptr %v53)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$ask_by@AEAU?$Wrap@H@@@@YAHAEAU?$Wrap@H@@PEBH@Z"(ptr %v52, ptr %v54)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$ask_by@AEAU?$Points@H@@@@YAHAEAU?$Points@H@@PEBH@Z"(ptr %v53, ptr %v54)
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$ask@AEAU?$Own@H@@@@YAHAEAU?$Own@H@@@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 7
}

$"??$ask@AEAU?$Own@H@@@@YAHAEAU?$Own@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask_by@AEAU?$Own@H@@@@YAHAEAU?$Own@H@@PEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = call i32 @"??$?APEBH@?$Own@H@@QEBAHPEBH@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$ask_by@AEAU?$Own@H@@@@YAHAEAU?$Own@H@@PEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEAU?$Wrap@H@@@@YAHAEAU?$Wrap@H@@@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 7
}

$"??$ask@AEAU?$Wrap@H@@@@YAHAEAU?$Wrap@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEAU?$Points@H@@@@YAHAEAU?$Points@H@@@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @"??B?$Points@H@@QEBAPEBHXZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$ask@AEAU?$Points@H@@@@YAHAEAU?$Points@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask_by@AEAU?$Wrap@H@@@@YAHAEAU?$Wrap@H@@PEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = call i32 @"??B?$Wrap@H@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v48, align 8
  %t3 = sext i32 %t1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"??$ask_by@AEAU?$Wrap@H@@@@YAHAEAU?$Wrap@H@@PEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask_by@AEAU?$Points@H@@@@YAHAEAU?$Points@H@@PEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  ret i32 7
}

$"??$ask_by@AEAU?$Points@H@@@@YAHAEAU?$Points@H@@PEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?APEBH@?$Own@H@@QEBAHPEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 2
}

$"??$?APEBH@?$Own@H@@QEBAHPEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Points@H@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Points@H@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Wrap@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??B?$Wrap@H@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

