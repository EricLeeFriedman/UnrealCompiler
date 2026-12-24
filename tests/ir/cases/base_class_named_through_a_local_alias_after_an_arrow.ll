target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca [16 x i8], align 8
  %v45 = alloca [16 x i8], align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca ptr, align 8
  store i32 20, ptr %v43, align 4
  store ptr null, ptr %v44, align 8
  %t0 = getelementptr inbounds i8, ptr %v44, i64 8
  store ptr null, ptr %t0, align 8
  store ptr null, ptr %v45, align 8
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store ptr null, ptr %t1, align 8
  store ptr %v43, ptr %v44, align 8
  %t2 = getelementptr inbounds i8, ptr %v45, i64 8
  store ptr %v44, ptr %t2, align 8
  call void @"?set@Whole@@QEAAXPEAU1@H@Z"(ptr %v46, ptr %v46, i32 3)
  store i32 0, ptr %v47, align 4
  store ptr %v47, ptr %v48, align 8
  %t3 = call i32 @"?find@Entry@@QEAAHPEAU1@@Z"(ptr %v45, ptr %v45)
  %t4 = call i32 @"?get@Whole@@QEAAHPEAU1@@Z"(ptr %v46, ptr %v46)
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 100, 2
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 1000, 1
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr %v45, align 8
  %t11 = icmp eq ptr %t10, %v43
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 10000, %t12
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define linkonce_odr dso_local void @"?set@Whole@@QEAAXPEAU1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load ptr, ptr %v28, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@Whole@@QEAAXPEAU1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?find@Entry@@QEAAHPEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L5, label %L6
L5:
  %t5 = load ptr, ptr %v18, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  store ptr %t6, ptr %t7, align 8
  %t8 = load ptr, ptr %v18, align 8
  %t9 = call i32 @"?get@Link@@QEAAHXZ"(ptr %t8)
  ret i32 %t9
L6:
  br label %L3
L3:
  %t10 = load ptr, ptr %v18, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load ptr, ptr %t11, align 8
  store ptr %t12, ptr %v18, align 8
  br label %L1
L4:
  %t13 = sub nsw i32 0, 1
  ret i32 %t13
}

$"?find@Entry@@QEAAHPEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Whole@@QEAAHPEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Whole@@QEAAHPEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Link@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@Link@@QEAAHXZ" = comdat any

