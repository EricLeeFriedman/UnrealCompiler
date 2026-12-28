target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [24 x i8], align 8
  %v45 = alloca [16 x i8], align 8
  %v46 = alloca i32, align 4
  %t0 = call ptr @"??0?$Future@P6AHXZH@@QEAA@P6AHXZ@Z"(ptr %v44, ptr @"?one@@YAHXZ")
  %t1 = call ptr @"??0?$Future@P6AXXZX@@QEAA@P6AXXZ@Z"(ptr %v45, ptr @"?two@@YAXXZ")
  %t2 = call i32 @"?answer@?$Future@P6AHXZH@@QEAAHXZ"(ptr %v44)
  %t3 = call i32 @"?answer@?$Future@P6AXXZX@@QEAAHXZ"(ptr %v45)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v46, align 4
  %t5 = load i32, ptr %v46, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr @"?calls@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"?one@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  %t3 = mul nsw i32 %t2, 5
  ret i32 %t3
}

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v39, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = call ptr @"?place@?$Result@H@@QEAAPEAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %v39, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6()
  store i32 %t7, ptr %t3, align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0?$Future@P6AHXZH@@QEAA@P6AHXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load ptr, ptr %v35, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr @"lambda.0.invoke", ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Future@P6AHXZH@@QEAA@P6AHXZ@Z" = comdat any

define internal void @"?two@@YAXXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?calls@@3HA", align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v39, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  call void %t3()
  ret void
}

define linkonce_odr dso_local ptr @"??0?$Future@P6AXXZX@@QEAA@P6AXXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %v35, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr @"lambda.1.invoke", ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Future@P6AXXZX@@QEAA@P6AXXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"?answer@?$Future@P6AHXZH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  call void %t1(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?answer@?$Future@P6AHXZH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?answer@?$Future@P6AXXZX@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  call void %t1(ptr %t2)
  ret i32 0
}

$"?answer@?$Future@P6AXXZX@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?place@?$Result@H@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?place@?$Result@H@@QEAAPEAHXZ" = comdat any

define internal void @"lambda.0.invoke"(ptr %a0) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.1.invoke"(ptr %a0) {
L0:
  call void @"lambda.1"(ptr null, ptr %a0)
  ret void
}

