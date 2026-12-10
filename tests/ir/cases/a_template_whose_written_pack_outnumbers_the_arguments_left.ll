target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 1, ptr %v55, align 4
  store ptr %v55, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call zeroext i1 @"??$Has@UTag@@@P@@QEBA_NH@Z"(ptr %t0, i32 3)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 5, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local zeroext i1 @"??$Has@UTag@@@P@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v48 = alloca [1 x i32], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?Id@Tag@@SAHXZ"()
  store i32 %t0, ptr %v48, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v45, align 4
  %t3 = trunc i64 1 to i32
  %t4 = call ptr @"??0?$View@H@@QEAA@PEBHH@Z"(ptr %m0, ptr %v48, i32 %t3)
  %t5 = call zeroext i1 @"?Has@P@@QEBA_NHU?$View@H@@@Z"(ptr %t1, i32 %t2, ptr %m0)
  ret i1 %t5
}

$"??$Has@UTag@@@P@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Id@Tag@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?Id@Tag@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@H@@QEAA@PEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v27, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@H@@QEAA@PEBHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Has@P@@QEBA_NHU?$View@H@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = icmp sgt i32 %t7, 0
  ret i1 %t8
}

$"?Has@P@@QEBA_NHU?$View@H@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

