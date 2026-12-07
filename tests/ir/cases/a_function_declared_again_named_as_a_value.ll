target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?count@@YAHP6APEAUReg@@H@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %v18, align 4
  %t2 = call ptr %t0(i32 %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v18, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local ptr @"?make_one@@YAPEAUReg@@H@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = call ptr @"?the_one@@YAAEAUReg@@XZ"()
  store ptr %t0, ptr %v24, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i32 @"?count@@YAHP6APEAUReg@@H@ZH@Z"(ptr @"?make_one@@YAPEAUReg@@H@Z", i32 1)
  %t4 = add nsw i32 40, %t3
  %t5 = load ptr, ptr %v24, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  br label %L2
L2:
  %t8 = load ptr, ptr %v24, align 8
  ret ptr %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca ptr, align 8
  store ptr @"?make_one@@YAPEAUReg@@H@Z", ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr %t0(i32 0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?count@@YAHP6APEAUReg@@H@ZH@Z"(ptr @"?make_one@@YAPEAUReg@@H@Z", i32 2)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"?the_one@@YAAEAUReg@@XZ"() comdat {
L0:
  ret ptr @"?one@?1??the_one@@YAAEAUReg@@XZ@4U2@A"
}

$"?the_one@@YAAEAUReg@@XZ" = comdat any

$"?one@?1??the_one@@YAAEAUReg@@XZ@4U2@A" = comdat any

@"?one@?1??the_one@@YAAEAUReg@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

