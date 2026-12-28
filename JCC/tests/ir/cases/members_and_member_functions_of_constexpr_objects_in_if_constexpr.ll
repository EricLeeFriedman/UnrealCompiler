target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Broad@@3UTable@@B" = comdat any

@"?Broad@@3UTable@@B" = linkonce_odr dso_local constant [16 x i8] c"\04\00\00\00\01\01\00\00\01\00\00\00\01\00\00\00", comdat, align 4

$"?Some@@3UListed@@B" = comdat any

@"?Some@@3UListed@@B" = linkonce_odr dso_local constant [3 x i8] c"\00\01\00", comdat, align 1

$"?Agg@@3UPlain@@B" = comdat any

@"?Agg@@3UPlain@@B" = linkonce_odr dso_local constant [8 x i8] c"\04\00\00\00\00\01\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$broadcastable@HM@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$broadcastable@MH@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$broadcastable@NN@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$reads@H@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$broadcastable@HM@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$broadcastable@HM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$broadcastable@MH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$broadcastable@MH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$broadcastable@NN@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$broadcastable@NN@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$reads@H@@YAHXZ"() comdat {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca [16 x i8], align 4
  store i32 0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v61, align 4
  %t2 = load i32, ptr %v61, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v61, align 4
  %t4 = load i32, ptr %v61, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v61, align 4
  %t6 = load i32, ptr %v61, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v61, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v62, ptr align 4 @.const.0, i64 16, i1 false)
  %t8 = load i32, ptr %v61, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v61, align 4
  %t10 = load i32, ptr %v61, align 4
  ret i32 %t10
}

$"??$reads@H@@YAHXZ" = comdat any

@.const.0 = private unnamed_addr constant [16 x i8] c"\04\00\00\00\01\01\00\00\01\00\00\00\01\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

