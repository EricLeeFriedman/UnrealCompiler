target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca [24 x i8], align 8
  %v40 = alloca [24 x i8], align 8
  store i32 5, ptr %v38, align 4
  %t0 = call ptr @"??0Promise@@QEAA@XZ"(ptr %v39)
  store ptr %v38, ptr %v39, align 8
  %t1 = call ptr @"??$?0UPromise@@@?$Holder@UPromise@@@@QEAA@$$QEAUPromise@@@Z"(ptr %v40, ptr %v39)
  %t2 = load ptr, ptr %v39, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t5 = load ptr, ptr %v40, align 8
  %t6 = icmp eq ptr %t5, %v38
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0Promise@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Manager@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Promise@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UPromise@@@?$Holder@UPromise@@@@QEAA@$$QEAUPromise@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call ptr @"??0Manager@@QEAA@$$QEAU0@_N@Z"(ptr %t1, ptr %t2, i1 zeroext 0)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = getelementptr inbounds i8, ptr %t2, i64 16
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %t4, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0UPromise@@@?$Holder@UPromise@@@@QEAA@$$QEAUPromise@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Manager@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Manager@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Manager@@QEAA@$$QEAU0@_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v17, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 8
  %t6 = load i8, ptr %v17, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %t5, align 1
  %t9 = load ptr, ptr %v16, align 8
  store ptr null, ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Manager@@QEAA@$$QEAU0@_N@Z" = comdat any

