target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v33)
  %t1 = load i32, ptr %v33, align 4
  store i32 %t1, ptr %v34, align 4
  %t2 = getelementptr inbounds i8, ptr %v34, i64 4
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  %t4 = call ptr @"??0Meow@@QEAA@$$QEAU0@@Z"(ptr %t2, ptr %t3)
  store ptr %v33, ptr %v35, align 8
  %t5 = load ptr, ptr %v35, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v36, align 4
  %t7 = getelementptr inbounds i8, ptr %v36, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??0Meow@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %v34, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = getelementptr inbounds i8, ptr %v36, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Meow@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Meow@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Meow@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Meow@@QEAA@AEBU0@@Z" = comdat any

