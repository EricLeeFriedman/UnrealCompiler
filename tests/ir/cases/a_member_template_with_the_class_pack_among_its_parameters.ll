target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 100, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 7, ptr %v51, align 4
  store i8 97, ptr %m0, align 1
  %t0 = call i32 @"?exec@?$Dyn@HHD@@QEBAHHAEBD@Z"(ptr %v50, i32 5, ptr %m0)
  store i8 98, ptr %m1, align 1
  %t1 = call i32 @"?exec2@?$Dyn@HHD@@QEBAHHAEBD@Z"(ptr %v50, i32 6, ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?exec@?$Dyn@H$$V@@QEBAHXZ"(ptr %v51)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?exec@?$Dyn@HHD@@QEBAHHAEBD@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store ptr %a1, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v53, align 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = call i32 @"??$call@U?$Dyn@HHD@@@?$Wrap@HHAEBD@@SAHAEBU?$Dyn@HHD@@HAEBD@Z"(ptr %t0, i32 %t1, ptr %t2)
  ret i32 %t3
}

$"?exec@?$Dyn@HHD@@QEBAHHAEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?exec2@?$Dyn@HHD@@QEBAHHAEBD@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store ptr %a1, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v53, align 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = call i32 @"??$call@U?$Dyn@HHD@@@?$Wrap@HHD@@SAHAEBU?$Dyn@HHD@@HD@Z"(ptr %t0, i32 %t1, i8 %t3)
  ret i32 %t4
}

$"?exec2@?$Dyn@HHD@@QEBAHHAEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?exec@?$Dyn@H$$V@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$call@U?$Dyn@H$$V@@@?$Wrap@H$$V@@SAHAEBU?$Dyn@H$$V@@@Z"(ptr %t0)
  ret i32 %t1
}

$"?exec@?$Dyn@H$$V@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@U?$Dyn@HHD@@@?$Wrap@HHAEBD@@SAHAEBU?$Dyn@HHD@@HAEBD@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v53, align 4
  store ptr %a2, ptr %v54, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 2 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v53, align 4
  %t5 = load ptr, ptr %v54, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = call i32 @"??$first@HD@?$Wrap@HHAEBD@@SAHHD@Z"(i32 %t4, i8 %t6)
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

$"??$call@U?$Dyn@HHD@@@?$Wrap@HHAEBD@@SAHAEBU?$Dyn@HHD@@HAEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@U?$Dyn@HHD@@@?$Wrap@HHD@@SAHAEBU?$Dyn@HHD@@HD@Z"(ptr %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca i8, align 1
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v53, align 4
  store i8 %a2, ptr %v54, align 1
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 2 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v53, align 4
  %t5 = load i8, ptr %v54, align 1
  %t6 = call i32 @"??$first@HD@?$Wrap@HHD@@SAHHD@Z"(i32 %t4, i8 %t5)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"??$call@U?$Dyn@HHD@@@?$Wrap@HHD@@SAHAEBU?$Dyn@HHD@@HD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@U?$Dyn@H$$V@@@?$Wrap@H$$V@@SAHAEBU?$Dyn@H$$V@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 0 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?first@?$Wrap@H$$V@@SAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$call@U?$Dyn@H$$V@@@?$Wrap@H$$V@@SAHAEBU?$Dyn@H$$V@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$first@HD@?$Wrap@HHAEBD@@SAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v35 = alloca i32, align 4
  %v53 = alloca i8, align 1
  store i32 %a0, ptr %v35, align 4
  store i8 %a1, ptr %v53, align 1
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

$"??$first@HD@?$Wrap@HHAEBD@@SAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$first@HD@?$Wrap@HHD@@SAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v35 = alloca i32, align 4
  %v53 = alloca i8, align 1
  store i32 %a0, ptr %v35, align 4
  store i8 %a1, ptr %v53, align 1
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

$"??$first@HD@?$Wrap@HHD@@SAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?first@?$Wrap@H$$V@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"?first@?$Wrap@H$$V@@SAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

