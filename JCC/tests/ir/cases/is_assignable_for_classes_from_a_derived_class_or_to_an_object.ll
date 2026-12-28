target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0?$TId@UCap@@@@QEAA@H@Z"(ptr @"?ID@Cap@@2U?$TId@UCap@@@@A", i32 3)
  ret void
}

@"?ID@Cap@@2U?$TId@UCap@@@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  store i32 0, ptr %v50, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = shl i32 %t0, 0
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v50, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t5 = shl i32 %t4, 1
  %t6 = load i32, ptr %v50, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v50, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t8 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  %t9 = shl i32 %t8, 2
  %t10 = load i32, ptr %v50, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v50, align 4
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t12 = phi i32 [ 1, %L10 ], [ 0, %L11 ]
  %t13 = shl i32 %t12, 3
  %t14 = load i32, ptr %v50, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v50, align 4
  br i1 true, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t16 = phi i32 [ 1, %L13 ], [ 0, %L14 ]
  %t17 = shl i32 %t16, 4
  %t18 = load i32, ptr %v50, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v50, align 4
  br i1 false, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t20 = phi i32 [ 1, %L16 ], [ 0, %L17 ]
  %t21 = shl i32 %t20, 5
  %t22 = load i32, ptr %v50, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v50, align 4
  %t24 = sub nsw i32 0, 1
  store i32 %t24, ptr %v51, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 @"?ID@Cap@@2U?$TId@UCap@@@@A", i64 4, i1 false)
  %t25 = load i32, ptr %v51, align 4
  store i32 %t25, ptr %v52, align 4
  call void @"?Get@Cap@@SA?AU?$TId@UCap@@@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %m0, i64 4, i1 false)
  %t26 = load i32, ptr %v50, align 4
  %t27 = load i32, ptr %v52, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr %v51, align 4
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0?$TId@UCap@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v19, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TId@UCap@@@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?Get@Cap@@SA?AU?$TId@UCap@@@@XZ"(ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %t0 = call ptr @"??0?$TId@UCap@@@@QEAA@H@Z"(ptr %ret, i32 4)
  ret void
}

$"?Get@Cap@@SA?AU?$TId@UCap@@@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

