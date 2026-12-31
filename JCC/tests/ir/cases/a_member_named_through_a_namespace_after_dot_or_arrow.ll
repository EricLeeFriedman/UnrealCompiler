target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [12 x i8], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store i32 100, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 200, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  %t2 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 7, ptr %t2, align 4
  store ptr %v39, ptr %v40, align 8
  %t3 = load ptr, ptr %v40, align 8
  %t4 = call i32 @"?f@A@N@@QEAAHXZ"(ptr %t3)
  %t5 = call i32 @"?f@A@N@@QEAAHXZ"(ptr %v39)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v40, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = call i32 @"?f@?$V@H@N@@QEAAHXZ"(ptr %t9)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  %t13 = getelementptr inbounds i8, ptr %v39, i64 8
  %t14 = call i32 @"?f@C@M@N@@QEAAHXZ"(ptr %t13)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v41, align 4
  %t17 = load i32, ptr %v41, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load ptr, ptr %v40, align 8
  %t20 = call i32 @"?f@A@N@@QEAAHXZ"(ptr %t19)
  %t21 = add nsw i32 %t18, %t20
  %t22 = getelementptr inbounds i8, ptr %v39, i64 8
  %t23 = call i32 @"?f@C@M@N@@QEAAHXZ"(ptr %t22)
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr %v40, align 8
  %t26 = call i32 @"?f@A@N@@QEAAHXZ"(ptr %t25)
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v41, align 4
  %t28 = load i32, ptr %v41, align 4
  %t29 = mul nsw i32 %t28, 1000
  %t30 = load ptr, ptr %v40, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  %t33 = getelementptr inbounds i8, ptr %v39, i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  %t36 = load ptr, ptr %v40, align 8
  %t37 = call i32 @"?f@B@@QEAAHXZ"(ptr %t36)
  %t38 = add nsw i32 %t35, %t37
  %t39 = load ptr, ptr %v40, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t38, %t41
  store i32 %t42, ptr %v41, align 4
  %t43 = load i32, ptr %v41, align 4
  %t44 = load ptr, ptr %v40, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 8
  %t46 = call i32 @"??$g@$03@C@M@N@@QEAAHXZ"(ptr %t45)
  %t47 = add nsw i32 %t43, %t46
  %t48 = load ptr, ptr %v40, align 8
  %t49 = call i32 @"??$through@UB@@@@YAHPEAUB@@@Z"(ptr %t48)
  %t50 = add nsw i32 %t47, %t49
  store i32 %t50, ptr %v41, align 4
  %t51 = load i32, ptr %v41, align 4
  ret i32 %t51
}

define linkonce_odr dso_local i32 @"?f@A@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@A@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$V@H@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@?$V@H@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@C@M@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@C@M@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?f@B@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$03@C@M@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??$g@$03@C@M@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$through@UB@@@@YAHPEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call i32 @"?f@A@N@@QEAAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v35, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = call i32 @"?f@C@M@N@@QEAAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$through@UB@@@@YAHPEAUB@@@Z" = comdat any

