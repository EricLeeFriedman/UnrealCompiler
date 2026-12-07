target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??6@YAAEAUBuilder@@AEAU0@D@Z"(ptr %a0, i8 %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca i8, align 1
  store ptr %a0, ptr %v21, align 8
  store i8 %a1, ptr %v22, align 1
  %t0 = load i8, ptr %v22, align 1
  %t1 = load ptr, ptr %v21, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i8 %t0 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %v21, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %v21, align 8
  ret ptr %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  store i32 2, ptr %m1, align 4
  store i8 97, ptr %m2, align 1
  store i32 3, ptr %m3, align 4
  %t0 = call ptr @"??$Append@HHDH@Builder@@QEAAAEAU0@$$QEAH0$$QEAD0@Z"(ptr %v52, ptr %m0, ptr %m1, ptr %m2, ptr %m3)
  %t1 = call ptr @"??$Append@$$V@Builder@@QEAAAEAU0@XZ"(ptr %v52)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 7, ptr %v53, align 4
  %t2 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 9, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m4, i8 0, i64 1, i1 false)
  %t3 = load i8, ptr %m4, align 1
  call void @"??$take@$0A@$00@@YAXAEAUParms@@U?$Seq@$0A@$00@@PEAH@Z"(ptr %v53, i8 %t3, ptr %v54)
  %t4 = getelementptr inbounds i8, ptr %v52, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v52, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v54, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = add nsw i32 %t8, %t13
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v54, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t14, %t18
  %t20 = call i32 @"??$count@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"??$count@$$V@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"??$last@HH@@YAHHH@Z"(i32 4, i32 5)
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??$Append@HHDH@Builder@@QEAAAEAU0@$$QEAH0$$QEAD0@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  store ptr %a3, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v56, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t3, i32 %t5)
  %t7 = load ptr, ptr %v58, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = call ptr @"??6@YAAEAUBuilder@@AEAU0@D@Z"(ptr %t6, i8 %t8)
  %t10 = load ptr, ptr %v59, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t9, i32 %t11)
  ret ptr %t12
}

$"??$Append@HHDH@Builder@@QEAAAEAU0@$$QEAH0$$QEAD0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Append@$$V@Builder@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Append@$$V@Builder@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local void @"??$take@$0A@$00@@YAXAEAUParms@@U?$Seq@$0A@$00@@PEAH@Z"(ptr %a0, i8 %a1, ptr %a2) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store i8 %a1, ptr %v38, align 1
  store ptr %a2, ptr %v39, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  call void @"??$MoveOut@$0A@@Parms@@QEAAXAEAH@Z"(ptr %t0, ptr %t4)
  %t5 = load ptr, ptr %v37, align 8
  %t6 = load ptr, ptr %v39, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  call void @"??$MoveOut@$00@Parms@@QEAAXAEAH@Z"(ptr %t5, ptr %t9)
  ret void
}

$"??$take@$0A@$00@@YAXAEAUParms@@U?$Seq@$0A@$00@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  store i32 %a2, ptr %v58, align 4
  store i32 0, ptr %v46, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = load i32, ptr %v46, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v46, align 4
  %t3 = load i32, ptr %v57, align 4
  %t4 = load i32, ptr %v46, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v46, align 4
  %t6 = load i32, ptr %v58, align 4
  %t7 = load i32, ptr %v46, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v46, align 4
  %t9 = load i32, ptr %v46, align 4
  ret i32 %t9
}

$"??$count@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@$$V@@YAHXZ"() comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  ret i32 %t0
}

$"??$count@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$last@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  ret i32 %t0
}

$"??$last@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??6Builder@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local void @"??$MoveOut@$0A@@Parms@@QEAAXAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = icmp eq i32 0, 0
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  br label %L3
L3:
  %t4 = phi ptr [ %t1, %L1 ], [ %t3, %L2 ]
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v29, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$MoveOut@$0A@@Parms@@QEAAXAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$MoveOut@$00@Parms@@QEAAXAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = icmp eq i32 1, 0
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  br label %L3
L3:
  %t4 = phi ptr [ %t1, %L1 ], [ %t3, %L2 ]
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v29, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$MoveOut@$00@Parms@@QEAAXAEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

