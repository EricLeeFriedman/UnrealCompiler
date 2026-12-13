target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?take@@YAXAEBQEBUFB@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  ret void
}

define dso_local i32 @"?f2@@YAHU?$PI@AEBHAEBQEBUFB@@@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [8 x i8], align 8
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 7, ptr %v50, align 4
  store ptr %v50, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  store ptr %t0, ptr %m0, align 8
  call void @"?take@@YAXAEBQEBUFB@@@Z"(ptr %m0)
  store i32 1, ptr %m3, align 4
  %t1 = load ptr, ptr %v51, align 8
  store ptr %t1, ptr %m4, align 8
  %t2 = call ptr @"??0?$PI@AEBHAEBQEBUFB@@@@QEAA@AEBHAEBQEBUFB@@@Z"(ptr %m2, ptr %m3, ptr %m4)
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0M@@QEAA@V?$initializer_list@U?$PI@AEBHAEBQEBUFB@@@@@std@@@Z"(ptr %v52, ptr %m5)
  store i32 2, ptr %m6, align 4
  %t5 = load ptr, ptr %v51, align 8
  store ptr %t5, ptr %m7, align 8
  %t6 = call ptr @"??0?$PI@AEBHAEBQEBUFB@@@@QEAA@AEBHAEBQEBUFB@@@Z"(ptr %v53, ptr %m6, ptr %m7)
  %t7 = load ptr, ptr %v52, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v53, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  store i32 3, ptr %m9, align 4
  %t14 = load ptr, ptr %v51, align 8
  store ptr %t14, ptr %m10, align 8
  %t15 = call ptr @"??0?$PI@AEBHAEBQEBUFB@@@@QEAA@AEBHAEBQEBUFB@@@Z"(ptr %m8, ptr %m9, ptr %m10)
  %t16 = call i32 @"?f2@@YAHU?$PI@AEBHAEBQEBUFB@@@@@Z"(ptr %m8)
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0?$PI@AEBHAEBQEBUFB@@@@QEAA@AEBHAEBQEBUFB@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v38, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$PI@AEBHAEBQEBUFB@@@@QEAA@AEBHAEBQEBUFB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@V?$initializer_list@U?$PI@AEBHAEBQEBUFB@@@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = call ptr @"?begin@?$initializer_list@U?$PI@AEBHAEBQEBUFB@@@@@std@@QEBAPEBU?$PI@AEBHAEBQEBUFB@@@@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load ptr, ptr %t5, align 8
  store ptr %t6, ptr %t1, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0M@@QEAA@V?$initializer_list@U?$PI@AEBHAEBQEBUFB@@@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$PI@AEBHAEBQEBUFB@@@@@std@@QEBAPEBU?$PI@AEBHAEBQEBUFB@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$PI@AEBHAEBQEBUFB@@@@@std@@QEBAPEBU?$PI@AEBHAEBQEBUFB@@@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

