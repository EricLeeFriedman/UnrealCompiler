target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??_5@YAAEAW4E@@AEAW40@W40@@Z"(ptr %a0, i32 %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"??U@YA?AW4E@@W40@0@Z"(i32 %t2, i32 %t0)
  %t4 = load ptr, ptr %v24, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %v24, align 8
  ret ptr %t5
}

define dso_local zeroext i1 @"?has@@YA_NPEBUD@@W4E@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %a0, ptr %v43, align 8
  store i32 %a1, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call ptr @"??BN@@QEBAAEBW4E@@XZ"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??I@YA?AW4E@@W40@0@Z"(i32 %t3, i32 %t0)
  %t5 = icmp ne i32 %t4, 0
  ret i1 %t5
}

define dso_local zeroext i1 @"?all@@YA_NPEBUD@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = call i32 @"??U@YA?AW4E@@W40@0@Z"(i32 1, i32 2)
  %t1 = load ptr, ptr %v46, align 8
  %t2 = call ptr @"??BN@@QEBAAEBW4E@@XZ"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??I@YA?AW4E@@W40@0@Z"(i32 %t3, i32 %t0)
  %t5 = call i32 @"??U@YA?AW4E@@W40@0@Z"(i32 1, i32 2)
  %t6 = icmp eq i32 %t4, %t5
  ret i1 %t6
}

define dso_local i32 @"?with@@YA?AW4E@@PEAUD@@W41@@Z"(ptr %a0, i32 %a1) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 %a1, ptr %v49, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??_5@YAAEAW4E@@AEAW40@W40@@Z"(ptr %v49, i32 %t2)
  %t4 = load ptr, ptr %v48, align 8
  %t5 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v49, align 4
  %t8 = call i32 @"??U@YA?AW4E@@W40@0@Z"(i32 %t7, i32 %t6)
  ret i32 %t8
}

define dso_local void @"?number@@YAXPEAUD@@I@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %a0, ptr %v51, align 8
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v52, align 4
  %t4 = or i32 %t3, %t2
  store i32 %t4, ptr %v52, align 4
  %t5 = load i32, ptr %v52, align 4
  %t6 = call ptr @"??0N@@QEAA@I@Z"(ptr %m0, i32 %t5)
  %t7 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define dso_local ptr @"?add@@YAAEAW4E@@PEAUD@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %t0)
  %t2 = call ptr @"??_5@YAAEAW4E@@AEAW40@W40@@Z"(ptr %t1, i32 2)
  %t3 = call i32 @"??S@YA?AW4E@@W40@@Z"(i32 1)
  %t4 = load ptr, ptr %v54, align 8
  %t5 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 @"??I@YA?AW4E@@W40@0@Z"(i32 %t6, i32 %t3)
  %t8 = call i32 @"??U@YA?AW4E@@W40@0@Z"(i32 %t7, i32 4)
  %t9 = call ptr @"??0N@@QEAA@W4E@@@Z"(ptr %m0, i32 %t8)
  %t10 = load ptr, ptr %v54, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t10, ptr align 4 %m0, i64 4, i1 false)
  %t11 = load ptr, ptr %v54, align 8
  %t12 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %t11)
  ret ptr %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0N@@QEAA@W4E@@@Z"(ptr %v57, i32 1)
  %t1 = call zeroext i1 @"?has@@YA_NPEBUD@@W4E@@@Z"(ptr %v57, i32 1)
  %t2 = call zeroext i1 @"?has@@YA_NPEBUD@@W4E@@@Z"(ptr %v57, i32 2)
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 2
  %t5 = zext i1 %t1 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = call zeroext i1 @"?all@@YA_NPEBUD@@@Z"(ptr %v57)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"?with@@YA?AW4E@@PEAUD@@W41@@Z"(ptr %v57, i32 4)
  %t12 = mul i32 %t11, 8
  %t13 = add i32 %t10, %t12
  store i32 %t13, ptr %v58, align 4
  call void @"?number@@YAXPEAUD@@I@Z"(ptr %v57, i32 2)
  %t14 = load i32, ptr %v58, align 4
  %t15 = mul nsw i32 %t14, 3
  %t16 = call zeroext i1 @"?all@@YA_NPEBUD@@@Z"(ptr %v57)
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v58, align 4
  %t19 = call ptr @"?add@@YAAEAW4E@@PEAUD@@@Z"(ptr %v57)
  %t20 = call ptr @"??_5@YAAEAW4E@@AEAW40@W40@@Z"(ptr %t19, i32 1)
  store i32 5, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 8, i1 false)
  store ptr %v59, ptr %v60, align 8
  %t21 = call ptr @"??BP@@QEBAPEIAHXZ"(ptr %v60)
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, 2
  store i32 %t23, ptr %t21, align 4
  %t24 = load i32, ptr %v58, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = call ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %v57)
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul i32 %t27, 10
  %t29 = add i32 %t25, %t28
  %t30 = call ptr @"??BP@@QEBAPEIAHXZ"(ptr %v60)
  %t31 = load i32, ptr %t30, align 4
  %t32 = add i32 %t29, %t31
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??U@YA?AW4E@@W40@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = or i32 %t0, %t1
  ret i32 %t2
}

$"??U@YA?AW4E@@W40@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??BN@@QEBAAEBW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BN@@QEBAAEBW4E@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??I@YA?AW4E@@W40@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = and i32 %t0, %t1
  ret i32 %t2
}

$"??I@YA?AW4E@@W40@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??BN@@QEAAAEAW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BN@@QEAAAEAW4E@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local i32 @"??S@YA?AW4E@@W40@@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = xor i32 %t0, -1
  ret i32 %t1
}

$"??S@YA?AW4E@@W40@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@W4E@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@W4E@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BP@@QEBAPEIAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BP@@QEBAPEIAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

