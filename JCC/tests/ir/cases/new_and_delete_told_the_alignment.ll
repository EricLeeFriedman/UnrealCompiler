target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pool@@3PADA" = dso_local global [4096 x i8] zeroinitializer, align 128

@"?calls@@3HA" = dso_local global i32 0, align 4

@"?asked@@3_KA" = dso_local global i64 0, align 8

define dso_local ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 %a0, i64 %a1, i64 %a2) {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca i64, align 8
  %v25 = alloca i64, align 8
  store i32 %a0, ptr %v23, align 4
  store i64 %a1, ptr %v24, align 8
  store i64 %a2, ptr %v25, align 8
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i64, ptr %v25, align 8
  %t3 = sext i32 64 to i64
  %t4 = icmp eq i64 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v23, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 9, %L2 ]
  %t7 = add nsw i32 %t1, %t6
  store i32 %t7, ptr @"?calls@@3HA", align 4
  %t8 = load i64, ptr %v24, align 8
  %t9 = sext i32 0 to i64
  %t10 = icmp ne i64 %t8, %t9
  br i1 %t10, label %L4, label %L5
L4:
  %t11 = load i64, ptr %v24, align 8
  store i64 %t11, ptr @"?asked@@3_KA", align 8
  br label %L5
L5:
  %t12 = sext i32 1024 to i64
  %t13 = getelementptr inbounds i8, ptr @"?pool@@3PADA", i64 %t12
  ret ptr %t13
}

define dso_local ptr @"??2@YAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v151 = alloca i64, align 8
  %v152 = alloca ptr, align 8
  store i64 %a0, ptr %v151, align 8
  store ptr %a1, ptr %v152, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v151, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 3, i64 %t1, i64 %t0)
  ret ptr %t2
}

define dso_local ptr @"??2@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v154 = alloca i64, align 8
  %v155 = alloca i64, align 8
  %v156 = alloca ptr, align 8
  store i64 %a0, ptr %v154, align 8
  store i64 %a1, ptr %v155, align 8
  store ptr %a2, ptr %v156, align 8
  %t0 = load i64, ptr %v155, align 8
  %t1 = load i64, ptr %v154, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 4, i64 %t1, i64 %t0)
  ret ptr %t2
}

define dso_local ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v158 = alloca i64, align 8
  %v159 = alloca ptr, align 8
  store i64 %a0, ptr %v158, align 8
  store ptr %a1, ptr %v159, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v158, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 3, i64 %t1, i64 %t0)
  ret ptr %t2
}

define dso_local ptr @"??_U@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v161 = alloca i64, align 8
  %v162 = alloca i64, align 8
  %v163 = alloca ptr, align 8
  store i64 %a0, ptr %v161, align 8
  store i64 %a1, ptr %v162, align 8
  store ptr %a2, ptr %v163, align 8
  %t0 = load i64, ptr %v162, align 8
  %t1 = load i64, ptr %v161, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 4, i64 %t1, i64 %t0)
  ret ptr %t2
}

define dso_local ptr @"??2@YAPEAX_KAEAUOther@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v165 = alloca i64, align 8
  %v166 = alloca ptr, align 8
  store i64 %a0, ptr %v165, align 8
  store ptr %a1, ptr %v166, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v165, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 5, i64 %t1, i64 %t0)
  ret ptr %t2
}

define dso_local void @"??3@YAXPEAXW4align_val_t@std@@AEAUArena@@@Z"(ptr %a0, i64 %a1, ptr %a2) {
L0:
  %v168 = alloca ptr, align 8
  %v169 = alloca i64, align 8
  %v170 = alloca ptr, align 8
  store ptr %a0, ptr %v168, align 8
  store i64 %a1, ptr %v169, align 8
  store ptr %a2, ptr %v170, align 8
  %t0 = load i64, ptr %v169, align 8
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 8, i64 %t1, i64 %t0)
  ret void
}

define dso_local void @"??_V@YAXPEAXW4align_val_t@std@@AEAUArena@@@Z"(ptr %a0, i64 %a1, ptr %a2) {
L0:
  %v172 = alloca ptr, align 8
  %v173 = alloca i64, align 8
  %v174 = alloca ptr, align 8
  store ptr %a0, ptr %v172, align 8
  store i64 %a1, ptr %v173, align 8
  store ptr %a2, ptr %v174, align 8
  %t0 = load i64, ptr %v173, align 8
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 8, i64 %t1, i64 %t0)
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %t0 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = call ptr @"??0All@@QEAA@H@Z"(ptr %t0, i32 0)
  %t2 = icmp ne ptr %t0, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??_GAll@@UEAAPEAXI@Z"(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %t0 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = call ptr @"??0All@@QEAA@H@Z"(ptr %t0, i32 9)
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@@Z"(i64 192, i64 64)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i64 2, ptr %t1, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ult i64 %t3, 2
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = getelementptr inbounds [64 x i8], ptr %t2, i64 %t3
  %t6 = call ptr @"??0All@@QEAA@H@Z"(ptr %t5, i32 0)
  %t7 = add i64 %t3, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  %t8 = icmp ne ptr %t2, null
  br i1 %t8, label %L4, label %L5
L4:
  %t9 = getelementptr inbounds i8, ptr %t2, i64 -64
  %t10 = load i64, ptr %t9, align 8
  store i64 %t10, ptr %m1, align 8
  br label %L6
L6:
  %t11 = load i64, ptr %m1, align 8
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %L7, label %L8
L7:
  %t13 = sub i64 %t11, 1
  store i64 %t13, ptr %m1, align 8
  %t14 = getelementptr inbounds [64 x i8], ptr %t2, i64 %t13
  call void @"??1All@@QEAA@XZ"(ptr %t14)
  br label %L6
L8:
  %t15 = mul i64 %t10, 64
  %t16 = add i64 %t15, 64
  call void @"??_VAll@@SAXPEAXW4align_val_t@std@@@Z"(ptr %t9, i64 64)
  br label %L5
L5:
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v192 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v192, align 8
  %t0 = load ptr, ptr %v192, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 64
  %t4 = add i64 %t3, 64
  %t5 = icmp ugt i64 %t2, 288230376151711742
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %t6, i64 64)
  %t8 = getelementptr inbounds i8, ptr %t7, i64 64
  store i64 %t2, ptr %t7, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t9 = load i64, ptr %m0, align 8
  %t10 = icmp ult i64 %t9, %t2
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = getelementptr inbounds [64 x i8], ptr %t8, i64 %t9
  %t12 = call ptr @"??0All@@QEAA@H@Z"(ptr %t11, i32 0)
  %t13 = add i64 %t9, 1
  store i64 %t13, ptr %m0, align 8
  br label %L1
L3:
  %t14 = icmp ne ptr %t8, null
  br i1 %t14, label %L4, label %L5
L4:
  %t15 = getelementptr inbounds i8, ptr %t8, i64 -64
  %t16 = load i64, ptr %t15, align 8
  store i64 %t16, ptr %m1, align 8
  br label %L6
L6:
  %t17 = load i64, ptr %m1, align 8
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = sub i64 %t17, 1
  store i64 %t19, ptr %m1, align 8
  %t20 = getelementptr inbounds [64 x i8], ptr %t8, i64 %t19
  call void @"??1All@@QEAA@XZ"(ptr %t20)
  br label %L6
L8:
  %t21 = mul i64 %t16, 64
  %t22 = add i64 %t21, 64
  call void @"??_VAll@@SAXPEAXW4align_val_t@std@@@Z"(ptr %t15, i64 64)
  br label %L5
L5:
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@@Z"(i64 192, i64 64)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i64 2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 64 %t2, i8 0, i64 128, i1 false)
  %t3 = call ptr @"??0All@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 64
  %t5 = call ptr @"??0All@@QEAA@H@Z"(ptr %t4, i32 9)
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = icmp ne ptr %t1, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = call ptr @"??_GAll@@UEAAPEAXI@Z"(ptr %t1, i32 1)
  br label %L2
L2:
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 9)
  ret void
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v190, align 8
  %t2 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 192, i64 64, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  store i64 2, ptr %t2, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, 2
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [64 x i8], ptr %t3, i64 %t4
  %t7 = call ptr @"??0All@@QEAA@H@Z"(ptr %t6, i32 0)
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

define internal void @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v190 = alloca ptr, align 8
  %v192 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v192, align 8
  %t0 = load ptr, ptr %v192, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 64
  %t4 = add i64 %t3, 64
  %t5 = icmp ugt i64 %t2, 288230376151711742
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = load ptr, ptr %v190, align 8
  %t8 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %t6, i64 64, ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 64
  store i64 %t2, ptr %t8, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t10 = load i64, ptr %m0, align 8
  %t11 = icmp ult i64 %t10, %t2
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = getelementptr inbounds [64 x i8], ptr %t9, i64 %t10
  %t13 = call ptr @"??0All@@QEAA@H@Z"(ptr %t12, i32 0)
  %t14 = add i64 %t10, 1
  store i64 %t14, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

define internal void @"lambda.9"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v190, align 8
  %t2 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 192, i64 64, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  store i64 2, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 64 %t3, i8 0, i64 128, i1 false)
  %t4 = call ptr @"??0All@@QEAA@H@Z"(ptr %t3, i32 1)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 64
  %t6 = call ptr @"??0All@@QEAA@H@Z"(ptr %t5, i32 9)
  ret void
}

define internal void @"lambda.10"(ptr %closure) {
L0:
  %v191 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v191, align 8
  %t0 = load ptr, ptr %v191, align 8
  %t1 = call ptr @"??2All@@SAPEAX_KAEAUOther@@@Z"(i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 0)
  ret void
}

define internal void @"lambda.11"(ptr %closure) {
L0:
  %v191 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v191, align 8
  %t0 = load ptr, ptr %v191, align 8
  %t1 = call ptr @"??2All@@SAPEAX_KAEAUOther@@@Z"(i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 9)
  ret void
}

define internal void @"lambda.12"(ptr %closure) {
L0:
  %v191 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v191, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v191, align 8
  %t2 = call ptr @"??_UAll@@SAPEAX_KAEAUOther@@@Z"(i64 192, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  store i64 2, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 64 %t3, i8 0, i64 128, i1 false)
  %t4 = call ptr @"??0All@@QEAA@H@Z"(ptr %t3, i32 1)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 64
  %t6 = call ptr @"??0All@@QEAA@H@Z"(ptr %t5, i32 9)
  ret void
}

define internal void @"lambda.13"(ptr %closure) {
L0:
  %t0 = sext i32 64 to i64
  %t1 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 0)
  ret void
}

define internal void @"lambda.14"(ptr %closure) {
L0:
  %t0 = sext i32 32 to i64
  %t1 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 0)
  ret void
}

define internal void @"lambda.15"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = sext i32 32 to i64
  %t2 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 %t1, ptr %t0)
  %t3 = call ptr @"??0All@@QEAA@H@Z"(ptr %t2, i32 0)
  ret void
}

define internal void @"lambda.16"(ptr %closure) {
L0:
  %t0 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = call ptr @"??0All@@QEAA@H@Z"(ptr %t0, i32 0)
  %t2 = icmp ne ptr %t0, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

define internal void @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v190, align 8
  %t2 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 192, i64 64, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  store i64 2, ptr %t2, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, 2
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [64 x i8], ptr %t3, i64 %t4
  %t7 = call ptr @"??0All@@QEAA@H@Z"(ptr %t6, i32 0)
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

define internal void @"lambda.18"(ptr %closure) {
L0:
  %t0 = call ptr @"??2Few@@SAPEAX_K@Z"(i64 64)
  %t1 = call ptr @"??0Few@@QEAA@H@Z"(ptr %t0, i32 0)
  %t2 = icmp ne ptr %t0, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??_GFew@@UEAAPEAXI@Z"(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

define internal void @"lambda.19"(ptr %closure) {
L0:
  %t0 = call ptr @"??2Few@@SAPEAX_K@Z"(i64 64)
  %t1 = call ptr @"??0Few@@QEAA@H@Z"(ptr %t0, i32 9)
  ret void
}

define internal void @"lambda.20"(ptr %closure) {
L0:
  %t0 = call ptr @"??2Few@@SAPEAX_KW4Tag@@@Z"(i64 64, i32 0)
  %t1 = call ptr @"??0Few@@QEAA@H@Z"(ptr %t0, i32 9)
  ret void
}

define internal void @"lambda.21"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call ptr @"??2Few@@SAPEAX_KAEAUArena@@@Z"(i64 64, ptr %t0)
  %t2 = call ptr @"??0Few@@QEAA@H@Z"(ptr %t1, i32 0)
  ret void
}

define internal void @"lambda.22"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??_UFew@@SAPEAX_K@Z"(i64 128)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %m0, align 8
  %t3 = icmp ult i64 %t2, 2
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = getelementptr inbounds [64 x i8], ptr %t1, i64 %t2
  %t5 = call ptr @"??0Few@@QEAA@H@Z"(ptr %t4, i32 0)
  %t6 = add i64 %t2, 1
  store i64 %t6, ptr %m0, align 8
  br label %L1
L3:
  %t7 = icmp ne ptr %t1, null
  br i1 %t7, label %L4, label %L5
L4:
  call void @"??_VFew@@SAXPEAX_K@Z"(ptr %t1, i64 64)
  br label %L5
L5:
  ret void
}

define internal void @"lambda.23"(ptr %closure) {
L0:
  %t0 = call ptr @"??2Default@@SAPEAX_KW4align_val_t@std@@H@Z"(i64 64, i64 64, i32 7)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??_GDefault@@UEAAPEAXI@Z"(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

define internal void @"lambda.24"(ptr %closure) {
L0:
  %t0 = call ptr @"??2Default@@SAPEAX_KW4align_val_t@std@@H@Z"(i64 64, i64 64, i32 3)
  ret void
}

define internal void @"lambda.25"(ptr %closure) {
L0:
  %t0 = call ptr @"??$?2W4align_val_t@std@@@Any@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  ret void
}

define internal void @"lambda.26"(ptr %closure) {
L0:
  %t0 = call ptr @"??$?2W4align_val_t@std@@H@Any@@SAPEAX_KW4align_val_t@std@@H@Z"(i64 64, i64 64, i32 64)
  ret void
}

define internal void @"lambda.27"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call ptr @"??2Small@@SAPEAX_KAEAUArena@@@Z"(i64 4, ptr %t0)
  ret void
}

define internal void @"lambda.28"(ptr %closure) {
L0:
  %t0 = sext i32 64 to i64
  %t1 = call ptr @"??2Small@@SAPEAX_KW4align_val_t@std@@@Z"(i64 4, i64 %t0)
  ret void
}

define internal void @"lambda.29"(ptr %closure) {
L0:
  %v191 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v191, align 8
  %t0 = load ptr, ptr %v191, align 8
  %t1 = call ptr @"??2@YAPEAX_KAEAUOther@@@Z"(i64 64, ptr %t0)
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %t1, i32 0)
  ret void
}

define internal void @"lambda.30"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call ptr @"??2@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 0)
  ret void
}

define internal void @"lambda.31"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v190, align 8
  %t2 = call ptr @"??_U@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 192, i64 64, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  store i64 2, ptr %t2, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, 2
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [64 x i8], ptr %t3, i64 %t4
  %t7 = call ptr @"??0All@@QEAA@H@Z"(ptr %t6, i32 0)
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

define internal void @"lambda.32"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call ptr @"??2@YAPEAX_KAEAUArena@@@Z"(i64 4, ptr %t0)
  ret void
}

define internal void @"lambda.33"(ptr %closure) {
L0:
  %v190 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v190, align 8
  %t0 = sext i32 3 to i64
  %t1 = load ptr, ptr %v190, align 8
  %t2 = call ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 12, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %m21 = alloca [8 x i8], align 8
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [8 x i8], align 8
  %m26 = alloca [1 x i8], align 1
  %m27 = alloca [1 x i8], align 1
  %m28 = alloca [1 x i8], align 1
  %m29 = alloca [1 x i8], align 1
  %m30 = alloca [8 x i8], align 8
  %m31 = alloca [8 x i8], align 8
  %m32 = alloca [1 x i8], align 1
  %m33 = alloca [1 x i8], align 1
  %m34 = alloca [8 x i8], align 8
  %m35 = alloca [8 x i8], align 8
  %m36 = alloca [1 x i8], align 1
  %m37 = alloca [1 x i8], align 1
  %m38 = alloca [1 x i8], align 1
  %m39 = alloca [1 x i8], align 1
  %m40 = alloca [1 x i8], align 1
  %m41 = alloca [1 x i8], align 1
  %m42 = alloca [8 x i8], align 8
  %m43 = alloca [8 x i8], align 8
  %m44 = alloca [1 x i8], align 1
  %m45 = alloca [1 x i8], align 1
  %m46 = alloca [1 x i8], align 1
  %m47 = alloca [1 x i8], align 1
  %m48 = alloca [1 x i8], align 1
  %m49 = alloca [1 x i8], align 1
  %m50 = alloca [1 x i8], align 1
  %m51 = alloca [1 x i8], align 1
  %m52 = alloca [1 x i8], align 1
  %m53 = alloca [1 x i8], align 1
  %m54 = alloca [8 x i8], align 8
  %m55 = alloca [8 x i8], align 8
  %m56 = alloca [1 x i8], align 1
  %m57 = alloca [1 x i8], align 1
  %m58 = alloca [8 x i8], align 8
  %m59 = alloca [8 x i8], align 8
  %m60 = alloca [8 x i8], align 8
  %m61 = alloca [8 x i8], align 8
  %m62 = alloca [8 x i8], align 8
  %m63 = alloca [8 x i8], align 8
  %m64 = alloca [8 x i8], align 8
  %m65 = alloca [8 x i8], align 8
  %m66 = alloca [8 x i8], align 8
  %m67 = alloca [8 x i8], align 8
  %v190 = alloca [1 x i8], align 1
  %v191 = alloca [1 x i8], align 1
  %v192 = alloca i32, align 4
  store i32 3, ptr %v192, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = sext i32 64 to i64
  %t2 = call zeroext i1 @"??$gives@V<lambda_1>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 27, i64 %t1, i8 %t0)
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L2, label %L1
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t4 = load i8, ptr %m2, align 1
  %t5 = sext i32 64 to i64
  %t6 = sub nsw i32 0, 27
  %t7 = call zeroext i1 @"??$gives@V<lambda_2>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_2>@?1??run@@YAHXZ@@Z"(i32 %t6, i64 %t5, i8 %t4)
  %t8 = xor i1 %t7, true
  br label %L2
L2:
  %t9 = phi i1 [ true, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  ret i32 1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t10 = load i8, ptr %m4, align 1
  %t11 = sext i32 192 to i64
  %t12 = call zeroext i1 @"??$gives@V<lambda_3>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_3>@?1??run@@YAHXZ@@Z"(i32 27, i64 %t11, i8 %t10)
  %t13 = xor i1 %t12, true
  br i1 %t13, label %L6, label %L5
L5:
  store ptr %v192, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t14 = load i64, ptr %m6, align 8
  %t15 = sext i32 256 to i64
  %t16 = call zeroext i1 @"??$gives@V<lambda_4>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_4>@?1??run@@YAHXZ@@Z"(i32 27, i64 %t15, i64 %t14)
  %t17 = xor i1 %t16, true
  br label %L6
L6:
  %t18 = phi i1 [ true, %L4 ], [ %t17, %L5 ]
  br i1 %t18, label %L8, label %L7
L7:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %m9, i64 1, i1 false)
  %t19 = load i8, ptr %m8, align 1
  %t20 = sext i32 192 to i64
  %t21 = sub nsw i32 0, 27
  %t22 = call zeroext i1 @"??$gives@V<lambda_5>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_5>@?1??run@@YAHXZ@@Z"(i32 %t21, i64 %t20, i8 %t19)
  %t23 = xor i1 %t22, true
  br label %L8
L8:
  %t24 = phi i1 [ true, %L6 ], [ %t23, %L7 ]
  br i1 %t24, label %L9, label %L10
L9:
  ret i32 2
L10:
  store ptr %v190, ptr %m11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m11, i64 8, i1 false)
  %t25 = load i64, ptr %m10, align 8
  %t26 = sext i32 64 to i64
  %t27 = call zeroext i1 @"??$gives@V<lambda_6>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_6>@?1??run@@YAHXZ@@Z"(i32 47, i64 %t26, i64 %t25)
  %t28 = xor i1 %t27, true
  br i1 %t28, label %L12, label %L11
L11:
  store ptr %v190, ptr %m13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m13, i64 8, i1 false)
  %t29 = load i64, ptr %m12, align 8
  %t30 = sext i32 64 to i64
  %t31 = sub nsw i32 0, 48
  %t32 = call zeroext i1 @"??$gives@V<lambda_7>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_7>@?1??run@@YAHXZ@@Z"(i32 %t31, i64 %t30, i64 %t29)
  %t33 = xor i1 %t32, true
  br label %L12
L12:
  %t34 = phi i1 [ true, %L10 ], [ %t33, %L11 ]
  br i1 %t34, label %L13, label %L14
L13:
  ret i32 3
L14:
  store ptr %v190, ptr %m15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m15, i64 8, i1 false)
  %t35 = load i64, ptr %m14, align 8
  %t36 = sext i32 192 to i64
  %t37 = call zeroext i1 @"??$gives@V<lambda_8>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_8>@?1??run@@YAHXZ@@Z"(i32 4, i64 %t36, i64 %t35)
  %t38 = xor i1 %t37, true
  br i1 %t38, label %L16, label %L15
L15:
  store ptr %v190, ptr %m17, align 8
  %t39 = getelementptr inbounds i8, ptr %m17, i64 8
  store ptr %v192, ptr %t39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m17, i64 16, i1 false)
  %t40 = sext i32 256 to i64
  %t41 = call zeroext i1 @"??$gives@V<lambda_9>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_9>@?1??run@@YAHXZ@@Z"(i32 4, i64 %t40, ptr %m16)
  %t42 = xor i1 %t41, true
  br label %L16
L16:
  %t43 = phi i1 [ true, %L14 ], [ %t42, %L15 ]
  br i1 %t43, label %L18, label %L17
L17:
  store ptr %v190, ptr %m19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %m19, i64 8, i1 false)
  %t44 = load i64, ptr %m18, align 8
  %t45 = sext i32 192 to i64
  %t46 = sub nsw i32 0, 48
  %t47 = call zeroext i1 @"??$gives@V<lambda_10>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_10>@?1??run@@YAHXZ@@Z"(i32 %t46, i64 %t45, i64 %t44)
  %t48 = xor i1 %t47, true
  br label %L18
L18:
  %t49 = phi i1 [ true, %L16 ], [ %t48, %L17 ]
  br i1 %t49, label %L19, label %L20
L19:
  ret i32 4
L20:
  store ptr %v191, ptr %m21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m20, ptr align 8 %m21, i64 8, i1 false)
  %t50 = load i64, ptr %m20, align 8
  %t51 = sext i32 64 to i64
  %t52 = call zeroext i1 @"??$gives@V<lambda_11>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_11>@?1??run@@YAHXZ@@Z"(i32 5, i64 %t51, i64 %t50)
  %t53 = xor i1 %t52, true
  br i1 %t53, label %L22, label %L21
L21:
  store ptr %v191, ptr %m23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m22, ptr align 8 %m23, i64 8, i1 false)
  %t54 = load i64, ptr %m22, align 8
  %t55 = sext i32 64 to i64
  %t56 = sub nsw i32 0, 56
  %t57 = call zeroext i1 @"??$gives@V<lambda_12>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_12>@?1??run@@YAHXZ@@Z"(i32 %t56, i64 %t55, i64 %t54)
  %t58 = xor i1 %t57, true
  br label %L22
L22:
  %t59 = phi i1 [ true, %L20 ], [ %t58, %L21 ]
  br i1 %t59, label %L24, label %L23
L23:
  store ptr %v191, ptr %m25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m24, ptr align 8 %m25, i64 8, i1 false)
  %t60 = load i64, ptr %m24, align 8
  %t61 = sext i32 192 to i64
  %t62 = sub nsw i32 0, 56
  %t63 = call zeroext i1 @"??$gives@V<lambda_13>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_13>@?1??run@@YAHXZ@@Z"(i32 %t62, i64 %t61, i64 %t60)
  %t64 = xor i1 %t63, true
  br label %L24
L24:
  %t65 = phi i1 [ true, %L22 ], [ %t64, %L23 ]
  br i1 %t65, label %L25, label %L26
L25:
  ret i32 5
L26:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m26, ptr align 1 %m27, i64 1, i1 false)
  %t66 = load i8, ptr %m26, align 1
  %t67 = sext i32 64 to i64
  %t68 = call zeroext i1 @"??$gives@V<lambda_14>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_14>@?1??run@@YAHXZ@@Z"(i32 2, i64 %t67, i8 %t66)
  %t69 = xor i1 %t68, true
  br i1 %t69, label %L28, label %L27
L27:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m28, ptr align 1 %m29, i64 1, i1 false)
  %t70 = load i8, ptr %m28, align 1
  %t71 = sext i32 64 to i64
  %t72 = call zeroext i1 @"??$gives@V<lambda_15>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_15>@?1??run@@YAHXZ@@Z"(i32 9, i64 %t71, i8 %t70)
  %t73 = xor i1 %t72, true
  br label %L28
L28:
  %t74 = phi i1 [ true, %L26 ], [ %t73, %L27 ]
  br i1 %t74, label %L30, label %L29
L29:
  store ptr %v190, ptr %m31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m30, ptr align 8 %m31, i64 8, i1 false)
  %t75 = load i64, ptr %m30, align 8
  %t76 = sext i32 64 to i64
  %t77 = call zeroext i1 @"??$gives@V<lambda_16>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_16>@?1??run@@YAHXZ@@Z"(i32 9, i64 %t76, i64 %t75)
  %t78 = xor i1 %t77, true
  br label %L30
L30:
  %t79 = phi i1 [ true, %L28 ], [ %t78, %L29 ]
  br i1 %t79, label %L31, label %L32
L31:
  ret i32 6
L32:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m32, ptr align 1 %m33, i64 1, i1 false)
  %t80 = load i8, ptr %m32, align 1
  %t81 = sext i32 64 to i64
  %t82 = call zeroext i1 @"??$gives@V<lambda_17>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_17>@?1??run@@YAHXZ@@Z"(i32 27, i64 %t81, i8 %t80)
  %t83 = xor i1 %t82, true
  br i1 %t83, label %L34, label %L33
L33:
  store ptr %v190, ptr %m35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m34, ptr align 8 %m35, i64 8, i1 false)
  %t84 = load i64, ptr %m34, align 8
  %t85 = sext i32 192 to i64
  %t86 = call zeroext i1 @"??$gives@V<lambda_18>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_18>@?1??run@@YAHXZ@@Z"(i32 4, i64 %t85, i64 %t84)
  %t87 = xor i1 %t86, true
  br label %L34
L34:
  %t88 = phi i1 [ true, %L32 ], [ %t87, %L33 ]
  br i1 %t88, label %L35, label %L36
L35:
  ret i32 7
L36:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m36, ptr align 1 %m37, i64 1, i1 false)
  %t89 = load i8, ptr %m36, align 1
  %t90 = sext i32 64 to i64
  %t91 = call zeroext i1 @"??$gives@V<lambda_19>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_19>@?1??run@@YAHXZ@@Z"(i32 16, i64 %t90, i8 %t89)
  %t92 = xor i1 %t91, true
  br i1 %t92, label %L38, label %L37
L37:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m38, ptr align 1 %m39, i64 1, i1 false)
  %t93 = load i8, ptr %m38, align 1
  %t94 = sext i32 64 to i64
  %t95 = sub nsw i32 0, 16
  %t96 = call zeroext i1 @"??$gives@V<lambda_20>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_20>@?1??run@@YAHXZ@@Z"(i32 %t95, i64 %t94, i8 %t93)
  %t97 = xor i1 %t96, true
  br label %L38
L38:
  %t98 = phi i1 [ true, %L36 ], [ %t97, %L37 ]
  br i1 %t98, label %L40, label %L39
L39:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m40, ptr align 1 %m41, i64 1, i1 false)
  %t99 = load i8, ptr %m40, align 1
  %t100 = sext i32 64 to i64
  %t101 = sub nsw i32 0, 58
  %t102 = call zeroext i1 @"??$gives@V<lambda_21>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_21>@?1??run@@YAHXZ@@Z"(i32 %t101, i64 %t100, i8 %t99)
  %t103 = xor i1 %t102, true
  br label %L40
L40:
  %t104 = phi i1 [ true, %L38 ], [ %t103, %L39 ]
  br i1 %t104, label %L42, label %L41
L41:
  store ptr %v190, ptr %m43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m42, ptr align 8 %m43, i64 8, i1 false)
  %t105 = load i64, ptr %m42, align 8
  %t106 = sext i32 64 to i64
  %t107 = call zeroext i1 @"??$gives@V<lambda_22>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_22>@?1??run@@YAHXZ@@Z"(i32 3, i64 %t106, i64 %t105)
  %t108 = xor i1 %t107, true
  br label %L42
L42:
  %t109 = phi i1 [ true, %L40 ], [ %t108, %L41 ]
  br i1 %t109, label %L44, label %L43
L43:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m44, ptr align 1 %m45, i64 1, i1 false)
  %t110 = load i8, ptr %m44, align 1
  %t111 = sext i32 128 to i64
  %t112 = call zeroext i1 @"??$gives@V<lambda_23>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_23>@?1??run@@YAHXZ@@Z"(i32 16, i64 %t111, i8 %t110)
  %t113 = xor i1 %t112, true
  br label %L44
L44:
  %t114 = phi i1 [ true, %L42 ], [ %t113, %L43 ]
  br i1 %t114, label %L45, label %L46
L45:
  ret i32 8
L46:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m46, ptr align 1 %m47, i64 1, i1 false)
  %t115 = load i8, ptr %m46, align 1
  %t116 = sext i32 64 to i64
  %t117 = call zeroext i1 @"??$gives@V<lambda_24>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_24>@?1??run@@YAHXZ@@Z"(i32 76, i64 %t116, i8 %t115)
  %t118 = xor i1 %t117, true
  br i1 %t118, label %L48, label %L47
L47:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m48, ptr align 1 %m49, i64 1, i1 false)
  %t119 = load i8, ptr %m48, align 1
  %t120 = sext i32 64 to i64
  %t121 = call zeroext i1 @"??$gives@V<lambda_25>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_25>@?1??run@@YAHXZ@@Z"(i32 3, i64 %t120, i8 %t119)
  %t122 = xor i1 %t121, true
  br label %L48
L48:
  %t123 = phi i1 [ true, %L46 ], [ %t122, %L47 ]
  br i1 %t123, label %L49, label %L50
L49:
  ret i32 9
L50:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m50, ptr align 1 %m51, i64 1, i1 false)
  %t124 = load i8, ptr %m50, align 1
  %t125 = sext i32 64 to i64
  %t126 = call zeroext i1 @"??$gives@V<lambda_26>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_26>@?1??run@@YAHXZ@@Z"(i32 1, i64 %t125, i8 %t124)
  %t127 = xor i1 %t126, true
  br i1 %t127, label %L52, label %L51
L51:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m52, ptr align 1 %m53, i64 1, i1 false)
  %t128 = load i8, ptr %m52, align 1
  %t129 = sext i32 64 to i64
  %t130 = call zeroext i1 @"??$gives@V<lambda_27>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_27>@?1??run@@YAHXZ@@Z"(i32 22, i64 %t129, i8 %t128)
  %t131 = xor i1 %t130, true
  br label %L52
L52:
  %t132 = phi i1 [ true, %L50 ], [ %t131, %L51 ]
  br i1 %t132, label %L53, label %L54
L53:
  ret i32 10
L54:
  store ptr %v190, ptr %m55, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m54, ptr align 8 %m55, i64 8, i1 false)
  %t133 = load i64, ptr %m54, align 8
  %t134 = sext i32 4 to i64
  %t135 = call zeroext i1 @"??$gives@V<lambda_28>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_28>@?1??run@@YAHXZ@@Z"(i32 3, i64 %t134, i64 %t133)
  %t136 = xor i1 %t135, true
  br i1 %t136, label %L56, label %L55
L55:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m56, ptr align 1 %m57, i64 1, i1 false)
  %t137 = load i8, ptr %m56, align 1
  %t138 = sext i32 4 to i64
  %t139 = call zeroext i1 @"??$gives@V<lambda_29>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_29>@?1??run@@YAHXZ@@Z"(i32 2, i64 %t138, i8 %t137)
  %t140 = xor i1 %t139, true
  br label %L56
L56:
  %t141 = phi i1 [ true, %L54 ], [ %t140, %L55 ]
  br i1 %t141, label %L57, label %L58
L57:
  ret i32 11
L58:
  store ptr %v191, ptr %m59, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m58, ptr align 8 %m59, i64 8, i1 false)
  %t142 = load i64, ptr %m58, align 8
  %t143 = sext i32 64 to i64
  %t144 = call zeroext i1 @"??$gives@V<lambda_30>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_30>@?1??run@@YAHXZ@@Z"(i32 5, i64 %t143, i64 %t142)
  %t145 = xor i1 %t144, true
  br i1 %t145, label %L60, label %L59
L59:
  store ptr %v190, ptr %m61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m60, ptr align 8 %m61, i64 8, i1 false)
  %t146 = load i64, ptr %m60, align 8
  %t147 = sext i32 64 to i64
  %t148 = call zeroext i1 @"??$gives@V<lambda_31>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_31>@?1??run@@YAHXZ@@Z"(i32 4, i64 %t147, i64 %t146)
  %t149 = xor i1 %t148, true
  br label %L60
L60:
  %t150 = phi i1 [ true, %L58 ], [ %t149, %L59 ]
  br i1 %t150, label %L62, label %L61
L61:
  store ptr %v190, ptr %m63, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m62, ptr align 8 %m63, i64 8, i1 false)
  %t151 = load i64, ptr %m62, align 8
  %t152 = sext i32 192 to i64
  %t153 = call zeroext i1 @"??$gives@V<lambda_32>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_32>@?1??run@@YAHXZ@@Z"(i32 4, i64 %t152, i64 %t151)
  %t154 = xor i1 %t153, true
  br label %L62
L62:
  %t155 = phi i1 [ true, %L60 ], [ %t154, %L61 ]
  br i1 %t155, label %L63, label %L64
L63:
  ret i32 12
L64:
  store ptr %v190, ptr %m65, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m64, ptr align 8 %m65, i64 8, i1 false)
  %t156 = load i64, ptr %m64, align 8
  %t157 = sext i32 4 to i64
  %t158 = call zeroext i1 @"??$gives@V<lambda_33>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_33>@?1??run@@YAHXZ@@Z"(i32 3, i64 %t157, i64 %t156)
  %t159 = xor i1 %t158, true
  br i1 %t159, label %L66, label %L65
L65:
  store ptr %v190, ptr %m67, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m66, ptr align 8 %m67, i64 8, i1 false)
  %t160 = load i64, ptr %m66, align 8
  %t161 = sext i32 12 to i64
  %t162 = call zeroext i1 @"??$gives@V<lambda_34>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_34>@?1??run@@YAHXZ@@Z"(i32 3, i64 %t161, i64 %t160)
  %t163 = xor i1 %t162, true
  br label %L66
L66:
  %t164 = phi i1 [ true, %L64 ], [ %t163, %L65 ]
  br i1 %t164, label %L67, label %L68
L67:
  ret i32 13
L68:
  %t165 = sext i32 64 to i64
  %t166 = load i32, ptr %v192, align 4
  %t167 = call zeroext i1 @"??$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z"(ptr %v190, i32 %t166, i64 %t165)
  %t168 = xor i1 %t167, true
  br i1 %t168, label %L70, label %L69
L69:
  %t169 = sext i32 0 to i64
  %t170 = load i32, ptr %v192, align 4
  %t171 = call zeroext i1 @"??$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z"(ptr %v190, i32 %t170, i64 %t169)
  %t172 = xor i1 %t171, true
  br label %L70
L70:
  %t173 = phi i1 [ true, %L68 ], [ %t172, %L69 ]
  br i1 %t173, label %L71, label %L72
L71:
  ret i32 14
L72:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??_GAll@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1All@@QEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3All@@SAXPEAXW4align_val_t@std@@@Z"(ptr %this, i64 64)
  br label %L2
L2:
  ret ptr %this
}

$"??_GAll@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1All@@QEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3All@@SAXPEAXW4align_val_t@std@@@Z"(ptr %this, i64 64)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GFew@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Few@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GFew@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDefault@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Default@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDefault@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??2All@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v31 = alloca i64, align 8
  %v32 = alloca i64, align 8
  store i64 %a0, ptr %v31, align 8
  store i64 %a1, ptr %v32, align 8
  %t0 = load i64, ptr %v32, align 8
  %t1 = load i64, ptr %v31, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 2, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2All@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0All@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v84 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v84, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v84, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v84, align 4
  %t4 = icmp eq i32 %t3, 9
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0All@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_1>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.0"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_1>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_2>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_2>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.1"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_2>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca i64, align 8
  store i64 %a0, ptr %v46, align 8
  store i64 %a1, ptr %v47, align 8
  %t0 = load i64, ptr %v47, align 8
  %t1 = load i64, ptr %v46, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 2, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??_UAll@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1All@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1All@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_VAll@@SAXPEAXW4align_val_t@std@@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca i64, align 8
  store ptr %a0, ptr %v73, align 8
  store i64 %a1, ptr %v74, align 8
  %t0 = load i64, ptr %v74, align 8
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 7, i64 %t1, i64 %t0)
  ret void
}

$"??_VAll@@SAXPEAXW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_3>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_3>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.2"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_3>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_4>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_4>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.3"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_4>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_5>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_5>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.4"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_5>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %a0, i64 %a1, ptr %a2) comdat {
L0:
  %v37 = alloca i64, align 8
  %v38 = alloca i64, align 8
  %v39 = alloca ptr, align 8
  store i64 %a0, ptr %v37, align 8
  store i64 %a1, ptr %v38, align 8
  store ptr %a2, ptr %v39, align 8
  %t0 = load i64, ptr %v38, align 8
  %t1 = load i64, ptr %v37, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 4, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_6>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_6>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.5"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_6>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_7>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_7>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.6"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_7>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_7>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %a0, i64 %a1, ptr %a2) comdat {
L0:
  %v52 = alloca i64, align 8
  %v53 = alloca i64, align 8
  %v54 = alloca ptr, align 8
  store i64 %a0, ptr %v52, align 8
  store i64 %a1, ptr %v53, align 8
  store ptr %a2, ptr %v54, align 8
  %t0 = load i64, ptr %v53, align 8
  %t1 = load i64, ptr %v52, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 4, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_8>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_8>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.7"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_8>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_8>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_9>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_9>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, ptr %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store ptr %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  %t1 = load ptr, ptr %v179, align 8
  invoke void @"lambda.8"(ptr %t1)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  %t3 = sub nsw i32 0, %t2
  store i32 %t3, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t4 = load i32, ptr @"?calls@@3HA", align 4
  %t5 = load i32, ptr %v177, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load i64, ptr @"?asked@@3_KA", align 8
  %t8 = load i64, ptr %v178, align 8
  %t9 = icmp eq i64 %t7, %t8
  br label %L5
L5:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L4 ]
  ret i1 %t10
}

$"??$gives@V<lambda_9>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_9>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_10>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_10>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.9"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_10>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_10>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2All@@SAPEAX_KAEAUOther@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v41 = alloca i64, align 8
  %v42 = alloca ptr, align 8
  store i64 %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v41, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 5, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2All@@SAPEAX_KAEAUOther@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_11>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_11>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.10"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_11>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_11>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_12>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_12>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.11"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_12>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_12>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UAll@@SAPEAX_KAEAUOther@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v56 = alloca i64, align 8
  %v57 = alloca ptr, align 8
  store i64 %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v56, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 5, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??_UAll@@SAPEAX_KAEAUOther@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_13>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_13>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.12"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_13>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_13>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_14>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_14>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.13"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_14>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_14>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_15>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_15>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.14"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_15>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_15>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_16>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_16>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.15"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_16>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_16>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_17>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_17>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.16"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_17>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_17>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_18>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_18>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.17"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_18>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_18>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Few@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v92 = alloca i64, align 8
  store i64 %a0, ptr %v92, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v92, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 1, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2Few@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Few@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v114 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v114, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v114, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v114, align 4
  %t4 = icmp eq i32 %t3, 9
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Few@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_19>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_19>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.18"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_19>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_19>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_20>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_20>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.19"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_20>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_20>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Few@@SAPEAX_KW4Tag@@@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v94 = alloca i64, align 8
  %v95 = alloca i32, align 4
  store i64 %a0, ptr %v94, align 8
  store i32 %a1, ptr %v95, align 4
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v94, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 5, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2Few@@SAPEAX_KW4Tag@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_21>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_21>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.20"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_21>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_21>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Few@@SAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v97 = alloca i64, align 8
  %v98 = alloca ptr, align 8
  store i64 %a0, ptr %v97, align 8
  store ptr %a1, ptr %v98, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v97, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 3, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2Few@@SAPEAX_KAEAUArena@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_22>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_22>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.21"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_22>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_22>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UFew@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v108 = alloca i64, align 8
  store i64 %a0, ptr %v108, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v108, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 1, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??_UFew@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??_VFew@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v110 = alloca ptr, align 8
  %v111 = alloca i64, align 8
  store ptr %a0, ptr %v110, align 8
  store i64 %a1, ptr %v111, align 8
  %t0 = sext i32 64 to i64
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 6, i64 %t1, i64 %t0)
  ret void
}

$"??_VFew@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_23>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_23>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.22"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_23>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_23>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Default@@SAPEAX_KW4align_val_t@std@@H@Z"(i64 %a0, i64 %a1, i32 %a2) comdat {
L0:
  %v118 = alloca i64, align 8
  %v119 = alloca i64, align 8
  %v120 = alloca i32, align 4
  store i64 %a0, ptr %v118, align 8
  store i64 %a1, ptr %v119, align 8
  store i32 %a2, ptr %v120, align 4
  %t0 = load i64, ptr %v119, align 8
  %t1 = load i64, ptr %v118, align 8
  %t2 = load i32, ptr %v120, align 4
  %t3 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 %t2, i64 %t1, i64 %t0)
  ret ptr %t3
}

$"??2Default@@SAPEAX_KW4align_val_t@std@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_24>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_24>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.23"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_24>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_24>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_25>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_25>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.24"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_25>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_25>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?2W4align_val_t@std@@@Any@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v128 = alloca i64, align 8
  %v194 = alloca i64, align 8
  store i64 %a0, ptr %v128, align 8
  store i64 %a1, ptr %v194, align 8
  %t0 = load i64, ptr %v194, align 8
  %t1 = load i64, ptr %v128, align 8
  %t2 = trunc i64 1 to i32
  %t3 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 %t2, i64 %t1, i64 %t0)
  ret ptr %t3
}

$"??$?2W4align_val_t@std@@@Any@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_26>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_26>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.25"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_26>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_26>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?2W4align_val_t@std@@H@Any@@SAPEAX_KW4align_val_t@std@@H@Z"(i64 %a0, i64 %a1, i32 %a2) comdat {
L0:
  %v128 = alloca i64, align 8
  %v194 = alloca i64, align 8
  %v195 = alloca i32, align 4
  store i64 %a0, ptr %v128, align 8
  store i64 %a1, ptr %v194, align 8
  store i32 %a2, ptr %v195, align 4
  %t0 = load i64, ptr %v194, align 8
  %t1 = load i64, ptr %v128, align 8
  %t2 = trunc i64 2 to i32
  %t3 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 %t2, i64 %t1, i64 %t0)
  %t4 = load i32, ptr %v195, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = load i64, ptr %v128, align 8
  %t7 = trunc i64 2 to i32
  %t8 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 %t7, i64 %t6, i64 %t5)
  ret ptr %t8
}

$"??$?2W4align_val_t@std@@H@Any@@SAPEAX_KW4align_val_t@std@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_27>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_27>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.26"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_27>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_27>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Small@@SAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v135 = alloca i64, align 8
  %v136 = alloca ptr, align 8
  store i64 %a0, ptr %v135, align 8
  store ptr %a1, ptr %v136, align 8
  %t0 = sext i32 64 to i64
  %t1 = load i64, ptr %v135, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 3, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2Small@@SAPEAX_KAEAUArena@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_28>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_28>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.27"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_28>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_28>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Small@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v138 = alloca i64, align 8
  %v139 = alloca i64, align 8
  store i64 %a0, ptr %v138, align 8
  store i64 %a1, ptr %v139, align 8
  %t0 = load i64, ptr %v139, align 8
  %t1 = load i64, ptr %v138, align 8
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 2, i64 %t1, i64 %t0)
  ret ptr %t2
}

$"??2Small@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_29>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_29>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i8 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [1 x i8], align 1
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i8 %a2, ptr %v179, align 1
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.28"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_29>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_29>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Free@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v149 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v149, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v149, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v149, align 4
  %t4 = icmp eq i32 %t3, 9
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Free@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_30>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_30>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.29"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_30>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_30>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_31>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_31>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.30"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_31>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_31>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_32>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_32>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.31"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_32>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_32>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_33>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_33>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.32"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_33>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_33>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_34>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_34>@?1??run@@YAHXZ@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.33"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_34>@?1??run@@YAHXZ@@@YA_NH_KV<lambda_34>@?1??run@@YAHXZ@@Z" = comdat any

define internal void @"lambda.34"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %t0 = load ptr, ptr %v184, align 8
  %t1 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 1)
  ret void
}

define internal void @"lambda.35"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v184 = alloca ptr, align 8
  %v185 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v185, align 8
  %t0 = load ptr, ptr %v185, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 64
  %t4 = add i64 %t3, 64
  %t5 = icmp ugt i64 %t2, 288230376151711742
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = load ptr, ptr %v184, align 8
  %t8 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %t6, i64 64, ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 64
  store i64 %t2, ptr %t8, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t10 = load i64, ptr %m0, align 8
  %t11 = icmp ult i64 %t10, %t2
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = getelementptr inbounds [64 x i8], ptr %t9, i64 %t10
  %t13 = call ptr @"??0All@@QEAA@H@Z"(ptr %t12, i32 0)
  %t14 = add i64 %t10, 1
  store i64 %t14, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

define internal void @"lambda.36"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %t0 = load ptr, ptr %v184, align 8
  %t1 = call ptr @"??2All@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0All@@QEAA@H@Z"(ptr %t1, i32 9)
  ret void
}

define internal void @"lambda.37"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v184, align 8
  %t2 = call ptr @"??_UAll@@SAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 192, i64 64, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  store i64 2, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 64 %t3, i8 0, i64 128, i1 false)
  %t4 = call ptr @"??0All@@QEAA@H@Z"(ptr %t3, i32 1)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 64
  %t6 = call ptr @"??0All@@QEAA@H@Z"(ptr %t5, i32 9)
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z"(ptr %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v184 = alloca ptr, align 8
  %v185 = alloca i32, align 4
  %v186 = alloca i64, align 8
  store ptr %a0, ptr %v184, align 8
  store i32 %a1, ptr %v185, align 4
  store i64 %a2, ptr %v186, align 8
  %t0 = load ptr, ptr %v184, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call zeroext i1 @"??$gives@V<lambda_1>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_1>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 4, i64 64, i64 %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v184, align 8
  store ptr %t3, ptr %m3, align 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v185, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 16, i1 false)
  %t5 = load i64, ptr %v186, align 8
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 64
  %t8 = add i64 %t5, %t7
  %t9 = call zeroext i1 @"??$gives@V<lambda_2>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_2>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 4, i64 %t8, ptr %m2)
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load ptr, ptr %v184, align 8
  store ptr %t11, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t12 = load i64, ptr %m4, align 8
  %t13 = sub nsw i32 0, 48
  %t14 = call zeroext i1 @"??$gives@V<lambda_3>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_3>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %t13, i64 64, i64 %t12)
  br label %L4
L4:
  %t15 = phi i1 [ false, %L2 ], [ %t14, %L3 ]
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load ptr, ptr %v184, align 8
  store ptr %t16, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t17 = load i64, ptr %m6, align 8
  %t18 = load i64, ptr %v186, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 64
  %t21 = add i64 %t18, %t20
  %t22 = sub nsw i32 0, 48
  %t23 = call zeroext i1 @"??$gives@V<lambda_4>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_4>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %t22, i64 %t21, i64 %t17)
  br label %L6
L6:
  %t24 = phi i1 [ false, %L4 ], [ %t23, %L5 ]
  ret i1 %t24
}

$"??$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z" = comdat any

define internal void @"lambda.38"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %t0 = load ptr, ptr %v184, align 8
  %t1 = call ptr @"??2@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %t1, i32 1)
  ret void
}

define internal void @"lambda.39"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v184 = alloca ptr, align 8
  %v185 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v185, align 8
  %t0 = load ptr, ptr %v185, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 64
  %t4 = load ptr, ptr %v184, align 8
  %t5 = call ptr @"??_U@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 %t3, i64 64, ptr %t4)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t2
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [64 x i8], ptr %t5, i64 %t6
  %t9 = call ptr @"??0Free@@QEAA@H@Z"(ptr %t8, i32 0)
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

define internal void @"lambda.40"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %t0 = load ptr, ptr %v184, align 8
  %t1 = call ptr @"??2@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 64, i64 64, ptr %t0)
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %t1, i32 9)
  ret void
}

define internal void @"lambda.41"(ptr %closure) {
L0:
  %v184 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v184, align 8
  %t0 = sext i32 2 to i64
  %t1 = load ptr, ptr %v184, align 8
  %t2 = call ptr @"??_U@YAPEAX_KW4align_val_t@std@@AEAUArena@@@Z"(i64 128, i64 64, ptr %t1)
  call void @llvm.memset.p0.i64(ptr align 64 %t2, i8 0, i64 128, i1 false)
  %t3 = call ptr @"??0Free@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 64
  %t5 = call ptr @"??0Free@@QEAA@H@Z"(ptr %t4, i32 9)
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z"(ptr %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v184 = alloca ptr, align 8
  %v185 = alloca i32, align 4
  %v186 = alloca i64, align 8
  store ptr %a0, ptr %v184, align 8
  store i32 %a1, ptr %v185, align 4
  store i64 %a2, ptr %v186, align 8
  %t0 = load ptr, ptr %v184, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call zeroext i1 @"??$gives@V<lambda_1>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_1>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 4, i64 64, i64 %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v184, align 8
  store ptr %t3, ptr %m3, align 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v185, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 16, i1 false)
  %t5 = load i64, ptr %v186, align 8
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 64
  %t8 = add i64 %t5, %t7
  %t9 = call zeroext i1 @"??$gives@V<lambda_2>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_2>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 4, i64 %t8, ptr %m2)
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load ptr, ptr %v184, align 8
  store ptr %t11, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t12 = load i64, ptr %m4, align 8
  %t13 = sub nsw i32 0, 48
  %t14 = call zeroext i1 @"??$gives@V<lambda_3>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_3>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %t13, i64 64, i64 %t12)
  br label %L4
L4:
  %t15 = phi i1 [ false, %L2 ], [ %t14, %L3 ]
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load ptr, ptr %v184, align 8
  store ptr %t16, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t17 = load i64, ptr %m6, align 8
  %t18 = load i64, ptr %v186, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 64
  %t21 = add i64 %t18, %t20
  %t22 = sub nsw i32 0, 48
  %t23 = call zeroext i1 @"??$gives@V<lambda_4>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_4>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %t22, i64 %t21, i64 %t17)
  br label %L6
L6:
  %t24 = phi i1 [ false, %L4 ], [ %t23, %L5 ]
  ret i1 %t24
}

$"??$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z" = comdat any

define linkonce_odr dso_local void @"??3All@@SAXPEAXW4align_val_t@std@@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca i64, align 8
  store ptr %a0, ptr %v61, align 8
  store i64 %a1, ptr %v62, align 8
  %t0 = load i64, ptr %v62, align 8
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 7, i64 %t1, i64 %t0)
  ret void
}

$"??3All@@SAXPEAXW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??3Few@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v100 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = sext i32 64 to i64
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 6, i64 %t1, i64 %t0)
  ret void
}

$"??3Few@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??3Default@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v122, align 8
  %t0 = sext i32 64 to i64
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?note@@YAPEAXH_KW4align_val_t@std@@@Z"(i32 6, i64 %t1, i64 %t0)
  ret void
}

$"??3Default@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_1>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_1>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.34"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_1>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_1>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_2>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_2>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, ptr %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store ptr %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  %t1 = load ptr, ptr %v179, align 8
  invoke void @"lambda.35"(ptr %t1)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  %t3 = sub nsw i32 0, %t2
  store i32 %t3, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t4 = load i32, ptr @"?calls@@3HA", align 4
  %t5 = load i32, ptr %v177, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load i64, ptr @"?asked@@3_KA", align 8
  %t8 = load i64, ptr %v178, align 8
  %t9 = icmp eq i64 %t7, %t8
  br label %L5
L5:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L4 ]
  ret i1 %t10
}

$"??$gives@V<lambda_2>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_2>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_3>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_3>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.36"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_3>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_3>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_4>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_4>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.37"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_4>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_4>@?1???$in_template@UAll@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_1>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_1>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.38"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_1>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_1>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_2>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_2>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, ptr %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store ptr %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  %t1 = load ptr, ptr %v179, align 8
  invoke void @"lambda.39"(ptr %t1)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  %t3 = sub nsw i32 0, %t2
  store i32 %t3, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t4 = load i32, ptr @"?calls@@3HA", align 4
  %t5 = load i32, ptr %v177, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load i64, ptr @"?asked@@3_KA", align 8
  %t8 = load i64, ptr %v178, align 8
  %t9 = icmp eq i64 %t7, %t8
  br label %L5
L5:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L4 ]
  ret i1 %t10
}

$"??$gives@V<lambda_2>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_2>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_3>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_3>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.40"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_3>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_3>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$gives@V<lambda_4>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_4>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z"(i32 %a0, i64 %a1, i64 %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca i64, align 8
  %v179 = alloca [8 x i8], align 8
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  store i64 %a1, ptr %v178, align 8
  store i64 %a2, ptr %v179, align 8
  store i32 0, ptr @"?calls@@3HA", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  invoke void @"lambda.41"(ptr %v179)
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = load i32, ptr %v177, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = load i64, ptr @"?asked@@3_KA", align 8
  %t7 = load i64, ptr %v178, align 8
  %t8 = icmp eq i64 %t6, %t7
  br label %L5
L5:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L4 ]
  ret i1 %t9
}

$"??$gives@V<lambda_4>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H_K@Z@@@YA_NH_KV<lambda_4>@?1???$in_template@UFree@@@@YA_NAEAUArena@@H0@Z@@Z" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

