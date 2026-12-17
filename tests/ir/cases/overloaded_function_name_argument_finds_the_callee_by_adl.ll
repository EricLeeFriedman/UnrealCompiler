target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@N1@@YAHP6AHPEAX@Z@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = call i32 %t0(ptr null)
  ret i32 %t1
}

define dso_local i32 @"?g@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 7
}

define dso_local i32 @"?g@@YAJUX@N1@@@Z"(i8 %a0) {
L0:
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v19, align 1
  ret i32 9
}

define dso_local i32 @"?by_address@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@N1@@YAHP6AHPEAX@Z@Z"(ptr @"?g@@YAHPEAX@Z")
  ret i32 %t0
}

define dso_local i32 @"?by_name@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@N1@@YAHP6AHPEAX@Z@Z"(ptr @"?g@@YAHPEAX@Z")
  ret i32 %t0
}

define dso_local i32 @"?parenthesized@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@N1@@YAHP6AHPEAX@Z@Z"(ptr @"?g@@YAHPEAX@Z")
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?by_address@@YAHXZ"()
  %t1 = call i32 @"?by_name@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?parenthesized@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

