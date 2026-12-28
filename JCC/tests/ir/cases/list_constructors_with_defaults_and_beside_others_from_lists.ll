target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [4 x i8], align 2
  %m6 = alloca [16 x i8], align 8
  %v55 = alloca [12 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0Alloc@@QEAA@XZ"(ptr %m3)
  %t5 = call ptr @"??0?$Vec@H@@QEAA@V?$initializer_list@H@std@@AEBUAlloc@@@Z"(ptr %v55, ptr %m2, ptr %m3)
  %t6 = trunc i32 1 to i16
  store i16 %t6, ptr %m5, align 2
  %t7 = getelementptr inbounds i8, ptr %m5, i64 2
  %t8 = trunc i32 2 to i16
  store i16 %t8, ptr %t7, align 2
  store ptr %m5, ptr %m4, align 8
  %t9 = getelementptr inbounds i8, ptr %m4, i64 8
  %t10 = getelementptr inbounds i8, ptr %m5, i64 4
  store ptr %t10, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t11 = call ptr @"??0?$Set@G@@QEAA@V?$initializer_list@G@std@@@Z"(ptr %v56, ptr %m6)
  %t12 = load i32, ptr %v55, align 4
  %t13 = mul nsw i32 %t12, 100000
  %t14 = getelementptr inbounds i8, ptr %v55, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v55, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr %v56, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t21, %t23
  %t25 = getelementptr inbounds i8, ptr %v56, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0Alloc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Alloc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@H@@QEAA@V?$initializer_list@H@std@@AEBUAlloc@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v34, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v33, align 8
  %t7 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t6)
  store ptr %t7, ptr %v39, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %v39, align 8
  %t9 = load ptr, ptr %v33, align 8
  %t10 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t9)
  %t11 = icmp ne ptr %t8, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v39, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t13
  store i32 %t17, ptr %t15, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %v39, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v39, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@H@@QEAA@V?$initializer_list@H@std@@AEBUAlloc@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Set@G@@QEAA@V?$initializer_list@G@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v44, align 8
  %t4 = call i64 @"?size@?$initializer_list@G@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Set@G@@QEAA@V?$initializer_list@G@std@@@Z" = comdat any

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

define linkonce_odr dso_local i64 @"?size@?$initializer_list@G@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 2
  ret i64 %t8
}

$"?size@?$initializer_list@G@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

