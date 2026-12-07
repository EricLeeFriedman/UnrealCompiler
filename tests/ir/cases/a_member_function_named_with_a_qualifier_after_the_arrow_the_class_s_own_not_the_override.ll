target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [8 x i8], align 8
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [1 x i8], align 1
  store ptr @"??_7Base@@6B@", ptr %v31, align 8
  store ptr @"??_7?$Arr@H@@6B@", ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %v32, align 8
  %t0 = call i32 @"?Get@?$Ref@H@@QEBAHXZ"(ptr %v32)
  %t1 = call i32 @"?g@D@@QEAAHXZ"(ptr %v33)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?Get@?$Ref@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?Num@?$Arr@H@@UEBAHXZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 @"?Num@Base@@UEBAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"?Get@?$Ref@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@D@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Arr@H@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?Num@?$Arr@H@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@Base@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?Num@Base@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@D@@QEAAHXZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Num@Base@@UEBAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7?$Arr@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Num@?$Arr@H@@UEBAHXZ"], comdat, align 8

$"??_7?$Arr@H@@6B@" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

