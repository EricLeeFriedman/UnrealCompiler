target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [2 x [16 x i8]], align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr @"??_7A@@6B@", ptr %v19, align 8
  %t0 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"??_7B@@6B@", ptr %v19, align 8
  %t1 = getelementptr inbounds i8, ptr %v19, i64 16
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  store ptr @"??_7B@@6B@", ptr %t1, align 8
  store ptr %v19, ptr %v20, align 8
  store ptr %v19, ptr %v21, align 8
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v21, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?get@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@A@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?get@B@@UEAAHXZ" = comdat any

