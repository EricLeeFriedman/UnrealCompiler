target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?byv@@YAHU?$Tup@UName@@UVal@@@@@Z"(ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call i32 @"?get@Val@@QEBAHXZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %a0, i64 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t4)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t5)
  ret i32 %t2
}

define dso_local void @"?ret@@YA?AU?$Tup@UName@@UVal@@@@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = call ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %v101 = alloca [8 x i8], align 4
  %v102 = alloca [1 x i8], align 1
  %v103 = alloca i32, align 4
  %v104 = alloca [16 x i8], align 4
  %v105 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Stor@UName@@UStr@@@@QEAA@XZ"(ptr %v101)
  store i32 4, ptr %v101, align 4
  %t1 = getelementptr inbounds i8, ptr %v101, i64 4
  store i32 6, ptr %t1, align 4
  store i32 0, ptr %v103, align 4
  %t2 = call ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %m0, ptr %v101)
  %t3 = call i32 @"?Add@Map@@QEAAH$$QEAU?$Tup@UName@@UVal@@@@@Z"(ptr %v102, ptr %m0)
  %t4 = icmp ne i32 %t3, 5070
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t6)
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t7)
  br i1 %t4, label %L1, label %L2
L1:
  %t8 = load i32, ptr %v103, align 4
  %t9 = or i32 %t8, 1
  store i32 %t9, ptr %v103, align 4
  br label %L2
L2:
  %t10 = call ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@$$QEAU?$Tup@UName@@UStr@@@@@Z"(ptr %m1, ptr %v101)
  %t11 = call i32 @"?Add@Map@@QEAAH$$QEAU?$Tup@UName@@UVal@@@@@Z"(ptr %v102, ptr %m1)
  %t12 = icmp ne i32 %t11, 5070
  %t13 = getelementptr inbounds i8, ptr %m1, i64 4
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t14)
  %t15 = getelementptr inbounds i8, ptr %t13, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t15)
  br i1 %t12, label %L3, label %L4
L3:
  %t16 = load i32, ptr %v103, align 4
  %t17 = or i32 %t16, 2
  store i32 %t17, ptr %v103, align 4
  br label %L4
L4:
  %t18 = call ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %m2, ptr %v101)
  %t19 = call i32 @"?byv@@YAHU?$Tup@UName@@UVal@@@@@Z"(ptr %m2)
  %t20 = icmp ne i32 %t19, 5066
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v103, align 4
  %t22 = or i32 %t21, 4
  store i32 %t22, ptr %v103, align 4
  br label %L6
L6:
  call void @"?ret@@YA?AU?$Tup@UName@@UVal@@@@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr sret([16 x i8]) align 4 %m3, ptr %v101)
  %t23 = getelementptr inbounds i8, ptr %m3, i64 4
  %t24 = call i32 @"?get@Val@@QEBAHXZ"(ptr %t23)
  %t25 = icmp ne i32 %t24, 5066
  %t26 = getelementptr inbounds i8, ptr %m3, i64 4
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t27)
  %t28 = getelementptr inbounds i8, ptr %t26, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t28)
  br i1 %t25, label %L7, label %L8
L7:
  %t29 = load i32, ptr %v103, align 4
  %t30 = or i32 %t29, 8
  store i32 %t30, ptr %v103, align 4
  br label %L8
L8:
  %t31 = call ptr @"??0?$Stor@UName@@UVal@@@@QEAA@XZ"(ptr %v104)
  %t32 = load i32, ptr %v101, align 4
  %t33 = icmp eq i32 %t32, 4
  br i1 %t33, label %L9, label %L10
L9:
  %t34 = call ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %m4, ptr %v101)
  store i8 1, ptr %m5, align 1
  br label %L11
L10:
  br label %L11
L11:
  %t35 = phi ptr [ %m4, %L9 ], [ %v104, %L10 ]
  store ptr %t35, ptr %v105, align 8
  %t38 = ptrtoint ptr %t35 to i64
  %t39 = ptrtoint ptr %m4 to i64
  %t36 = sub i64 %t38, %t39
  %t37 = icmp ult i64 %t36, 16
  %t41 = load i8, ptr %m5, align 1
  %t40 = icmp ne i8 %t41, 0
  store i8 0, ptr %m5, align 1
  %t42 = and i1 %t40, %t37
  %t43 = xor i1 %t37, true
  %t44 = and i1 %t40, %t43
  %t45 = zext i1 %t42 to i8
  %t46 = zext i1 %t44 to i8
  store i8 %t45, ptr %m6, align 1
  store i8 %t46, ptr %m7, align 1
  %t47 = load i8, ptr %m7, align 1
  %t48 = icmp ne i8 %t47, 0
  br i1 %t48, label %L12, label %L13
L12:
  %t49 = getelementptr inbounds i8, ptr %m4, i64 4
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t50)
  %t51 = getelementptr inbounds i8, ptr %t49, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t51)
  store i8 0, ptr %m7, align 1
  br label %L13
L13:
  %t52 = load ptr, ptr %v105, align 8
  %t53 = getelementptr inbounds i8, ptr %t52, i64 4
  %t54 = call i32 @"?get@Val@@QEBAHXZ"(ptr %t53)
  %t55 = icmp ne i32 %t54, 5066
  br i1 %t55, label %L14, label %L15
L14:
  %t56 = load i32, ptr %v103, align 4
  %t57 = or i32 %t56, 16
  store i32 %t57, ptr %v103, align 4
  br label %L15
L15:
  %t58 = load i32, ptr %v103, align 4
  %t59 = load i8, ptr %m6, align 1
  %t60 = icmp ne i8 %t59, 0
  br i1 %t60, label %L16, label %L17
L16:
  %t61 = getelementptr inbounds i8, ptr %m4, i64 4
  %t62 = getelementptr inbounds i8, ptr %t61, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t62)
  %t63 = getelementptr inbounds i8, ptr %t61, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t63)
  store i8 0, ptr %m6, align 1
  br label %L17
L17:
  %t64 = getelementptr inbounds i8, ptr %v104, i64 4
  %t65 = getelementptr inbounds i8, ptr %t64, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t65)
  %t66 = getelementptr inbounds i8, ptr %t64, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t66)
  %t67 = getelementptr inbounds i8, ptr %v101, i64 4
  call void @"??1Str@@QEAA@XZ"(ptr %t67)
  ret i32 %t58
}

define linkonce_odr dso_local i32 @"?get@Val@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"?get@Val@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v85, align 8
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0AEBU?$Tup@UName@@UStr@@@@@?$Stor@UName@@UVal@@@@QEAA@UOther@@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %t0, i8 %t2, ptr %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@AEBU?$Tup@UName@@UStr@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Stor@UName@@UStr@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t2, i32 0)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Stor@UName@@UStr@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Add@Map@@QEAAH$$QEAU?$Tup@UName@@UVal@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call i32 @"?get@Val@@QEBAHXZ"(ptr %t1)
  %t3 = load ptr, ptr %v94, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?Add@Map@@QEAAH$$QEAU?$Tup@UName@@UVal@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@$$QEAU?$Tup@UName@@UStr@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v80, align 8
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0U?$Tup@UName@@UStr@@@@@?$Stor@UName@@UVal@@@@QEAA@UOther@@$$QEAU?$Tup@UName@@UStr@@@@@Z"(ptr %t0, i8 %t2, ptr %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UName@@UStr@@$0A@@?$Tup@UName@@UVal@@@@QEAA@$$QEAU?$Tup@UName@@UStr@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Stor@UName@@UVal@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0Val@@QEAA@XZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Stor@UName@@UVal@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBU?$Tup@UName@@UStr@@@@@?$Stor@UName@@UVal@@@@QEAA@UOther@@AEBU?$Tup@UName@@UStr@@@@@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v60, align 1
  store ptr %a1, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v61, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call ptr @"??0Val@@QEAA@AEBUStr@@@Z"(ptr %t3, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEBU?$Tup@UName@@UStr@@@@@?$Stor@UName@@UVal@@@@QEAA@UOther@@AEBU?$Tup@UName@@UStr@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$Tup@UName@@UStr@@@@@?$Stor@UName@@UVal@@@@QEAA@UOther@@$$QEAU?$Tup@UName@@UStr@@@@@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v60, align 1
  store ptr %a1, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v61, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call ptr @"??0Val@@QEAA@AEBUStr@@@Z"(ptr %t3, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0U?$Tup@UName@@UStr@@@@@?$Stor@UName@@UVal@@@@QEAA@UOther@@$$QEAU?$Tup@UName@@UStr@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Val@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 5 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t3, i32 0)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t5, i32 0)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Val@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Val@@QEAA@AEBUStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 5 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v37, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t3, i32 %t6)
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = load ptr, ptr %v37, align 8
  %t10 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9)
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Val@@QEAA@AEBUStr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

