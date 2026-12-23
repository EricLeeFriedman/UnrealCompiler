target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 4, ptr %v72, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v72, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$function@HH@@YAHV?$s@H@@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"??$g@H@@YAHH@Z"(i32 1)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$g@_J@@YAH_J@Z"(i64 1)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t9 = load i32, ptr %m1, align 4
  %t10 = call i32 @"??$h@UA@@@@YAHUA@@@Z"(i32 %t9)
  %t11 = add nsw i32 %t8, %t10
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t12 = load i32, ptr %m2, align 4
  %t13 = call i32 @"??$h@UB@@@@YAHUB@@@Z"(i32 %t12)
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$function@HH@@YAHV?$s@H@@@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$function@HH@@YAHV?$s@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 1
}

$"??$g@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v50 = alloca i64, align 8
  store i64 %a0, ptr %v50, align 8
  ret i32 2
}

$"??$g@_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@UA@@@@YAHUA@@@Z"(i32 %a0) comdat {
L0:
  %v54 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 10
}

$"??$h@UA@@@@YAHUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@UB@@@@YAHUB@@@Z"(i32 %a0) comdat {
L0:
  %v60 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v60, align 4
  ret i32 20
}

$"??$h@UB@@@@YAHUB@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

