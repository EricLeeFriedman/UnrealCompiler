target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 5, ptr %v72, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t0, ptr %v73, align 4
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 0, %L4 ], [ 10, %L5 ]
  %t2 = load i32, ptr %v73, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v73, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t4 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t5 = load i32, ptr %v73, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v73, align 4
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t7 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t8 = load i32, ptr %v73, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v73, align 4
  %t10 = load i32, ptr %v73, align 4
  store i32 2, ptr %m0, align 4
  %t11 = call i32 @"??$call@P8Q@@EAAHH@_EAEAU1@H@Invoker@@SAHP8Q@@EAAHH@_EAEAU1@$$QEAH@Z"(ptr @"?t@Q@@QEAAHH@Z", ptr %v72, ptr %m0)
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?t@Q@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  ret i32 %t4
}

$"?t@Q@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@P8Q@@EAAHH@_EAEAU1@H@Invoker@@SAHP8Q@@EAAHH@_EAEAU1@$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  store ptr %a2, ptr %v75, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load ptr, ptr %v75, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 %t1(ptr %t0, i32 %t3)
  ret i32 %t4
}

$"??$call@P8Q@@EAAHH@_EAEAU1@H@Invoker@@SAHP8Q@@EAAHH@_EAEAU1@$$QEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

@"?w@@3PEAUQ@@EA" = external dso_local global ptr, align 8

@"?tp@@3P8Q@@EAAHH@_EEQ1@" = external dso_local global ptr, align 8

@"?takes_throwing@@3P6AXUThrowing@@@_EEA" = external dso_local global ptr, align 8

@"?takes_quiet@@3P6AXUQuiet@@@_EEA" = external dso_local global ptr, align 8

