target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?inside@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v16, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v19, align 4
  store i32 0, ptr %v20, align 4
  %t2 = load i32, ptr %v16, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr @"static.18.0", i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  indirectbr ptr %t6, [label %L1, label %L2, label %L3]
L1:
  %t7 = load i32, ptr %v20, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v20, align 4
  br label %L2
L2:
  %t9 = load i32, ptr %v20, align 4
  %t10 = add nsw i32 %t9, 10
  store i32 %t10, ptr %v20, align 4
  %t11 = load i32, ptr %v16, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v16, align 4
  %t13 = load i32, ptr %v16, align 4
  %t14 = icmp slt i32 %t13, 3
  br i1 %t14, label %L4, label %L5
L4:
  %t15 = load i32, ptr %v16, align 4
  store i32 %t15, ptr %v21, align 4
  %t16 = load i32, ptr %v21, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr @"static.18.0", i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  indirectbr ptr %t20, [label %L1, label %L2, label %L3]
L5:
  br label %L3
L3:
  %t21 = load i32, ptr %v20, align 4
  %t22 = add nsw i32 %t21, 100
  store i32 %t22, ptr %v20, align 4
  %t23 = load i32, ptr %v20, align 4
  call void @"??1D@@QEAA@XZ"(ptr %v19)
  ret i32 %t23
}

define dso_local i32 @"?around@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [2 x ptr], align 8
  store i32 %a0, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  store ptr blockaddress(@"?around@@YAHH@Z", %L1), ptr %v27, align 8
  %t4 = getelementptr inbounds i8, ptr %v27, i64 8
  store ptr blockaddress(@"?around@@YAHH@Z", %L2), ptr %t4, align 8
  %t5 = load i32, ptr %v22, align 4
  %t6 = and i32 %t5, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v27, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  indirectbr ptr %t10, [label %L1, label %L2]
L1:
  %t11 = load i32, ptr %v25, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v25, align 4
  br label %L2
L2:
  %t13 = load i32, ptr %v25, align 4
  %t14 = add nsw i32 %t13, 10
  store i32 %t14, ptr %v25, align 4
  call void @"??1D@@QEAA@XZ"(ptr %v26)
  %t15 = load i32, ptr %v22, align 4
  %t16 = icmp eq i32 %t15, 1
  br i1 %t16, label %L3, label %L4
L3:
  br label %L5
L4:
  %t17 = load i32, ptr %v25, align 4
  %t18 = add nsw i32 %t17, 100
  store i32 %t18, ptr %v25, align 4
  br label %L5
L5:
  %t19 = load i32, ptr %v25, align 4
  call void @"??1D@@QEAA@XZ"(ptr %v24)
  ret i32 %t19
}

define dso_local i32 @"?out_of_an_array@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 0, ptr %v31, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  %t2 = sext i32 %t1 to i64
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v32 = alloca i32, i64 %t2, align 16
  %t4 = load i32, ptr %v28, align 4
  %t5 = load i32, ptr %v28, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v32, i64 %t7
  store i32 %t4, ptr %t8, align 4
  %t9 = load i32, ptr %v28, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v32, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = load i32, ptr %v31, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v31, align 4
  %t16 = load i32, ptr %v28, align 4
  %t17 = and i32 %t16, 1
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr @"static.30.1", i64 %t19
  %t21 = load ptr, ptr %t20, align 8
  indirectbr ptr %t21, [label %L1, label %L2]
L1:
  %t22 = load i32, ptr %v31, align 4
  %t23 = add nsw i32 %t22, 10
  store i32 %t23, ptr %v31, align 4
  br label %L2
L2:
  %t24 = load i32, ptr %v31, align 4
  ret i32 %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 0, ptr %v34, align 4
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v34, align 4
  %t3 = mul nsw i32 %t2, 5
  %t4 = load i32, ptr %v35, align 4
  %t5 = call i32 @"?inside@@YAHH@Z"(i32 %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v35, align 4
  %t8 = call i32 @"?around@@YAHH@Z"(i32 %t7)
  %t9 = mul nsw i32 %t8, 2
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v35, align 4
  %t12 = call i32 @"?out_of_an_array@@YAHH@Z"(i32 %t11)
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v34, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v35, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v35, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v34, align 4
  %t17 = load i32, ptr @"?ended@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

@"static.18.0" = internal constant <{ ptr, ptr, ptr }> <{ ptr blockaddress(@"?inside@@YAHH@Z", %L1), ptr blockaddress(@"?inside@@YAHH@Z", %L2), ptr blockaddress(@"?inside@@YAHH@Z", %L3) }>, align 16

@"static.30.1" = internal constant <{ ptr, ptr }> <{ ptr blockaddress(@"?out_of_an_array@@YAHH@Z", %L1), ptr blockaddress(@"?out_of_an_array@@YAHH@Z", %L2) }>, align 16

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

