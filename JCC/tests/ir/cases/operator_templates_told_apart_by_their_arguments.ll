target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [12 x i8], align 4
  %v61 = alloca [16 x i8], align 8
  %v62 = alloca [16 x i8], align 8
  %v63 = alloca [16 x i8], align 8
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 0, ptr %v59, align 4
  store i32 0, ptr %v65, align 4
  %t0 = call ptr @"??$?6$02@@YAAEAUAr@@AEAU0@AEAU?$Vec@M$02@@@Z"(ptr %v59, ptr %v60)
  %t1 = call ptr @"??$?6$01@@YAAEAUAr@@AEAU0@AEAU?$Vec@N$01@@@Z"(ptr %t0, ptr %v61)
  %t2 = call ptr @"??$?6HH@@YAAEAUAr@@AEAU0@AEAU?$Arr@PEAHH@@@Z"(ptr %t1, ptr %v62)
  %t3 = call ptr @"??$?6MH@@YAAEAUAr@@AEAU0@AEAU?$Arr@U?$Vec@M$02@@H@@@Z"(ptr %t2, ptr %v63)
  %t4 = call ptr @"??$?6DH@@YAAEAUAr@@AEAU0@AEAU?$Arr@U?$Arr@PEADH@@H@@@Z"(ptr %t3, ptr %v64)
  %t5 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAH@Z"(ptr %t4, ptr %v65)
  %t6 = load i32, ptr %v59, align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??$?6$02@@YAAEAUAr@@AEAU0@AEAU?$Vec@M$02@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = add nsw i32 2000, 3
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v33, align 8
  ret ptr %t4
}

$"??$?6$02@@YAAEAUAr@@AEAU0@AEAU?$Vec@M$02@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6$01@@YAAEAUAr@@AEAU0@AEAU?$Vec@N$01@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = add nsw i32 1000, 2
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v28, align 8
  ret ptr %t4
}

$"??$?6$01@@YAAEAUAr@@AEAU0@AEAU?$Vec@N$01@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6HH@@YAAEAUAr@@AEAU0@AEAU?$Arr@PEAHH@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v39, align 8
  ret ptr %t3
}

$"??$?6HH@@YAAEAUAr@@AEAU0@AEAU?$Arr@PEAHH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6MH@@YAAEAUAr@@AEAU0@AEAU?$Arr@U?$Vec@M$02@@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v45, align 8
  ret ptr %t3
}

$"??$?6MH@@YAAEAUAr@@AEAU0@AEAU?$Arr@U?$Vec@M$02@@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6DH@@YAAEAUAr@@AEAU0@AEAU?$Arr@U?$Arr@PEADH@@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v51, align 8
  ret ptr %t3
}

$"??$?6DH@@YAAEAUAr@@AEAU0@AEAU?$Arr@U?$Arr@PEADH@@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 50000
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v55, align 8
  ret ptr %t3
}

$"??6@YAAEAUAr@@AEAU0@AEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

