target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?Init@G@@QEAAHXZ"(ptr %v48)
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i8 %a0, i1 zeroext %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i8, align 1
  %v44 = alloca i8, align 1
  %v45 = alloca [4 x i8], align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v43, align 1
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v44, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 3, ptr %v45, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 1 to i8
  %t3 = load i8, ptr %v43, align 1
  %t4 = call i32 @"?Access@F@@QEAAHAEBUC@@EW4E@@@Z"(ptr %t1, ptr %v45, i8 %t2, i8 %t3)
  %t5 = load i8, ptr %v44, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = trunc i32 2 to i8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = call i32 @"??$Access@UList@@@F@@SAHAEBUC@@EAEAUList@@@Z"(ptr %v45, i8 %t7, ptr %t8)
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ %t9, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?Init@G@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v42 = alloca [8 x i8], align 8
  %v46 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %m0, i64 8, i1 false)
  store i8 1, ptr %v46, align 1
  %t1 = call i32 @"lambda.0"(ptr %v42, i8 0, i1 zeroext true)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t2 = trunc i32 5 to i8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"??$Access@UList@@@F@@SAHAEBUC@@EAEAUList@@@Z"(ptr %m1, i8 %t2, ptr %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t8 = trunc i32 0 to i8
  %t9 = load i8, ptr %v46, align 1
  %t10 = call i32 @"?Access@F@@QEAAHAEBUC@@EW4E@@@Z"(ptr %t7, ptr %m2, i8 %t8, i8 %t9)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = call i32 @"?Pick@G@@QEAAHH@Z"(ptr %t13, i32 0)
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

$"?Init@G@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Access@F@@QEAAHAEBUC@@EW4E@@@Z"(ptr %this, ptr %a0, i8 %a1, i8 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v26 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i8 %a1, ptr %v25, align 1
  store i8 %a2, ptr %v26, align 1
  %t0 = load i8, ptr %v26, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = zext i8 0 to i32
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i8, ptr %v25, align 1
  %t5 = zext i8 %t4 to i32
  %t6 = add nsw i32 100, %t5
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ %t6, %L1 ], [ 7, %L2 ]
  ret i32 %t7
}

$"?Access@F@@QEAAHAEBUC@@EW4E@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Access@UList@@@F@@SAHAEBUC@@EAEAUList@@@Z"(ptr %a0, i8 %a1, ptr %a2) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i8, align 1
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  store ptr %a2, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?AddUnique@List@@QEAAHH@Z"(ptr %t0, i32 %t2)
  %t4 = load i8, ptr %v30, align 1
  %t5 = zext i8 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$Access@UList@@@F@@SAHAEBUC@@EAEAUList@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Pick@G@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  ret i32 2
}

$"?Pick@G@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?AddUnique@List@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?AddUnique@List@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

