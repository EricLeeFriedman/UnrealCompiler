target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?dead@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 1, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 2, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 8, i1 false)
  store ptr %v37, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  store ptr %v38, ptr %t0, align 8
  store i32 0, ptr %v40, align 4
  %t1 = call ptr @"?begin@?$Arr@U?$Ref@UX@@@@@@QEAAPEAU?$Ref@UX@@@@XZ"(ptr %v39)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$Arr@U?$Ref@UX@@@@@@QEAAPEAU?$Ref@UX@@@@XZ"(ptr %v39)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = call ptr @"??0?$Ptr@UX@@@@QEAA@AEBU?$Ref@UX@@@@@Z"(ptr %m2, ptr %t6)
  store ptr %m2, ptr %v41, align 8
  %t8 = load ptr, ptr %v41, align 8
  %t9 = call zeroext i1 @"?ok@?$Ptr@UX@@@@QEBA_NXZ"(ptr %t8)
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load ptr, ptr %v41, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  br label %L7
L6:
  br label %L7
L7:
  %t13 = phi i32 [ %t12, %L5 ], [ 0, %L6 ]
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr @"?dead@@3HA", align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load i32, ptr %v40, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v40, align 4
  call void @"??1?$Ptr@UX@@@@QEAA@XZ"(ptr %m2)
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = load i32, ptr %v40, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = load i32, ptr @"?dead@@3HA", align 4
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"?begin@?$Arr@U?$Ref@UX@@@@@@QEAAPEAU?$Ref@UX@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@?$Arr@U?$Ref@UX@@@@@@QEAAPEAU?$Ref@UX@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$Arr@U?$Ref@UX@@@@@@QEAAPEAU?$Ref@UX@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@?$Arr@U?$Ref@UX@@@@@@QEAAPEAU?$Ref@UX@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@UX@@@@QEAA@AEBU?$Ref@UX@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Ptr@UX@@@@QEAA@AEBU?$Ref@UX@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ok@?$Ptr@UX@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?ok@?$Ptr@UX@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1?$Ptr@UX@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?dead@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?dead@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Ptr@UX@@@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

