target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Tags@Bucket@@2PAEA" = dso_local global [4 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?defrag@@YAXXZ"()
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @"?Tags@Bucket@@2PAEA", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = add i8 %t2, 1
  store i8 %t3, ptr %t1, align 1
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr @"?All@Ser@@2PAPEBUCfg@@A", i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 2 to i64
  %t10 = getelementptr inbounds i8, ptr @"?Tags@Bucket@@2PAEA", i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t8, %t13
  %t15 = trunc i64 4 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local void @"?defrag@@YAXXZ"() comdat {
L0:
  ret void
}

$"?defrag@@YAXXZ" = comdat any

$"?Q@Ser@@2UCfg@@B" = comdat any

@"?Q@Ser@@2UCfg@@B" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?All@Ser@@2PAPEBUCfg@@A" = comdat any

@"?All@Ser@@2PAPEBUCfg@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?Q@Ser@@2UCfg@@B", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 16

