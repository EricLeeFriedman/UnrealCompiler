target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$2U?$Fixed@D$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@$2U?$Fixed@D$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@$2U?$Num@H@@H04@@@YAHXZ"()
  %t1 = call i32 @"??$h@$2U?$Num@D@@D0GB@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = add nsw i32 4, 3
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v68 = alloca [4 x i8], align 1
  %t0 = call ptr @"??0?$Fixed@D$03@@QEAA@PEBD@Z"(ptr %v68, ptr @.str.0)
  %t1 = trunc i64 4 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca i32, align 4
  store i32 0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v70, align 4
  %t4 = load i32, ptr %v70, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v70, align 4
  %t8 = load i32, ptr %v70, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v70, align 4
  %t12 = load i32, ptr %v70, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v70, align 4
  %t16 = load i32, ptr %v70, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v70, align 4
  %t20 = load i32, ptr %v70, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$f@$2U?$Fixed@D$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 6 to i32
  ret i32 %t0
}

$"??$f@$2U?$Fixed@D$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$2U?$Fixed@D$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 6 to i32
  ret i32 %t0
}

$"??$g@$2U?$Fixed@D$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2U?$Num@H@@H04@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2U?$Num@H@@H04@@", align 4
  ret i32 %t0
}

$"??$h@$2U?$Num@H@@H04@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2U?$Num@D@@D0GB@@@@YAHXZ"() comdat {
L0:
  %t0 = load i8, ptr @"??__N2U?$Num@D@@D0GB@@@", align 1
  %t1 = sext i8 %t0 to i32
  ret i32 %t1
}

$"??$h@$2U?$Num@D@@D0GB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Fixed@D$03@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 4, i1 false)
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v19, align 4
  %t3 = icmp ult i32 %t2, 4
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v16, align 8
  %t5 = load i32, ptr %v19, align 4
  %t6 = zext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %v19, align 4
  %t11 = zext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store i8 %t8, ptr %t12, align 1
  br label %L3
L3:
  %t13 = load i32, ptr %v19, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v19, align 4
  br label %L1
L4:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0?$Fixed@D$03@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

$"??__N2U?$Num@H@@H04@@" = comdat any

@"??__N2U?$Num@H@@H04@@" = linkonce_odr dso_local constant [4 x i8] c"\05\00\00\00", comdat, align 4

$"??__N2U?$Num@D@@D0GB@@@" = comdat any

@"??__N2U?$Num@D@@D0GB@@@" = linkonce_odr dso_local constant [1 x i8] c"a", comdat, align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

