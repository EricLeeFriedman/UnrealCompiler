target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?data_of@@YAPEBHAEBUArr@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  ret ptr %t0
}

define dso_local i32 @"?num_of@@YAHAEBUArr@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca [20 x i8], align 4
  %v66 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 20, i1 false)
  store i32 1, ptr %v65, align 4
  %t0 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v65, i64 12
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v65, i64 16
  store i32 2, ptr %t3, align 4
  %t4 = sext i32 10 to i64
  store i64 %t4, ptr %v66, align 8
  %t5 = call i32 @"??$runs@AEAUArr@@@@YAHAEAUArr@@@Z"(ptr %v65)
  %t6 = call i32 @"??$picked@H@@YAHH@Z"(i32 100)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i64, ptr %v66, align 8
  %t10 = call i64 @"??$made@_J@@YA_J_J@Z"(i64 %t9)
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$runs@AEAUArr@@@@YAHAEAUArr@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call ptr @"?data_of@@YAPEBHAEBUArr@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v53, align 8
  %t3 = call i32 @"?num_of@@YAHAEBUArr@@@Z"(ptr %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$count_same@HUSame@@@@YAHPEBHHUSame@@@Z"(ptr %t1, i32 %t3, i8 %t4)
  ret i32 %t5
}

$"??$runs@AEAUArr@@@@YAHAEAUArr@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$picked@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$size_of@HU?$Pick@X@@@@YAHHU?$Pick@X@@@Z"(i32 %t0, i32 %t1)
  ret i32 %t2
}

$"??$picked@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$made@_J@@YA_J_J@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v61 = alloca i64, align 8
  store i64 %a0, ptr %v61, align 8
  %t0 = load i64, ptr %v61, align 8
  %t1 = call ptr @"??0?$Made@N@@QEAA@XZ"(ptr %m0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i64 @"??$size_of@_JU?$Made@N@@@@YA_J_JU?$Made@N@@@Z"(i64 %t0, i32 %t2)
  %t4 = call ptr @"??0?$Made@N@@QEAA@XZ"(ptr %m1)
  %t5 = load i32, ptr %m1, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = add nsw i64 %t3, %t6
  ret i64 %t7
}

$"??$made@_J@@YA_J_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_same@HUSame@@@@YAHPEBHHUSame@@@Z"(ptr %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  store i8 %a2, ptr %v34, align 1
  store i32 0, ptr %v37, align 4
  store i32 1, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %v38, align 4
  %t5 = sub nsw i32 %t4, 1
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = load ptr, ptr %v32, align 8
  %t10 = load i32, ptr %v38, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = call zeroext i1 @"??$?RHH@Same@@QEBA_NAEBH0@Z"(ptr %v34, ptr %t8, ptr %t13)
  br i1 %t14, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t15 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t16 = load i32, ptr %v37, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v37, align 4
  br label %L3
L3:
  %t18 = load i32, ptr %v38, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v38, align 4
  br label %L1
L4:
  %t20 = load i32, ptr %v37, align 4
  ret i32 %t20
}

$"??$count_same@HUSame@@@@YAHPEBHHUSame@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@HU?$Pick@X@@@@YAHHU?$Pick@X@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$size_of@HU?$Pick@X@@@@YAHHU?$Pick@X@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Made@N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Made@N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$size_of@_JU?$Made@N@@@@YA_J_JU?$Made@N@@@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v41 = alloca i64, align 8
  %v42 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v41, align 8
  store i32 %a1, ptr %v42, align 4
  %t0 = load i64, ptr %v41, align 8
  %t1 = add nsw i64 %t0, 4
  ret i64 %t1
}

$"??$size_of@_JU?$Made@N@@@@YA_J_JU?$Made@N@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?RHH@Same@@QEBA_NAEBH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?RHH@Same@@QEBA_NAEBH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

