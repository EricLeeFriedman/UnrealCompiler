target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHN@Z"(double %a0) {
L0:
  %v11 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?g@N@Q@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 2
}

define dso_local i32 @"?nearer@M@Q@@YAHXZ"() {
L0:
  %t0 = fptosi double 0x3FF0000000000000 to i32
  %t1 = call i32 @"?g@N@Q@@YAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 40
  ret i32 %t2
}

define dso_local i32 @"?h@Far@@YAHH@Z"(i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  ret i32 5
}

define dso_local i32 @"?h@P@@YAHH@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i32 6
}

define dso_local i32 @"?in_a_body@P@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@P@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?taken@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?by_address@E@D@@YAHXZ"() {
L0:
  %t0 = call i32 @"?taken@@YAHP6AHH@Z@Z"(ptr @"?h@Far@@YAHH@Z")
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?nearer@M@Q@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?in_a_body@P@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?by_address@E@D@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

