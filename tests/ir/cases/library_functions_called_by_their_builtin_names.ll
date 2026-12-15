target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca [8 x i8], align 1
  %v13 = alloca [4 x i32], align 4
  %t0 = call ptr @"memset"(ptr %v13, i32 0, i64 16)
  %t1 = call ptr @"strcpy"(ptr %v12, ptr @.str.0)
  %t2 = call i32 @"strcmp"(ptr %v12, ptr @.str.1)
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  call void @"abort"()
  br label %L2
L2:
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v13, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = sub nsw i32 0, 7
  %t9 = call i32 @"abs"(i32 %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i64 @strlen(ptr %v12)
  %t13 = trunc i64 %t12 to i32
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

declare i64 @strlen(ptr)

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare dso_local ptr @"memset"(ptr, i32, i64)

declare dso_local ptr @"strcpy"(ptr, ptr)

declare dso_local i32 @"strcmp"(ptr, ptr)

declare dso_local void @"abort"()

declare dso_local i32 @"abs"(i32)

