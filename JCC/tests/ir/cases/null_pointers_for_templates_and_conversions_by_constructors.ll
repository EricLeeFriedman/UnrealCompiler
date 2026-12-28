target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?null_view@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0View@@QEAA@PEBD@Z"(ptr %m0, ptr null)
  %t1 = call i32 @"??$take@H@@YAHUView@@H@Z"(ptr %m0, i32 3)
  %t2 = call ptr @"??0View@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t3 = call i32 @"??$take@J@@YAHUView@@H@Z"(ptr %m1, i32 4)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local ptr @"?to_void@@YAPEBXPEBX@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  ret ptr %t0
}

define dso_local i32 @"?through_ptr@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 8
  store i32 4, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 8, i1 false)
  store ptr %v45, ptr %v46, align 8
  %t0 = call ptr @"??B?$Ptr@H@@QEGBAPEAHXZ"(ptr %v46)
  %t1 = call ptr @"?to_void@@YAPEBXPEBX@Z"(ptr %t0)
  %t2 = icmp eq ptr %t1, %v45
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?deep_bool@@YAHXZ"() {
L0:
  %v62 = alloca i32, align 4
  %v63 = alloca [8 x i8], align 8
  %v64 = alloca [8 x i8], align 8
  store i32 1, ptr %v62, align 4
  %t0 = call ptr @"??0?$Deep@H@@QEAA@PEAH@Z"(ptr %v63, ptr %v62)
  %t1 = call ptr @"??0?$Deep@H@@QEAA@PEAH@Z"(ptr %v64, ptr null)
  %t2 = call zeroext i1 @"??B?$Pimpl@H@@QEBA_NXZ"(ptr %v63)
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t5 = call zeroext i1 @"??B?$Pimpl@H@@QEBA_NXZ"(ptr %v64)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 1, %L4 ], [ 2, %L5 ]
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?cons_check@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?null_view@@YAHXZ"()
  %t1 = call i32 @"?through_ptr@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?deep_bool@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?cons_check@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v16, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0View@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@H@@YAHUView@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v30, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$take@H@@YAHUView@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@J@@YAHUView@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v30, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$take@J@@YAHUView@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Ptr@H@@QEGBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ptr@H@@QEGBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Deep@H@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v59, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Deep@H@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Pimpl@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$Pimpl@H@@QEBA_NXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

