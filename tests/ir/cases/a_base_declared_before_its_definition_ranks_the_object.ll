target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0FVertexID@@QEAA@H@Z"(ptr %v43, i32 3)
  %t1 = call ptr @"??0FVertexID@@QEAA@H@Z"(ptr %v44, i32 3)
  %t2 = call ptr @"??0FVertexID@@QEAA@H@Z"(ptr %v45, i32 4)
  %t3 = call ptr @"??0FOther@@QEAA@H@Z"(ptr %v46, i32 5)
  %t4 = call zeroext i1 @"??8FElementID@@QEBA_NAEBU0@@Z"(ptr %v43, ptr %v44)
  %t5 = call zeroext i1 @"??8FElementID@@QEBA_NAEBU0@@Z"(ptr %v43, ptr %v45)
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 %t4 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = call zeroext i1 @"??8FElementID@@QEBA_NAEBU0@@Z"(ptr %v46, ptr %v43)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = call zeroext i1 @"??8FElementID@@QEBA_NH@Z"(ptr %v46, i32 5)
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"?pick@FOther@@QEBAHH@Z"(ptr %v46, i32 1)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0FVertexID@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = call ptr @"??0FElementID@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FVertexID@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FOther@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v38, align 4
  %t2 = call ptr @"??0FVertexID@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FOther@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8FElementID@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8FElementID@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8FElementID@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 1000
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8FElementID@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick@FOther@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  ret i32 2
}

$"?pick@FOther@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FElementID@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FElementID@@QEAA@H@Z" = comdat any

