target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3UBox@@B" = internal constant [2 x i8] c"\00\01", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g@@3UBox@@B", i64 1
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i8, ptr @"?g@@3UBox@@B", align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 2, %t5
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  ret i32 %t8
}

