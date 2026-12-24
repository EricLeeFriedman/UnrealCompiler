target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca [16 x i8], align 8
  %v42 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 0, ptr %v38, align 4
  store ptr %v38, ptr %v39, align 8
  store i32 0, ptr %v40, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??0?$TScopeLock@UFLock@@@@QEAA@PEAUFLock@@_N1@Z"(ptr %v41, ptr %t0, i1 zeroext false, i1 zeroext true)
  %t2 = call zeroext i1 @"?IsLocked@?$TScopeLock@UFLock@@@@QEBA_NXZ"(ptr %v41)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = load i32, ptr %v40, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v40, align 4
  call void @"??1?$TScopeLock@UFLock@@@@QEAA@XZ"(ptr %v41)
  %t6 = call ptr @"??0?$TScopeLock@UFLock@@@@QEAA@AEAUFLock@@_N1@Z"(ptr %v42, ptr %v38, i1 zeroext false, i1 zeroext false)
  %t7 = call zeroext i1 @"?IsLocked@?$TScopeLock@UFLock@@@@QEBA_NXZ"(ptr %v42)
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t9 = load i32, ptr %v40, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v40, align 4
  call void @"??1?$TScopeLock@UFLock@@@@QEAA@XZ"(ptr %v42)
  %t11 = load i32, ptr %v38, align 4
  %t12 = load i32, ptr %v40, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0?$TScopeLock@UFLock@@@@QEAA@PEAUFLock@@_N1@Z"(ptr %this, ptr %a0, i1 zeroext %a1, i1 zeroext %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v26 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v26, align 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v24, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %t3, i64 9
  %t8 = load i8, ptr %v26, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i8
  store i8 %t10, ptr %t7, align 1
  %t11 = load ptr, ptr %v24, align 8
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 9
  %t15 = load i8, ptr %t14, align 1
  %t16 = trunc i8 %t15 to i1
  br label %L2
L2:
  %t17 = phi i1 [ false, %L0 ], [ %t16, %L1 ]
  br i1 %t17, label %L3, label %L4
L3:
  %t18 = load i8, ptr %v25, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = xor i1 %t19, true
  br label %L4
L4:
  %t21 = phi i1 [ false, %L2 ], [ %t20, %L3 ]
  br i1 %t21, label %L5, label %L6
L5:
  %t22 = load ptr, ptr %v24, align 8
  call void @"?Lock@FLock@@QEAAXXZ"(ptr %t22)
  %t23 = load ptr, ptr %this.addr, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  %t25 = zext i1 true to i8
  store i8 %t25, ptr %t24, align 1
  br label %L6
L6:
  %t26 = load ptr, ptr %this.addr, align 8
  ret ptr %t26
}

$"??0?$TScopeLock@UFLock@@@@QEAA@PEAUFLock@@_N1@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsLocked@?$TScopeLock@UFLock@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  ret i1 %t3
}

$"?IsLocked@?$TScopeLock@UFLock@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1?$TScopeLock@UFLock@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t5, null
  br label %L3
L3:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L2 ]
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %t8, align 8
  call void @"?Unlock@FLock@@QEAAXXZ"(ptr %t9)
  br label %L5
L5:
  br label %L1
L1:
  %t10 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TScopeLock@UFLock@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TScopeLock@UFLock@@@@QEAA@AEAUFLock@@_N1@Z"(ptr %this, ptr %a0, i1 zeroext %a1, i1 zeroext %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i8, align 1
  %v30 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v29, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v30, align 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i8, ptr %v30, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = load i8, ptr %v29, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = load ptr, ptr %v28, align 8
  %t8 = call ptr @"??0?$TScopeLock@UFLock@@@@QEAA@PEAUFLock@@_N1@Z"(ptr %t2, ptr %t7, i1 zeroext %t6, i1 zeroext %t4)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$TScopeLock@UFLock@@@@QEAA@AEAUFLock@@_N1@Z" = comdat any

define linkonce_odr dso_local void @"?Lock@FLock@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Lock@FLock@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Unlock@FLock@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Unlock@FLock@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

