target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca [2 x [4 x i8]], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca [2 x [4 x i8]], align 4
  store i32 2, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 2, ptr %t0, align 4
  store i32 0, ptr %v71, align 4
  %t1 = call zeroext i1 @"??$Process@UFMany@@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %v70, i32 2, ptr %v71)
  store i32 0, ptr %v72, align 4
  store i32 2, ptr %v73, align 4
  %t2 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = call zeroext i1 @"??$Process@UFFew@@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %v73, i32 2, ptr %v72)
  %t4 = load i32, ptr %v71, align 4
  %t5 = load i32, ptr %v72, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$Call@$1??$Twice@D@Q@@SAHH@Z@@YAHH@Z"(i32 5)
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local zeroext i1 @"??$Process@UFMany@@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store i32 %a1, ptr %v57, align 4
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %v58, align 8
  %t2 = call zeroext i1 @"??$Use@$1??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ$0BJAA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %t0, i32 1, ptr %t1)
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr %v56, align 8
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %v57, align 4
  %t8 = sub nsw i32 %t7, 1
  %t9 = load ptr, ptr %v58, align 8
  %t10 = call zeroext i1 @"??$Use@$1??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ$0BJAA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %t6, i32 %t8, ptr %t9)
  br label %L2
L2:
  %t11 = phi i1 [ true, %L0 ], [ %t10, %L1 ]
  ret i1 %t11
}

$"??$Process@UFMany@@@S@@SA_NPEAVQ@@HAEAI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Process@UFFew@@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store i32 %a1, ptr %v57, align 4
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %v58, align 8
  %t2 = call zeroext i1 @"??$Use@$1??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ$0BJA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %t0, i32 1, ptr %t1)
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr %v56, align 8
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %v57, align 4
  %t8 = sub nsw i32 %t7, 1
  %t9 = load ptr, ptr %v58, align 8
  %t10 = call zeroext i1 @"??$Use@$1??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ$0BJA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %t6, i32 %t8, ptr %t9)
  br label %L2
L2:
  %t11 = phi i1 [ true, %L0 ], [ %t10, %L1 ]
  ret i1 %t11
}

$"??$Process@UFFew@@@S@@SA_NPEAVQ@@HAEAI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Call@$1??$Twice@D@Q@@SAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = call i32 @"??$Twice@D@Q@@SAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$Call@$1??$Twice@D@Q@@SAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Use@$1??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ$0BJAA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store ptr %a2, ptr %v52, align 8
  store i32 0, ptr %v61, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v61, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %v61, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  call void @"??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ"(ptr %t7, ptr sret([16 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 16, i1 false)
  br label %L5
L5:
  %t8 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L6, label %L8
L6:
  %t10 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t11 = load ptr, ptr %v52, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v52, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp uge i32 %t15, 6400
  br i1 %t16, label %L9, label %L10
L9:
  ret i1 true
L10:
  br label %L7
L7:
  %t17 = load ptr, ptr %v50, align 8
  %t18 = load i32, ptr %v61, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  call void @"??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ"(ptr %t21, ptr sret([16 x i8]) align 8 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m1, i64 16, i1 false)
  br label %L5
L8:
  br label %L3
L3:
  %t22 = load i32, ptr %v61, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v61, align 4
  br label %L1
L4:
  ret i1 false
}

$"??$Use@$1??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ$0BJAA@@S@@SA_NPEAVQ@@HAEAI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Use@$1??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ$0BJAA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store ptr %a2, ptr %v52, align 8
  store i32 0, ptr %v61, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v61, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %v61, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  call void @"??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ"(ptr %t7, ptr sret([16 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 16, i1 false)
  br label %L5
L5:
  %t8 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L6, label %L8
L6:
  %t10 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t11 = load ptr, ptr %v52, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v52, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp uge i32 %t15, 6400
  br i1 %t16, label %L9, label %L10
L9:
  ret i1 true
L10:
  br label %L7
L7:
  %t17 = load ptr, ptr %v50, align 8
  %t18 = load i32, ptr %v61, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  call void @"??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ"(ptr %t21, ptr sret([16 x i8]) align 8 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m1, i64 16, i1 false)
  br label %L5
L8:
  br label %L3
L3:
  %t22 = load i32, ptr %v61, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v61, align 4
  br label %L1
L4:
  ret i1 false
}

$"??$Use@$1??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ$0BJAA@@S@@SA_NPEAVQ@@HAEAI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Use@$1??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ$0BJA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store ptr %a2, ptr %v52, align 8
  store i32 0, ptr %v61, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v61, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %v61, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  call void @"??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ"(ptr %t7, ptr sret([16 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 16, i1 false)
  br label %L5
L5:
  %t8 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L6, label %L8
L6:
  %t10 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t11 = load ptr, ptr %v52, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v52, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp uge i32 %t15, 400
  br i1 %t16, label %L9, label %L10
L9:
  ret i1 true
L10:
  br label %L7
L7:
  %t17 = load ptr, ptr %v50, align 8
  %t18 = load i32, ptr %v61, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  call void @"??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ"(ptr %t21, ptr sret([16 x i8]) align 8 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m1, i64 16, i1 false)
  br label %L5
L8:
  br label %L3
L3:
  %t22 = load i32, ptr %v61, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v61, align 4
  br label %L1
L4:
  ret i1 false
}

$"??$Use@$1??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ$0BJA@@S@@SA_NPEAVQ@@HAEAI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Use@$1??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ$0BJA@@S@@SA_NPEAVQ@@HAEAI@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store ptr %a2, ptr %v52, align 8
  store i32 0, ptr %v61, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v61, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %v61, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  call void @"??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ"(ptr %t7, ptr sret([16 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 16, i1 false)
  br label %L5
L5:
  %t8 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L6, label %L8
L6:
  %t10 = call i32 @"?Num@V@@QEBAHXZ"(ptr %v62)
  %t11 = load ptr, ptr %v52, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v52, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp uge i32 %t15, 400
  br i1 %t16, label %L9, label %L10
L9:
  ret i1 true
L10:
  br label %L7
L7:
  %t17 = load ptr, ptr %v50, align 8
  %t18 = load i32, ptr %v61, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  call void @"??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ"(ptr %t21, ptr sret([16 x i8]) align 8 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m1, i64 16, i1 false)
  br label %L5
L8:
  br label %L3
L3:
  %t22 = load i32, ptr %v61, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v61, align 4
  br label %L1
L4:
  ret i1 false
}

$"??$Use@$1??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ$0BJA@@S@@SA_NPEAVQ@@HAEAI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@D@Q@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Twice@D@Q@@SAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$PopImpl@$0EA@@Q@@QEAA?AUV@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$Pop@UFMany@@@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@V@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@V@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$PopImpl@$0EB@@Q@@QEAA?AUV@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$Steal@UFMany@@@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$PopImpl@$03@Q@@QEAA?AUV@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$Pop@UFFew@@@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$PopImpl@$04@Q@@QEAA?AUV@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$Steal@UFFew@@@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??$PopImpl@$0EA@@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store ptr null, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 64, %L1 ], [ 0, %L2 ]
  store i32 %t4, ptr %t0, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, -1
  store i32 %t10, ptr %t8, align 4
  br label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v39, i64 16, i1 false)
  ret void
}

$"??$PopImpl@$0EA@@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??$PopImpl@$0EB@@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store ptr null, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 65, %L1 ], [ 0, %L2 ]
  store i32 %t4, ptr %t0, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, -1
  store i32 %t10, ptr %t8, align 4
  br label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v39, i64 16, i1 false)
  ret void
}

$"??$PopImpl@$0EB@@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??$PopImpl@$03@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store ptr null, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 4, %L1 ], [ 0, %L2 ]
  store i32 %t4, ptr %t0, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, -1
  store i32 %t10, ptr %t8, align 4
  br label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v39, i64 16, i1 false)
  ret void
}

$"??$PopImpl@$03@Q@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local void @"??$PopImpl@$04@Q@@QEAA?AUV@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store ptr null, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 5, %L1 ], [ 0, %L2 ]
  store i32 %t4, ptr %t0, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, -1
  store i32 %t10, ptr %t8, align 4
  br label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v39, i64 16, i1 false)
  ret void
}

$"??$PopImpl@$04@Q@@QEAA?AUV@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

