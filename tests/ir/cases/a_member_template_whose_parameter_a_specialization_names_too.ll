target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [40 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v87 = alloca [8 x i8], align 8
  %v88 = alloca i32, align 4
  %v89 = alloca [40 x i8], align 4
  %v90 = alloca [8 x i8], align 8
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [8 x i8], align 8
  %v93 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @"??$init@UE@@@?$Base@H@@QEAAXUE@@@Z"(ptr %v87, i32 %t0)
  %t1 = call i32 @"??$get@UE@@@?$Base@H@@QEAAHXZ"(ptr %v87)
  store i32 %t1, ptr %v88, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 40, i1 false)
  store i32 5, ptr %v89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v89, i64 40, i1 false)
  call void @"??$init@UL@@@?$Base@H@@QEAAXUL@@@Z"(ptr %v90, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  store i32 7, ptr %v91, align 4
  call void @"??$init@PEBU?$MI@H@@@?$Base@H@@QEAAXPEBU?$MI@H@@@Z"(ptr %v92, ptr %v91)
  store i32 3, ptr %m3, align 4
  %t2 = call ptr @"??0?$Eq@H@@QEAA@AEBH@Z"(ptr %m2, ptr %m3)
  %t3 = load i32, ptr %m2, align 4
  call void @"??$init@U?$Eq@H@@@?$Base@H@@QEAAXU?$Eq@H@@@Z"(ptr %v93, i32 %t3)
  %t4 = load i32, ptr %v88, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = call i32 @"??$get@UL@@@?$Base@H@@QEAAHXZ"(ptr %v90)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$get@PEBU?$MI@H@@@?$Base@H@@QEAAHXZ"(ptr %v92)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$get@U?$Eq@H@@@?$Base@H@@QEAAHXZ"(ptr %v93)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local void @"??$init@UE@@@?$Base@H@@QEAAXUE@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v63 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v63, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?Init@?$Policy@UE@@$00@?$Base@H@@SAXAEAV2@UE@@@Z"(ptr %t1, i32 %t0)
  ret void
}

$"??$init@UE@@@?$Base@H@@QEAAXUE@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@UE@@@?$Base@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?Get@?$Policy@UE@@$00@?$Base@H@@SAAEBUE@@AEBV2@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$get@UE@@@?$Base@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??$init@UL@@@?$Base@H@@QEAAXUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [40 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 40, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?Init@?$Policy@UL@@$0A@@?$Base@H@@SAXAEAV2@UL@@@Z"(ptr %t1, ptr %m0)
  ret void
}

$"??$init@UL@@@?$Base@H@@QEAAXUL@@@Z" = comdat any

define linkonce_odr dso_local void @"??$init@PEBU?$MI@H@@@?$Base@H@@QEAAXPEBU?$MI@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?Init@?$Policy@PEBU?$MI@H@@$00@?$Base@H@@SAXAEAV2@PEBU?$MI@H@@@Z"(ptr %t1, ptr %t0)
  ret void
}

$"??$init@PEBU?$MI@H@@@?$Base@H@@QEAAXPEBU?$MI@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Eq@H@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v84, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Eq@H@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$init@U?$Eq@H@@@?$Base@H@@QEAAXU?$Eq@H@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v63 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v63, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?Init@?$Policy@U?$Eq@H@@$00@?$Base@H@@SAXAEAV2@U?$Eq@H@@@Z"(ptr %t1, i32 %t0)
  ret void
}

$"??$init@U?$Eq@H@@@?$Base@H@@QEAAXU?$Eq@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@UL@@@?$Base@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?Get@?$Policy@UL@@$0A@@?$Base@H@@SAAEBUL@@AEBV2@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$get@UL@@@?$Base@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@PEBU?$MI@H@@@?$Base@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?Get@?$Policy@PEBU?$MI@H@@$00@?$Base@H@@SAAEBU?$MI@H@@AEBV2@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$get@PEBU?$MI@H@@@?$Base@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@U?$Eq@H@@@?$Base@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?Get@?$Policy@U?$Eq@H@@$00@?$Base@H@@SAAEBU?$Eq@H@@AEBV2@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$get@U?$Eq@H@@@?$Base@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Init@?$Policy@UE@@$00@?$Base@H@@SAXAEAV2@UE@@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v41, i64 4, i1 false)
  ret void
}

$"?Init@?$Policy@UE@@$00@?$Base@H@@SAXAEAV2@UE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Policy@UE@@$00@?$Base@H@@SAAEBUE@@AEBV2@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v70, align 8
  %t1 = load ptr, ptr %v70, align 8
  ret ptr %t1
}

$"?Get@?$Policy@UE@@$00@?$Base@H@@SAAEBUE@@AEBV2@@Z" = comdat any

define linkonce_odr dso_local void @"?Init@?$Policy@UL@@$0A@@?$Base@H@@SAXAEAV2@UL@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 40)
  %t1 = load ptr, ptr %v50, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 40, i1 false)
  %t2 = load ptr, ptr %v49, align 8
  store ptr %t0, ptr %t2, align 8
  ret void
}

$"?Init@?$Policy@UL@@$0A@@?$Base@H@@SAXAEAV2@UL@@@Z" = comdat any

define linkonce_odr dso_local void @"?Init@?$Policy@PEBU?$MI@H@@$00@?$Base@H@@SAXAEAV2@PEBU?$MI@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %v59, align 8
  store ptr %t0, ptr %t1, align 8
  ret void
}

$"?Init@?$Policy@PEBU?$MI@H@@$00@?$Base@H@@SAXAEAV2@PEBU?$MI@H@@@Z" = comdat any

define linkonce_odr dso_local void @"?Init@?$Policy@U?$Eq@H@@$00@?$Base@H@@SAXAEAV2@U?$Eq@H@@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v41, i64 4, i1 false)
  ret void
}

$"?Init@?$Policy@U?$Eq@H@@$00@?$Base@H@@SAXAEAV2@U?$Eq@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Policy@UL@@$0A@@?$Base@H@@SAAEBUL@@AEBV2@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$Policy@UL@@$0A@@?$Base@H@@SAAEBUL@@AEBV2@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Policy@PEBU?$MI@H@@$00@?$Base@H@@SAAEBU?$MI@H@@AEBV2@@Z"(ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$Policy@PEBU?$MI@H@@$00@?$Base@H@@SAAEBU?$MI@H@@AEBV2@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Policy@U?$Eq@H@@$00@?$Base@H@@SAAEBU?$Eq@H@@AEBV2@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v70, align 8
  %t1 = load ptr, ptr %v70, align 8
  ret ptr %t1
}

$"?Get@?$Policy@U?$Eq@H@@$00@?$Base@H@@SAAEBU?$Eq@H@@AEBV2@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

