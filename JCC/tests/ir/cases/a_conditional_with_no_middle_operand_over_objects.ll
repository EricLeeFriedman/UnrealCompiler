target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?alive@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?pick@@YA?AUS@@HH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call zeroext i1 @"??BS@@QEAA_NXZ"(ptr %m0)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %m0)
  br label %L3
L2:
  %t4 = load i32, ptr %v23, align 4
  %t5 = call ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 %t4)
  br label %L3
L3:
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  call void @"?pick@@YA?AUS@@HH@Z"(ptr sret([4 x i8]) align 4 %v26, i32 5, i32 9)
  %t0 = load i32, ptr %v26, align 4
  %t1 = icmp ne i32 %t0, 5
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = icmp ne i32 %t2, 2
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  call void @"??1S@@QEAA@XZ"(ptr %v26)
  ret i32 0
L4:
  call void @"?pick@@YA?AUS@@HH@Z"(ptr sret([4 x i8]) align 4 %v27, i32 0, i32 9)
  %t5 = load i32, ptr %v27, align 4
  %t6 = icmp ne i32 %t5, 9
  br i1 %t6, label %L6, label %L5
L5:
  %t7 = load i32, ptr @"?made@@3HA", align 4
  %t8 = icmp ne i32 %t7, 4
  br label %L6
L6:
  %t9 = phi i1 [ true, %L4 ], [ %t8, %L5 ]
  br i1 %t9, label %L8, label %L7
L7:
  %t10 = load i32, ptr @"?alive@@3HA", align 4
  %t11 = icmp ne i32 %t10, 2
  br label %L8
L8:
  %t12 = phi i1 [ true, %L6 ], [ %t11, %L7 ]
  br i1 %t12, label %L9, label %L10
L9:
  call void @"??1S@@QEAA@XZ"(ptr %v27)
  call void @"??1S@@QEAA@XZ"(ptr %v26)
  ret i32 0
L10:
  call void @"??1S@@QEAA@XZ"(ptr %v27)
  call void @"??1S@@QEAA@XZ"(ptr %v26)
  ret i32 7
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load i32, ptr @"?alive@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?alive@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BS@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BS@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load i32, ptr @"?alive@@3HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?alive@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

