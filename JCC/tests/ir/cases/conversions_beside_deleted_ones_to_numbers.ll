target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 7, align 4

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v60 = alloca [8 x i8], align 8
  %v61 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$P@H@@QEAA@PEAH@Z"(ptr %m0, ptr @"?g@@3HA")
  %t1 = call ptr @"??0?$N@U?$P@H@@@@QEAA@U?$P@H@@@Z"(ptr %v60, ptr %m0)
  %t2 = call ptr @"??0?$P@H@@QEAA@XZ"(ptr %v61)
  %t3 = call ptr @"??$moved@U?$N@U?$P@H@@@@@@YA$$QEAU?$N@U?$P@H@@@@AEAU0@@Z"(ptr %v60)
  call void @"??B?$N@U?$P@H@@@@QEHAA?AU?$P@H@@XZ"(ptr %t3, ptr sret([8 x i8]) align 8 %m1)
  %t4 = call ptr @"??4?$P@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v61, ptr %m1)
  %t5 = load ptr, ptr %v61, align 8
  %t6 = icmp eq ptr %t5, @"?g@@3HA"
  %t7 = load ptr, ptr %v60, align 8
  %t8 = icmp eq ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 2, %t9
  %t11 = zext i1 %t6 to i32
  %t12 = add nsw i32 %t11, %t10
  ret i32 %t12
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v63 = alloca [8 x i8], align 8
  %v64 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$P@H@@QEAA@PEAH@Z"(ptr %m0, ptr @"?g@@3HA")
  %t1 = call ptr @"??0?$N@U?$P@H@@@@QEAA@U?$P@H@@@Z"(ptr %v63, ptr %m0)
  %t2 = call ptr @"??0?$P@H@@QEAA@XZ"(ptr %v64)
  call void @"??B?$N@U?$P@H@@@@QEGAA?AU?$P@H@@XZ"(ptr %v63, ptr sret([8 x i8]) align 8 %m1)
  %t3 = call ptr @"??4?$P@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v64, ptr %m1)
  %t4 = load ptr, ptr %v64, align 8
  %t5 = icmp eq ptr %t4, @"?g@@3HA"
  %t6 = load ptr, ptr %v63, align 8
  %t7 = icmp eq ptr %t6, null
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 2, %t8
  %t10 = zext i1 %t5 to i32
  %t11 = add nsw i32 %t10, %t9
  ret i32 %t11
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v66 = alloca [8 x i8], align 8
  %v67 = alloca [8 x i8], align 8
  %v68 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$P@H@@QEAA@PEAH@Z"(ptr %m0, ptr @"?g@@3HA")
  %t1 = call ptr @"??0?$N@U?$P@H@@@@QEAA@U?$P@H@@@Z"(ptr %v66, ptr %m0)
  %t2 = call ptr @"??$moved@U?$N@U?$P@H@@@@@@YA$$QEAU?$N@U?$P@H@@@@AEAU0@@Z"(ptr %v66)
  call void @"??B?$N@U?$P@H@@@@QEHAA?AU?$P@H@@XZ"(ptr %t2, ptr sret([8 x i8]) align 8 %v67)
  call void @"??$?BUW@@@?$N@U?$P@H@@@@QEGAA?AUW@@XZ"(ptr %v66, ptr sret([8 x i8]) align 8 %v68)
  %t3 = load ptr, ptr %v67, align 8
  %t4 = icmp eq ptr %t3, @"?g@@3HA"
  %t5 = load ptr, ptr %v66, align 8
  %t6 = icmp eq ptr %t5, null
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 2, %t7
  %t9 = zext i1 %t4 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = load ptr, ptr %v68, align 8
  %t12 = icmp eq ptr %t11, null
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 4, %t13
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v70 = alloca [8 x i8], align 8
  %v71 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$P@H@@QEAA@PEAH@Z"(ptr %m0, ptr @"?g@@3HA")
  %t1 = call ptr @"??0?$N@U?$P@H@@@@QEAA@U?$P@H@@@Z"(ptr %v70, ptr %m0)
  %t2 = call ptr @"??0?$P@H@@QEAA@XZ"(ptr %v71)
  call void @"??B?$N@U?$P@H@@@@QEGBA?AU?$P@H@@XZ"(ptr %v70, ptr sret([8 x i8]) align 8 %m1)
  %t3 = call ptr @"??4?$P@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v71, ptr %m1)
  %t4 = load ptr, ptr %v71, align 8
  %t5 = icmp eq ptr %t4, @"?g@@3HA"
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca i32, align 4
  store i32 0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v73, align 4
  %t4 = load i32, ptr %v73, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v73, align 4
  %t8 = load i32, ptr %v73, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v73, align 4
  %t12 = load i32, ptr %v73, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v73, align 4
  %t16 = load i32, ptr %v73, align 4
  %t17 = and i32 %t16, 2147483647
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0?$P@H@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$P@H@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$N@U?$P@H@@@@QEAA@U?$P@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call ptr @"??0?$P@H@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$N@U?$P@H@@@@QEAA@U?$P@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$P@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$moved@U?$N@U?$P@H@@@@@@YA$$QEAU?$N@U?$P@H@@@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  ret ptr %t0
}

$"??$moved@U?$N@U?$P@H@@@@@@YA$$QEAU?$N@U?$P@H@@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$N@U?$P@H@@@@QEHAA?AU?$P@H@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$P@H@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??B?$N@U?$P@H@@@@QEHAA?AU?$P@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$P@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v25, align 8
  store ptr null, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4?$P@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$N@U?$P@H@@@@QEGAA?AU?$P@H@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$P@H@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??B?$N@U?$P@H@@@@QEGAA?AU?$P@H@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUW@@@?$N@U?$P@H@@@@QEGAA?AUW@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0W@@QEAA@AEBU?$P@H@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$?BUW@@@?$N@U?$P@H@@@@QEGAA?AUW@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$N@U?$P@H@@@@QEGBA?AU?$P@H@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$P@H@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??B?$N@U?$P@H@@@@QEGBA?AU?$P@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@H@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v21, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$P@H@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$P@H@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@AEBU?$P@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = call ptr @"??0?$P@H@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0W@@QEAA@AEBU?$P@H@@@Z" = comdat any

