target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [40 x i8], align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca { ptr, i32, i32 }, align 8
  %v35 = alloca { ptr, i32, i32 }, align 8
  %v36 = alloca [40 x i8], align 8
  %t0 = call ptr @"??0C3@@QEAA@XZ"(ptr %v32, i32 1)
  store ptr %v32, ptr %v33, align 8
  store { ptr, i32, i32 } { ptr @"??_9C2@@$BA@AA", i32 0, i32 0 }, ptr %v34, align 8
  store { ptr, i32, i32 } { ptr @"??_9C2@@$BA@AA", i32 0, i32 4 }, ptr %v35, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load { ptr, i32, i32 }, ptr %v34, align 8
  %t3 = extractvalue { ptr, i32, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32, i32 } %t2, 1
  %t5 = extractvalue { ptr, i32, i32 } %t2, 2
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = ashr exact i32 %t5, 2
  %t9 = getelementptr inbounds i32, ptr %t7, i32 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %t6, i32 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i32 %t4
  %t13 = call i32 %t3(ptr %t12)
  call void @"?put@@YAXH@Z"(i32 %t13)
  %t14 = load ptr, ptr %v33, align 8
  %t15 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t16 = extractvalue { ptr, i32, i32 } %t15, 0
  %t17 = extractvalue { ptr, i32, i32 } %t15, 1
  %t18 = extractvalue { ptr, i32, i32 } %t15, 2
  %t19 = getelementptr inbounds i8, ptr %t14, i64 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = ashr exact i32 %t18, 2
  %t22 = getelementptr inbounds i32, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = getelementptr inbounds i8, ptr %t19, i32 %t23
  %t25 = getelementptr inbounds i8, ptr %t24, i32 %t17
  %t26 = call i32 %t16(ptr %t25)
  call void @"?put@@YAXH@Z"(i32 %t26)
  %t27 = call ptr @"??0C2@@QEAA@XZ"(ptr %v36, i32 1)
  %t28 = load { ptr, i32, i32 }, ptr %v34, align 8
  %t29 = extractvalue { ptr, i32, i32 } %t28, 0
  %t30 = extractvalue { ptr, i32, i32 } %t28, 1
  %t31 = extractvalue { ptr, i32, i32 } %t28, 2
  %t32 = getelementptr inbounds i8, ptr %v36, i64 8
  %t33 = load ptr, ptr %t32, align 8
  %t34 = ashr exact i32 %t31, 2
  %t35 = getelementptr inbounds i32, ptr %t33, i32 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %t32, i32 %t36
  %t38 = getelementptr inbounds i8, ptr %t37, i32 %t30
  %t39 = call i32 %t29(ptr %t38)
  call void @"?put@@YAXH@Z"(i32 %t39)
  %t40 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t41 = extractvalue { ptr, i32, i32 } %t40, 0
  %t42 = extractvalue { ptr, i32, i32 } %t40, 1
  %t43 = extractvalue { ptr, i32, i32 } %t40, 2
  %t44 = getelementptr inbounds i8, ptr %v36, i64 8
  %t45 = load ptr, ptr %t44, align 8
  %t46 = ashr exact i32 %t43, 2
  %t47 = getelementptr inbounds i32, ptr %t45, i32 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = getelementptr inbounds i8, ptr %t44, i32 %t48
  %t50 = getelementptr inbounds i8, ptr %t49, i32 %t42
  %t51 = call i32 %t41(ptr %t50)
  call void @"?put@@YAXH@Z"(i32 %t51)
  %t52 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0C3@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8C3@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  br label %L2
L2:
  %t3 = call ptr @"??0C2@@QEAA@XZ"(ptr %this, i32 0)
  store ptr @"??_7C3@@6BC2@@@", ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store ptr @"??_7C3@@6BA@@@", ptr %t9, align 8
  ret ptr %this
}

$"??0C3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8C2@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  br label %L2
L2:
  store ptr @"??_7C2@@6B0@@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr @"??_7C2@@6BA@@@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 2, ptr %t9, align 4
  ret ptr %this
}

$"??0C2@@QEAA@XZ" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7C3@@6BC2@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@C3@@UEAAHXZ"], comdat, align 8

$"??_7C3@@6BC2@@@" = comdat any

@"??_7C3@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@C3@@UEAAHXZ"], comdat, align 8

$"??_7C3@@6BA@@@" = comdat any

@"??_7C2@@6B0@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@C2@@UEAAHXZ"], comdat, align 8

$"??_7C2@@6B0@@" = comdat any

@"??_7C2@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@C2@@UEAAHXZ"], comdat, align 8

$"??_7C2@@6BA@@@" = comdat any

define linkonce_odr dso_local i32 @"?g@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 100, %t2
  ret i32 %t3
}

$"?g@A@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@C3@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 400, %t2
  ret i32 %t3
}

$"?f@C3@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@C3@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 500, %t2
  ret i32 %t3
}

$"?g@C3@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@C2@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 200, %t2
  ret i32 %t3
}

$"?f@C2@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@C2@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 300, %t2
  ret i32 %t3
}

$"?g@C2@@UEAAHXZ" = comdat any

$"??_9C2@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9C2@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_8C3@@7B@" = comdat any

@"??_8C3@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

$"??_8C2@@7B@" = comdat any

@"??_8C2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

