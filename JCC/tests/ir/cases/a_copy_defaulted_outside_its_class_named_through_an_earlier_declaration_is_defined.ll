target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0H@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

define dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0H@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v36, i32 5)
  %t1 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v37, ptr %v36)
  %t2 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v38, ptr %v37)
  %t3 = getelementptr inbounds i8, ptr %v37, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v38, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0H@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = call ptr @"??0H@@QEAA@H@Z"(ptr %t3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0H@@QEAA@H@Z" = comdat any

