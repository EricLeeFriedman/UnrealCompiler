target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"??B?$Conv@UM@@@@QEBA?AU?$SP@UM@@@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$SP@UM@@@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca i32, align 4
  %v59 = alloca [8 x i8], align 8
  store i32 7, ptr %v56, align 4
  store ptr null, ptr %v57, align 8
  %t0 = call ptr @"??0?$SP@UM@@@@QEAA@PEAUM@@@Z"(ptr %m0, ptr %v56)
  %t1 = load ptr, ptr %m0, align 8
  store ptr %t1, ptr %v57, align 8
  call void @"??1?$SP@UM@@@@QEAA@XZ"(ptr %m0)
  store i32 0, ptr %v58, align 4
  call void @"?begin@L@@QEBA?AUIt@@XZ"(ptr %v57, ptr sret([16 x i8]) align 8 %m1)
  call void @"?end@L@@QEBA?AUIt@@XZ"(ptr %v57, ptr sret([16 x i8]) align 8 %m2)
  br label %L1
L1:
  %t2 = call zeroext i1 @"??9@YA_NAEBUIt@@0@Z"(ptr %m1, ptr %m2)
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call ptr @"??DIt@@QEBAAEBU?$VP@UM@@@@XZ"(ptr %m1)
  call void @"??B?$Conv@UM@@@@QEBA?AU?$SP@UM@@@@XZ"(ptr %t3, ptr sret([8 x i8]) align 8 %v59)
  %t4 = load ptr, ptr %v59, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v58, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v58, align 4
  call void @"??1?$SP@UM@@@@QEAA@XZ"(ptr %v59)
  br label %L3
L3:
  call void @"??EIt@@QEAAXXZ"(ptr %m1)
  br label %L1
L4:
  call void @"??1?$SP@UM@@@@QEAA@XZ"(ptr %m2)
  call void @"??1?$SP@UM@@@@QEAA@XZ"(ptr %m1)
  %t8 = load i32, ptr %v58, align 4
  call void @"??1?$SP@UM@@@@QEAA@XZ"(ptr %v57)
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$SP@UM@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$SP@UM@@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$SP@UM@@@@QEAA@PEAUM@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$SP@UM@@@@QEAA@PEAUM@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$SP@UM@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$SP@UM@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@L@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 1, i1 false)
  %t1 = call ptr @"??0?$SP@UM@@@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t2, align 4
  ret void
}

$"?begin@L@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@L@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 1, i1 false)
  %t1 = call ptr @"??0?$SP@UM@@@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 3, ptr %t2, align 4
  ret void
}

$"?end@L@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9@YA_NAEBUIt@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v48, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t2, %t5
  ret i1 %t6
}

$"??9@YA_NAEBUIt@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??DIt@@QEBAAEBU?$VP@UM@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??DIt@@QEBAAEBU?$VP@UM@@@@XZ" = comdat any

define linkonce_odr dso_local void @"??EIt@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"??EIt@@QEAAXXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

