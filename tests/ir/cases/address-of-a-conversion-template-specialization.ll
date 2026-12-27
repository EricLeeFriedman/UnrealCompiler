target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca ptr, align 8
  store ptr @"??$?BUB@@@A@@QEAA?AU?$Second@UB@@@@XZ", ptr %v42, align 8
  store ptr @"??$?BH@A@@QEAAPEAHXZ", ptr %v43, align 8
  store ptr @"??$?BJ@A@@QEBAJXZ", ptr %v44, align 8
  store ptr @"??$?BUB@@@?$First@H@@QEAA?AU?$First@UB@@@@XZ", ptr %v45, align 8
  store i32 4, ptr %v46, align 4
  store ptr @"??$?BH@A@@QEBAHXZ", ptr %v48, align 8
  %t0 = load ptr, ptr %v42, align 8
  call void %t0(ptr %v46, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %v43, align 8
  %t4 = call ptr %t3(ptr %v46)
  %t5 = icmp eq ptr %t4, null
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t2, %t7
  %t9 = load ptr, ptr %v44, align 8
  %t10 = call i32 %t9(ptr %v46)
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr %v45, align 8
  call void %t12(ptr %v47, ptr sret([1 x i8]) align 1 %m1)
  %t13 = call i32 @"?tag@?$First@UB@@@@QEAAHXZ"(ptr %m1)
  %t14 = add nsw i32 %t11, %t13
  call void @"??$?BUB@@@A@@QEAA?AU?$Second@UB@@@@XZ"(ptr %v46, ptr sret([4 x i8]) align 4 %m2)
  %t15 = load i32, ptr %m2, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load ptr, ptr %v48, align 8
  %t18 = call i32 %t17(ptr %v46)
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local void @"??$?BUB@@@A@@QEAA?AU?$Second@UB@@@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"??$?BUB@@@A@@QEAA?AU?$Second@UB@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@A@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BH@A@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BJ@A@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$?BJ@A@@QEBAJXZ" = comdat any

define linkonce_odr dso_local void @"??$?BUB@@@?$First@H@@QEAA?AU?$First@UB@@@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??$?BUB@@@?$First@H@@QEAA?AU?$First@UB@@@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@A@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$?BH@A@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?tag@?$First@UB@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?tag@?$First@UB@@@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

