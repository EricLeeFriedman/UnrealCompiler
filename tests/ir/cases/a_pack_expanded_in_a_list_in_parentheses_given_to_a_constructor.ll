target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHU?$View@H@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store ptr %a0, ptr %v59, align 8
  store i32 %a1, ptr %v60, align 4
  store i32 0, ptr %v62, align 4
  store i32 0, ptr %v63, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v63, align 4
  %t1 = load ptr, ptr %v59, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v59, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %v63, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v62, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v62, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v63, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v63, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v62, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = load i32, ptr %v60, align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$reg@US@@UU@@@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$reg@US@@UU@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = call i32 @"?id@S@@SAHXZ"()
  store i32 %t0, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  %t2 = call i32 @"?id@U@@SAHXZ"()
  store i32 %t2, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??0?$View@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t6 = load i32, ptr %v65, align 4
  %t7 = call i32 @"?take@@YAHU?$View@H@@H@Z"(ptr %m0, i32 %t6)
  ret i32 %t7
}

$"??$reg@US@@UU@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@S@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?id@S@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@U@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?id@U@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v47, align 8
  %t6 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$View@H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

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

