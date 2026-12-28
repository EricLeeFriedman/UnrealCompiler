target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca [4 x i8], align 4
  store ptr @"?f@A@@QEAAHXZ", ptr %v16, align 8
  store i32 0, ptr %v17, align 4
  store i32 4, ptr %v18, align 4
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 %t0(ptr %v18)
  %t2 = load i32, ptr %v17, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v18, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?f@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@A@@QEAAHXZ" = comdat any

