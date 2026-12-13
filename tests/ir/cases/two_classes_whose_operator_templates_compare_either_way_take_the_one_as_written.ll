target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  store i32 1, ptr %v43, align 4
  %t0 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 1, ptr %v44, align 4
  %t1 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call zeroext i1 @"?same@@YA_NAEBUShared@@@Z"(ptr %v43)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t4 = mul nsw i32 %t3, 100
  %t5 = call zeroext i1 @"?same_back@@YA_NAEBUConstShared@@@Z"(ptr %v44)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 1, %L4 ], [ 2, %L5 ]
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call zeroext i1 @"??$?9UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z"(ptr %v44, ptr %v43)
  br i1 %t9, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t10 = phi i32 [ 1, %L7 ], [ 2, %L8 ]
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal zeroext i1 @"?same@@YA_NAEBUShared@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v36, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %v36, align 8
  %t2 = call zeroext i1 @"??$?8UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z"(ptr %v38, ptr %t1)
  ret i1 %t2
}

define internal zeroext i1 @"?same_back@@YA_NAEBUConstShared@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call zeroext i1 @"??$?8UConstShared@@@Shared@@QEBA_NAEBUConstShared@@@Z"(ptr %v41, ptr %t1)
  ret i1 %t2
}

define linkonce_odr dso_local zeroext i1 @"??$?9UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = call zeroext i1 @"??$?8UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??$?9UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v17, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t7, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  ret i1 %t12
}

$"??$?8UShared@@@ConstShared@@QEBA_NAEBUShared@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UConstShared@@@Shared@@QEBA_NAEBUConstShared@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8UConstShared@@@Shared@@QEBA_NAEBUConstShared@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

