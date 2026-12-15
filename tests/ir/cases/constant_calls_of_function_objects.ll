target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?size_of@@3Usize_fn@@B" = comdat any

@"?size_of@@3Usize_fn@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?twice@@3Utwice_fn@@B" = comdat any

@"?twice@@3Utwice_fn@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?first@holder@@SAHXZ"()
  %t1 = call i32 @"??$value@$0CK@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?first@holder@@SAHXZ"() comdat {
L0:
  %v28 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 12, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?values@holder@@2QBHB", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v28, i64 %t5
  store i32 %t3, ptr %t6, align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v28, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = trunc i64 12 to i32
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"?first@holder@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$value@$0CK@@@YAHXZ"() comdat {
L0:
  ret i32 42
}

$"??$value@$0CK@@@YAHXZ" = comdat any

$"?values@holder@@2QBHB" = comdat any

@"?values@holder@@2QBHB" = linkonce_odr dso_local constant [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

