target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 1, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 2, ptr %v35, align 4
  %t0 = call i32 @"??$?8H@@YAHAEAU?$Arr@HH@@AEBU?$Obs@H@@@Z"(ptr %v34, ptr %v35)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$?8H@?$Obs@H@@QEBAHAEAU?$Arr@HH@@@Z"(ptr %v35, ptr %v34)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$?8H@@YAHAEAU?$Arr@HH@@AEBU?$Obs@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 30, %t1
  %t3 = load ptr, ptr %v30, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$?8H@@YAHAEAU?$Arr@HH@@AEBU?$Obs@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?8H@?$Obs@H@@QEBAHAEAU?$Arr@HH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 10, %t1
  ret i32 %t2
}

$"??$?8H@?$Obs@H@@QEBAHAEAU?$Arr@HH@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

