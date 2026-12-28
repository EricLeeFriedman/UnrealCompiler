target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v44 = alloca [3 x i32], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 12, i1 false)
  store i32 5, ptr %v44, align 4
  %t0 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 7, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t2 = call i32 @"??$sum@URange@@@@YAHAEBURange@@@Z"(ptr %m0)
  store i32 %t2, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store ptr %v44, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t3, align 4
  call void @"?begin@PRange@@QEBA?AUPIt@@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m2)
  call void @"?end@PRange@@QEBA?AUPIt@@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m3)
  br label %L1
L1:
  %t4 = call zeroext i1 @"??9PIt@@QEBA_NAEBU0@@Z"(ptr %m2, ptr %m3)
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = call ptr @"??DPIt@@QEBAPEAHXZ"(ptr %m2)
  store ptr %t5, ptr %m4, align 8
  store ptr %m4, ptr %v46, align 8
  %t6 = load ptr, ptr %v46, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = load i32, ptr %v45, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v45, align 4
  br label %L3
L3:
  %t12 = call ptr @"??EPIt@@QEAAAEAU0@XZ"(ptr %m2)
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 3, ptr %m5, align 4
  call void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m6)
  call void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m7)
  br label %L5
L5:
  %t13 = call zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %m6, ptr %m7)
  br i1 %t13, label %L6, label %L8
L6:
  %t14 = call i32 @"??DIt@@QEBAHXZ"(ptr %m6)
  store i32 %t14, ptr %m8, align 4
  store ptr %m8, ptr %v47, align 8
  %t15 = load ptr, ptr %v47, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = load i32, ptr %v45, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v45, align 4
  br label %L7
L7:
  %t20 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m6)
  br label %L5
L8:
  %t21 = load i32, ptr %v45, align 4
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$sum@URange@@@@YAHAEBURange@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 0, ptr %v41, align 4
  %t0 = load ptr, ptr %v38, align 8
  call void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  call void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m1)
  br label %L1
L1:
  %t1 = call zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %m0, ptr %m1)
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call i32 @"??DIt@@QEBAHXZ"(ptr %m0)
  store i32 %t2, ptr %m2, align 4
  store ptr %m2, ptr %v42, align 8
  %t3 = load ptr, ptr %v42, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v41, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v41, align 4
  br label %L3
L3:
  %t7 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m0)
  br label %L1
L4:
  %t8 = load i32, ptr %v41, align 4
  ret i32 %t8
}

$"??$sum@URange@@@@YAHAEBURange@@@Z" = comdat any

define linkonce_odr dso_local void @"?begin@PRange@@QEBA?AUPIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t2, align 4
  ret void
}

$"?begin@PRange@@QEBA?AUPIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@PRange@@QEBA?AUPIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  ret void
}

$"?end@PRange@@QEBA?AUPIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9PIt@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v29, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t2, %t5
  ret i1 %t6
}

$"??9PIt@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DPIt@@QEBAPEAHXZ"(ptr %this) comdat {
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

$"??DPIt@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EPIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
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

$"??EPIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 0, ptr %ret, align 4
  ret void
}

$"?begin@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"?end@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t1, %t3
  ret i1 %t4
}

$"??9It@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

