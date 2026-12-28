target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca [16 x i8], align 8
  %v52 = alloca [4 x i8], align 4
  store i32 3, ptr %v49, align 4
  store i32 4, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 16, i1 false)
  store ptr %v49, ptr %v51, align 8
  %t0 = getelementptr inbounds i8, ptr %v51, i64 8
  store ptr %v50, ptr %t0, align 8
  store i32 0, ptr %v52, align 4
  call void @"??$Add@UItemActor@@PEAH@Q@@QEAAXAEAU?$Arr@PEAH@@@Z"(ptr %v52, ptr %v51)
  %t1 = load i32, ptr %v52, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$Add@UItemActor@@PEAH@Q@@QEAAXAEAU?$Arr@PEAH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"?begin@?$Arr@PEAH@@QEAAPEAPEAHXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$Arr@PEAH@@QEAAPEAPEAHXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v47, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %v47, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call ptr @"??0W@@QEAA@PEAH@Z"(ptr %m2, ptr %t9)
  %t11 = load i64, ptr %m2, align 8
  call void @"??$Add@UItemActor@@@Q@@QEAAXUW@@@Z"(ptr %t7, i64 %t11)
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  ret void
}

$"??$Add@UItemActor@@PEAH@Q@@QEAAXAEAU?$Arr@PEAH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$Arr@PEAH@@QEAAPEAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@?$Arr@PEAH@@QEAAPEAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$Arr@PEAH@@QEAAPEAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@?$Arr@PEAH@@QEAAPEAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0W@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$Add@UItemActor@@@Q@@QEAAXUW@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$Add@UItemActor@@@Q@@QEAAXUW@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

