target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 2, ptr %v48, align 4
  store i32 1, ptr %v49, align 4
  %t0 = call ptr @"??0Att@@QEAA@AEBUObj@@@Z"(ptr %m0, ptr %v48)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = call ptr @"??$?0AEAUBuf@@$0A@@Att@@QEAA@AEAUBuf@@@Z"(ptr %m1, ptr %v49)
  %t4 = load i32, ptr %m1, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 4, %L1 ], [ 0, %L2 ]
  %t8 = add nsw i32 %t6, %t7
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 8, %L4 ], [ 0, %L5 ]
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0Att@@QEAA@AEBUObj@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Att@@QEAA@AEBUObj@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUBuf@@$0A@@Att@@QEAA@AEAUBuf@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUBuf@@$0A@@Att@@QEAA@AEAUBuf@@@Z" = comdat any

