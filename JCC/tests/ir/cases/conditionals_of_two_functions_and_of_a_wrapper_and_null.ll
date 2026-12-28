target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?call@@YAXP6AXPEAH@Z0@Z"(ptr %a0, ptr %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %v18, align 8
  call void %t0(ptr %t1)
  ret void
}

define dso_local ptr @"?get@@YAPEAUT@@AEAUHolder@@_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca i8, align 1
  store ptr %a0, ptr %v39, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v40, align 1
  %t1 = load i8, ptr %v40, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t3, i64 8, i1 false)
  br label %L3
L2:
  %t4 = call ptr @"??0?$Ptr@UT@@@@QEAA@$$T@Z"(ptr %m0, ptr null)
  br label %L3
L3:
  %t5 = call ptr @"??B?$Ptr@UT@@@@QEBAPEAUT@@XZ"(ptr %m0)
  ret ptr %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 8
  store i32 100, ptr %v43, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi ptr [ @"?Add@@YAXPEAH@Z", %L1 ], [ @"?Sub@@YAXPEAH@Z", %L2 ]
  call void @"?call@@YAXP6AXPEAH@Z0@Z"(ptr %t0, ptr %v43)
  %t1 = load i32, ptr %v43, align 4
  %t2 = icmp sgt i32 %t1, 100
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi ptr [ @"?Sub@@YAXPEAH@Z", %L4 ], [ @"?Add@@YAXPEAH@Z", %L5 ]
  call void %t3(ptr %v43)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 7, ptr %v44, align 4
  %t4 = call ptr @"??0?$Ptr@UT@@@@QEAA@XZ"(ptr %v45)
  %t5 = call ptr @"??$?0UT@@@?$Ptr@UT@@@@QEAA@PEAUT@@@Z"(ptr %m0, ptr %v44)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 %m0, i64 8, i1 false)
  %t6 = load i32, ptr %v43, align 4
  %t7 = call ptr @"?get@@YAPEAUT@@AEAUHolder@@_N@Z"(ptr %v45, i1 zeroext true)
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = call ptr @"?get@@YAPEAUT@@AEAUHolder@@_N@Z"(ptr %v45, i1 zeroext false)
  %t12 = icmp eq ptr %t11, null
  br i1 %t12, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t13 = phi i32 [ 10000, %L7 ], [ 0, %L8 ]
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0?$Ptr@UT@@@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ptr@UT@@@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Ptr@UT@@@@QEBAPEAUT@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ptr@UT@@@@QEBAPEAUT@@XZ" = comdat any

define internal void @"?Add@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"?Sub@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0?$Ptr@UT@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ptr@UT@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UT@@@?$Ptr@UT@@@@QEAA@PEAUT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UT@@@?$Ptr@UT@@@@QEAA@PEAUT@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

