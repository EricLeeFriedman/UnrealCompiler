target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?u_in_register@@YAHHUHoldsPlain@@H@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  store i32 %a1, ptr %v70, align 4
  store i32 %a2, ptr %v71, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = load i32, ptr %v69, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v71, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?u_by_address@@YAHHUImplicit@@H@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v73 = alloca i32, align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  store ptr %a1, ptr %v74, align 8
  store i32 %a2, ptr %v75, align 4
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v73, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v75, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?u_both@@YAHHUBoth@@H@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v77 = alloca i32, align 4
  %v78 = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  store ptr %a1, ptr %v78, align 8
  store i32 %a2, ptr %v79, align 4
  %t0 = load ptr, ptr %v78, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v77, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v79, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?u_friend@@YAHHUHoldsFriendly@@H@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v81 = alloca i32, align 4
  %v82 = alloca [8 x i8], align 4
  %v83 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  store i64 %a1, ptr %v82, align 4
  store i32 %a2, ptr %v83, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = load i32, ptr %v81, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v83, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?u_const_one@@YAHHUAlone@@H@Z"(i32 %a0, i8 %a1, i32 %a2) {
L0:
  %v85 = alloca i32, align 4
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  store i8 %a1, ptr %v86, align 1
  store i32 %a2, ptr %v87, align 4
  %t0 = load i32, ptr %v85, align 4
  %t1 = load i32, ptr %v87, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v90 = alloca i32, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = and i32 %t0, 2147483647
  ret i32 %t1
}

