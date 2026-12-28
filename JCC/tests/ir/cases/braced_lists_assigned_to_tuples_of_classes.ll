target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?ints@@YAHHI@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  %v88 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  %t0 = call ptr @"??0?$Tuple@HI@@QEAA@XZ"(ptr %v88)
  %t1 = call ptr @"??$?0AEAHAEAI@?$Tuple@HI@@QEAA@AEAHAEAI@Z"(ptr %m0, ptr %v85, ptr %v86)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v88, ptr align 4 %m0, i64 8, i1 false)
  %t2 = load i32, ptr %v88, align 4
  %t3 = getelementptr inbounds i8, ptr %v88, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v90 = alloca i32, align 4
  %t0 = call i32 @"??$best@UName@@@@YAHH@Z"(i32 3)
  store i32 %t0, ptr %v90, align 4
  %t1 = load i32, ptr %v90, align 4
  %t2 = call i32 @"?ints@@YAHHI@Z"(i32 4, i32 5)
  %t3 = mul nsw i32 %t2, 100000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  %t6 = srem i32 %t5, 97
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$Tuple@HI@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Tuple@HI@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAHAEAI@?$Tuple@HI@@QEAA@AEAHAEAI@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call ptr @"??$Forward@AEAH@@YAAEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load ptr, ptr %v57, align 8
  %t7 = call ptr @"??$Forward@AEAI@@YAAEAIAEAI@Z"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0AEAHAEAI@?$Tuple@HI@@QEAA@AEAHAEAI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$best@UName@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v78 = alloca i32, align 4
  %v81 = alloca [16 x i8], align 8
  %v82 = alloca i32, align 4
  %v83 = alloca [8 x i8], align 8
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = call ptr @"??0?$Tuple@UName@@I@@QEAA@XZ"(ptr %v81)
  store i32 1, ptr %v82, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v82, align 4
  %t2 = load i32, ptr %v78, align 4
  %t3 = icmp sle i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v82, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call ptr @"??0Name@@QEAA@H@Z"(ptr %v83, i32 %t5)
  %t7 = load i32, ptr %v82, align 4
  store i32 %t7, ptr %v84, align 4
  %t8 = load i32, ptr %v84, align 4
  %t9 = getelementptr inbounds i8, ptr %v81, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp uge i32 %t8, %t10
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = call ptr @"??$?0AEAUName@@AEAI@?$Tuple@UName@@I@@QEAA@AEAUName@@AEAI@Z"(ptr %m0, ptr %v83, ptr %v84)
  %t13 = call ptr @"??4Name@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v81, ptr %m0)
  %t14 = getelementptr inbounds i8, ptr %v81, i64 8
  %t15 = getelementptr inbounds i8, ptr %m0, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  call void @"??1Name@@QEAA@XZ"(ptr %m0)
  br label %L6
L6:
  call void @"??1Name@@QEAA@XZ"(ptr %v83)
  br label %L3
L3:
  %t17 = load i32, ptr %v82, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v82, align 4
  br label %L1
L4:
  %t19 = call i32 @"?get@Name@@QEBAHXZ"(ptr %v81)
  %t20 = mul nsw i32 %t19, 100
  %t21 = getelementptr inbounds i8, ptr %v81, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  call void @"??1Name@@QEAA@XZ"(ptr %v81)
  ret i32 %t23
}

$"??$best@UName@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEAH@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@AEAH@@YAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEAI@@YAAEAIAEAI@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@AEAI@@YAAEAIAEAI@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tuple@UName@@I@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Name@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Tuple@UName@@I@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = load i32, ptr %v33, align 4
  store i32 %t3, ptr %t2, align 4
  store ptr %t2, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUName@@AEAI@?$Tuple@UName@@I@@QEAA@AEAUName@@AEAI@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call ptr @"??$Forward@AEAUName@@@@YAAEAUName@@AEAU0@@Z"(ptr %t2)
  %t4 = call ptr @"??0Name@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %v57, align 8
  %t7 = call ptr @"??$Forward@AEAI@@YAAEAIAEAI@Z"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0AEAUName@@AEAI@?$Tuple@UName@@I@@QEAA@AEAUName@@AEAI@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Name@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4)
  br label %L2
L2:
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %t5, align 8
  %t6 = load ptr, ptr %v41, align 8
  store ptr null, ptr %t6, align 8
  %t7 = load i32, ptr @"?log_@@3HA", align 4
  %t8 = add nsw i32 %t7, 1000
  store i32 %t8, ptr @"?log_@@3HA", align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4Name@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Name@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Name@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  %t6 = sub nsw i32 0, 1
  br label %L3
L3:
  %t7 = phi i32 [ %t5, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

$"?get@Name@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Name@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEAUName@@@@YAAEAUName@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@AEAUName@@@@YAAEAUName@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t6 = load ptr, ptr %v35, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t5, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi ptr [ %t5, %L1 ], [ null, %L2 ]
  store ptr %t10, ptr %t1, align 8
  %t11 = load i32, ptr @"?log_@@3HA", align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr @"?log_@@3HA", align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0Name@@QEAA@AEBU0@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

