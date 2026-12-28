target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?w@@YAHAEAUB1@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  call void @"?note@@YAXH@Z"(i32 701)
  ret i32 2
}

define dso_local i32 @"?w@@YAHUB0@@@Z"(i8 %a0) {
L0:
  %v43 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  call void @"?note@@YAXH@Z"(i32 702)
  ret i32 3
}

define dso_local i32 @"?q@@YAHUB2@@@Z"(i8 %a0) {
L0:
  %v45 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v45, align 1
  call void @"?note@@YAXH@Z"(i32 700)
  ret i32 1
}

define dso_local i32 @"?q@@YAHAEBUB1@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  call void @"?note@@YAXH@Z"(i32 703)
  ret i32 3
}

define dso_local i32 @"?v@@YAHUB2@@@Z"(i8 %a0) {
L0:
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  call void @"?note@@YAXH@Z"(i32 704)
  ret i32 1
}

define dso_local i32 @"?v@@YAHUB1@@@Z"(i8 %a0) {
L0:
  %v51 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v51, align 1
  call void @"?note@@YAXH@Z"(i32 705)
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [4 x i8], align 4
  store i32 0, ptr @"?h@@3IA", align 4
  %t0 = call ptr @"??BR@@QEBAAEAUB1@@XZ"(ptr %v103)
  %t1 = call i32 @"?w@@YAHAEAUB1@@@Z"(ptr %t0)
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = call ptr @"??BCr@@QEBAAEBUB2@@XZ"(ptr %m1)
  %t3 = load i8, ptr %m0, align 1
  %t4 = call i32 @"?q@@YAHUB2@@@Z"(i8 %t3)
  call void @"?note@@YAXH@Z"(i32 %t4)
  call void @"??BVal@@QEBA?AUB2@@XZ"(ptr %m3, ptr sret([1 x i8]) align 1 %m2)
  %t5 = load i8, ptr %m2, align 1
  %t6 = call i32 @"?v@@YAHUB2@@@Z"(i8 %t5)
  call void @"?note@@YAXH@Z"(i32 %t6)
  store i32 1, ptr %m5, align 4
  %t7 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t7, align 4
  store ptr %m5, ptr %m4, align 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  %t9 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr %t9, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t10 = call ptr @"??0C1@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v104, ptr %m6)
  %t11 = call ptr @"??0T0@@QEAA@XZ"(ptr %m7)
  %t12 = call i32 @"??BT1@@QEAAHXZ"(ptr %m7)
  %t13 = call ptr @"??0T0@@QEAA@H@Z"(ptr %v105, i32 %t12)
  %t14 = load i32, ptr %v105, align 4
  call void @"?note@@YAXH@Z"(i32 %t14)
  %t15 = call ptr @"??0T0@@QEAA@XZ"(ptr %v106)
  %t16 = load i32, ptr %v106, align 4
  call void @"?note@@YAXH@Z"(i32 %t16)
  %t17 = call ptr @"??0E2@@QEAA@XZ"(ptr %m8)
  %t18 = load i8, ptr %m10, align 1
  %t19 = call ptr @"??$?0UE1@@@E2@@QEAA@UE1@@@Z"(ptr %m9, i8 %t18)
  %t20 = call zeroext i1 @"??8E2@@QEBA_NAEBU0@@Z"(ptr %m8, ptr %m9)
  %t21 = zext i1 %t20 to i32
  call void @"?note@@YAXH@Z"(i32 %t21)
  %t22 = load i32, ptr @"?h@@3IA", align 4
  %t23 = urem i32 %t22, 100000007
  ret i32 %t23
}

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 131
  %t2 = load i32, ptr %v22, align 4
  %t3 = add i32 %t1, %t2
  %t4 = add i32 %t3, 1
  store i32 %t4, ptr @"?h@@3IA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??BR@@QEBAAEAUB1@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?b@?1???BR@@QEBAAEAUB1@@XZ@4U2@A"
}

$"??BR@@QEBAAEAUB1@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BCr@@QEBAAEBUB2@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?b@?1???BCr@@QEBAAEBUB2@@XZ@4U2@A"
}

$"??BCr@@QEBAAEBUB2@@XZ" = comdat any

define linkonce_odr dso_local void @"??BVal@@QEBA?AUB2@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??BVal@@QEBA?AUB2@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C1@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0C0@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 107)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C1@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BT1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 120)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BT1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0T0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v70, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 4)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0E2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UE1@@@E2@@QEAA@UE1@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v94 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v94, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 208)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UE1@@@E2@@QEAA@UE1@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8E2@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v100, align 8
  call void @"?note@@YAXH@Z"(i32 250)
  ret i1 true
}

$"??8E2@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C0@@QEAA@XZ" = comdat any

$"?b@?1???BR@@QEBAAEAUB1@@XZ@4U2@A" = comdat any

@"?b@?1???BR@@QEBAAEAUB1@@XZ@4U2@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?b@?1???BCr@@QEBAAEBUB2@@XZ@4U2@A" = comdat any

@"?b@?1???BCr@@QEBAAEBUB2@@XZ@4U2@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

