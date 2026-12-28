target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"??8@YA_NAEBUOther@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [12 x i8], align 4
  %v51 = alloca [12 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 1, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v50, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %v50, i64 12, i1 false)
  %t2 = call zeroext i1 @"??8N@@YA_NAEBUFriend@0@0@Z"(ptr %v50, ptr %v51)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t3, ptr %v52, align 4
  %t4 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 4, ptr %t4, align 4
  %t5 = call zeroext i1 @"??8N@@YA_NAEBUFriend@0@0@Z"(ptr %v50, ptr %v51)
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t8 = load i32, ptr %v52, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 1, ptr %v53, align 4
  %t10 = getelementptr inbounds i8, ptr %v53, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 4, i1 false)
  store i32 2, ptr %t10, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v54, ptr align 4 %v53, i64 8, i1 false)
  %t11 = call zeroext i1 @"??8Member@N@@QEBA_NAEBU01@@Z"(ptr %v53, ptr %v54)
  br i1 %t11, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t12 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t13 = load i32, ptr %v52, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v52, align 4
  store i32 5, ptr %v54, align 4
  %t15 = call zeroext i1 @"??8Member@N@@QEBA_NAEBU01@@Z"(ptr %v53, ptr %v54)
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t17 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t18 = load i32, ptr %v52, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v52, align 4
  %t20 = load i32, ptr %v52, align 4
  ret i32 %t20
}

define linkonce_odr dso_local zeroext i1 @"??8N@@YA_NAEBUFriend@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUGuid@@0@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = call zeroext i1 @"??8@YA_NAEBUOther@@0@Z"(ptr %t3, ptr %t4)
  br i1 %t5, label %L3, label %L1
L3:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = call zeroext i1 @"??$?8UGuid@@@@YA_NAEBU?$Many@UGuid@@@@0@Z"(ptr %t6, ptr %t7)
  br i1 %t8, label %L4, label %L1
L4:
  ret i1 true
L1:
  ret i1 false
}

$"??8N@@YA_NAEBUFriend@0@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Member@N@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUGuid@@0@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = call zeroext i1 @"??$?8H@@YA_NAEBU?$Many@H@@0@Z"(ptr %t3, ptr %t4)
  br i1 %t5, label %L3, label %L1
L3:
  ret i1 true
L1:
  ret i1 false
}

$"??8Member@N@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUGuid@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8@YA_NAEBUGuid@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UGuid@@@@YA_NAEBU?$Many@UGuid@@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUGuid@@0@Z"(ptr %t1, ptr %t0)
  ret i1 %t2
}

$"??$?8UGuid@@@@YA_NAEBU?$Many@UGuid@@@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8H@@YA_NAEBU?$Many@H@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8H@@YA_NAEBU?$Many@H@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

