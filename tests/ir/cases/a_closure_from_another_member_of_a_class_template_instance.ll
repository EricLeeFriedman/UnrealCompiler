target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 1, ptr %v33, align 4
  %t0 = call i32 @"??$restore@$00@?$Base@H$00@@QEAAHXZ"(ptr %v32)
  %t1 = call i32 @"??$restore@$0A@@?$Base@H$0A@@@QEAAHXZ"(ptr %v33)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?direct@?$Base@H$00@@QEAAHXZ"(ptr %v32)
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?direct@?$Base@H$0A@@@QEAAHXZ"(ptr %v33)
  %t8 = mul nsw i32 %t7, 10000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"?pred@?$Base@H$00@@QEAA@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"?pred@?$Base@H$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?pred@?$Base@H$0A@@@QEAA@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"?pred@?$Base@H$0A@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$restore@$00@?$Base@H$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?pred@?$Base@H$00@@QEAA@XZ"(ptr %t0, ptr sret([1 x i8]) align 1 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$apply@V<lambda_1>@?4??pred@?$Base@H$00@@QEAA@XZ@@@YAHV<lambda_1>@?4??pred@?$Base@H$00@@QEAA@XZ@@Z"(i8 %t1)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$restore@$00@?$Base@H$00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$restore@$0A@@?$Base@H$0A@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?pred@?$Base@H$0A@@@QEAA@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$apply@V<lambda_2>@?6??pred@?$Base@H$0A@@@QEAA@XZ@@@YAHV<lambda_2>@?6??pred@?$Base@H$0A@@@QEAA@XZ@@Z"(i64 %t1)
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$restore@$0A@@?$Base@H$0A@@@QEAAHXZ" = comdat any

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

define linkonce_odr dso_local i32 @"?direct@?$Base@H$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v30 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?pred@?$Base@H$00@@QEAA@XZ"(ptr %t0, ptr sret([1 x i8]) align 1 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m0, i64 1, i1 false)
  store i32 4, ptr %m1, align 4
  store i32 5, ptr %m2, align 4
  %t1 = call zeroext i1 @"lambda.2"(ptr %v30, ptr %m1, ptr %m2)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 200, %L2 ]
  ret i32 %t2
}

$"?direct@?$Base@H$00@@QEAAHXZ" = comdat any

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t4, %t6
  ret i1 %t7
}

define linkonce_odr dso_local i32 @"?direct@?$Base@H$0A@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?pred@?$Base@H$0A@@@QEAA@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v30, ptr align 8 %m0, i64 8, i1 false)
  store i32 4, ptr %m1, align 4
  store i32 5, ptr %m2, align 4
  %t1 = call zeroext i1 @"lambda.3"(ptr %v30, ptr %m1, ptr %m2)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 200, %L2 ]
  ret i32 %t2
}

$"?direct@?$Base@H$0A@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_1>@?4??pred@?$Base@H$00@@QEAA@XZ@@@YAHV<lambda_1>@?4??pred@?$Base@H$00@@QEAA@XZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  store i32 3, ptr %m0, align 4
  store i32 3, ptr %m1, align 4
  %t0 = call zeroext i1 @"lambda.2"(ptr %v12, ptr %m0, ptr %m1)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t1
}

$"??$apply@V<lambda_1>@?4??pred@?$Base@H$00@@QEAA@XZ@@@YAHV<lambda_1>@?4??pred@?$Base@H$00@@QEAA@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_2>@?6??pred@?$Base@H$0A@@@QEAA@XZ@@@YAHV<lambda_2>@?6??pred@?$Base@H$0A@@@QEAA@XZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  store i32 3, ptr %m0, align 4
  store i32 3, ptr %m1, align 4
  %t0 = call zeroext i1 @"lambda.3"(ptr %v12, ptr %m0, ptr %m1)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t1
}

$"??$apply@V<lambda_2>@?6??pred@?$Base@H$0A@@@QEAA@XZ@@@YAHV<lambda_2>@?6??pred@?$Base@H$0A@@@QEAA@XZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

