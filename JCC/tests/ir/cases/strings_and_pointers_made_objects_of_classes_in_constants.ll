target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?all@@3QBQEBHB" = internal constant [9 x ptr] [ptr @"?k@q2a2@@3HB", ptr @"?k@q2a5@@3HB", ptr @"?k@q2a6@@3HB", ptr @"?k@q2a8@@3HB", ptr @"?k@q2a9@@3HB", ptr @"?k@q2b1@@3HB", ptr @"?k@q2b2@@3HB", ptr @"?k@q2b3@@3HB", ptr @"?k@q2b4@@3HB"], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v154 = alloca i32, align 4
  %v155 = alloca ptr, align 8
  store i32 0, ptr %v154, align 4
  store ptr @"?all@@3QBQEBHB", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?all@@3QBQEBHB", i64 72
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %v155, align 8
  %t6 = load i32, ptr %v154, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load ptr, ptr %v155, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = and i32 %t10, 65535
  store i32 %t11, ptr %v154, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v154, align 4
  ret i32 %t14
}

@"?k@q2a2@@3HB" = internal constant [4 x i8] c"Y\02\00\00", align 4

@"?k@q2a5@@3HB" = internal constant [4 x i8] c"\0A\00\00\00", align 4

@"?k@q2a6@@3HB" = internal constant [4 x i8] c"!\00\00\00", align 4

@"?k@q2a8@@3HB" = internal constant [4 x i8] c"\22\00\00\00", align 4

@"?k@q2a9@@3HB" = internal constant [4 x i8] c"f\00\00\00", align 4

@"?k@q2b1@@3HB" = internal constant [4 x i8] c"\01\00\00\00", align 4

@"?k@q2b2@@3HB" = internal constant [4 x i8] c"\90\8E\03\00", align 4

@"?k@q2b3@@3HB" = internal constant [4 x i8] c"\C1\0D\00\00", align 4

@"?k@q2b4@@3HB" = internal constant [4 x i8] c"\0B0\00\00", align 4

