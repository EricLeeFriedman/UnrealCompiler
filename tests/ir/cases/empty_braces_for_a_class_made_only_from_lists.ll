target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAH_KUView@@@Z"(i64 %a0, i64 %a1) {
L0:
  %v37 = alloca i64, align 8
  %v38 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v37, align 8
  store i64 %a1, ptr %v38, align 8
  %t0 = load i64, ptr %v37, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load i64, ptr %v38, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %v45, ptr %m1)
  store ptr null, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %v46, ptr %m3)
  %t4 = call ptr @"??0Both@@QEAA@XZ"(ptr %v47)
  store i32 1, ptr %m5, align 4
  %t5 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t5, align 4
  store ptr %m5, ptr %m4, align 8
  %t6 = getelementptr inbounds i8, ptr %m4, i64 8
  %t7 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr %t7, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t8 = call ptr @"??0Both@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v48, ptr %m6)
  %t9 = sext i32 2 to i64
  store ptr null, ptr %m8, align 8
  %t10 = getelementptr inbounds i8, ptr %m8, i64 8
  store ptr null, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 16, i1 false)
  %t11 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %m7, ptr %m9)
  %t12 = load i64, ptr %m7, align 8
  %t13 = call i32 @"?one@@YAH_KUView@@@Z"(i64 %t9, i64 %t12)
  %t14 = load i64, ptr %v45, align 8
  %t15 = trunc i64 %t14 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i64, ptr %v46, align 8
  %t19 = trunc i64 %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr %v47, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t21, %t23
  %t25 = sext i32 3 to i64
  %t26 = call i32 @"??$none@$$V@@YAH_K@Z"(i64 %t25)
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t24, %t27
  %t29 = sext i32 4 to i64
  %t30 = call i32 @"??$none@UFA@@@@YAH_K@Z"(i64 %t29)
  %t31 = mul nsw i32 %t30, 1000000
  %t32 = add nsw i32 %t28, %t31
  %t33 = load i32, ptr %v48, align 4
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i64 @"?size@?$initializer_list@PEAH@std@@QEBA_KXZ"(ptr %t2)
  %t4 = sext i32 1 to i64
  %t5 = add i64 %t3, %t4
  store i64 %t5, ptr %t1, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Both@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$none@$$V@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v41 = alloca i64, align 8
  store i64 %a0, ptr %v41, align 8
  %t0 = load i64, ptr %v41, align 8
  store ptr null, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr null, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %m0, ptr %m2)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"?one@@YAH_KUView@@@Z"(i64 %t0, i64 %t3)
  ret i32 %t4
}

$"??$none@$$V@@YAH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$none@UFA@@@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v41 = alloca i64, align 8
  store i64 %a0, ptr %v41, align 8
  %t0 = load i64, ptr %v41, align 8
  %t1 = call ptr @"?S@FA@@SAPEAHXZ"()
  store ptr %t1, ptr %m2, align 8
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = load i64, ptr %m0, align 8
  %t6 = call i32 @"?one@@YAH_KUView@@@Z"(i64 %t0, i64 %t5)
  ret i32 %t6
}

$"??$none@UFA@@@@YAH_K@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEAH@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@PEAH@std@@QEBA_KXZ" = comdat any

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

define linkonce_odr dso_local ptr @"?S@FA@@SAPEAHXZ"() comdat {
L0:
  ret ptr @"?a@?1??S@FA@@SAPEAHXZ@4HA"
}

$"?S@FA@@SAPEAHXZ" = comdat any

$"?a@?1??S@FA@@SAPEAHXZ@4HA" = comdat any

@"?a@?1??S@FA@@SAPEAHXZ@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

