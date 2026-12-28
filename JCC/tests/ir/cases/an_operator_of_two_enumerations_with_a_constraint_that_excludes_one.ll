target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v49 = alloca i32, align 4
  store i32 1, ptr %m0, align 4
  call void @"??$?HW4Flag@@W40@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBW41@@Z"(ptr sret([4 x i8]) align 4 %m1, i32 0, ptr %m0)
  %t0 = call i32 @"??B?$Bits@W4Flag@@@@QEBAIXZ"(ptr %m1)
  store i32 %t0, ptr %v49, align 4
  %t1 = load i32, ptr %v49, align 4
  %t2 = mul nsw i32 %t1, 100
  store i32 1, ptr %m2, align 4
  call void @"??$?HW4Flag@@W40@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBW41@@Z"(ptr sret([4 x i8]) align 4 %m3, i32 0, ptr %m2)
  call void @"??$?HU?$Bits@W4Flag@@@@W4Flag@@@@YA?AU?$Bits@W4Flag@@@@AEBU0@W4Flag@@@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m3, i32 2)
  %t3 = call i32 @"??B?$Bits@W4Flag@@@@QEBAIXZ"(ptr %m4)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v49, align 4
  %t5 = load i32, ptr %v49, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@XZ"(ptr %m5)
  call void @"??$?HW4Flag@@U?$Bits@W4Flag@@@@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %m6, i32 2, ptr %m5)
  %t8 = call i32 @"??B?$Bits@W4Flag@@@@QEBAIXZ"(ptr %m6)
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v49, align 4
  %t10 = load i32, ptr %v49, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z"(ptr %m7, i32 1)
  call void @"??$?HU?$Bits@W4Flag@@@@W4Flag@@@@YA?AU?$Bits@W4Flag@@@@AEBU0@W4Flag@@@Z"(ptr sret([4 x i8]) align 4 %m8, ptr %m7, i32 2)
  %t13 = call i32 @"??B?$Bits@W4Flag@@@@QEBAIXZ"(ptr %m8)
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local void @"??$?HW4Flag@@W40@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBW41@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z"(ptr %m0, i32 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = load i32, ptr %v31, align 4
  %t5 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z"(ptr %m1, i32 %t4)
  %t6 = load i32, ptr %m1, align 4
  call void @"??H@YA?AU?$Bits@W4Flag@@@@U0@0@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t6, i32 %t3)
  ret void
}

$"??$?HW4Flag@@W40@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBW41@@Z" = comdat any

define linkonce_odr dso_local i32 @"??B?$Bits@W4Flag@@@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??B?$Bits@W4Flag@@@@QEBAIXZ" = comdat any

define linkonce_odr dso_local void @"??$?HU?$Bits@W4Flag@@@@W4Flag@@@@YA?AU?$Bits@W4Flag@@@@AEBU0@W4Flag@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  %t0 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@HI@Z"(ptr %m0, i32 0, i32 64)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z"(ptr %m2, i32 %t2)
  %t4 = load i32, ptr %m2, align 4
  %t5 = load ptr, ptr %v37, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t5, i64 4, i1 false)
  %t6 = load i32, ptr %m3, align 4
  call void @"??H@YA?AU?$Bits@W4Flag@@@@U0@0@Z"(ptr sret([4 x i8]) align 4 %m1, i32 %t6, i32 %t4)
  %t7 = load i32, ptr %m1, align 4
  call void @"??H@YA?AU?$Bits@W4Flag@@@@U0@0@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t7, i32 %t1)
  ret void
}

$"??$?HU?$Bits@W4Flag@@@@W4Flag@@@@YA?AU?$Bits@W4Flag@@@@AEBU0@W4Flag@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bits@W4Flag@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Bits@W4Flag@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$?HW4Flag@@U?$Bits@W4Flag@@@@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v31, align 4
  %t3 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z"(ptr %m1, i32 %t2)
  %t4 = load i32, ptr %m1, align 4
  call void @"??H@YA?AU?$Bits@W4Flag@@@@U0@0@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t4, i32 %t1)
  ret void
}

$"??$?HW4Flag@@U?$Bits@W4Flag@@@@@@YA?AU?$Bits@W4Flag@@@@W4Flag@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  %t3 = shl i32 1, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Bits@W4Flag@@@@QEAA@W4Flag@@@Z" = comdat any

define linkonce_odr dso_local void @"??H@YA?AU?$Bits@W4Flag@@@@U0@0@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load i32, ptr %v25, align 4
  %t2 = or i32 %t0, %t1
  %t3 = call ptr @"??0?$Bits@W4Flag@@@@QEAA@HI@Z"(ptr %ret, i32 0, i32 %t2)
  ret void
}

$"??H@YA?AU?$Bits@W4Flag@@@@U0@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bits@W4Flag@@@@QEAA@HI@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Bits@W4Flag@@@@QEAA@HI@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

