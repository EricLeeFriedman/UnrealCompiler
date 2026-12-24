target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?outside@Impl@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?state@?$With@UState@@UInfo@@@@QEAAAEAUState@@XZ"(ptr %t0)
  store ptr %t1, ptr %v47, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = call i32 @"?get@State@@QEBAHXZ"(ptr %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  store i32 4, ptr %v49, align 4
  %t0 = call i32 @"?mix@Impl@@QEAAHW4Kind@Info@@_N@Z"(ptr %v49, i32 1, i1 zeroext true)
  %t1 = call i32 @"?mix@Impl@@QEAAHW4Kind@Info@@_N@Z"(ptr %v49, i32 8, i1 zeroext false)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?count@Impl@@QEAAHH@Z"(ptr %v49, i32 4)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?held@Impl@@QEAAHXZ"(ptr %v49)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?outside@Impl@@QEAAHXZ"(ptr %v49)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"?state@?$With@UState@@UInfo@@@@QEAAAEAUState@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?state@?$With@UState@@UInfo@@@@QEAAAEAUState@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@State@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@State@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?mix@Impl@@QEAAHW4Kind@Info@@_N@Z"(ptr %this, i32 %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i8, align 1
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = load i8, ptr %v37, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v36, align 4
  %t4 = xor i32 1, -1
  %t5 = and i32 %t3, %t4
  %t6 = or i32 %t5, 2
  store i32 %t6, ptr %v36, align 4
  br label %L2
L2:
  %t7 = load i32, ptr %v36, align 4
  %t8 = load i8, ptr %v37, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = or i32 4, 2
  br label %L5
L4:
  br label %L5
L5:
  %t11 = phi i32 [ %t10, %L3 ], [ 8, %L4 ]
  %t12 = and i32 %t7, %t11
  store i32 %t12, ptr %v43, align 4
  %t13 = load i32, ptr %v36, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr %v43, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = add nsw i32 %t16, 8
  %t18 = add nsw i32 %t17, 1
  ret i32 %t18
}

$"?mix@Impl@@QEAAHW4Kind@Info@@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@Impl@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = call ptr @"??0Count@Info@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"?count@Impl@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?held@Impl@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?state@?$With@UState@@UInfo@@@@QEAAAEAUState@@XZ"(ptr %t0)
  store ptr %t1, ptr %v44, align 8
  store i32 4, ptr %v45, align 4
  store i32 3, ptr %v45, align 4
  %t2 = load ptr, ptr %v44, align 8
  %t3 = call i32 @"?get@State@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"?get@State@@QEBAHXZ"(ptr %v45)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"?held@Impl@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Count@Info@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Count@Info@@QEAA@H@Z" = comdat any

