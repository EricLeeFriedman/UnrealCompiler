target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?SumOfAddress@@YAHAEBUFContainer@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store i32 0, ptr %v27, align 4
  %t0 = load ptr, ptr %v25, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %m0, align 8
  %t2 = call i64 @"?begin@@YA?AUFIterator@FContainer@@PEBU2@@Z"(ptr %t1)
  store i64 %t2, ptr %m1, align 8
  %t3 = load ptr, ptr %m0, align 8
  %t4 = call i64 @"?end@@YA?AUFIterator@FContainer@@PEBU2@@Z"(ptr %t3)
  store i64 %t4, ptr %m2, align 8
  br label %L1
L1:
  %t5 = call zeroext i1 @"??9FIterator@FContainer@@QEBA_NAEBU01@@Z"(ptr %m1, ptr %m2)
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call ptr @"??DFIterator@FContainer@@QEBAAEBHXZ"(ptr %m1)
  store ptr %t6, ptr %v28, align 8
  %t7 = load ptr, ptr %v28, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v27, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v27, align 4
  br label %L3
L3:
  call void @"??EFIterator@FContainer@@QEAAXXZ"(ptr %m1)
  br label %L1
L4:
  %t11 = load i32, ptr %v27, align 4
  ret i32 %t11
}

define dso_local i32 @"?SumOfPointer@@YAHPEBUFContainer@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 0, ptr %v31, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call i64 @"?begin@@YA?AUFIterator@FContainer@@PEBU2@@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i64 @"?end@@YA?AUFIterator@FContainer@@PEBU2@@Z"(ptr %t2)
  store i64 %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = call zeroext i1 @"??9FIterator@FContainer@@QEBA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = call ptr @"??DFIterator@FContainer@@QEBAAEBHXZ"(ptr %m0)
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v32, align 4
  %t7 = load i32, ptr %v32, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i32, ptr %v31, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v31, align 4
  br label %L3
L3:
  call void @"??EFIterator@FContainer@@QEAAXXZ"(ptr %m0)
  br label %L1
L4:
  %t11 = load i32, ptr %v31, align 4
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  store i32 1, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v34, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = call i32 @"?SumOfAddress@@YAHAEBUFContainer@@@Z"(ptr %v34)
  %t4 = call i32 @"?SumOfPointer@@YAHPEBUFContainer@@@Z"(ptr %v34)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i64 @"?begin@@YA?AUFIterator@FContainer@@PEBU2@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?begin@@YA?AUFIterator@FContainer@@PEBU2@@Z" = comdat any

define linkonce_odr dso_local i64 @"?end@@YA?AUFIterator@FContainer@@PEBU2@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v23, align 8
  %t1 = sext i32 4 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %m0, align 8
  %t4 = load i64, ptr %m0, align 8
  ret i64 %t4
}

$"?end@@YA?AUFIterator@FContainer@@PEBU2@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9FIterator@FContainer@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9FIterator@FContainer@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DFIterator@FContainer@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??DFIterator@FContainer@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local void @"??EFIterator@FContainer@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  ret void
}

$"??EFIterator@FContainer@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

