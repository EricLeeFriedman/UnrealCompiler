target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAH_NAEAUOpt@@AEAUStr@@@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v19 = alloca i8, align 1
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v19, align 1
  store ptr %a1, ptr %v20, align 8
  store ptr %a2, ptr %v21, align 8
  %t1 = load i8, ptr %v19, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v20, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  br label %L3
L2:
  %t5 = load ptr, ptr %v21, align 8
  br label %L3
L3:
  %t6 = phi ptr [ %t4, %L1 ], [ %t5, %L2 ]
  store ptr %t6, ptr %v23, align 8
  %t7 = load ptr, ptr %v23, align 8
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?other@@YAH_NAEAUOpt@@AEAUStr@@@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v24 = alloca i8, align 1
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v24, align 1
  store ptr %a1, ptr %v25, align 8
  store ptr %a2, ptr %v26, align 8
  %t1 = load i8, ptr %v24, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v26, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v25, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  br label %L3
L3:
  %t6 = phi ptr [ %t3, %L1 ], [ %t5, %L2 ]
  store ptr %t6, ptr %v28, align 8
  %t7 = load ptr, ptr %v28, align 8
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?value@@YAH_NAEBUOpt@@AEBUStr@@@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v29 = alloca i8, align 1
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v29, align 1
  store ptr %a1, ptr %v30, align 8
  store ptr %a2, ptr %v31, align 8
  %t1 = load i8, ptr %v29, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v30, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  br label %L3
L2:
  %t5 = load ptr, ptr %v31, align 8
  br label %L3
L3:
  %t6 = phi ptr [ %t4, %L1 ], [ %t5, %L2 ]
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [16 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %v34, i64 8
  %t2 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 5, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 7, ptr %v35, align 4
  %t3 = call i32 @"?pick@@YAH_NAEAUOpt@@AEAUStr@@@Z"(i1 zeroext true, ptr %v34, ptr %v35)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = call i32 @"?pick@@YAH_NAEAUOpt@@AEAUStr@@@Z"(i1 zeroext false, ptr %v34, ptr %v35)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?other@@YAH_NAEAUOpt@@AEAUStr@@@Z"(i1 zeroext false, ptr %v34, ptr %v35)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?value@@YAH_NAEBUOpt@@AEBUStr@@@Z"(i1 zeroext true, ptr %v34, ptr %v35)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

