target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v46 = alloca [12 x i8], align 4
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v46, i8 0, i64 8, i1 false)
  store i8 97, ptr %v46, align 1
  %t0 = getelementptr inbounds i8, ptr %v46, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v46, i64 2
  store i8 99, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call ptr @"??0View@@QEAA@PEBDH@Z"(ptr %v48, ptr @.str.0, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v48, i64 16, i1 false)
  %t4 = call zeroext i1 @"??$Equals@UStr@@@@YA_NUView@@AEAUStr@@@Z"(ptr %m0, ptr %v46)
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v48, i64 16, i1 false)
  %t6 = call zeroext i1 @"??$Equals@UOther@@@@YA_NUView@@AEAUOther@@@Z"(ptr %m1, ptr %v47)
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t8 = add nsw i32 %t5, %t7
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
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

$"??0View@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Equals@UStr@@@@YA_NUView@@AEAUStr@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v37, align 8
  call void @"??BStr@@QEBA?AUView@@XZ"(ptr %t1, ptr sret([16 x i8]) align 8 %m0)
  %t2 = call zeroext i1 @"?Eq@View@@QEBA_NU1@@Z"(ptr %t0, ptr %m0)
  ret i1 %t2
}

$"??$Equals@UStr@@@@YA_NUView@@AEAUStr@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Equals@UOther@@@@YA_NUView@@AEAUOther@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  ret i1 false
}

$"??$Equals@UOther@@@@YA_NUView@@AEAUOther@@@Z" = comdat any

define linkonce_odr dso_local void @"??BStr@@QEBA?AUView@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0View@@QEAA@PEBDH@Z"(ptr %ret, ptr %t0, i32 %t3)
  ret void
}

$"??BStr@@QEBA?AUView@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@View@@QEBA_NU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v22, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t2, %t5
  br i1 %t6, label %L1, label %L2
L1:
  ret i1 false
L2:
  store i32 0, ptr %v24, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v24, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp slt i32 %t7, %t10
  br i1 %t11, label %L4, label %L6
L4:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = load i32, ptr %v24, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = load ptr, ptr %v22, align 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = load i32, ptr %v24, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = sext i8 %t17 to i32
  %t25 = sext i8 %t23 to i32
  %t26 = icmp ne i32 %t24, %t25
  br i1 %t26, label %L7, label %L8
L7:
  ret i1 false
L8:
  br label %L5
L5:
  %t27 = load i32, ptr %v24, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v24, align 4
  br label %L3
L6:
  ret i1 true
}

$"?Eq@View@@QEBA_NU1@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

