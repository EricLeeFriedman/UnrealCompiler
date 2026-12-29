target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [24 x i8], align 8
  %v44 = alloca [4 x i8], align 4
  store i32 7, ptr %v41, align 4
  store i32 7, ptr %v42, align 4
  %t0 = call ptr @"??0W@@QEAA@XZ"(ptr %v43, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 1, ptr %v44, align 4
  %t1 = call i32 @"?both@V@@QEAAHH@Z"(ptr %v41, i32 1)
  %t2 = call i32 @"?both@V@@QEBAHH@Z"(ptr %v42, i32 2)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?g@W@@QEAAHH@Z"(ptr %v43, i32 3)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f@V@@SAH_VAEBU1@H@Z"(ptr %v42, i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?use@R@@QEAAHXZ"(ptr %v44)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call ptr @"??$it@AEAUR@@@R@@SAAEAH_VAEAU0@@Z"(ptr %v44)
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8W@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 7, ptr %t0, align 4
  br label %L2
L2:
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t1, align 4
  ret ptr %this
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?both@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v20, align 4
  %t2 = call i32 @"?f@V@@SAH_VAEAU1@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?both@V@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?both@V@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = call i32 @"?f@V@@SAH_VAEBU1@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?both@V@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@W@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %v27, align 4
  %t7 = call i32 @"?f@V@@SAH_VAEAU1@H@Z"(ptr %t5, i32 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  %t14 = load i32, ptr %v27, align 4
  %t15 = call i32 @"?f@V@@SAH_VAEAU1@H@Z"(ptr %t13, i32 %t14)
  %t16 = add nsw i32 %t7, %t15
  ret i32 %t16
}

$"?g@W@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@SAH_VAEBU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = sub nsw i32 %t1, %t2
  ret i32 %t3
}

$"?f@V@@SAH_VAEBU1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?use@R@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$it@AEAUR@@@R@@SAAEAH_VAEAU0@@Z"(ptr %t0)
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??$it@AEAUR@@@R@@SAAEAH_VAEAU0@@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call i32 @"?fac@R@@SAH_VAEBU1@H@Z"(ptr %t6, i32 3)
  ret i32 %t7
}

$"?use@R@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$it@AEAUR@@@R@@SAAEAH_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  ret ptr %t0
}

$"??$it@AEAUR@@@R@@SAAEAH_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@SAH_VAEAU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v15, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?f@V@@SAH_VAEAU1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?fac@R@@SAH_VAEBU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = icmp sle i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = load i32, ptr %v33, align 4
  %t5 = load ptr, ptr %v32, align 8
  %t6 = load i32, ptr %v33, align 4
  %t7 = sub nsw i32 %t6, 1
  %t8 = call i32 @"?fac@R@@SAH_VAEBU1@H@Z"(ptr %t5, i32 %t7)
  %t9 = mul nsw i32 %t4, %t8
  br label %L3
L3:
  %t10 = phi i32 [ %t3, %L1 ], [ %t9, %L2 ]
  ret i32 %t10
}

$"?fac@R@@SAH_VAEBU1@H@Z" = comdat any

$"??_8W@@7B@" = comdat any

@"??_8W@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

