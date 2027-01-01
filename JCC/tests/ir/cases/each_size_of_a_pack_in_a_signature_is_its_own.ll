target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  store i32 311, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = add nsw i32 %t1, 311
  store i32 %t2, ptr %v56, align 4
  %t3 = load i32, ptr %v56, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t4, 311
  store i32 %t5, ptr %v56, align 4
  %t6 = load i32, ptr %v56, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = add nsw i32 %t7, 309
  store i32 %t8, ptr %v56, align 4
  %t9 = load i32, ptr %v56, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t10, 311
  store i32 %t11, ptr %v56, align 4
  %t12 = load i32, ptr %v56, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = load i8, ptr %m0, align 1
  %t15 = call i32 @"??$by_default@$0A@$00U?$V@$00$07@@@@YAHU?$Q@$0A@$00@@@Z"(i8 %t14)
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$by_default@$0A@$00U?$V@$00$07@@@@YAHU?$Q@$0A@$00@@@Z"(i8 %a0) comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  ret i32 209
}

$"??$by_default@$0A@$00U?$V@$00$07@@@@YAHU?$Q@$0A@$00@@@Z" = comdat any

