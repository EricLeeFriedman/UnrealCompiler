target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr @"??_7S@@6B@", ptr %v36, align 8
  store ptr @"??_7D@@6B@", ptr %v36, align 8
  store ptr %v36, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??_9S@@$BA@AA"(ptr %t0, i32 4)
  %t2 = load ptr, ptr %v37, align 8
  %t3 = call i32 @"??_9S@@$B7AA"(ptr %t2, i32 5)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Put@S@@UEAAHH@Z", ptr @"?Get@S@@UEAAHH@Z"], comdat, align 8

$"??_7S@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Put@S@@UEAAHH@Z", ptr @"?Get@D@@UEAAHH@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Put@S@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Put@S@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@S@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?Get@S@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@D@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?Get@D@@UEAAHH@Z" = comdat any

$"??_9S@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9S@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9S@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9S@@$B7AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

