target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %t0 = call i32 @"dispatch"(i32 0)
  %t1 = call i32 @"dispatch"(i32 1)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"dispatch"(i32 2)
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"sum_down"(i32 4)
  %t8 = mul nsw i32 %t7, 10000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal i32 @"dispatch"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  store i32 0, ptr %v14, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"static.13.0", i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  indirectbr ptr %t4, [label %L1, label %L2, label %L3]
L1:
  %t5 = load i32, ptr %v14, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v14, align 4
  br label %L2
L2:
  %t7 = load i32, ptr %v14, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %v14, align 4
  br label %L3
L3:
  %t9 = load i32, ptr %v14, align 4
  %t10 = add nsw i32 %t9, 100
  store i32 %t10, ptr %v14, align 4
  %t11 = load i32, ptr %v14, align 4
  ret i32 %t11
}

define internal i32 @"sum_down"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  store ptr blockaddress(@"sum_down", %L1), ptr %v17, align 8
  store i32 0, ptr %v18, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v15, align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr %v15, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %v18, align 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = icmp sgt i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v17, align 8
  indirectbr ptr %t6, [label %L1]
L3:
  %t7 = load i32, ptr %v18, align 4
  ret i32 %t7
}

@"static.13.0" = internal constant <{ ptr, ptr, ptr }> <{ ptr blockaddress(@"dispatch", %L1), ptr blockaddress(@"dispatch", %L2), ptr blockaddress(@"dispatch", %L3) }>, align 16

