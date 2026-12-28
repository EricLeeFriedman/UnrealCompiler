target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?address@@YAPEBUV@@AEBU1@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

define dso_local void @"?make@@YA?AU?$GObj@$00UV@@@@AEBUV@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"??0?$GObj@$00UV@@@@QEAA@AEBUV@@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0V@@QEAA@H@Z"(ptr %v44, i32 7)
  %t1 = call ptr @"??0?$GObj@$00UV@@@@QEAA@AEBUV@@@Z"(ptr %v45, ptr %v44)
  %t2 = call ptr @"??B?$GObj@$00UV@@@@QEBAAEBUV@@XZ"(ptr %v45)
  %t3 = call ptr @"?address@@YAPEBUV@@AEBU1@@Z"(ptr %t2)
  %t4 = icmp eq ptr %t3, %v44
  br i1 %t4, label %L1, label %L2
L1:
  call void @"?make@@YA?AU?$GObj@$00UV@@@@AEBUV@@@Z"(ptr sret([8 x i8]) align 8 %m0, ptr %v44)
  %t5 = call ptr @"??B?$GObj@$00UV@@@@QEBAAEBUV@@XZ"(ptr %m0)
  %t6 = call ptr @"?address@@YAPEBUV@@AEBU1@@Z"(ptr %t5)
  %t7 = icmp eq ptr %t6, %v44
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = call ptr @"??B?$GObj@$00UV@@@@QEBAAEBUV@@XZ"(ptr %v45)
  %t10 = icmp eq ptr %t9, %v44
  br label %L4
L4:
  %t11 = phi i1 [ false, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t12 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  call void @"??1V@@QEAA@XZ"(ptr %v44)
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0?$GObj@$00UV@@@@QEAA@AEBUV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$GObj@$00UV@@@@QEAA@AEBUV@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$GObj@$00UV@@@@QEBAAEBUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$GObj@$00UV@@@@QEBAAEBUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??1V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1V@@QEAA@XZ" = comdat any

