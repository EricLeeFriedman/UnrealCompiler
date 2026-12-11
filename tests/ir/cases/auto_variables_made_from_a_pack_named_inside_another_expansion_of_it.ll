target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?F@?$Ex@$0A@$00@@SAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?F@?$Ex@$0A@$00@@SAHXZ"() comdat {
L0:
  %v29 = alloca [8 x i8], align 4
  %v30 = alloca [2 x i32], align 4
  %t0 = add nsw i32 0, 1
  %t1 = add nsw i32 1, 1
  %t2 = call i64 @"??$Make@HH@@YA?AU?$Pair@HH@@HH@Z"(i32 %t0, i32 %t1)
  store i64 %t2, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  %t3 = call i32 @"?get@?$Pair@HH@@QEBAHH@Z"(ptr %v29, i32 0)
  store i32 %t3, ptr %v30, align 4
  %t4 = getelementptr inbounds i8, ptr %v30, i64 4
  %t5 = call i32 @"?get@?$Pair@HH@@QEBAHH@Z"(ptr %v29, i32 1)
  store i32 %t5, ptr %t4, align 4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v30, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v30, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

$"?F@?$Ex@$0A@$00@@SAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$Make@HH@@YA?AU?$Pair@HH@@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$Make@HH@@YA?AU?$Pair@HH@@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Pair@HH@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v18, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?get@?$Pair@HH@@QEBAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

