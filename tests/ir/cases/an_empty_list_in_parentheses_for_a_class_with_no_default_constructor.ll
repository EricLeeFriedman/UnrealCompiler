target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUWriter@@PEAUFrame@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v31, align 8
  %t3 = call ptr @"??0?$Ptr@UFrame@@@@QEAA@PEAUFrame@@@Z"(ptr %m0, ptr %t2)
  %t4 = call ptr @"??0Writer@@QEAA@AEBU?$Ptr@UFrame@@@@@Z"(ptr %ret, ptr %m0)
  ret void
L2:
  %t5 = call ptr @"??0?$Ptr@UFrame@@@@QEAA@XZ"(ptr %m1)
  %t6 = call ptr @"??0Writer@@QEAA@AEBU?$Ptr@UFrame@@@@@Z"(ptr %ret, ptr %m1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 9, ptr %v34, align 4
  call void @"?make@@YA?AUWriter@@PEAUFrame@@@Z"(ptr sret([16 x i8]) align 8 %v35, ptr %v34)
  call void @"?make@@YA?AUWriter@@PEAUFrame@@@Z"(ptr sret([16 x i8]) align 8 %v36, ptr null)
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v36, align 8
  %t4 = icmp eq ptr %t3, null
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = getelementptr inbounds i8, ptr %v36, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1Writer@@QEAA@XZ"(ptr %v36)
  call void @"??1Writer@@QEAA@XZ"(ptr %v35)
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Ptr@UFrame@@@@QEAA@PEAUFrame@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$Ptr@UFrame@@@@QEAA@PEAUFrame@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Writer@@QEAA@AEBU?$Ptr@UFrame@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call ptr @"??0?$Ptr@UFrame@@@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 5, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Writer@@QEAA@AEBU?$Ptr@UFrame@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@UFrame@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ptr@UFrame@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Writer@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Writer@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@UFrame@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$Ptr@UFrame@@@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

