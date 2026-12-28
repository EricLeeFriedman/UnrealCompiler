target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@@3U?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?B@@3U?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?IsEnabled@?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@QEBA_NXZ"(ptr @"?A@@3U?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@A")
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call zeroext i1 @"?IsEnabled@?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@QEBA_NXZ"(ptr @"?B@@3U?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@A")
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?Len@?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@QEBAHXZ"(ptr @"?A@@3U?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@A")
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?Len@?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@QEBAHXZ"(ptr @"?B@@3U?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@A")
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 2
  %t13 = getelementptr inbounds i8, ptr @.str.0, i64 %t12
  %t14 = load i16, ptr %t13, align 2
  %t15 = zext i16 %t14 to i32
  %t16 = zext i16 33 to i32
  %t17 = icmp eq i32 %t15, %t16
  br i1 %t17, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t18 = phi i32 [ 1000, %L7 ], [ 0, %L8 ]
  %t19 = add nsw i32 %t10, %t18
  %t20 = zext i16 9786 to i32
  %t21 = icmp eq i32 %t20, 9786
  br i1 %t21, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t22 = phi i32 [ 10000, %L10 ], [ 0, %L11 ]
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define linkonce_odr dso_local zeroext i1 @"?IsEnabled@?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??B?$CVarString@$0L@@@QEBAPEB_WXZ"(ptr @"??__N2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@@")
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = zext i16 76 to i32
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = xor i1 false, true
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  ret i1 %t9
}

$"?IsEnabled@?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsEnabled@?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??B?$CVarString@$03@@QEBAPEB_WXZ"(ptr @"??__N2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@@")
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = zext i16 76 to i32
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = xor i1 true, true
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  ret i1 %t9
}

$"?IsEnabled@?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?Len@?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = call ptr @"??B?$CVarString@$0L@@@QEBAPEB_WXZ"(ptr @"??__N2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@@")
  %t1 = load i32, ptr %v33, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = icmp ne i16 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v33, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v33, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v33, align 4
  ret i32 %t9
}

$"?Len@?$FCVarBool@$2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@$0A@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Len@?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = call ptr @"??B?$CVarString@$03@@QEBAPEB_WXZ"(ptr @"??__N2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@@")
  %t1 = load i32, ptr %v33, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = icmp ne i16 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v33, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v33, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v33, align 4
  ret i32 %t9
}

$"?Len@?$FCVarBool@$2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@$00@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$CVarString@$0L@@@QEBAPEB_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$CVarString@$0L@@@QEBAPEB_WXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$CVarString@$03@@QEBAPEB_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$CVarString@$03@@QEBAPEB_WXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 104, i16 105, i16 33, i16 0], align 2

$"??__N2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@@" = comdat any

@"??__N2U?$CVarString@$0L@@@3_W0EM@@0GF@@0HG@@0GF@@0GM@@0CO@@0EG@@0GP@@0HC@@0GD@@0GF@@0A@@@@@" = linkonce_odr dso_local constant [24 x i8] c"L\00e\00v\00e\00l\00.\00F\00o\00r\00c\00e\00\00\00", comdat, align 2

$"??__N2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@@" = comdat any

@"??__N2U?$CVarString@$03@@3_W0EF@@0GE@@0GJ@@0HE@@0A@@@@@" = linkonce_odr dso_local constant [10 x i8] c"E\00d\00i\00t\00\00\00", comdat, align 2

