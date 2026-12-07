target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHPEAHH@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v61 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v58, align 8
  store i32 %a1, ptr %v59, align 4
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??0?$Wrap@HU?$TLess@X@@@@QEAA@AEBU?$TLess@X@@@Z"(ptr %m1, ptr %v61)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"??$smallest@PEAHUIdentity@@U?$Wrap@HU?$TLess@X@@@@@@YAHPEAHHUIdentity@@U?$Wrap@HU?$TLess@X@@@@@Z"(ptr %t0, i32 %t1, i8 %t2, i64 %t4)
  ret i32 %t5
}

define dso_local zeroext i1 @"?f2@@YA_NHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v65 = alloca [1 x i8], align 1
  %v66 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  %t0 = call ptr @"??0?$Wrap@HU?$TLess@X@@@@QEAA@AEBU?$TLess@X@@@Z"(ptr %v66, ptr %v65)
  %t1 = call zeroext i1 @"??$Invoke@AEBU?$Wrap@HU?$TLess@X@@@@AEAHAEAH@@YA_NAEBU?$Wrap@HU?$TLess@X@@@@AEAH1@Z"(ptr %v66, ptr %v62, ptr %v63)
  ret i1 %t1
}

define dso_local zeroext i1 @"?less_fn@@YA_NAEBH0@Z"(ptr %a0, ptr %a1) {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v68, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

define dso_local zeroext i1 @"?f3@@YA_NHH@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v75 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v70, align 4
  store i32 %a1, ptr %v71, align 4
  store ptr @"?less_fn@@YA_NAEBH0@Z", ptr %m0, align 8
  %t0 = call ptr @"??0?$Wrap@HP6A_NAEBH0@Z@@QEAA@AEBQ6A_NAEBH0@Z@Z"(ptr %v75, ptr %m0)
  %t1 = call zeroext i1 @"??$Invoke@AEBU?$Wrap@HP6A_NAEBH0@Z@@AEAHAEAH@@YA_NAEBU?$Wrap@HP6A_NAEBH0@Z@@AEAH1@Z"(ptr %v75, ptr %v70, ptr %v71)
  ret i1 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca [4 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 16, i1 false)
  store i32 5, ptr %v77, align 4
  %t0 = getelementptr inbounds i8, ptr %v77, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v77, i64 8
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v77, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = call i32 @"?f1@@YAHPEAHH@Z"(ptr %v77, i32 4)
  %t4 = mul nsw i32 %t3, 100
  %t5 = call zeroext i1 @"?f2@@YA_NHH@Z"(i32 1, i32 2)
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call zeroext i1 @"?f2@@YA_NHH@Z"(i32 2, i32 1)
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = call zeroext i1 @"?f3@@YA_NHH@Z"(i32 4, i32 6)
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 20
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0?$Wrap@HU?$TLess@X@@@@QEAA@AEBU?$TLess@X@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Wrap@HU?$TLess@X@@@@QEAA@AEBU?$TLess@X@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$smallest@PEAHUIdentity@@U?$Wrap@HU?$TLess@X@@@@@@YAHPEAHHUIdentity@@U?$Wrap@HU?$TLess@X@@@@@Z"(ptr %a0, i32 %a1, i8 %a2, i64 %a3) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store i8 %a2, ptr %v52, align 1
  store i64 %a3, ptr %v53, align 8
  %t0 = load ptr, ptr %v50, align 8
  store ptr %t0, ptr %v56, align 8
  %t1 = load ptr, ptr %v50, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %v57, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v57, align 8
  %t6 = load ptr, ptr %v50, align 8
  %t7 = load i32, ptr %v51, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = icmp ult ptr %t5, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v57, align 8
  %t13 = call ptr @"??$?RAEAH@Identity@@QEBAAEAHAEAH@Z"(ptr %v52, ptr %t12)
  %t14 = load ptr, ptr %v56, align 8
  %t15 = call ptr @"??$?RAEAH@Identity@@QEBAAEAHAEAH@Z"(ptr %v52, ptr %t14)
  %t16 = call zeroext i1 @"??R?$Wrap@HU?$TLess@X@@@@QEAA_NAEAH0@Z"(ptr %v53, ptr %t13, ptr %t15)
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load ptr, ptr %v57, align 8
  store ptr %t17, ptr %v56, align 8
  br label %L6
L6:
  br label %L3
L3:
  %t18 = load ptr, ptr %v57, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v57, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %v56, align 8
  %t22 = load i32, ptr %t21, align 4
  ret i32 %t22
}

$"??$smallest@PEAHUIdentity@@U?$Wrap@HU?$TLess@X@@@@@@YAHPEAHHUIdentity@@U?$Wrap@HU?$TLess@X@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Invoke@AEBU?$Wrap@HU?$TLess@X@@@@AEAHAEAH@@YA_NAEBU?$Wrap@HU?$TLess@X@@@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v79, align 8
  store ptr %a2, ptr %v80, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v79, align 8
  %t2 = load ptr, ptr %v80, align 8
  %t3 = call zeroext i1 @"??R?$Wrap@HU?$TLess@X@@@@QEBA_NAEBH0@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret i1 %t3
}

$"??$Invoke@AEBU?$Wrap@HU?$TLess@X@@@@AEAHAEAH@@YA_NAEBU?$Wrap@HU?$TLess@X@@@@AEAH1@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Wrap@HP6A_NAEBH0@Z@@QEAA@AEBQ6A_NAEBH0@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Wrap@HP6A_NAEBH0@Z@@QEAA@AEBQ6A_NAEBH0@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Invoke@AEBU?$Wrap@HP6A_NAEBH0@Z@@AEAHAEAH@@YA_NAEBU?$Wrap@HP6A_NAEBH0@Z@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v79, align 8
  store ptr %a2, ptr %v80, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v79, align 8
  %t2 = load ptr, ptr %v80, align 8
  %t3 = call zeroext i1 @"??R?$Wrap@HP6A_NAEBH0@Z@@QEBA_NAEBH0@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret i1 %t3
}

$"??$Invoke@AEBU?$Wrap@HP6A_NAEBH0@Z@@AEAHAEAH@@YA_NAEBU?$Wrap@HP6A_NAEBH0@Z@@AEAH1@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RAEAH@Identity@@QEBAAEAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  ret ptr %t0
}

$"??$?RAEAH@Identity@@QEBAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$Wrap@HU?$TLess@X@@@@QEAA_NAEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load ptr, ptr %v30, align 8
  %t4 = call zeroext i1 @"??$?RAEAHAEAH@?$TLess@X@@QEBA_NAEAH0@Z"(ptr %t1, ptr %t2, ptr %t3)
  ret i1 %t4
}

$"??R?$Wrap@HU?$TLess@X@@@@QEAA_NAEAH0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$Wrap@HU?$TLess@X@@@@QEBA_NAEBH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load ptr, ptr %v33, align 8
  %t4 = call zeroext i1 @"??$?RAEBHAEBH@?$TLess@X@@QEBA_NAEBH0@Z"(ptr %t1, ptr %t2, ptr %t3)
  ret i1 %t4
}

$"??R?$Wrap@HU?$TLess@X@@@@QEBA_NAEBH0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$Wrap@HP6A_NAEBH0@Z@@QEBA_NAEBH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load ptr, ptr %v33, align 8
  %t5 = call zeroext i1 %t2(ptr %t3, ptr %t4)
  ret i1 %t5
}

$"??R?$Wrap@HP6A_NAEBH0@Z@@QEBA_NAEBH0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?RAEAHAEAH@?$TLess@X@@QEBA_NAEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??$?RAEAHAEAH@?$TLess@X@@QEBA_NAEAH0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?RAEBHAEBH@?$TLess@X@@QEBA_NAEBH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??$?RAEBHAEBH@?$TLess@X@@QEBA_NAEBH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

