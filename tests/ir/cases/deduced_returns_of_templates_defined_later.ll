target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [20 x i8], align 4
  %v56 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 20, i1 false)
  store i32 0, ptr %v55, align 4
  %t0 = getelementptr inbounds i8, ptr %v55, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %t0, align 1
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v55, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = call zeroext i1 @"?sim@Data@@QEBA_NXZ"(ptr %v55)
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t7, ptr %v56, align 4
  store i32 1, ptr %v55, align 4
  %t8 = call zeroext i1 @"?sim@Data@@QEBA_NXZ"(ptr %v55)
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t10 = load i32, ptr %v56, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v56, align 4
  call void @"?set@Data@@QEAAXH@Z"(ptr %v55, i32 7)
  store i32 0, ptr %v55, align 4
  call void @"?set@Data@@QEAAXH@Z"(ptr %v55, i32 5)
  %t12 = load i32, ptr %v56, align 4
  %t13 = getelementptr inbounds i8, ptr %v55, i64 4
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t12, %t16
  %t18 = getelementptr inbounds i8, ptr %v55, i64 12
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t17, %t21
  ret i32 %t22
}

define linkonce_odr dso_local zeroext i1 @"?sim@Data@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"??$down@V<lambda_1>@?0??sim@Data@@QEBA_NXZ@@Data@@QEBA?A_TAEBV<lambda_1>@?0??sim@0@QEBA_NXZ@@Z"(ptr %t0, ptr %m0)
  ret i1 %t1
}

$"?sim@Data@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?set@Data@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v51, align 4
  store i32 %t1, ptr %m0, align 4
  call void @"??$down@V<lambda_1>@?0??set@Data@@QEAAXH@Z@@Data@@QEAA?A_TAEBV<lambda_1>@?0??set@0@QEAAXH@Z@@Z"(ptr %t0, ptr %m0)
  ret void
}

$"?set@Data@@QEAAXH@Z" = comdat any

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call zeroext i1 @"?get@PA@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call zeroext i1 @"?get@PB@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define linkonce_odr dso_local zeroext i1 @"??$down@V<lambda_1>@?0??sim@Data@@QEBA_NXZ@@Data@@QEBA?A_TAEBV<lambda_1>@?0??sim@0@QEBA_NXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v46, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"?as_a@Data@@QEBAPEBUPA@@XZ"(ptr %t4)
  %t6 = call zeroext i1 @"lambda.2"(ptr %t3, ptr %t5)
  ret i1 %t6
L2:
  %t7 = load ptr, ptr %v46, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = call ptr @"?as_b@Data@@QEBAPEBUPB@@XZ"(ptr %t8)
  %t10 = call zeroext i1 @"lambda.3"(ptr %t7, ptr %t9)
  ret i1 %t10
L3:
  unreachable
}

$"??$down@V<lambda_1>@?0??sim@Data@@QEBA_NXZ@@Data@@QEBA?A_TAEBV<lambda_1>@?0??sim@0@QEBA_NXZ@@Z" = comdat any

define internal void @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v51, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v53, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v51, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v53, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

define linkonce_odr dso_local void @"??$down@V<lambda_1>@?0??set@Data@@QEAAXH@Z@@Data@@QEAA?A_TAEBV<lambda_1>@?0??set@0@QEAAXH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v42, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"?as_a@Data@@QEAAPEAUPA@@XZ"(ptr %t4)
  call void @"lambda.4"(ptr %t3, ptr %t5)
  ret void
L2:
  %t6 = load ptr, ptr %v42, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = call ptr @"?as_b@Data@@QEAAPEAUPB@@XZ"(ptr %t7)
  call void @"lambda.5"(ptr %t6, ptr %t8)
  ret void
L3:
  ret void
}

$"??$down@V<lambda_1>@?0??set@Data@@QEAAXH@Z@@Data@@QEAA?A_TAEBV<lambda_1>@?0??set@0@QEAAXH@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?get@PA@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"?get@PA@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?as_a@Data@@QEBAPEBUPA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"?as_a@Data@@QEBAPEBUPA@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?get@PB@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"?get@PB@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?as_b@Data@@QEBAPEBUPB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  ret ptr %t1
}

$"?as_b@Data@@QEBAPEBUPB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?as_a@Data@@QEAAPEAUPA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"?as_a@Data@@QEAAPEAUPA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?as_b@Data@@QEAAPEAUPB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  ret ptr %t1
}

$"?as_b@Data@@QEAAPEAUPB@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

