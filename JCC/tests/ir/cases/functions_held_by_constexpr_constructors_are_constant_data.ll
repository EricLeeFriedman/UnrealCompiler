target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g1@@3UCF@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?fn0@@YAHH@Z", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?g2@@3UCF@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?fn1@@YAHH@Z", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

@"?arr@@3PAUCF@@A" = dso_local global <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @"?fn1@@YAHH@Z", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?fn0@@YAHH@Z", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 16

@"?a1@@3UCF@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?fn0@@YAHH@Z", [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

@"?tp@@3U?$Tup@P6AHH@ZH@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @"?fn0@@YAHH@Z" }>, align 8

@"?h@@3U?$Holder@$MP6AHH@Z1?fn0@@YAHH@Z$MP6AHH@Z1?fn1@@YAHH@Z@@A" = dso_local global <{ ptr, ptr }> <{ ptr @"?fn1@@YAHH@Z", ptr @"?fn0@@YAHH@Z" }>, align 8

@"?d1@@3UD1@@A" = dso_local global <{ ptr }> <{ ptr @"?fn1@@YAHH@Z" }>, align 8

@"?d3@@3UD3@@A" = dso_local global [4 x i8] c"\06\00\00\00", align 4

@"?many@@3U?$Many@UB0@@UE0@@@@A" = dso_local global [8 x i8] c"\00\00\00\00\09\00\00\00", align 4

@"?each@@3U?$TupBase@U?$Seq@$0A@$00$01@@HP6AHH@Z_J@@A" = dso_local global <{ [8 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @"?fn1@@YAHH@Z", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?fn0@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?fn1@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?g1@@3UCF@@A", align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr @"?g2@@3UCF@@A", align 8
  %t3 = call i32 %t2(i32 2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr @"?arr@@3PAUCF@@A", i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(i32 3)
  %t10 = add nsw i32 %t4, %t9
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr @"?arr@@3PAUCF@@A", i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t10, %t15
  %t17 = load ptr, ptr @"?a1@@3UCF@@A", align 8
  %t18 = call i32 %t17(i32 4)
  %t19 = add nsw i32 %t16, %t18
  %t20 = getelementptr inbounds i8, ptr @"?tp@@3U?$Tup@P6AHH@ZH@@A", i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call i32 %t21(i32 5)
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr @"?h@@3U?$Holder@$MP6AHH@Z1?fn0@@YAHH@Z$MP6AHH@Z1?fn1@@YAHH@Z@@A", i64 8
  %t25 = load ptr, ptr %t24, align 8
  %t26 = call i32 %t25(i32 6)
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr @"?d1@@3UD1@@A", align 8
  %t29 = call i32 %t28(i32 7)
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr @"?d3@@3UD3@@A", align 4
  %t32 = add nsw i32 %t30, %t31
  %t33 = getelementptr inbounds i8, ptr @"?many@@3U?$Many@UB0@@UE0@@@@A", i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  %t36 = call i32 @"?fn1@@YAHH@Z"(i32 8)
  %t37 = mul nsw i32 %t36, 10
  %t38 = add nsw i32 %t35, %t37
  %t39 = call i32 @"?fn0@@YAHH@Z"(i32 9)
  %t40 = mul nsw i32 %t39, 100
  %t41 = add nsw i32 %t38, %t40
  %t42 = load i32, ptr @"?each@@3U?$TupBase@U?$Seq@$0A@$00$01@@HP6AHH@Z_J@@A", align 4
  %t43 = mul nsw i32 %t42, 1000
  %t44 = add nsw i32 %t41, %t43
  %t45 = getelementptr inbounds i8, ptr @"?each@@3U?$TupBase@U?$Seq@$0A@$00$01@@HP6AHH@Z_J@@A", i64 8
  %t46 = load ptr, ptr %t45, align 8
  %t47 = call i32 %t46(i32 10)
  %t48 = mul nsw i32 %t47, 10000
  %t49 = add nsw i32 %t44, %t48
  %t50 = getelementptr inbounds i8, ptr @"?each@@3U?$TupBase@U?$Seq@$0A@$00$01@@HP6AHH@Z_J@@A", i64 16
  %t51 = load i64, ptr %t50, align 8
  %t52 = trunc i64 %t51 to i32
  %t53 = mul nsw i32 %t52, 100000
  %t54 = add nsw i32 %t49, %t53
  ret i32 %t54
}

