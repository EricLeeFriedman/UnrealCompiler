target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [12 x i8], align 4
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 8, i1 false)
  store i32 5, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 8, i1 false)
  store ptr %v49, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v51, i8 0, i64 1, i1 false)
  %t0 = call ptr @"??B?$Ptr@UActor@@@@QEBAPEAUActor@@XZ"(ptr %v50)
  %t1 = call ptr @"??$value@H@Property@@QEBAPEAHPEAUObject@@@Z"(ptr %v51, ptr %t0)
  store ptr %t1, ptr %v52, align 8
  %t2 = call ptr @"??B?$Ptr@UActor@@@@QEBAPEAUActor@@XZ"(ptr %v50)
  %t3 = call i32 @"?at@Property@@QEBAHPEAUObject@@@Z"(ptr %v51, ptr %t2)
  %t4 = load ptr, ptr %v52, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v52, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ %t8, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t3, %t9
  %t11 = call ptr @"??B?$Ptr@UActor@@@@QEBAPEAUActor@@XZ"(ptr %v50)
  %t12 = call i32 @"?near@Property@@QEBAHPEAUMiddle@@@Z"(ptr %v51, ptr %t11)
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??B?$Ptr@UActor@@@@QEBAPEAUActor@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ptr@UActor@@@@QEBAPEAUActor@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$value@H@Property@@QEBAPEAHPEAUObject@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$value@H@Property@@QEBAPEAHPEAUObject@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?at@Property@@QEBAHPEAUObject@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?at@Property@@QEBAHPEAUObject@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?near@Property@@QEBAHPEAUMiddle@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 10
}

$"?near@Property@@QEBAHPEAUMiddle@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

