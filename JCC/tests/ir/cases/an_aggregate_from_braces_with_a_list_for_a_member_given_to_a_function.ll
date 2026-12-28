target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 0, ptr %v51, align 4
  %t0 = call ptr @"??0Id@@QEAA@H@Z"(ptr %v52, i32 1)
  %t1 = call ptr @"??0Id@@QEAA@H@Z"(ptr %v53, i32 2)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v52, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = call ptr @"??0Id@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v52, i64 4, i1 false)
  %t5 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %v53, i64 4, i1 false)
  store ptr %m2, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t7 = call ptr @"??0Ids@@QEAA@V?$initializer_list@UId@@@std@@@Z"(ptr %t4, ptr %m3)
  call void @"?Add@Descs@@QEAAX$$QEAUDesc@@@Z"(ptr %v51, ptr %m0)
  %t8 = load i32, ptr %v51, align 4
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0Id@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Id@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Id@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Id@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ids@@QEAA@V?$initializer_list@UId@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v37 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call i64 @"?size@?$initializer_list@UId@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = sext i32 0 to i64
  store i64 %t6, ptr %v37, align 8
  br label %L1
L1:
  %t7 = load i64, ptr %v37, align 8
  %t8 = load ptr, ptr %v35, align 8
  %t9 = call i64 @"?size@?$initializer_list@UId@@@std@@QEBA_KXZ"(ptr %t8)
  %t10 = icmp ult i64 %t7, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %v35, align 8
  %t12 = call ptr @"?begin@?$initializer_list@UId@@@std@@QEBAPEBUId@@XZ"(ptr %t11)
  %t13 = load i64, ptr %v37, align 8
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, %t16
  store i32 %t20, ptr %t18, align 4
  br label %L3
L3:
  %t21 = load i64, ptr %v37, align 8
  %t22 = add i64 %t21, 1
  store i64 %t22, ptr %v37, align 8
  br label %L1
L4:
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??0Ids@@QEAA@V?$initializer_list@UId@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?Add@Descs@@QEAAX$$QEAUDesc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v46, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %v46, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v46, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, %t17
  store i32 %t20, ptr %t18, align 4
  ret void
}

$"?Add@Descs@@QEAAX$$QEAUDesc@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UId@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UId@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UId@@@std@@QEBAPEBUId@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UId@@@std@@QEBAPEBUId@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

