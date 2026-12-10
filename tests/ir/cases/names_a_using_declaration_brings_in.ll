target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?V@N@@3HA" = dso_local global i32 3, align 4

@"?F@N@@3P6AHH@ZEA" = dso_local global ptr null, align 8

define dso_local i32 @"?use@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr @"?V@N@@3HA", align 4
  %t1 = load ptr, ptr @"?F@N@@3P6AHH@ZEA", align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr @"?F@N@@3P6AHH@ZEA", align 8
  %t4 = load i32, ptr %v30, align 4
  %t5 = call i32 %t3(i32 %t4)
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t0, %t6
  %t8 = fptosi float 0x4000000000000000 to i32
  %t9 = add nsw i32 %t7, %t8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t10 = call i32 @"?get@D@@QEBAHXZ"(ptr %m0)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?use@@YAHH@Z"(i32 5)
  %t1 = add nsw i32 3, 2
  %t2 = add nsw i32 %t1, 5
  %t3 = icmp eq i32 %t0, %t2
  br i1 %t3, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t4 = call i32 @"?pick@?$TD@N@@QEBAHHH@Z"(ptr %m0, i32 1, i32 2)
  %t5 = icmp eq i32 %t4, 1
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t7 = call i32 @"?pick@?$TD@D@@QEBAHHH@Z"(ptr %m1, i32 1, i32 2)
  %t8 = icmp eq i32 %t7, 2
  br label %L4
L4:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t10 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?get@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = add nsw i32 1, 4
  ret i32 %t0
}

$"?get@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pick@?$TD@N@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = icmp ne i32 1, 0
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi ptr [ %v44, %L1 ], [ %v45, %L2 ]
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?pick@?$TD@N@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick@?$TD@D@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = icmp ne i32 0, 0
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi ptr [ %v44, %L1 ], [ %v45, %L2 ]
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?pick@?$TD@D@@QEBAHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

