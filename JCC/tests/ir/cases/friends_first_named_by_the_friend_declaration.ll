target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  store i32 1, ptr %v35, align 4
  %t0 = call ptr @"??0Node@@AEAA@$$QEAV0@@Z"(ptr %v36, ptr %v35)
  store i32 1, ptr %v37, align 4
  %t1 = call ptr @"??0Node@@AEAA@$$QEAV0@@Z"(ptr %v38, ptr %v37)
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 true to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 8
  %t11 = add nsw i32 %t8, %t10
  %t12 = zext i1 false to i32
  %t13 = mul nsw i32 %t12, 16
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?get@Leaf@@QEAAHXZ"(ptr %v36)
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"?get@Twig@@QEAAHXZ"(ptr %v38)
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t17, %t19
  call void @"??1Node@@AEAA@XZ"(ptr %v38)
  call void @"??1Node@@AEAA@XZ"(ptr %v37)
  call void @"??1Node@@AEAA@XZ"(ptr %v36)
  call void @"??1Node@@AEAA@XZ"(ptr %v35)
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Node@@AEAA@$$QEAV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Node@@AEAA@$$QEAV0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Leaf@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Leaf@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Twig@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Twig@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Node@@AEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Node@@AEAA@XZ" = comdat any

