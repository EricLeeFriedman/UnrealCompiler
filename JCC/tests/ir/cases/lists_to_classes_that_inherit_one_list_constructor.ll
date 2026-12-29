target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?w@@YAH$$QEAUC2@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?w@@YAHAEBUC1@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  ret i32 %t2
}

define dso_local i32 @"?a@@YAH$$QEAUC3@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?a@@YAHAEBUC2@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 12
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0C0@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = call i32 @"?w@@YAH$$QEAUC2@@@Z"(ptr %m0)
  %t6 = mul nsw i32 %t5, 1000
  store i32 1, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t7 = getelementptr inbounds i8, ptr %m5, i64 8
  %t8 = getelementptr inbounds i8, ptr %m6, i64 4
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t9 = call ptr @"??0C0@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m4, ptr %m7)
  %t10 = call i32 @"?w@@YAH$$QEAUC2@@@Z"(ptr %m4)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t6, %t11
  store i32 1, ptr %m10, align 4
  %t13 = getelementptr inbounds i8, ptr %m10, i64 4
  store i32 2, ptr %t13, align 4
  store ptr %m10, ptr %m9, align 8
  %t14 = getelementptr inbounds i8, ptr %m9, i64 8
  %t15 = getelementptr inbounds i8, ptr %m10, i64 8
  store ptr %t15, ptr %t14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t16 = call ptr @"??0C0@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m8, ptr %m11)
  %t17 = call i32 @"?a@@YAH$$QEAUC3@@@Z"(ptr %m8)
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0C0@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 7
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C0@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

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

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

