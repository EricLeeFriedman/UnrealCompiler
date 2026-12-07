target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?inherited@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 3, ptr %v52, align 4
  %t0 = call ptr @"??0Slot@@QEAA@AEAUOwner@@@Z"(ptr %v53, ptr %v52)
  %t1 = getelementptr inbounds i8, ptr %v53, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = getelementptr inbounds i8, ptr %v53, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v53, i64 20
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v53, i64 24
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v53, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define dso_local void @"?g1@@YA?AUN@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call ptr @"??0N@@QEAA@UView@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define dso_local void @"?g2@@YA?AUN@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store ptr @.str.1, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 4, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0N@@QEAA@UView@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.2, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 6, ptr %t0, align 4
  %t1 = call ptr @"??0N@@QEAA@UView@@@Z"(ptr %v68, ptr %m0)
  %t2 = call i32 @"?inherited@@YAHXZ"()
  call void @"?g1@@YA?AUN@@XZ"(ptr sret([4 x i8]) align 4 %m1)
  %t3 = load i32, ptr %m1, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t2, %t4
  call void @"?g2@@YA?AUN@@XZ"(ptr sret([4 x i8]) align 4 %m2)
  %t6 = load i32, ptr %m2, align 4
  %t7 = mul nsw i32 %t6, 11
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v68, align 4
  %t10 = mul nsw i32 %t9, 13
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0Slot@@QEAA@AEAUOwner@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = call ptr @"??0?$Basic@USlot@@@@QEAA@AEAUOwner@@H@Z"(ptr %t0, ptr %t1, i32 5)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Slot@@QEAA@AEAUOwner@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@UView@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v61, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@UView@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Basic@USlot@@@@QEAA@AEAUOwner@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  store i32 %a1, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v44, align 8
  %t2 = call ptr @"??0?$SlotBase@USlot@@@@QEAA@AEAUOwner@@@Z"(ptr %t0, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = call ptr @"??0Container@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 20
  store i32 9, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 24
  %t7 = load i32, ptr %v45, align 4
  %t8 = call ptr @"??0Mixin@@QEAA@H@Z"(ptr %t6, i32 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$Basic@USlot@@@@QEAA@AEAUOwner@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$SlotBase@USlot@@@@QEAA@AEAUOwner@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$SlotBase@USlot@@@@QEAA@AEAUOwner@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Container@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Container@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mixin@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v37, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Mixin@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

