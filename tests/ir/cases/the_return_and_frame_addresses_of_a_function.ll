target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?where@@YAHPEAPEAX@Z"(ptr %a0) noinline {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = call ptr @llvm.returnaddress(i32 0)
  %t1 = load ptr, ptr %v11, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t0, ptr %t4, align 8
  %t5 = call ptr @llvm.frameaddress.p0(i32 0)
  %t6 = load ptr, ptr %v11, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr %t5, ptr %t9, align 8
  %t10 = load ptr, ptr %v11, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = icmp ne ptr %t14, null
  br i1 %t15, label %L1, label %L2
L1:
  %t16 = load ptr, ptr %v11, align 8
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = icmp ne ptr %t20, null
  br label %L2
L2:
  %t22 = phi i1 [ false, %L0 ], [ %t21, %L1 ]
  br i1 %t22, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t23 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  ret i32 %t23
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca [2 x ptr], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v14, i8 0, i64 16, i1 false)
  %t0 = call i32 @"?where@@YAHPEAPEAX@Z"(ptr %v14)
  ret i32 %t0
}

declare ptr @llvm.returnaddress(i32)

declare ptr @llvm.frameaddress.p0(i32)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

