target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0AEAUNone@@@?$View@H@@QEAA@AEAUNone@@@Z"(ptr %v43, ptr %v41)
  call void @"??BOwn@@QEBA?AU?$View@H@@XZ"(ptr %v42, ptr sret([4 x i8]) align 4 %v44)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t2 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t3 = add nsw i32 %t1, %t2
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t4 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t5 = add nsw i32 %t3, %t4
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t6 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t7 = add nsw i32 %t5, %t6
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t8 = phi i32 [ 10000, %L13 ], [ 0, %L14 ]
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v43, align 4
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v44, align 4
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0AEAUNone@@@?$View@H@@QEAA@AEAUNone@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUNone@@@?$View@H@@QEAA@AEAUNone@@@Z" = comdat any

define linkonce_odr dso_local void @"??BOwn@@QEBA?AU?$View@H@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$View@H@@QEAA@PEBD@Z"(ptr %ret, ptr @.str.0)
  ret void
}

$"??BOwn@@QEBA?AU?$View@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@H@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$View@H@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

