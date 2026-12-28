target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local ptr @"?where@@YAPEBQEBDXZ"() {
L0:
  ret ptr @"?spec@?$Data@N@@2QEBDEB"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %t0 = call i32 @"?print@?$Literal@M@@QEAAHXZ"(ptr %v43)
  %t1 = call i32 @"?print@?$Literal@N@@QEAAHXZ"(ptr %v44)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?size@?$Literal@N@@QEAAHXZ"(ptr %v44)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"?where@@YAPEBQEBDXZ"()
  %t7 = load ptr, ptr %t6, align 8
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = add nsw i32 %t5, %t11
  %t13 = call i32 @"?use@@YAHAEBH@Z"(ptr @"?k@Plain@@2HB")
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?use@@YAHAEBH@Z"(ptr @"?j@Plain@@2HB")
  %t17 = mul nsw i32 %t16, 100000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"?print@?$Literal@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.1, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

$"?print@?$Literal@M@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?print@?$Literal@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.0, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

$"?print@?$Literal@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Literal@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?use@@YAHAEBH@Z"(ptr @"?k@?$Data@N@@2HB")
  ret i32 %t0
}

$"?size@?$Literal@N@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"%a\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%af\00", align 1

$"?spec@?$Data@N@@2QEBDEB" = comdat any

@"?spec@?$Data@N@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

$"?k@Plain@@2HB" = comdat any

@"?k@Plain@@2HB" = linkonce_odr dso_local constant i32 5, comdat, align 4

$"?j@Plain@@2HB" = comdat any

@"?j@Plain@@2HB" = linkonce_odr dso_local constant i32 6, comdat, align 4

$"?k@?$Data@N@@2HB" = comdat any

@"?k@?$Data@N@@2HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

