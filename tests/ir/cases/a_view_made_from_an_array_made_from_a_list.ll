target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Count@@YAHU?$View@PEAUFB@@@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v51, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t3, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [40 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [16 x i8], align 8
  store i32 3, ptr %v54, align 4
  store ptr %v54, ptr %m2, align 8
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0?$Arr@PEAUFB@@@@QEAA@V?$initializer_list@PEAUFB@@@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call ptr @"??$?0U?$Arr@PEAUFB@@@@@?$View@PEAUFB@@@@QEAA@AEBU?$Arr@PEAUFB@@@@@Z"(ptr %v55, ptr %m0)
  %t4 = getelementptr inbounds i8, ptr %v55, i64 8
  %t5 = load i32, ptr %t4, align 4
  store ptr %v54, ptr %m7, align 8
  %t6 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %v54, ptr %t6, align 8
  store ptr %m7, ptr %m6, align 8
  %t7 = getelementptr inbounds i8, ptr %m6, i64 8
  %t8 = getelementptr inbounds i8, ptr %m7, i64 16
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t9 = call ptr @"??0?$Arr@PEAUFB@@@@QEAA@V?$initializer_list@PEAUFB@@@std@@@Z"(ptr %m5, ptr %m8)
  %t10 = call ptr @"??$?0U?$Arr@PEAUFB@@@@@?$View@PEAUFB@@@@QEAA@AEBU?$Arr@PEAUFB@@@@@Z"(ptr %m4, ptr %m5)
  %t11 = call i32 @"?Count@@YAHU?$View@PEAUFB@@@@@Z"(ptr %m4)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t5, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0?$Arr@PEAUFB@@@@QEAA@V?$initializer_list@PEAUFB@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v34, align 8
  %t4 = call ptr @"?begin@?$initializer_list@PEAUFB@@@std@@QEBAPEBQEAUFB@@XZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@PEAUFB@@@std@@QEBAPEBQEAUFB@@XZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v38, align 8
  %t10 = load ptr, ptr %v38, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  %t17 = sext i32 %t15 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %t12, i64 %t18
  store ptr %t11, ptr %t19, align 8
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Arr@PEAUFB@@@@QEAA@V?$initializer_list@PEAUFB@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$Arr@PEAUFB@@@@@?$View@PEAUFB@@@@QEAA@AEBU?$Arr@PEAUFB@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = call ptr @"?Data@?$Arr@PEAUFB@@@@QEBAPEBQEAUFB@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v48, align 8
  %t6 = call i32 @"?Num@?$Arr@PEAUFB@@@@QEBAHXZ"(ptr %t5)
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0U?$Arr@PEAUFB@@@@@?$View@PEAUFB@@@@QEAA@AEBU?$Arr@PEAUFB@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUFB@@@std@@QEBAPEBQEAUFB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUFB@@@std@@QEBAPEBQEAUFB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEAUFB@@@std@@QEBAPEBQEAUFB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@PEAUFB@@@std@@QEBAPEBQEAUFB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Data@?$Arr@PEAUFB@@@@QEBAPEBQEAUFB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Data@?$Arr@PEAUFB@@@@QEBAPEBQEAUFB@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Arr@PEAUFB@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@?$Arr@PEAUFB@@@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

