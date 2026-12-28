target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?walk@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v57 = alloca [16 x i8], align 8
  %v58 = alloca [16 x i8], align 8
  %v59 = alloca [16 x i8], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v57, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 16, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v59, i64 8
  store i32 1, ptr %v57, align 4
  store i32 2, ptr %v58, align 4
  store i32 4, ptr %v59, align 4
  call void @"?link@Node@@QEAAXPEAU1@@Z"(ptr %v57, ptr %v58)
  call void @"?link@Node@@QEAAXPEAU1@@Z"(ptr %v58, ptr %v59)
  call void @"?link@Node@@QEAAXPEAU1@@Z"(ptr %v59, ptr null)
  store i32 0, ptr %v60, align 4
  call void @"?chain@Node@@QEAA?AU?$It@UNode@@$07$0A@$00@@XZ"(ptr %v57, ptr sret([8 x i8]) align 8 %m0)
  call void @"?begin@?$It@UNode@@$07$0A@$00@@QEAA?AU1@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m1)
  call void @"?end@?$It@UNode@@$07$0A@$00@@QEAA?AU1@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m2)
  br label %L1
L1:
  %t3 = call zeroext i1 @"??9?$It@UNode@@$07$0A@$00@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = call ptr @"??D?$It@UNode@@$07$0A@$00@@QEBAPEAUNode@@XZ"(ptr %m1)
  store ptr %t4, ptr %v61, align 8
  %t5 = load ptr, ptr %v61, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v60, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v60, align 4
  br label %L3
L3:
  %t9 = call ptr @"??E?$It@UNode@@$07$0A@$00@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  %t10 = load i32, ptr %v60, align 4
  ret i32 %t10
}

define dso_local i32 @"?over_list@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca i32, align 4
  %v75 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  %t0 = call ptr @"??0Bag@@QEAA@H@Z"(ptr %v72, i32 1)
  %t1 = call ptr @"??0Bag@@QEAA@H@Z"(ptr %v73, i32 10)
  store i32 0, ptr %v74, align 4
  %t2 = call ptr @"??0Bag@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v72)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = call ptr @"??0Bag@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v73)
  store ptr %m0, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t5, ptr %m2, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m1, align 8
  %t7 = load ptr, ptr %m2, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m1, align 8
  store ptr %t9, ptr %v75, align 8
  %t10 = load ptr, ptr %v75, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = load ptr, ptr %v75, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t12, %t15
  %t17 = load i32, ptr %v74, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v74, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m1, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr %t20, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1Bag@@QEAA@XZ"(ptr %t3)
  call void @"??1Bag@@QEAA@XZ"(ptr %m0)
  store i32 1, ptr %m3, align 4
  %t21 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t22, align 4
  store ptr %m3, ptr %m4, align 8
  %t23 = getelementptr inbounds i8, ptr %m3, i64 12
  store ptr %t23, ptr %m5, align 8
  br label %L5
L5:
  %t24 = load ptr, ptr %m4, align 8
  %t25 = load ptr, ptr %m5, align 8
  %t26 = icmp ne ptr %t24, %t25
  br i1 %t26, label %L6, label %L8
L6:
  %t27 = load ptr, ptr %m4, align 8
  %t28 = load i32, ptr %t27, align 4
  store i32 %t28, ptr %v76, align 4
  %t29 = load i32, ptr %v76, align 4
  %t30 = load i32, ptr %v74, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v74, align 4
  br label %L7
L7:
  %t32 = load ptr, ptr %m4, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  store ptr %t33, ptr %m4, align 8
  br label %L5
L8:
  %t34 = load i32, ptr %v74, align 4
  call void @"??1Bag@@QEAA@XZ"(ptr %v73)
  call void @"??1Bag@@QEAA@XZ"(ptr %v72)
  ret i32 %t34
}

define dso_local i32 @"?over_friends@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  store i32 0, ptr %v93, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = call i32 @"?begin@@YA?AUCursor@Range@@AEBU2@@Z"(ptr %m0)
  store i32 %t1, ptr %m1, align 4
  %t2 = call i32 @"?end@@YA?AUCursor@Range@@AEBU2@@Z"(ptr %m0)
  store i32 %t2, ptr %m2, align 4
  br label %L1
L1:
  %t3 = call zeroext i1 @"??9Cursor@Range@@QEBA_NAEBU01@@Z"(ptr %m1, ptr %m2)
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = call i32 @"??DCursor@Range@@QEBAHXZ"(ptr %m1)
  store i32 %t4, ptr %v94, align 4
  %t5 = load i32, ptr %v94, align 4
  %t6 = load i32, ptr %v93, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v93, align 4
  br label %L3
L3:
  %t8 = call ptr @"??ECursor@Range@@QEAAAEAU01@XZ"(ptr %m1)
  br label %L1
L4:
  %t9 = load i32, ptr %v93, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?walk@@YAHXZ"()
  %t1 = call i32 @"?over_list@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?over_friends@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"?link@Node@@QEAAXPEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr %t0, ptr %t2, align 8
  ret void
}

$"?link@Node@@QEAAXPEAU1@@Z" = comdat any

define linkonce_odr dso_local void @"?chain@Node@@QEAA?AU?$It@UNode@@$07$0A@$00@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$It@UNode@@$07$0A@$00@@QEAA@PEAUNode@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?chain@Node@@QEAA?AU?$It@UNode@@$07$0A@$00@@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@?$It@UNode@@$07$0A@$00@@QEAA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 8, i1 false)
  ret void
}

$"?begin@?$It@UNode@@$07$0A@$00@@QEAA?AU1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$It@UNode@@$07$0A@$00@@QEAA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$It@UNode@@$07$0A@$00@@QEAA@XZ"(ptr %ret)
  ret void
}

$"?end@?$It@UNode@@$07$0A@$00@@QEAA?AU1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9?$It@UNode@@$07$0A@$00@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9?$It@UNode@@$07$0A@$00@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??D?$It@UNode@@$07$0A@$00@@QEBAPEAUNode@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??D?$It@UNode@@$07$0A@$00@@QEBAPEAUNode@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??E?$It@UNode@@$07$0A@$00@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 8 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = call ptr @"?get@?$Ptr@UNode@@@@QEBAPEAUNode@@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??E?$It@UNode@@$07$0A@$00@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Bag@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v66, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Bag@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Bag@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v68, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v68, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Bag@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Bag@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Bag@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?begin@@YA?AUCursor@Range@@AEBU2@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"?begin@@YA?AUCursor@Range@@AEBU2@@Z" = comdat any

define linkonce_odr dso_local i32 @"?end@@YA?AUCursor@Range@@AEBU2@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v90, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"?end@@YA?AUCursor@Range@@AEBU2@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Cursor@Range@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v86, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t1, %t3
  ret i1 %t4
}

$"??9Cursor@Range@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DCursor@Range@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??DCursor@Range@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??ECursor@Range@@QEAAAEAU01@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??ECursor@Range@@QEAAAEAU01@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$It@UNode@@$07$0A@$00@@QEAA@PEAUNode@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$It@UNode@@$07$0A@$00@@QEAA@PEAUNode@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$It@UNode@@$07$0A@$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$It@UNode@@$07$0A@$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Ptr@UNode@@@@QEBAPEAUNode@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?get@?$Ptr@UNode@@@@QEBAPEAUNode@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

