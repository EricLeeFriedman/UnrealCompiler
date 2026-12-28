target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [8 x i8], align 8
  store ptr @"??_7Base@@6B@", ptr %v21, align 8
  store ptr @"??_7Derived@@6B@", ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = getelementptr inbounds ptr, ptr %t0, i64 0
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %v21, i32 5)
  ret i32 %t3
}

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@Derived@@UEBAHH@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@Derived@@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@Derived@@UEBAHH@Z" = comdat any

declare dso_local void @_purecall()

