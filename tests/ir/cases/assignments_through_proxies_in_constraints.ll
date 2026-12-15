target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  store i32 0, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 8, i1 false)
  store ptr %v43, ptr %v44, align 8
  call void @"??Dout_it@@QEBA?AUproxy@@XZ"(ptr %v44, ptr sret([8 x i8]) align 8 %m0)
  store i32 7, ptr %m1, align 4
  call void @"??$?4H@proxy@@QEBAX$$QEAH@Z"(ptr %m0, ptr %m1)
  store i32 0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr %v45, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t2, 20
  store i32 %t3, ptr %v45, align 4
  %t4 = load i32, ptr %v45, align 4
  %t5 = add nsw i32 %t4, 40
  store i32 %t5, ptr %v45, align 4
  %t6 = load i32, ptr %v43, align 4
  %t7 = load i32, ptr %v45, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$pick@AEBH@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$pick@PEAH@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local void @"??Dout_it@@QEBA?AUproxy@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??Dout_it@@QEBA?AUproxy@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?4H@proxy@@QEBAX$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"??$?4H@proxy@@QEBAX$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@AEBH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@AEBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$pick@PEAH@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

