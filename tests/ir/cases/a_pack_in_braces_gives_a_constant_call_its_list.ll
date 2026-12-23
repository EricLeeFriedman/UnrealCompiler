target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?of@?$Sizes@ULarge@@USmall@@U2@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?of@?$Sizes@USmall@@ULarge@@U1@@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?of@?$Sizes@USmall@@U1@@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?of@?$Sizes@ULarge@@USmall@@U2@@@SAHXZ"() comdat {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca i64, align 8
  %v48 = alloca [2 x i8], align 1
  %v49 = alloca [9 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v48, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v49, i8 0, i64 9, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 9
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?of@?$Sizes@ULarge@@USmall@@U2@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Sizes@USmall@@ULarge@@U1@@@SAHXZ"() comdat {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca i64, align 8
  %v48 = alloca [9 x i8], align 1
  %v49 = alloca [9 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v48, i8 0, i64 9, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v49, i8 0, i64 9, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 9, %t0
  %t2 = add i64 %t1, 9
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?of@?$Sizes@USmall@@ULarge@@U1@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Sizes@USmall@@U1@@@SAHXZ"() comdat {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca i64, align 8
  %v48 = alloca [2 x i8], align 1
  %v49 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v48, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v49, i8 0, i64 2, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?of@?$Sizes@USmall@@U1@@@SAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

