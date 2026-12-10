target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Vec@$01H@@QEAA@HH@Z"(ptr %v54, i32 1, i32 2)
  call void @"??$shuffle@$00$0A@$01H@@YA?AU?$Vec@$01H@@AEBU0@@Z"(ptr sret([8 x i8]) align 4 %v55, ptr %v54)
  %t1 = load i32, ptr %v55, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v55, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$count_then@DFH@@YAHH@Z"(i32 7)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$Vec@$01H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v34, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Vec@$01H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$shuffle@$00$0A@$01H@@YA?AU?$Vec@$01H@@AEBU0@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call i32 @"??A?$Vec@$01H@@QEBAHH@Z"(ptr %t0, i32 1)
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load ptr, ptr %v45, align 8
  %t4 = call i32 @"??A?$Vec@$01H@@QEBAHH@Z"(ptr %t3, i32 0)
  store i32 %t4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t7 = call ptr @"??0?$Vec@$01H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %ret, ptr %m2)
  ret void
}

$"??$shuffle@$00$0A@$01H@@YA?AU?$Vec@$01H@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_then@DFH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$count_then@DFH@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??A?$Vec@$01H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  br label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"??A?$Vec@$01H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@$01H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t2)
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 2
  store i32 %t8, ptr %t1, align 4
  %t9 = getelementptr inbounds i8, ptr %t1, i64 4
  %t10 = load ptr, ptr %v36, align 8
  %t11 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t10)
  %t12 = sext i32 1 to i64
  %t13 = icmp ugt i64 %t11, %t12
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = load ptr, ptr %v36, align 8
  %t15 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t14)
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 2
  br label %L3
L2:
  br label %L3
L3:
  %t21 = phi i32 [ %t20, %L1 ], [ 0, %L2 ]
  store i32 %t21, ptr %t9, align 4
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Vec@$01H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

