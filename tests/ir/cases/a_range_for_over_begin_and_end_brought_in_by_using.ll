target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %v57 = alloca [3 x i32], align 4
  %v58 = alloca [24 x i8], align 8
  %v59 = alloca i32, align 4
  %v60 = alloca [16 x i8], align 8
  %v61 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 12, i1 false)
  store i32 1, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr %v57, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v57, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??0ArrayView@@QEAA@PEBHH@Z"(ptr %v58, ptr %v57, i32 3)
  store i32 0, ptr %v59, align 4
  %t3 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @"?begin@Field@@QEBA?AV?$TIter@VField@@@@XZ"(ptr %t3, ptr sret([16 x i8]) align 8 %m0)
  %t4 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @"?end@Field@@QEBA?AUSentinel@@XZ"(ptr %t4, ptr sret([1 x i8]) align 1 %m1)
  br label %L1
L1:
  %t5 = call zeroext i1 @"??9?$TIter@VField@@@@QEBA_NAEBUSentinel@@@Z"(ptr %m0, ptr %m1)
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call ptr @"??D?$TIter@VField@@@@QEAAAEAVField@@XZ"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %t6, i64 16, i1 false)
  %t7 = call i32 @"?Get@Field@@QEBAHXZ"(ptr %v60)
  %t8 = load i32, ptr %v59, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v59, align 4
  br label %L3
L3:
  %t10 = call ptr @"??E?$TIter@VField@@@@QEAAAEAV0@XZ"(ptr %m0)
  br label %L1
L4:
  %t11 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @"?begin@Field@@QEBA?AV?$TIter@VField@@@@XZ"(ptr %t11, ptr sret([16 x i8]) align 8 %m2)
  %t12 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @"?end@Field@@QEBA?AUSentinel@@XZ"(ptr %t12, ptr sret([1 x i8]) align 1 %m3)
  br label %L5
L5:
  %t13 = call zeroext i1 @"??9?$TIter@VField@@@@QEBA_NAEBUSentinel@@@Z"(ptr %m2, ptr %m3)
  br i1 %t13, label %L6, label %L8
L6:
  %t14 = call ptr @"??D?$TIter@VField@@@@QEAAAEAVField@@XZ"(ptr %m2)
  store ptr %t14, ptr %v61, align 8
  %t15 = load ptr, ptr %v61, align 8
  %t16 = call i32 @"?Get@Field@@QEBAHXZ"(ptr %t15)
  %t17 = mul nsw i32 %t16, 10
  %t18 = load i32, ptr %v59, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v59, align 4
  br label %L7
L7:
  %t20 = call ptr @"??E?$TIter@VField@@@@QEAAAEAV0@XZ"(ptr %m2)
  br label %L5
L8:
  %t21 = load i32, ptr %v59, align 4
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0ArrayView@@QEAA@PEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 7 to i64
  store i64 %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = load ptr, ptr %v51, align 8
  %t4 = load i32, ptr %v52, align 4
  %t5 = call ptr @"??0Field@@QEAA@PEBHH@Z"(ptr %t2, ptr %t3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0ArrayView@@QEAA@PEBHH@Z" = comdat any

define linkonce_odr dso_local void @"?begin@Field@@QEBA?AV?$TIter@VField@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = call ptr @"??0?$TIter@VField@@@@QEAA@VField@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?begin@Field@@QEBA?AV?$TIter@VField@@@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Field@@QEBA?AUSentinel@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %ret, i8 0, i64 1, i1 false)
  ret void
}

$"?end@Field@@QEBA?AUSentinel@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9?$TIter@VField@@@@QEBA_NAEBUSentinel@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"?HasValue@Field@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

$"??9?$TIter@VField@@@@QEBA_NAEBUSentinel@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??D?$TIter@VField@@@@QEAAAEAVField@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??D?$TIter@VField@@@@QEAAAEAVField@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@Field@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Get@Field@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??E?$TIter@VField@@@@QEAAAEAV0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, -1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??E?$TIter@VField@@@@QEAAAEAV0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Field@@QEAA@PEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v20, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Field@@QEAA@PEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TIter@VField@@@@QEAA@VField@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t1, i64 16, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TIter@VField@@@@QEAA@VField@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?HasValue@Field@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 0
  ret i1 %t3
}

$"?HasValue@Field@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

