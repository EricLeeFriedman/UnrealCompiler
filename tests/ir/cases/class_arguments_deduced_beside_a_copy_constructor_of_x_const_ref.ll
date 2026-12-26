target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$Lock@$$V@@QEAA@XZ"(ptr %v42)
  %t1 = call ptr @"??0?$Lock@UMutex@@@@QEAA@AEAUMutex@@@Z"(ptr %v43, ptr %v40)
  %t2 = call ptr @"??0?$Lock@UMutex@@U1@@@QEAA@AEAUMutex@@0@Z"(ptr %v44, ptr %v40, ptr %v41)
  %t3 = call i32 @"?count@?$Lock@$$V@@QEAAHXZ"(ptr %v42)
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L1
L1:
  %t5 = call i32 @"?count@?$Lock@UMutex@@@@QEAAHXZ"(ptr %v43)
  %t6 = icmp ne i32 %t5, 1
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = call i32 @"?count@?$Lock@UMutex@@U1@@@QEAAHXZ"(ptr %v44)
  %t9 = icmp ne i32 %t8, 2
  br label %L4
L4:
  %t10 = phi i1 [ true, %L2 ], [ %t9, %L3 ]
  br i1 %t10, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t11 = load i32, ptr %v40, align 4
  %t12 = icmp eq i32 %t11, 2
  br i1 %t12, label %L7, label %L8
L7:
  %t13 = load i32, ptr %v41, align 4
  %t14 = icmp eq i32 %t13, 1
  br label %L8
L8:
  %t15 = phi i1 [ false, %L6 ], [ %t14, %L7 ]
  br i1 %t15, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t16 = phi i32 [ 0, %L9 ], [ 2, %L10 ]
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0?$Lock@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Lock@$$V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lock@UMutex@@@@QEAA@AEAUMutex@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Lock@UMutex@@@@QEAA@AEAUMutex@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lock@UMutex@@U1@@@QEAA@AEAUMutex@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v47, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Lock@UMutex@@U1@@@QEAA@AEAUMutex@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@?$Lock@$$V@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?count@?$Lock@$$V@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$Lock@UMutex@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?count@?$Lock@UMutex@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$Lock@UMutex@@U1@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"?count@?$Lock@UMutex@@U1@@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

