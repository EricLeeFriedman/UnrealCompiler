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
  %t7 = call i32 @"??$many@ULarge@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?of@?$Sizes@ULarge@@USmall@@U2@@@SAHXZ"() comdat {
L0:
  %v51 = alloca i64, align 8
  %v52 = alloca i64, align 8
  %v53 = alloca [2 x i8], align 1
  %v54 = alloca [9 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v53, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 9, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 9
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?of@?$Sizes@ULarge@@USmall@@U2@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Sizes@USmall@@ULarge@@U1@@@SAHXZ"() comdat {
L0:
  %v51 = alloca i64, align 8
  %v52 = alloca i64, align 8
  %v53 = alloca [9 x i8], align 1
  %v54 = alloca [9 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v53, i8 0, i64 9, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 9, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 9, %t0
  %t2 = add i64 %t1, 9
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?of@?$Sizes@USmall@@ULarge@@U1@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Sizes@USmall@@U1@@@SAHXZ"() comdat {
L0:
  %v51 = alloca i64, align 8
  %v52 = alloca i64, align 8
  %v53 = alloca [2 x i8], align 1
  %v54 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v53, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 2, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?of@?$Sizes@USmall@@U1@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$many@ULarge@@@@YAHXZ"() comdat {
L0:
  %v43 = alloca i64, align 8
  %v44 = alloca [49 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 49, i1 false)
  %t0 = trunc i64 49 to i32
  ret i32 %t0
}

$"??$many@ULarge@@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

