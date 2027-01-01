target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?one@@YAHD@Z"(i8 %a0) {
L0:
  %v25 = alloca i8, align 1
  store i8 %a0, ptr %v25, align 1
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$made@$MP6A?AUC@@H@Z1?factory@1@SA?AU1@H@Z@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$called@$MP6AHH@Z1?one@@YAHH@Z@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$called@$MP6AHH@Z1?one@@YAHH@Z@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$made@$MP6A?AUC@@H@Z1?factory@1@SA?AU1@H@Z@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?factory@C@@SA?AU1@H@Z"(i32 3)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$made@$MP6A?AUC@@H@Z1?factory@1@SA?AU1@H@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$called@$MP6AHH@Z1?one@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?one@@YAHH@Z"(i32 5)
  ret i32 %t0
}

$"??$called@$MP6AHH@Z1?one@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?factory@C@@SA?AU1@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v18, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?factory@C@@SA?AU1@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

