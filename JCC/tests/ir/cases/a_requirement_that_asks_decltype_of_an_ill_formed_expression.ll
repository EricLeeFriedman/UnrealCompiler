target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 1, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  store i32 7, ptr %v62, align 4
  %t0 = getelementptr inbounds i8, ptr %v62, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = call i32 @"?p1@@YAHAEBUSmall@@@Z"(ptr %v59)
  %t2 = call i32 @"?p2@@YAHAEBUSmall@@@Z"(ptr %v59)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$p1@AEAUConv@@@@YAHAEAUConv@@@Z"(ptr %v60)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"??$data@AEAUHas@@@@YAPEBDAEAUHas@@@Z"(ptr %v61)
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t7, %t13
  %t15 = call ptr @"??$data@AEAUConv@@@@YA?A_PAEAUConv@@@Z"(ptr %v60)
  %t16 = sext i32 0 to i64
  %t17 = getelementptr inbounds i8, ptr %t15, i64 %t16
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = add nsw i32 %t14, %t19
  %t21 = call ptr @"??$data@AEAY01H@@YA?A_PAEAY01H@Z"(ptr %v62)
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = add nsw i32 %t20, %t26
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"?p1@@YAHAEBUSmall@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 2
}

$"?p1@@YAHAEBUSmall@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?p2@@YAHAEBUSmall@@@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  ret i32 2
}

$"?p2@@YAHAEBUSmall@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p1@AEAUConv@@@@YAHAEAUConv@@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

$"??$p1@AEAUConv@@@@YAHAEAUConv@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$data@AEAUHas@@@@YAPEBDAEAUHas@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"?get@Has@@QEAAPEBDXZ"(ptr %t0)
  ret ptr %t1
}

$"??$data@AEAUHas@@@@YAPEBDAEAUHas@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$data@AEAUConv@@@@YA?A_PAEAUConv@@@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call ptr @"??BConv@@QEBAPEBDXZ"(ptr %t0)
  ret ptr %t1
}

$"??$data@AEAUConv@@@@YA?A_PAEAUConv@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$data@AEAY01H@@YA?A_PAEAY01H@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  ret ptr %t0
}

$"??$data@AEAY01H@@YA?A_PAEAY01H@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@Has@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.0
}

$"?get@Has@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??BConv@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.1
}

$"??BConv@@QEBAPEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

