target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca [8 x i8], align 8
  %v96 = alloca [40 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  store i32 7, ptr %v94, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v95, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v95, i8 0, i64 8, i1 false)
  store ptr %v94, ptr %v95, align 8
  call void @"?Subs@Node@@QEBA?AU?$Arr@PEAUG@@UAlloc@@@@XZ"(ptr %v95, ptr sret([40 x i8]) align 8 %v96)
  %t0 = getelementptr inbounds i8, ptr %v96, i64 32
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %v96, i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t2, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"?Subs@Node@@QEBA?AU?$Arr@PEAUG@@UAlloc@@@@XZ"(ptr %this, ptr sret([40 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??B?$OP@UG@@@@QEBAPEAUG@@XZ"(ptr %t0)
  store ptr %t1, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0?$Arr@PEAUG@@UAlloc@@@@QEAA@V?$initializer_list@PEAUG@@@std@@@Z"(ptr %ret, ptr %m2)
  ret void
}

$"?Subs@Node@@QEBA?AU?$Arr@PEAUG@@UAlloc@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$OP@UG@@@@QEBAPEAUG@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$OP@UG@@@@QEBAPEAUG@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@PEAUG@@UAlloc@@@@QEAA@V?$initializer_list@PEAUG@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v61, align 8
  %t4 = call ptr @"?begin@?$initializer_list@PEAUG@@@std@@QEBAPEBQEAUG@@XZ"(ptr %t3)
  store ptr %t4, ptr %v86, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v86, align 8
  %t6 = load ptr, ptr %v61, align 8
  %t7 = call ptr @"?end@?$initializer_list@PEAUG@@@std@@QEBAPEBQEAUG@@XZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v86, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 32
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  store ptr %t10, ptr %t18, align 8
  br label %L3
L3:
  %t19 = load ptr, ptr %v86, align 8
  %t20 = mul i64 1, 8
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v86, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Arr@PEAUG@@UAlloc@@@@QEAA@V?$initializer_list@PEAUG@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUG@@@std@@QEBAPEBQEAUG@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUG@@@std@@QEBAPEBQEAUG@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEAUG@@@std@@QEBAPEBQEAUG@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@PEAUG@@@std@@QEBAPEBQEAUG@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

