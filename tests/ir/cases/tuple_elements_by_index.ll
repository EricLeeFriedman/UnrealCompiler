target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?local_ref@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  store ptr %t0, ptr %v93, align 8
  %t1 = load ptr, ptr %v93, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 5
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v91, align 8
  store ptr %t4, ptr %v94, align 8
  %t5 = load ptr, ptr %v94, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 100
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %v91, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v94, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v96 = alloca [16 x i8], align 8
  %v97 = alloca [8 x i8], align 8
  %v98 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v96, i64 8
  store i32 3, ptr %v96, align 4
  %t1 = getelementptr inbounds i8, ptr %v96, i64 8
  %t2 = sext i32 45 to i64
  store i64 %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v97, i8 0, i64 8, i1 false)
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %v97, align 8
  %t4 = call ptr @"??$Get@$0A@@Pair@@QEGAA?A_TXZ"(ptr %v96)
  %t5 = call ptr @"??6Out@@QEAAAEAU0@AEAH@Z"(ptr %v97, ptr %t4)
  %t6 = call ptr @"??$Get@$00@Pair@@QEGAA?A_TXZ"(ptr %v96)
  %t7 = call ptr @"??6Out@@QEAAAEAU0@AEA_J@Z"(ptr %t5, ptr %t6)
  store i32 1, ptr %v98, align 4
  %t8 = load i64, ptr %v97, align 8
  %t9 = trunc i64 %t8 to i32
  %t10 = load i32, ptr %v96, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v96, i64 8
  %t14 = load i64, ptr %t13, align 8
  %t15 = trunc i64 %t14 to i32
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t12, %t16
  %t18 = call i32 @"?local_ref@@YAHAEAH@Z"(ptr %v98)
  %t19 = mul nsw i32 %t18, 1000000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??$Get@$0A@@Pair@@QEGAA?A_TXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@AEAUPair@@@?$Getter@$0A@$01@@SA?A_TAEAUPair@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$Get@$0A@@Pair@@QEGAA?A_TXZ" = comdat any

define linkonce_odr dso_local ptr @"??6Out@@QEAAAEAU0@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v87, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = add nsw i64 %t3, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  store i64 %t7, ptr %t8, align 8
  %t9 = load ptr, ptr %v87, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??6Out@@QEAAAEAU0@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@Pair@@QEGAA?A_TXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@AEAUPair@@@?$Getter@$00$01@@SA?A_TAEAUPair@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$Get@$00@Pair@@QEGAA?A_TXZ" = comdat any

define linkonce_odr dso_local ptr @"??6Out@@QEAAAEAU0@AEA_J@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 100 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v89, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = add nsw i64 %t3, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  store i64 %t6, ptr %t7, align 8
  %t8 = load ptr, ptr %v89, align 8
  %t9 = load i64, ptr %t8, align 8
  %t10 = sext i32 2 to i64
  %t11 = add nsw i64 %t9, %t10
  store i64 %t11, ptr %t8, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??6Out@@QEAAAEAU0@AEA_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@AEAUPair@@@?$Getter@$0A@$01@@SA?A_TAEAUPair@@@Z"(ptr %a0) comdat {
L0:
  %v75 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  store ptr %t0, ptr %v78, align 8
  %t1 = load ptr, ptr %v78, align 8
  ret ptr %t1
}

$"??$Get@AEAUPair@@@?$Getter@$0A@$01@@SA?A_TAEAUPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@AEAUPair@@@?$Getter@$00$01@@SA?A_TAEAUPair@@@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v68, align 8
  %t3 = call ptr @"??$fwd@AEAUPair@@@@YAAEAUPair@@AEAU0@@Z"(ptr %t2)
  %t4 = call ptr @"??$GetImpl@_JAEAUPair@@@?$Getter@$00$01@@SA?A_TAEDU?$Elem@_J$00$01@@AEAUPair@@@Z"(ptr %t1, ptr %t3)
  ret ptr %t4
}

$"??$Get@AEAUPair@@@?$Getter@$00$01@@SA?A_TAEAUPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAUPair@@@@YAAEAUPair@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$fwd@AEAUPair@@@@YAAEAUPair@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$GetImpl@_JAEAUPair@@@?$Getter@$00$01@@SA?A_TAEDU?$Elem@_J$00$01@@AEAUPair@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  store ptr %a1, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call ptr @"??$as_base@AEAUPair@@U?$Elem@_J$00$01@@@@YA?A_TAEAUPair@@@Z"(ptr %t0)
  store ptr %t1, ptr %v71, align 8
  %t2 = load ptr, ptr %v71, align 8
  ret ptr %t2
}

$"??$GetImpl@_JAEAUPair@@@?$Getter@$00$01@@SA?A_TAEDU?$Elem@_J$00$01@@AEAUPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$as_base@AEAUPair@@U?$Elem@_J$00$01@@@@YA?A_TAEAUPair@@@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??$as_base@AEAUPair@@U?$Elem@_J$00$01@@@@YA?A_TAEAUPair@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

