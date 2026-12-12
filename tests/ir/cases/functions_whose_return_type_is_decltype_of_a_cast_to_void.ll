target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?g1@@YAXXZ"() {
L0:
  %t0 = load i32, ptr @"?k@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?k@@3HA", align 4
  ret void
}

define dso_local i16 @"?Up@@YA_W_W@Z"(i16 %a0) {
L0:
  %v75 = alloca i16, align 2
  store i16 %a0, ptr %v75, align 2
  %t0 = load i16, ptr %v75, align 2
  %t1 = zext i16 %t0 to i32
  %t2 = zext i16 97 to i32
  %t3 = icmp sge i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i16, ptr %v75, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = zext i16 122 to i32
  %t7 = icmp sle i32 %t5, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i16, ptr %v75, align 2
  %t10 = zext i16 %t9 to i32
  %t11 = sub nsw i32 %t10, 32
  br label %L5
L4:
  %t12 = load i16, ptr %v75, align 2
  %t13 = zext i16 %t12 to i32
  br label %L5
L5:
  %t14 = phi i32 [ %t11, %L3 ], [ %t13, %L4 ]
  %t15 = trunc i32 %t14 to i16
  ret i16 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [36 x i8], align 4
  %v79 = alloca [20 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v78, i64 32
  store i32 0, ptr %t0, align 4
  %t1 = call ptr @"??$AppendChar@_W$0A@@?$SB@_W@@QEAAAEAU0@_W@Z"(ptr %v78, i16 97)
  %t2 = call ptr @"??$AppendChar@_W$0A@@?$SB@_W@@QEAAAEAU0@_W@Z"(ptr %v78, i16 98)
  %t3 = getelementptr inbounds i8, ptr %v79, i64 16
  store i32 0, ptr %t3, align 4
  call void @"??$Transform@U?$SB@_W@@AEAU?$SB@D@@P6A_W_W@Z@@YAXAEBU?$SB@_W@@AEAU?$SB@D@@P6A_W_W@Z@Z"(ptr %v78, ptr %v79, ptr @"?Up@@YA_W_W@Z")
  call void @"?g1@@YAXXZ"()
  call void @"??$g2@H@@YAXH@Z"(i32 1)
  call void @"??$g3@H@@YAXH@Z"(i32 1)
  call void @"??$g4@H@@YAXH@Z"(i32 1)
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %v79, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %v79, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 2
  %t12 = sext i8 %t6 to i32
  %t13 = add nsw i32 %t12, %t11
  %t14 = getelementptr inbounds i8, ptr %v79, i64 16
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr @"?k@@3HA", align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$AppendChar@_W$0A@@?$SB@_W@@QEAAAEAU0@_W@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v39, align 2
  %t0 = load i16, ptr %v39, align 2
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 2
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  store i16 %t0, ptr %t8, align 2
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$AppendChar@_W$0A@@?$SB@_W@@QEAAAEAU0@_W@Z" = comdat any

define linkonce_odr dso_local void @"??$Transform@U?$SB@_W@@AEAU?$SB@D@@P6A_W_W@Z@@YAXAEBU?$SB@_W@@AEAU?$SB@D@@P6A_W_W@Z@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  store ptr %a2, ptr %v57, align 8
  store i32 0, ptr %v60, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v60, align 4
  %t1 = load ptr, ptr %v55, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v56, align 8
  %t6 = load ptr, ptr %v55, align 8
  %t7 = load i32, ptr %v60, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 2
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = call i16 @"??$Invoke@AEAP6A_W_W@ZAEB_W@@YA_WAEAP6A_W_W@ZAEB_W@Z"(ptr %v57, ptr %t10)
  call void @"??$Add@_W@?$SB@D@@QEAAX_W@Z"(ptr %t5, i16 %t11)
  br label %L3
L3:
  %t12 = load i32, ptr %v60, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v60, align 4
  br label %L1
L4:
  ret void
}

$"??$Transform@U?$SB@_W@@AEAU?$SB@D@@P6A_W_W@Z@@YAXAEBU?$SB@_W@@AEAU?$SB@D@@P6A_W_W@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$g2@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr @"?k@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?k@@3HA", align 4
  ret void
}

$"??$g2@H@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$g3@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr @"?k@@3HA", align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr @"?k@@3HA", align 4
  ret void
}

$"??$g3@H@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$g4@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr @"?k@@3HA", align 4
  %t1 = add nsw i32 %t0, 8
  store i32 %t1, ptr @"?k@@3HA", align 4
  ret void
}

$"??$g4@H@@YAXH@Z" = comdat any

define linkonce_odr dso_local i16 @"??$Invoke@AEAP6A_W_W@ZAEB_W@@YA_WAEAP6A_W_W@ZAEB_W@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i16, ptr %t2, align 2
  %t4 = call i16 %t1(i16 %t3)
  ret i16 %t4
}

$"??$Invoke@AEAP6A_W_W@ZAEB_W@@YA_WAEAP6A_W_W@ZAEB_W@Z" = comdat any

define linkonce_odr dso_local void @"??$Add@_W@?$SB@D@@QEAAX_W@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v43, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %v43, align 2
  %t2 = call ptr @"??$AppendChar@_W$0A@@?$SB@D@@QEAAAEAU0@_W@Z"(ptr %t0, i16 %t1)
  ret void
}

$"??$Add@_W@?$SB@D@@QEAAX_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??$AppendChar@_W$0A@@?$SB@D@@QEAAAEAU0@_W@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v39, align 2
  %t0 = load i16, ptr %v39, align 2
  %t1 = trunc i16 %t0 to i8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = sext i32 %t5 to i64
  %t8 = getelementptr inbounds i8, ptr %t2, i64 %t7
  store i8 %t1, ptr %t8, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$AppendChar@_W$0A@@?$SB@D@@QEAAAEAU0@_W@Z" = comdat any

