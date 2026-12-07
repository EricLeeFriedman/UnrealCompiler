target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?find@@YAPEAUNode@@PEAU1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %v31, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v31, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v29, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L5, label %L6
L5:
  %t7 = load ptr, ptr %v31, align 8
  ret ptr %t7
L6:
  br label %L3
L3:
  %t8 = load ptr, ptr %v31, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  store ptr %t10, ptr %v31, align 8
  br label %L1
L4:
  ret ptr null
}

define dso_local i32 @"?pick@@YAHPEAUNode@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = call ptr @"?find@@YAPEAUNode@@PEAU1@H@Z"(ptr %t0, i32 %t1)
  store ptr %t2, ptr %v35, align 8
  %t3 = load ptr, ptr %v35, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v35, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  ret i32 %t7
L2:
  %t8 = sub nsw i32 0, 1
  ret i32 %t8
L3:
  unreachable
}

define dso_local i32 @"?sum@@YAHPEAUNode@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store i32 0, ptr %v38, align 4
  %t0 = load ptr, ptr %v36, align 8
  store ptr %t0, ptr %v39, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v39, align 8
  store ptr %t1, ptr %v40, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v40, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v38, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v38, align 4
  %t8 = load ptr, ptr %v40, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  store ptr %t10, ptr %v39, align 8
  br label %L1
L3:
  %t11 = load i32, ptr %v38, align 4
  ret i32 %t11
}

define dso_local i32 @"?count_down@@YAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v41, align 4
  %t1 = load i32, ptr %v43, align 4
  %t2 = sub nsw i32 %t0, %t1
  store i32 %t2, ptr %v44, align 4
  %t3 = load i32, ptr %v44, align 4
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load i32, ptr %v44, align 4
  %t6 = icmp eq i32 %t5, 2
  br i1 %t6, label %L4, label %L5
L4:
  br label %L3
L5:
  %t7 = load i32, ptr %v43, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v43, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v43, align 4
  ret i32 %t9
}

define dso_local i32 @"?flagged@@YAHH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  %v47 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v45, align 4
  store i32 %t0, ptr %v47, align 4
  %t1 = call zeroext i1 @"??BFlag@@QEBA_NXZ"(ptr %v47)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
L2:
  ret i32 0
}

define dso_local i32 @"?with_init@@YAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %v50, align 4
  %t2 = load i32, ptr %v50, align 4
  %t3 = sub nsw i32 %t2, 4
  store i32 %t3, ptr %v51, align 4
  %t4 = load i32, ptr %v51, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr %v51, align 4
  ret i32 %t6
L2:
  %t7 = load i32, ptr %v50, align 4
  %t8 = add nsw i32 %t7, 100
  ret i32 %t8
L3:
  unreachable
}

define dso_local i32 @"?kept@@YAHH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v52, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = call ptr @"??0Kept@@QEAA@PEAHH@Z"(ptr %v55, ptr %v54, i32 %t0)
  %t2 = call zeroext i1 @"??BKept@@QEBA_NXZ"(ptr %v55)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr %v55, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v54, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v54, align 4
  br label %L3
L2:
  %t7 = load i32, ptr %v54, align 4
  %t8 = add nsw i32 %t7, 7
  store i32 %t8, ptr %v54, align 4
  br label %L3
L3:
  call void @"??1Kept@@QEAA@XZ"(ptr %v55)
  %t9 = load i32, ptr %v54, align 4
  ret i32 %t9
}

define dso_local i32 @"?autos@@YAHPEAUNode@@@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call ptr @"?find@@YAPEAUNode@@PEAU1@H@Z"(ptr %t0, i32 2)
  store ptr %t1, ptr %v58, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v58, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sub nsw i32 %t5, 2
  store i32 %t6, ptr %v59, align 4
  %t7 = load i32, ptr %v59, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i32, ptr %v59, align 4
  ret i32 %t9
L4:
  ret i32 50
L2:
  ret i32 60
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca [16 x i8], align 8
  %v62 = alloca [16 x i8], align 8
  %v63 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 16, i1 false)
  store i32 3, ptr %v61, align 4
  %t0 = getelementptr inbounds i8, ptr %v61, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 16, i1 false)
  store i32 2, ptr %v62, align 4
  %t1 = getelementptr inbounds i8, ptr %v62, i64 8
  store ptr %v61, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 16, i1 false)
  store i32 1, ptr %v63, align 4
  %t2 = getelementptr inbounds i8, ptr %v63, i64 8
  store ptr %v62, ptr %t2, align 8
  %t3 = call i32 @"?pick@@YAHPEAUNode@@H@Z"(ptr %v63, i32 3)
  %t4 = call i32 @"?pick@@YAHPEAUNode@@H@Z"(ptr %v63, i32 9)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?sum@@YAHPEAUNode@@@Z"(ptr %v63)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?count_down@@YAHH@Z"(i32 9)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?flagged@@YAHH@Z"(i32 4)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?flagged@@YAHH@Z"(i32 0)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?with_init@@YAHH@Z"(i32 2)
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"?with_init@@YAHH@Z"(i32 5)
  %t19 = add nsw i32 %t17, %t18
  %t20 = call i32 @"?kept@@YAHH@Z"(i32 1)
  %t21 = mul nsw i32 %t20, 3
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?kept@@YAHH@Z"(i32 5)
  %t24 = mul nsw i32 %t23, 7
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?autos@@YAHPEAUNode@@@Z"(ptr %v63)
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local zeroext i1 @"??BFlag@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BFlag@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Kept@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v24, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Kept@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BKept@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 2
  ret i1 %t3
}

$"??BKept@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1Kept@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Kept@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

