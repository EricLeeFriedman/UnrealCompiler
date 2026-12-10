target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHAEBUView@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i64, align 8
  store ptr %a0, ptr %v41, align 8
  store i32 0, ptr %v43, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v44, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v44, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = icmp ult i64 %t1, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v41, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i64, ptr %v44, align 8
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr %v43, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v43, align 4
  br label %L3
L3:
  %t15 = load i64, ptr %v44, align 8
  %t16 = add i64 %t15, 1
  store i64 %t16, ptr %v44, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v43, align 4
  ret i32 %t17
}

define dso_local i32 @"?one@@YAH_KUView@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v45 = alloca i64, align 8
  %v46 = alloca ptr, align 8
  store i64 %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load i64, ptr %v45, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call i32 @"?sum@@YAHAEBUView@@@Z"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?one@@YAHUView@@UFloats@@@Z"(ptr %a0, i64 %a1) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v48, align 8
  store i64 %a1, ptr %v49, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?two@@YAHPEAH0@Z"(ptr %a0, ptr %a1) {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$args@UFA@@UFB@@@@YAHXZ"()
  %t1 = call i32 @"??$array@UFA@@UFB@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$list@UFA@@UFB@@U1@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$view@UFB@@UFA@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = sext i32 3 to i64
  %t11 = call i32 @"??$overloaded@UFA@@UFB@@@@YAH_K@Z"(i64 %t10)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$args@UFA@@UFB@@@@YAHXZ"() comdat {
L0:
  %t0 = call ptr @"?S@FA@@SAPEAHXZ"()
  %t1 = call ptr @"?S@FB@@SAPEAHXZ"()
  %t2 = call i32 @"?two@@YAHPEAH0@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$args@UFA@@UFB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$array@UFA@@UFB@@@@YAHXZ"() comdat {
L0:
  %v60 = alloca [2 x ptr], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 16, i1 false)
  %t0 = call ptr @"?S@FA@@SAPEAHXZ"()
  store ptr %t0, ptr %v60, align 8
  %t1 = getelementptr inbounds i8, ptr %v60, i64 8
  %t2 = call ptr @"?S@FB@@SAPEAHXZ"()
  store ptr %t2, ptr %t1, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 2, %t3
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v60, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

$"??$array@UFA@@UFB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$list@UFA@@UFB@@U1@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v64 = alloca [16 x i8], align 8
  %t0 = call ptr @"?S@FA@@SAPEAHXZ"()
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = call ptr @"?S@FB@@SAPEAHXZ"()
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = call ptr @"?S@FA@@SAPEAHXZ"()
  store ptr %t4, ptr %t3, align 8
  store ptr %m0, ptr %v64, align 8
  %t5 = getelementptr inbounds i8, ptr %v64, i64 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 24
  store ptr %t6, ptr %t5, align 8
  %t7 = call i64 @"?size@?$initializer_list@PEAH@std@@QEBA_KXZ"(ptr %v64)
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

$"??$list@UFA@@UFB@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$view@UFB@@UFA@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v68 = alloca [16 x i8], align 8
  %t0 = call ptr @"?S@FB@@SAPEAHXZ"()
  store ptr %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = call ptr @"?S@FA@@SAPEAHXZ"()
  store ptr %t2, ptr %t1, align 8
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %v68, ptr %m2)
  %t6 = call i32 @"?sum@@YAHAEBUView@@@Z"(ptr %v68)
  ret i32 %t6
}

$"??$view@UFB@@UFA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$overloaded@UFA@@UFB@@@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v70 = alloca i64, align 8
  store i64 %a0, ptr %v70, align 8
  %t0 = load i64, ptr %v70, align 8
  %t1 = call ptr @"?S@FA@@SAPEAHXZ"()
  store ptr %t1, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  %t3 = call ptr @"?S@FB@@SAPEAHXZ"()
  store ptr %t3, ptr %t2, align 8
  store ptr %m2, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 16
  store ptr %t5, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t6 = call ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %m0, ptr %m3)
  %t7 = call i32 @"?one@@YAH_KUView@@@Z"(i64 %t0, ptr %m0)
  ret i32 %t7
}

$"??$overloaded@UFA@@UFB@@@@YAH_K@Z" = comdat any

define linkonce_odr dso_local ptr @"?S@FA@@SAPEAHXZ"() comdat {
L0:
  ret ptr @"?a@?1??S@FA@@SAPEAHXZ@4HA"
}

$"?S@FA@@SAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?S@FB@@SAPEAHXZ"() comdat {
L0:
  ret ptr @"?b@?1??S@FB@@SAPEAHXZ@4HA"
}

$"?S@FB@@SAPEAHXZ" = comdat any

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

define linkonce_odr dso_local ptr @"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call ptr @"?begin@?$initializer_list@PEAH@std@@QEBAPEBQEAHXZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v34, align 8
  %t6 = call i64 @"?size@?$initializer_list@PEAH@std@@QEBA_KXZ"(ptr %t5)
  store i64 %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0View@@QEAA@V?$initializer_list@PEAH@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAH@std@@QEBAPEBQEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAH@std@@QEBAPEBQEAHXZ" = comdat any

$"?a@?1??S@FA@@SAPEAHXZ@4HA" = comdat any

@"?a@?1??S@FA@@SAPEAHXZ@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

$"?b@?1??S@FB@@SAPEAHXZ@4HA" = comdat any

@"?b@?1??S@FB@@SAPEAHXZ@4HA" = linkonce_odr dso_local global i32 20, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

