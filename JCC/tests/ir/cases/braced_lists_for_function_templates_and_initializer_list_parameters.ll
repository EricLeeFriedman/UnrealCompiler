target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?paged@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v66 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t0 = call ptr @"??0Token@@QEAA@AEBH@Z"(ptr %m1, ptr %m2)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %m3, align 4
  %t2 = call ptr @"??0Token@@QEAA@AEBH@Z"(ptr %t1, ptr %m3)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %m4, align 4
  %t4 = call ptr @"??0Token@@QEAA@AEBH@Z"(ptr %t3, ptr %m4)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t6, ptr %t5, align 8
  call void @"?Append@?$Paged@UToken@@$0BA@@@QEAAXV?$initializer_list@UToken@@@std@@@Z"(ptr %v66, ptr %m0)
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @"??1Token@@QEAA@XZ"(ptr %t7)
  %t8 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1Token@@QEAA@XZ"(ptr %t8)
  call void @"??1Token@@QEAA@XZ"(ptr %m1)
  store i32 4, ptr %m7, align 4
  %t9 = call ptr @"??0Token@@QEAA@AEBH@Z"(ptr %m6, ptr %m7)
  store ptr %m6, ptr %m5, align 8
  %t10 = getelementptr inbounds i8, ptr %m5, i64 8
  %t11 = getelementptr inbounds i8, ptr %m6, i64 4
  store ptr %t11, ptr %t10, align 8
  call void @"?Append@?$Paged@UToken@@$0BA@@@QEAAXV?$initializer_list@UToken@@@std@@@Z"(ptr %v66, ptr %m5)
  call void @"??1Token@@QEAA@XZ"(ptr %m6)
  %t12 = load i32, ptr %v66, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = getelementptr inbounds i8, ptr %v66, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local i32 @"?gsum@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v69, align 4
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t1, ptr %v70, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %v70, align 8
  %t3 = load ptr, ptr %v67, align 8
  %t4 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  %t5 = icmp ne ptr %t2, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v70, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v69, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v69, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %v70, align 8
  %t11 = mul i64 1, 4
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  store ptr %t12, ptr %v70, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v69, align 4
  %t14 = load ptr, ptr %v67, align 8
  %t15 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t14)
  %t16 = trunc i64 %t15 to i32
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define dso_local i32 @"?plain_list@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"?gsum@@YAHV?$initializer_list@H@std@@@Z"(ptr %m0)
  store ptr null, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t4, align 8
  %t5 = call i32 @"?gsum@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?member_list@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v78 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = sext i32 2 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  %t4 = sext i32 3 to i64
  store i64 %t4, ptr %t3, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 24
  store ptr %t6, ptr %t5, align 8
  call void @"?put@M@@QEAAXV?$initializer_list@_J@std@@@Z"(ptr %v78, ptr %m0)
  %t7 = load i32, ptr %v78, align 4
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?paged@@YAHXZ"()
  %t1 = call i32 @"?plain_list@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?member_list@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0Token@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Token@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"?Append@?$Paged@UToken@@$0BA@@@QEAAXV?$initializer_list@UToken@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v53, align 8
  %t2 = call i64 @"?size@?$initializer_list@UToken@@@std@@QEBA_KXZ"(ptr %t1)
  %t3 = trunc i64 %t2 to i32
  %t4 = load ptr, ptr %v53, align 8
  %t5 = call ptr @"?begin@?$initializer_list@UToken@@@std@@QEBAPEBUToken@@XZ"(ptr %t4)
  call void @"?Append@?$Paged@UToken@@$0BA@@@QEAAXPEBUToken@@H@Z"(ptr %t0, ptr %t5, i32 %t3)
  ret void
}

$"?Append@?$Paged@UToken@@$0BA@@@QEAAXV?$initializer_list@UToken@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Token@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Token@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local void @"?put@M@@QEAAXV?$initializer_list@_J@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call i64 @"?size@?$initializer_list@_J@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"?put@M@@QEAAXV?$initializer_list@_J@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UToken@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@UToken@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UToken@@@std@@QEBAPEBUToken@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UToken@@@std@@QEBAPEBUToken@@XZ" = comdat any

define linkonce_odr dso_local void @"?Append@?$Paged@UToken@@$0BA@@@QEAAXPEBUToken@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store i32 0, ptr %v64, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v64, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %v64, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, %t8
  store i32 %t12, ptr %t10, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v64, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v64, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v51, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t17, %t15
  store i32 %t18, ptr %t16, align 4
  ret void
}

$"?Append@?$Paged@UToken@@$0BA@@@QEAAXPEBUToken@@H@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@_J@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@_J@std@@QEBA_KXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

