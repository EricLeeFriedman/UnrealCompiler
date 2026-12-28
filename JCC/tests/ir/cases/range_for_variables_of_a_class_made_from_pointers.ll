target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v39 = alloca [3 x [4 x i8]], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 1, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 3, ptr %t1, align 4
  store i32 0, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v39, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t2, align 4
  call void @"?begin@@YA?AUIt@@AEBURange@@@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %m0)
  call void @"?end@@YA?AUIt@@AEBURange@@@Z"(ptr sret([16 x i8]) align 8 %m2, ptr %m0)
  br label %L1
L1:
  %t3 = call zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = call ptr @"??DIt@@QEBAPEAUA@@XZ"(ptr %m1)
  %t5 = call ptr @"??0W@@QEAA@PEAUA@@@Z"(ptr %v41, ptr %t4)
  %t6 = load ptr, ptr %v41, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v41, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t7, %t9
  %t11 = load i32, ptr %v40, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v40, align 4
  br label %L3
L3:
  %t13 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  %t14 = load i32, ptr %v40, align 4
  ret i32 %t14
}

define linkonce_odr dso_local void @"?begin@@YA?AUIt@@AEBURange@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t2, align 4
  ret void
}

$"?begin@@YA?AUIt@@AEBURange@@@Z" = comdat any

define linkonce_odr dso_local void @"?end@@YA?AUIt@@AEBURange@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %v36, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  ret void
}

$"?end@@YA?AUIt@@AEBURange@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v28, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t2, %t5
  ret i1 %t6
}

$"??9It@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DIt@@QEBAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  ret ptr %t7
}

$"??DIt@@QEBAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@PEAUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0W@@QEAA@PEAUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

