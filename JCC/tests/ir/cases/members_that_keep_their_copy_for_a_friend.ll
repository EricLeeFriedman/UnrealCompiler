target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?of_a_friend@@3HA" = dso_local global i32 15, align 4

@"?of_one_inside_a_friend@@3HA" = dso_local global i32 15, align 4

@"?of_a_friend_template@@3HA" = dso_local global i32 15, align 4

@"?of_a_stranger@@3HA" = dso_local global i32 0, align 4

@"?of_a_friend_named_alone@@3HA" = dso_local global i32 15, align 4

@"?of_the_member@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?copied@@YAHAEBUKeyed@@@Z"(ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call ptr @"??0Serial@@AEAA@AEBV0@@Z"(ptr %v66, ptr %t0)
  %t2 = call ptr @"??0Serial@@AEAA@$$QEAV0@@Z"(ptr %v67, ptr %v66)
  %t3 = load ptr, ptr %v64, align 8
  %t4 = call ptr @"??4Serial@@AEAAAEAV0@AEBV0@@Z"(ptr %v67, ptr %t3)
  %t5 = load i32, ptr %v67, align 4
  call void @"??1Serial@@AEAA@XZ"(ptr %v67)
  call void @"??1Serial@@AEAA@XZ"(ptr %v66)
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Serial@@QEAA@XZ"(ptr %v69)
  %t1 = call i32 @"?copied@@YAHAEBUKeyed@@@Z"(ptr %v69)
  %t2 = load i32, ptr @"?of_a_friend@@3HA", align 4
  %t3 = mul nsw i32 100, %t2
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?of_one_inside_a_friend@@3HA", align 4
  %t6 = mul nsw i32 1000, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?of_a_friend_template@@3HA", align 4
  %t9 = mul nsw i32 10000, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?of_a_friend_named_alone@@3HA", align 4
  %t12 = mul nsw i32 100000, %t11
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr @"?of_a_stranger@@3HA", align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr @"?of_the_member@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  call void @"??1Serial@@AEAA@XZ"(ptr %v69)
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0Serial@@AEAA@AEBV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Serial@@AEAA@AEBV0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Serial@@AEAA@$$QEAV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Serial@@AEAA@$$QEAV0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Serial@@AEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Serial@@AEAAAEAV0@AEBV0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Serial@@AEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Serial@@AEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Serial@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Serial@@QEAA@XZ" = comdat any

