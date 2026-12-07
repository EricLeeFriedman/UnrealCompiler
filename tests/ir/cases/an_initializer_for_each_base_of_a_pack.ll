target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [24 x i8], align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %t0 = trunc i32 3 to i16
  %t1 = call ptr @"??0Three@@QEAA@H_JF@Z"(ptr %v46, i32 1, i64 2, i16 %t0)
  store ptr %v46, ptr %v47, align 8
  %t2 = getelementptr inbounds i8, ptr %v46, i64 8
  store ptr %t2, ptr %v48, align 8
  %t3 = getelementptr inbounds i8, ptr %v46, i64 16
  store ptr %t3, ptr %v49, align 8
  %t4 = load ptr, ptr %v47, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v48, align 8
  %t7 = load i64, ptr %t6, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr %v49, align 8
  %t12 = load i16, ptr %t11, align 2
  %t13 = sext i16 %t12 to i32
  %t14 = mul nsw i32 %t13, 7
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Three@@QEAA@H_JF@Z"(ptr %this, i32 %a0, i64 %a1, i16 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i64, align 8
  %v43 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  store i64 %a1, ptr %v42, align 8
  store i16 %a2, ptr %v43, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$?0AEAHAEA_JAEAF@?$Base@U?$Seq@$0A@$00$01@@H_JF@@QEAA@HAEAHAEA_JAEAF@Z"(ptr %t0, i32 100, ptr %v41, ptr %v42, ptr %v43)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Three@@QEAA@H_JF@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAHAEA_JAEAF@?$Base@U?$Seq@$0A@$00$01@@H_JF@@QEAA@HAEAHAEA_JAEAF@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  store ptr %a1, ptr %v51, align 8
  store ptr %a2, ptr %v52, align 8
  store ptr %a3, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = load ptr, ptr %v51, align 8
  %t3 = call ptr @"??$?0AEAH@?$Elem@H$0A@@@QEAA@HAEAH@Z"(ptr %t0, i32 %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = load i32, ptr %v35, align 4
  %t6 = load ptr, ptr %v52, align 8
  %t7 = call ptr @"??$?0AEA_J@?$Elem@_J$00@@QEAA@HAEA_J@Z"(ptr %t4, i32 %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t0, i64 16
  %t9 = load i32, ptr %v35, align 4
  %t10 = load ptr, ptr %v53, align 8
  %t11 = call ptr @"??$?0AEAF@?$Elem@F$01@@QEAA@HAEAF@Z"(ptr %t8, i32 %t9, ptr %t10)
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$?0AEAHAEA_JAEAF@?$Base@U?$Seq@$0A@$00$01@@H_JF@@QEAA@HAEAHAEA_JAEAF@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAH@?$Elem@H$0A@@@QEAA@HAEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v18, align 4
  %t5 = mul nsw i32 %t4, 0
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEAH@?$Elem@H$0A@@@QEAA@HAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEA_J@?$Elem@_J$00@@QEAA@HAEA_J@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = load i32, ptr %v18, align 4
  %t5 = mul nsw i32 %t4, 1
  %t6 = sext i32 %t5 to i64
  %t7 = add nsw i64 %t3, %t6
  store i64 %t7, ptr %t1, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0AEA_J@?$Elem@_J$00@@QEAA@HAEA_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAF@?$Elem@F$01@@QEAA@HAEAF@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i16, ptr %t2, align 2
  %t4 = load i32, ptr %v18, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = sext i16 %t3 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = trunc i32 %t7 to i16
  store i16 %t8, ptr %t1, align 2
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0AEAF@?$Elem@F$01@@QEAA@HAEAF@Z" = comdat any

