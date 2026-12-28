target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [1 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 13, ptr %v37, align 4
  %t0 = call i32 @"?offset@?$Leaf@H$02@@SAIPEBH@Z"(ptr %v37)
  %t1 = call i32 @"?offset@?$Leaf@M$01@@SAIPEBH@Z"(ptr %v37)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?offset@?$Leaf@H$02@@SAIPEBH@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub i32 8, 1
  %t6 = and i32 %t4, %t5
  %t7 = add i32 %t6, 1000
  ret i32 %t7
}

$"?offset@?$Leaf@H$02@@SAIPEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?offset@?$Leaf@M$01@@SAIPEBH@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub i32 4, 1
  %t6 = and i32 %t4, %t5
  %t7 = add i32 %t6, 1000
  ret i32 %t7
}

$"?offset@?$Leaf@M$01@@SAIPEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

