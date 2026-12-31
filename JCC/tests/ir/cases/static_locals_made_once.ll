target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?made@@3HA", align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

define dso_local i32 @"?counted@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.26.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.26.0.guard")
  %t4 = load atomic i32, ptr @"static.26.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v26 = getelementptr inbounds i8, ptr @"static.26.0", i64 0
  %t6 = call i32 @"?next@@YAHXZ"()
  store i32 %t6, ptr %v26, align 4
  call void @_Init_thread_footer(ptr @"static.26.0.guard")
  br label %L3
L3:
  %t7 = load i32, ptr @"static.26.0", align 4
  ret i32 %t7
}

define dso_local i32 @"?branchy@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v44 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v44, align 1
  %t1 = load i8, ptr %v44, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load atomic i32, ptr @"static.46.1.guard" unordered, align 4
  %t4 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp sgt i32 %t3, %t5
  br i1 %t6, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"static.46.1.guard")
  %t7 = load atomic i32, ptr @"static.46.1.guard" unordered, align 4
  %t8 = icmp eq i32 %t7, -1
  br i1 %t8, label %L4, label %L5
L4:
  %v46 = getelementptr inbounds i8, ptr @"static.46.1", i64 0
  %t9 = call i32 @"?next@@YAHXZ"()
  store i32 %t9, ptr %v46, align 4
  call void @_Init_thread_footer(ptr @"static.46.1.guard")
  br label %L5
L5:
  %t10 = load i32, ptr @"static.46.1", align 4
  ret i32 %t10
L2:
  %t11 = sub nsw i32 0, 1
  ret i32 %t11
}

define dso_local float @"?ratio@@YAMXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.48.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.48.2.guard")
  %t4 = load atomic i32, ptr @"static.48.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v48 = getelementptr inbounds i8, ptr @"static.48.2", i64 0
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = sitofp i32 %t6 to float
  %t8 = fdiv float %t7, 0x4010000000000000
  store float %t8, ptr %v48, align 4
  call void @_Init_thread_footer(ptr @"static.48.2.guard")
  br label %L3
L3:
  %t9 = load float, ptr @"static.48.2", align 4
  ret float %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %t0 = call i32 @"?counted@@YAHXZ"()
  %t1 = call i32 @"?counted@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v50, align 4
  %t3 = call ptr @"?name@@YAAEBUName@@XZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"?name@@YAAEBUName@@XZ"()
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v51, align 4
  %t8 = call ptr @"?kept@@YAAEAUKept@@H@Z"(i32 3)
  %t9 = load i32, ptr %t8, align 4
  %t10 = call ptr @"?kept@@YAAEAUKept@@H@Z"(i32 50)
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v52, align 4
  %t13 = call ptr @"??$single@H@@YAAEAHXZ"()
  %t14 = load i32, ptr %t13, align 4
  %t15 = call ptr @"??$single@_J@@YAAEA_JXZ"()
  %t16 = load i64, ptr %t15, align 8
  %t17 = sext i32 %t14 to i64
  %t18 = add nsw i64 %t17, %t16
  %t19 = trunc i64 %t18 to i32
  store i32 %t19, ptr %v53, align 4
  %t20 = call ptr @"?get@Pool@@SAAEAU1@XZ"()
  %t21 = getelementptr inbounds i8, ptr %t20, i64 16
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, 2
  store i32 %t23, ptr %t21, align 4
  %t24 = call ptr @"?get@Pool@@SAAEAU1@XZ"()
  %t25 = getelementptr inbounds i8, ptr %t24, i64 16
  %t26 = load i32, ptr %t25, align 4
  %t27 = call ptr @"?get@Pool@@SAAEAU1@XZ"()
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t26, %t31
  store i32 %t32, ptr %v54, align 4
  %t33 = call i32 @"?branchy@@YAH_N@Z"(i1 zeroext false)
  %t34 = call i32 @"?branchy@@YAH_N@Z"(i1 zeroext true)
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"?branchy@@YAH_N@Z"(i1 zeroext true)
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %v55, align 4
  %t38 = load i32, ptr %v50, align 4
  %t39 = load i32, ptr %v51, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = add nsw i32 %t38, %t40
  %t42 = load i32, ptr %v52, align 4
  %t43 = mul nsw i32 %t42, 5
  %t44 = add nsw i32 %t41, %t43
  %t45 = load i32, ptr %v53, align 4
  %t46 = mul nsw i32 %t45, 7
  %t47 = add nsw i32 %t44, %t46
  %t48 = load i32, ptr %v54, align 4
  %t49 = mul nsw i32 %t48, 11
  %t50 = add nsw i32 %t47, %t49
  %t51 = load i32, ptr %v55, align 4
  %t52 = add nsw i32 %t50, %t51
  %t53 = call float @"?ratio@@YAMXZ"()
  %t54 = sitofp i32 8 to float
  %t55 = fmul float %t53, %t54
  %t56 = fptosi float %t55 to i32
  %t57 = add nsw i32 %t52, %t56
  %t58 = load i32, ptr @"?made@@3HA", align 4
  %t59 = mul nsw i32 %t58, 13
  %t60 = add nsw i32 %t57, %t59
  %t61 = load i32, ptr @"?ended@@3HA", align 4
  %t62 = add nsw i32 %t60, %t61
  ret i32 %t62
}

define linkonce_odr dso_local ptr @"?name@@YAAEBUName@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??name@@YAAEBUName@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??name@@YAAEBUName@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??name@@YAAEBUName@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v28 = getelementptr inbounds i8, ptr @"?n@?1??name@@YAAEBUName@@XZ@4U2@B", i64 0
  %t6 = call ptr @"??0Name@@QEAA@H@Z"(ptr %v28, i32 7)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??name@@YAAEBUName@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?n@?1??name@@YAAEBUName@@XZ@4U2@B"
}

$"?name@@YAAEBUName@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?kept@@YAAEAUKept@@H@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1??kept@@YAAEAUKept@@H@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??kept@@YAAEAUKept@@H@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??kept@@YAAEAUKept@@H@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v31 = getelementptr inbounds i8, ptr @"?k@?1??kept@@YAAEAUKept@@H@Z@4U2@A", i64 0
  %t6 = load i32, ptr %v29, align 4
  %t7 = call ptr @"??0Kept@@QEAA@H@Z"(ptr %v31, i32 %t6)
  %t8 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??kept@@YAAEAUKept@@H@Z@4HA")
  br label %L3
L3:
  ret ptr @"?k@?1??kept@@YAAEAUKept@@H@Z@4U2@A"
}

$"?kept@@YAAEAUKept@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$single@H@@YAAEAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$single@H@@YAAEAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$single@H@@YAAEAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$single@H@@YAAEAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v36 = getelementptr inbounds i8, ptr @"?two@?1???$single@H@@YAAEAHXZ@4HA", i64 0
  %t6 = load i32, ptr @"?one@?1???$single@H@@YAAEAHXZ@4HA", align 4
  %t7 = add nsw i32 %t6, 5
  store i32 %t7, ptr %v36, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$single@H@@YAAEAHXZ@4HA")
  br label %L3
L3:
  ret ptr @"?two@?1???$single@H@@YAAEAHXZ@4HA"
}

$"??$single@H@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$single@_J@@YAAEA_JXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$single@_J@@YAAEA_JXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$single@_J@@YAAEA_JXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$single@_J@@YAAEA_JXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v36 = getelementptr inbounds i8, ptr @"?two@?1???$single@_J@@YAAEA_JXZ@4_JA", i64 0
  %t6 = load i64, ptr @"?one@?1???$single@_J@@YAAEA_JXZ@4_JA", align 8
  %t7 = sext i32 5 to i64
  %t8 = add nsw i64 %t6, %t7
  store i64 %t8, ptr %v36, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$single@_J@@YAAEA_JXZ@4HA")
  br label %L3
L3:
  ret ptr @"?two@?1???$single@_J@@YAAEA_JXZ@4_JA"
}

$"??$single@_J@@YAAEA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@Pool@@SAAEAU1@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??get@Pool@@SAAEAU2@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??get@Pool@@SAAEAU2@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??get@Pool@@SAAEAU2@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"?p@?1??get@Pool@@SAAEAU2@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0Pool@@QEAA@XZ"(ptr %v43)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??get@Pool@@SAAEAU2@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?p@?1??get@Pool@@SAAEAU2@XZ@4U2@A"
}

$"?get@Pool@@SAAEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Kept@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Kept@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pool@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store i32 9, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Pool@@QEAA@XZ" = comdat any

define internal void @"static.end.0"() {
L0:
  call void @"??1Kept@@QEAA@XZ"(ptr @"?k@?1??kept@@YAAEAUKept@@H@Z@4U2@A")
  ret void
}

define linkonce_odr dso_local void @"??1Kept@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Kept@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.26.0" = internal global i32 0, align 4

@"static.26.0.guard" = internal global i32 0, align 4

@"static.46.1" = internal global i32 0, align 4

@"static.46.1.guard" = internal global i32 0, align 4

@"static.48.2" = internal global float 0.0, align 4

@"static.48.2.guard" = internal global i32 0, align 4

$"?n@?1??name@@YAAEBUName@@XZ@4U2@B" = comdat any

@"?n@?1??name@@YAAEBUName@@XZ@4U2@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??name@@YAAEBUName@@XZ@4HA" = comdat any

@"?$TSS0@?1??name@@YAAEBUName@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?k@?1??kept@@YAAEAUKept@@H@Z@4U2@A" = comdat any

@"?k@?1??kept@@YAAEAUKept@@H@Z@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??kept@@YAAEAUKept@@H@Z@4HA" = comdat any

@"?$TSS0@?1??kept@@YAAEAUKept@@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?one@?1???$single@H@@YAAEAHXZ@4HA" = comdat any

@"?one@?1???$single@H@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?two@?1???$single@H@@YAAEAHXZ@4HA" = comdat any

@"?two@?1???$single@H@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???$single@H@@YAAEAHXZ@4HA" = comdat any

@"?$TSS0@?1???$single@H@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?one@?1???$single@_J@@YAAEA_JXZ@4_JA" = comdat any

@"?one@?1???$single@_J@@YAAEA_JXZ@4_JA" = linkonce_odr dso_local global i64 0, comdat, align 8

$"?two@?1???$single@_J@@YAAEA_JXZ@4_JA" = comdat any

@"?two@?1???$single@_J@@YAAEA_JXZ@4_JA" = linkonce_odr dso_local global i64 0, comdat, align 8

$"?$TSS0@?1???$single@_J@@YAAEA_JXZ@4HA" = comdat any

@"?$TSS0@?1???$single@_J@@YAAEA_JXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?p@?1??get@Pool@@SAAEAU2@XZ@4U2@A" = comdat any

@"?p@?1??get@Pool@@SAAEAU2@XZ@4U2@A" = linkonce_odr dso_local global [20 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??get@Pool@@SAAEAU2@XZ@4HA" = comdat any

@"?$TSS0@?1??get@Pool@@SAAEAU2@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

