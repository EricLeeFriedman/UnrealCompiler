target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAJAEBUNarrow@@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v65 = alloca i32, align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store i32 0, ptr %v65, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = load i32, ptr %v65, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v65, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v65, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v65, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v65, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v65, align 4
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t10 = load i32, ptr %v65, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v65, align 4
  br i1 true, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t13 = load i32, ptr %v65, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v65, align 4
  br i1 false, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t16 = load i32, ptr %v65, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v65, align 4
  %t18 = call ptr @"??0Wide@@QEAA@J@Z"(ptr %m0, i32 7)
  %t19 = call ptr @"??0Holder@@QEAA@$$QEAUNarrow@@@Z"(ptr %v66, ptr %m0)
  %t20 = call ptr @"??0Wide@@QEAA@J@Z"(ptr %m1, i32 3)
  %t21 = call ptr @"??0DeepHolder@@QEAA@$$QEAUDeep@@@Z"(ptr %v67, ptr %m1)
  %t22 = load i32, ptr %v65, align 4
  %t23 = load i32, ptr %v66, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v67, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t25, %t27
  %t29 = call ptr @"??0Wide@@QEAA@J@Z"(ptr %m2, i32 5)
  %t30 = call i32 @"?take@@YAJAEBUNarrow@@@Z"(ptr %m2)
  %t31 = mul nsw i32 %t30, 100000
  %t32 = add nsw i32 %t28, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Wide@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@$$QEAUNarrow@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Holder@@QEAA@$$QEAUNarrow@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0DeepHolder@@QEAA@$$QEAUDeep@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0DeepHolder@@QEAA@$$QEAUDeep@@@Z" = comdat any

