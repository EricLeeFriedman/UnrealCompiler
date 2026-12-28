target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?object@@3UObject@@B" = internal constant [16 x i8] c"\05\00\00\00\04\00\00\00\04\00\00\00\09\00\00\00", align 4

@"?numbers@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?number@@3UNumber@@B" = internal constant [1 x i8] c"\00", align 1

@"?of_member@@3U?$Sized@$03@@A" = dso_local global [4 x i8] zeroinitializer, align 1

@"?bound@@3PAHA" = dso_local global [2 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  switch i32 4, label %L1 [
    i32 4, label %L2
  ]
L2:
  %t0 = add i64 4, 8
  %t1 = trunc i64 %t0 to i32
  %t2 = sub nsw i32 %t1, 12
  ret i32 %t2
L1:
  ret i32 1
}

