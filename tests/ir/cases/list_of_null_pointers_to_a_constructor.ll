target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v53 = alloca [4 x i8], align 4
  store ptr null, ptr %m2, align 8
  store ptr null, ptr %m3, align 8
  %t0 = call ptr @"??0P@@QEAA@AEBQEBXAEB$$T@Z"(ptr %m1, ptr %m2, ptr %m3)
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0M@@QEAA@U?$initializer_list@UP@@@std@@@Z"(ptr %v53, ptr %m4)
  %t3 = load i32, ptr %v53, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@AEBQEBXAEB$$T@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v28, align 8
  %t6 = load ptr, ptr %t5, align 8
  store ptr %t6, ptr %t4, align 8
  %t7 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0P@@QEAA@AEBQEBXAEB$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@U?$initializer_list@UP@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i64 @"?size@?$initializer_list@UP@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = sext i32 10 to i64
  %t5 = mul i64 %t3, %t4
  %t6 = load ptr, ptr %v39, align 8
  %t7 = call ptr @"?begin@?$initializer_list@UP@@@std@@QEBAPEBUP@@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t5, %t10
  %t12 = trunc i64 %t11 to i32
  store i32 %t12, ptr %t1, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0M@@QEAA@U?$initializer_list@UP@@@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UP@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UP@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UP@@@std@@QEBAPEBUP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UP@@@std@@QEBAPEBUP@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

