target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca i32, align 4
  store ptr @"??_7?$B@H@@6B@", ptr %v32, align 8
  store ptr @"??_7?$F@H@@6B@", ptr %v32, align 8
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call i32 @"??Y?$F@H@@QEAAHH@Z"(ptr %v32, i32 2)
  store i32 %t1, ptr %v33, align 4
  %t2 = load i32, ptr %v33, align 4
  %t3 = getelementptr inbounds i8, ptr %v32, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"?base_get@?$F@H@@QEAAHXZ"(ptr %v32)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??Y?$F@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = call i32 @"?fetch_add@?$B@H@@QEAAHH@Z"(ptr %t0, i32 %t1)
  %t3 = load i32, ptr %v28, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??Y?$F@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?base_get@?$F@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?get@?$B@H@@UEAAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

$"?base_get@?$F@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fetch_add@?$B@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v19, align 4
  %t3 = load i32, ptr %v16, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t3
  store i32 %t7, ptr %t5, align 4
  %t8 = load i32, ptr %v19, align 4
  ret i32 %t8
}

$"?fetch_add@?$B@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$B@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@?$B@H@@UEAAHXZ" = comdat any

@"??_7?$B@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@?$B@H@@UEAAHXZ"], comdat, align 8

$"??_7?$B@H@@6B@" = comdat any

@"??_7?$F@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@?$F@H@@UEAAHXZ"], comdat, align 8

$"??_7?$F@H@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?get@?$F@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?get@?$F@H@@UEAAHXZ" = comdat any

