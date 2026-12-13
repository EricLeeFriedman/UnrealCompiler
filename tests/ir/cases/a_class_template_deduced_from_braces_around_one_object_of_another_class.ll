target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 3, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 4, ptr %v49, align 4
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v50)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v48, i64 4, i1 false)
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@V?$initializer_list@UItem@@@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"?count_of@@YAHAEBU?$Arr@UItem@@UDefaultAlloc@@@@@Z"(ptr %m0)
  store i32 %t3, ptr %v51, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v48, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %m6, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %v49, i64 4, i1 false)
  store ptr %m6, ptr %m5, align 8
  %t5 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t6 = call ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@V?$initializer_list@UItem@@@std@@@Z"(ptr %m4, ptr %m7)
  %t7 = call i32 @"?count_of@@YAHAEBU?$Arr@UItem@@UDefaultAlloc@@@@@Z"(ptr %m4)
  store i32 %t7, ptr %v52, align 4
  %t8 = call ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@AEBU0@@Z"(ptr %m8, ptr %v50)
  %t9 = call i32 @"?count_of@@YAHAEBU?$Arr@UItem@@UDefaultAlloc@@@@@Z"(ptr %m8)
  store i32 %t9, ptr %v53, align 4
  %t10 = load i32, ptr %v51, align 4
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = load i32, ptr %v52, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v53, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@V?$initializer_list@UItem@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v38 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call i64 @"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = sext i32 0 to i64
  store i64 %t6, ptr %v38, align 8
  br label %L1
L1:
  %t7 = load i64, ptr %v38, align 8
  %t8 = load ptr, ptr %v34, align 8
  %t9 = call i64 @"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ"(ptr %t8)
  %t10 = icmp ult i64 %t7, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %v34, align 8
  %t12 = call ptr @"?begin@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ"(ptr %t11)
  %t13 = load i64, ptr %v38, align 8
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
  %t21 = load i64, ptr %v38, align 8
  %t22 = add i64 %t21, 1
  store i64 %t22, ptr %v38, align 8
  br label %L1
L4:
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@V?$initializer_list@UItem@@@std@@@Z" = comdat any

define internal i32 @"?count_of@@YAHAEBU?$Arr@UItem@@UDefaultAlloc@@@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v45, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v36, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Arr@UItem@@UDefaultAlloc@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

