target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"KeyA" = comdat any

@"KeyA" = weak_odr dso_local constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", comdat, align 4

@"?KeyB@@3UK@@B" = dso_local constant [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"KeyC" = dso_local constant [12 x i8] c"\07\00\00\00\08\00\00\00\09\00\00\00", align 4

@"?N1@@3HB" = dso_local constant i32 5, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"KeyA", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?KeyB@@3UK@@B", i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr @"KeyC", i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?N1@@3HB", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = icmp eq i32 %t9, 23
  br i1 %t10, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t11
}

