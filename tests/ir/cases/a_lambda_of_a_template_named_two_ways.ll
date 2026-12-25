target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f5@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$counter@UItem@N@@@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"??$counter@UItem@N@@@@YAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = call ptr @"??$counter@UOther@N@@@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = call ptr @"??$counter@UItem@N@@@@YAAEAHXZ"()
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YAHXZ"()
  %t1 = call i32 @"?f2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?f5@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = trunc i64 4 to i32
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$make@UItem@N@@@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %v34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v34, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$mk@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@YA?AU?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t1)
  ret void
}

$"??$make@UItem@N@@@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$counter@UItem@N@@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1???$counter@UItem@N@@@@YAAEAHXZ@4HA"
}

$"??$counter@UItem@N@@@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$counter@UOther@N@@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1???$counter@UOther@N@@@@YAAEAHXZ@4HA"
}

$"??$counter@UOther@N@@@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"??$mk@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@YA?AU?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v27, i64 4, i1 false)
  ret void
}

$"??$mk@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@YA?AU?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@Z" = comdat any

define dso_local i32 @"?f1@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  call void @"??$make@UItem@N@@@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %v41, i32 1)
  %t0 = call i32 @"??R?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@QEBAHH@Z"(ptr %v41, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?f2@@YAHXZ"() {
L0:
  %v44 = alloca [4 x i8], align 4
  call void @"??$make@UItem@N@@@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %v44, i32 2)
  %t0 = call i32 @"??R?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@QEBAHH@Z"(ptr %v44, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?f3@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  call void @"??$make@UItem@N@@@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %v46, i32 3)
  %t0 = call i32 @"??R?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@QEBAHH@Z"(ptr %v46, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?f4@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  call void @"??$make@UItem@N@@@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %v59, i32 4)
  %t0 = call i32 @"??R?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@QEBAHH@Z"(ptr %v59, i32 5)
  %t1 = mul nsw i32 100, 1
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??R?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v24, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??R?$hold@V<lambda_1>@?1???$make@UItem@N@@@@YA?A_PH@Z@@@QEBAHH@Z" = comdat any

$"?n@?1???$counter@UItem@N@@@@YAAEAHXZ@4HA" = comdat any

@"?n@?1???$counter@UItem@N@@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$counter@UOther@N@@@@YAAEAHXZ@4HA" = comdat any

@"?n@?1???$counter@UOther@N@@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

