target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v43)
  %t1 = load i32, ptr %v43, align 4
  %t2 = sub nsw i32 %t1, 3
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$A@UE@@@@QEAA@XZ"(ptr %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t3 = call ptr @"??$?0UE@@@?$A@UE@@@@QEAA@AEBUE@@@Z"(ptr %m0, ptr %m1)
  %t4 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %m0, i64 4, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  %t7 = load i8, ptr %t6, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %t5, align 1
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  %t12 = call ptr @"??4R@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t10, ptr %t11)
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$A@UE@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = call ptr @"??0R@@QEAA@XZ"(ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$A@UE@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UE@@@?$A@UE@@@@QEAA@AEBUE@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0R@@QEAA@XZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0UE@@@?$A@UE@@@@QEAA@AEBUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4R@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v21, align 8
  store ptr null, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4R@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

