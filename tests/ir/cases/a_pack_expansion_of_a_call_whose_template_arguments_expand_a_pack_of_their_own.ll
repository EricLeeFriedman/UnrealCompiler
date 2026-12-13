target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [4 x i8], align 4
  %v107 = alloca [4 x i8], align 4
  store i32 10, ptr %v105, align 4
  call void @"?Initialize@?$MetaComps@U?$Meta@UA@@@@@@QEAAXPEAURegistry@@PEBD@Z"(ptr %v106, ptr %v105, ptr @.str.0)
  call void @"?Initialize@?$MetaComps@U?$Meta@UB@@@@@@QEAAXPEAURegistry@@PEBD@Z"(ptr %v107, ptr %v105, ptr @.str.1)
  %t0 = call i32 @"?Sum@?$IDsImpl@U?$Seq@H$0A@@@UA@@@Priv@@QEBAHXZ"(ptr %v106)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?Sum@?$IDsImpl@U?$Seq@H$0A@@@UB@@@Priv@@QEBAHXZ"(ptr %v107)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"?Initialize@?$MetaComps@U?$Meta@UA@@@@@@QEAAXPEAURegistry@@PEBD@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v97, align 8
  store ptr %a1, ptr %v109, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v97, align 8
  %t2 = load ptr, ptr %v109, align 8
  %t3 = call ptr @"??0Params@@QEAA@W4Flags@@@Z"(ptr %m1, i32 1)
  call void @"??$NewType@UA@@@Registry@@QEAA?AU?$TypeID@UA@@@@QEBDAEBUParams@@@Z"(ptr %t1, ptr sret([4 x i8]) align 4 %m0, ptr %t2, ptr %m1)
  %t4 = load i32, ptr %m0, align 4
  call void @"?Initialize@?$IDsImpl@U?$Seq@H$0A@@@UA@@@Priv@@QEAAXU?$TypeID@UA@@@@@Z"(ptr %t0, i32 %t4)
  ret void
}

$"?Initialize@?$MetaComps@U?$Meta@UA@@@@@@QEAAXPEAURegistry@@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"?Initialize@?$MetaComps@U?$Meta@UB@@@@@@QEAAXPEAURegistry@@PEBD@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v97, align 8
  store ptr %a1, ptr %v109, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v97, align 8
  %t2 = load ptr, ptr %v109, align 8
  %t3 = call ptr @"??0Params@@QEAA@W4Flags@@@Z"(ptr %m1, i32 1)
  call void @"??$NewType@UB@@@Registry@@QEAA?AU?$TypeID@UB@@@@QEBDAEBUParams@@@Z"(ptr %t1, ptr sret([4 x i8]) align 4 %m0, ptr %t2, ptr %m1)
  %t4 = load i32, ptr %m0, align 4
  call void @"?Initialize@?$IDsImpl@U?$Seq@H$0A@@@UB@@@Priv@@QEAAXU?$TypeID@UB@@@@@Z"(ptr %t0, i32 %t4)
  ret void
}

$"?Initialize@?$MetaComps@U?$Meta@UB@@@@@@QEAAXPEAURegistry@@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?Sum@?$IDsImpl@U?$Seq@H$0A@@@UA@@@Priv@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v74, align 4
  store i32 0, ptr %v75, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v75, align 4
  %t1 = trunc i64 1 to i32
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v75, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v74, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v74, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v75, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v75, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v74, align 4
  ret i32 %t13
}

$"?Sum@?$IDsImpl@U?$Seq@H$0A@@@UA@@@Priv@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Sum@?$IDsImpl@U?$Seq@H$0A@@@UB@@@Priv@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v74, align 4
  store i32 0, ptr %v75, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v75, align 4
  %t1 = trunc i64 1 to i32
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v75, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v74, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v74, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v75, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v75, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v74, align 4
  ret i32 %t13
}

$"?Sum@?$IDsImpl@U?$Seq@H$0A@@@UB@@@Priv@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Params@@QEAA@W4Flags@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Params@@QEAA@W4Flags@@@Z" = comdat any

define linkonce_odr dso_local void @"??$NewType@UA@@@Registry@@QEAA?AU?$TypeID@UA@@@@QEBDAEBUParams@@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v59 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v56, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t1, %t6
  %t8 = load ptr, ptr %v55, align 8
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 120 to i32
  %t14 = icmp eq i32 %t12, %t13
  br i1 %t14, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t15 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t16 = add nsw i32 %t7, %t15
  store i32 %t16, ptr %v59, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v59, i64 4, i1 false)
  ret void
}

$"??$NewType@UA@@@Registry@@QEAA?AU?$TypeID@UA@@@@QEBDAEBUParams@@@Z" = comdat any

define linkonce_odr dso_local void @"?Initialize@?$IDsImpl@U?$Seq@H$0A@@@UA@@@Priv@@QEAAXU?$TypeID@UA@@@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v109, i64 4, i1 false)
  ret void
}

$"?Initialize@?$IDsImpl@U?$Seq@H$0A@@@UA@@@Priv@@QEAAXU?$TypeID@UA@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$NewType@UB@@@Registry@@QEAA?AU?$TypeID@UB@@@@QEBDAEBUParams@@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v59 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v56, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t1, %t6
  %t8 = load ptr, ptr %v55, align 8
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 120 to i32
  %t14 = icmp eq i32 %t12, %t13
  br i1 %t14, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t15 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t16 = add nsw i32 %t7, %t15
  store i32 %t16, ptr %v59, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v59, i64 4, i1 false)
  ret void
}

$"??$NewType@UB@@@Registry@@QEAA?AU?$TypeID@UB@@@@QEBDAEBUParams@@@Z" = comdat any

define linkonce_odr dso_local void @"?Initialize@?$IDsImpl@U?$Seq@H$0A@@@UB@@@Priv@@QEAAXU?$TypeID@UB@@@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v109, i64 4, i1 false)
  ret void
}

$"?Initialize@?$IDsImpl@U?$Seq@H$0A@@@UB@@@Priv@@QEAAXU?$TypeID@UB@@@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

