target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3VLN@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Name@S@@2VLN@@B", i64 12
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr @"?Two@S@@2VLN@@B", align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = sext i8 84 to i32
  %t9 = icmp eq i32 %t7, %t8
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load ptr, ptr @"?G@@3VLN@@B", align 8
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = sext i8 71 to i32
  %t17 = icmp eq i32 %t15, %t16
  br label %L4
L4:
  %t18 = phi i1 [ false, %L2 ], [ %t17, %L3 ]
  br i1 %t18, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t19 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t19
}

@.str.0 = private unnamed_addr constant [5 x i16] [i16 69, i16 120, i16 101, i16 99, i16 0], align 2

@.str.1 = private unnamed_addr constant [4 x i8] c"Two\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"G\00", align 1

@.str.3 = private unnamed_addr constant [5 x i16] [i16 69, i16 120, i16 101, i16 99, i16 0], align 2

@.str.4 = private unnamed_addr constant [4 x i8] c"Two\00", align 1

$"?Name@S@@2VLN@@B" = comdat any

@"?Name@S@@2VLN@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.3, [8 x i8] c"\00\00\00\00\01\00\00\00" }>, comdat, align 8

$"?Two@S@@2VLN@@B" = comdat any

@"?Two@S@@2VLN@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.4, [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 8

