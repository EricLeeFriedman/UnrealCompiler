target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"??8@YA_NAEBUWide@@J@Z"(ptr %a0, i32 %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load i32, ptr %v34, align 4
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"??0Fixed@@QEAA@_J@Z"(ptr %v37, i64 %t0)
  %t2 = sext i32 3 to i64
  %t3 = call ptr @"??0Fixed@@QEAA@_J@Z"(ptr %v38, i64 %t2)
  store i32 4, ptr %v39, align 4
  store i32 4, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 5, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  %t4 = call zeroext i1 @"??8Fixed@@QEAA_NAEBU0@@Z"(ptr %v37, ptr %v38)
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v42, align 4
  %t6 = or i32 %t5, 1
  store i32 %t6, ptr %v42, align 4
  br label %L2
L2:
  %t7 = sext i32 4 to i64
  %t8 = call ptr @"??0Fixed@@QEAA@_J@Z"(ptr %m0, i64 %t7)
  %t9 = call zeroext i1 @"??9Fixed@@QEAA_NAEBU0@@Z"(ptr %v37, ptr %m0)
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load i32, ptr %v42, align 4
  %t11 = or i32 %t10, 2
  store i32 %t11, ptr %v42, align 4
  br label %L4
L4:
  %t12 = call zeroext i1 @"??8It@@QEBA_NAEBUBase@@@Z"(ptr %v39, ptr %v40)
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load i32, ptr %v42, align 4
  %t14 = or i32 %t13, 4
  store i32 %t14, ptr %v42, align 4
  br label %L6
L6:
  %t15 = call i32 @"??BWide@@QEBAHXZ"(ptr %v41)
  %t16 = icmp eq i32 6, %t15
  br i1 %t16, label %L7, label %L8
L7:
  %t17 = load i32, ptr %v42, align 4
  %t18 = or i32 %t17, 8
  store i32 %t18, ptr %v42, align 4
  br label %L8
L8:
  %t19 = call zeroext i1 @"??8@YA_NAEBUWide@@J@Z"(ptr %v41, i32 6)
  br i1 %t19, label %L9, label %L10
L9:
  %t20 = load i32, ptr %v42, align 4
  %t21 = or i32 %t20, 16
  store i32 %t21, ptr %v42, align 4
  br label %L10
L10:
  %t22 = load i32, ptr %v42, align 4
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Fixed@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v14, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Fixed@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Fixed@@QEAA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = icmp eq i64 %t1, %t3
  ret i1 %t4
}

$"??8Fixed@@QEAA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Fixed@@QEAA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v18, align 8
  %t2 = call zeroext i1 @"??8Fixed@@QEAA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9Fixed@@QEAA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8It@@QEBA_NAEBUBase@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8It@@QEBA_NAEBUBase@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BWide@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BWide@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

