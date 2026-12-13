target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?AllPoolDesc@@3QBUFPoolDesc@@B" = internal constant [24 x i8] c"@\00\00\00\E0\00\00\00`\00\00\00\90\00\00\00\80\00\00\00P\00\00\00", align 4

define dso_local ptr @"?Get@@YAAEBUFPoolDesc@@I@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = zext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?AllPoolDesc@@3QBUFPoolDesc@@B", i64 %t2
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?Get@@YAAEBUFPoolDesc@@I@Z"(i32 1)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"?Get@@YAAEBUFPoolDesc@@I@Z"(i32 2)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add i32 %t1, %t4
  ret i32 %t5
}

