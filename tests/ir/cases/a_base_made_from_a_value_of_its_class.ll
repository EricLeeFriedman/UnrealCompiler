target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3IA" = internal global i32 0, align 4

define dso_local void @"?make_b@@YA?AUB@@H@Z"(ptr sret([32 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  %v29 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = call ptr @"??0B@@QEAA@H@Z"(ptr %v29, i32 %t0, i32 1)
  %t2 = load i32, ptr %v27, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr %v29, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store i32 %t3, ptr %t9, align 4
  ret void
}

define dso_local void @"?make_p@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = call ptr @"??0P@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v99 = alloca [40 x i8], align 8
  %v100 = alloca [40 x i8], align 8
  %v101 = alloca [40 x i8], align 8
  %v102 = alloca [40 x i8], align 8
  %v103 = alloca [40 x i8], align 8
  %v104 = alloca [40 x i8], align 8
  %v105 = alloca [48 x i8], align 8
  %v106 = alloca [48 x i8], align 8
  %v107 = alloca [48 x i8], align 8
  %v108 = alloca [9 x ptr], align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca [8 x i8], align 4
  %v111 = alloca [8 x i8], align 4
  %v112 = alloca [8 x i8], align 4
  %v113 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v99, i32 1)
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %v100, i32 1, i32 1)
  %t2 = call ptr @"??0D@@QEAA@D@Z"(ptr %v101, i8 97, i32 1)
  %t3 = call ptr @"??0D@@QEAA@J@Z"(ptr %v102, i32 1, i32 1)
  %t4 = call ptr @"??0D@@QEAA@AEBUConverts@@@Z"(ptr %v103, ptr %m0, i32 1)
  %t5 = trunc i32 1 to i16
  %t6 = call ptr @"??0D@@QEAA@F@Z"(ptr %v104, i16 %t5, i32 1)
  %t7 = call ptr @"??0E@@QEAA@XZ"(ptr %v105, i32 1)
  %t8 = call ptr @"??0E@@QEAA@H@Z"(ptr %v106, i32 1, i32 1)
  %t9 = call ptr @"??0E@@QEAA@D@Z"(ptr %v107, i8 97, i32 1)
  call void @llvm.memset.p0.i64(ptr align 8 %v108, i8 0, i64 72, i1 false)
  store ptr %v99, ptr %v108, align 8
  %t10 = getelementptr inbounds i8, ptr %v108, i64 8
  store ptr %v100, ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %v108, i64 16
  store ptr %v101, ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %v108, i64 24
  store ptr %v102, ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %v108, i64 32
  store ptr %v103, ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %v108, i64 40
  store ptr %v104, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %v108, i64 48
  store ptr %v105, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %v108, i64 56
  store ptr %v106, ptr %t16, align 8
  %t17 = getelementptr inbounds i8, ptr %v108, i64 64
  store ptr %v107, ptr %t17, align 8
  store ptr %v108, ptr %m1, align 8
  %t18 = getelementptr inbounds i8, ptr %v108, i64 72
  store ptr %t18, ptr %m2, align 8
  br label %L1
L1:
  %t19 = load ptr, ptr %m1, align 8
  %t20 = load ptr, ptr %m2, align 8
  %t21 = icmp ne ptr %t19, %t20
  br i1 %t21, label %L2, label %L4
L2:
  %t22 = load ptr, ptr %m1, align 8
  %t23 = load ptr, ptr %t22, align 8
  store ptr %t23, ptr %v109, align 8
  %t24 = load ptr, ptr %v109, align 8
  %t25 = call i32 @"?whole@@YAHAEAUD@@@Z"(ptr %t24)
  call void @"?note@@YAXH@Z"(i32 %t25)
  br label %L3
L3:
  %t26 = load ptr, ptr %m1, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  store ptr %t27, ptr %m1, align 8
  br label %L1
L4:
  %t28 = getelementptr inbounds i8, ptr %v105, i64 32
  %t29 = load i32, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v106, i64 32
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  %t33 = getelementptr inbounds i8, ptr %v107, i64 32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  call void @"?note@@YAXH@Z"(i32 %t35)
  call void @"??1B@@QEAA@XZ"(ptr %v107)
  %t36 = getelementptr inbounds i8, ptr %v107, i64 40
  call void @"??1V@@QEAA@XZ"(ptr %t36)
  call void @"??1B@@QEAA@XZ"(ptr %v106)
  %t37 = getelementptr inbounds i8, ptr %v106, i64 40
  call void @"??1V@@QEAA@XZ"(ptr %t37)
  call void @"??1B@@QEAA@XZ"(ptr %v105)
  %t38 = getelementptr inbounds i8, ptr %v105, i64 40
  call void @"??1V@@QEAA@XZ"(ptr %t38)
  call void @"??1B@@QEAA@XZ"(ptr %v104)
  %t39 = getelementptr inbounds i8, ptr %v104, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t39)
  call void @"??1B@@QEAA@XZ"(ptr %v103)
  %t40 = getelementptr inbounds i8, ptr %v103, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t40)
  call void @"??1B@@QEAA@XZ"(ptr %v102)
  %t41 = getelementptr inbounds i8, ptr %v102, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t41)
  call void @"??1B@@QEAA@XZ"(ptr %v101)
  %t42 = getelementptr inbounds i8, ptr %v101, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t42)
  call void @"??1B@@QEAA@XZ"(ptr %v100)
  %t43 = getelementptr inbounds i8, ptr %v100, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t43)
  call void @"??1B@@QEAA@XZ"(ptr %v99)
  %t44 = getelementptr inbounds i8, ptr %v99, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t44)
  %t45 = call ptr @"??0Q@@QEAA@XZ"(ptr %v110)
  %t46 = call ptr @"??0Q@@QEAA@H@Z"(ptr %v111, i32 1)
  %t47 = call ptr @"??0Q@@QEAA@D@Z"(ptr %v112, i8 97)
  %t48 = call ptr @"??0Q@@QEAA@J@Z"(ptr %v113, i32 1)
  %t49 = load i32, ptr %v110, align 4
  %t50 = load i32, ptr %v111, align 4
  %t51 = add nsw i32 %t49, %t50
  %t52 = load i32, ptr %v112, align 4
  %t53 = add nsw i32 %t51, %t52
  %t54 = load i32, ptr %v113, align 4
  %t55 = add nsw i32 %t53, %t54
  %t56 = getelementptr inbounds i8, ptr %v110, i64 4
  %t57 = load i8, ptr %t56, align 1
  %t58 = sext i8 %t57 to i32
  %t59 = add nsw i32 %t55, %t58
  %t60 = getelementptr inbounds i8, ptr %v113, i64 4
  %t61 = load i8, ptr %t60, align 1
  %t62 = sext i8 %t61 to i32
  %t63 = add nsw i32 %t59, %t62
  call void @"?note@@YAXH@Z"(i32 %t63)
  %t64 = call ptr @"??0Made@@QEAA@XZ"(ptr %m3)
  %t65 = load i32, ptr %m3, align 4
  call void @"?note@@YAXH@Z"(i32 %t65)
  call void @"??1P@@QEAA@XZ"(ptr %v113)
  call void @"??1P@@QEAA@XZ"(ptr %v112)
  call void @"??1P@@QEAA@XZ"(ptr %v111)
  call void @"??1P@@QEAA@XZ"(ptr %v110)
  %t66 = load i32, ptr @"?seen@@3IA", align 4
  ret i32 %t66
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8B@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %v21, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0B@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v62, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8D@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  call void @"?make_b@@YA?AUB@@H@Z"(ptr sret([32 x i8]) align 8 %m0, i32 2)
  %t4 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @"??1V@@QEAA@XZ"(ptr %t5)
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 24
  store i32 7, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8D@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  %t4 = call ptr @"??0B@@QEAA@H@Z"(ptr %m0, i32 3, i32 1)
  %t5 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @"??1V@@QEAA@XZ"(ptr %t6)
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  store i32 7, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@D@Z"(ptr %this, i8 %a0, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v39 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v39, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8D@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  %t4 = call ptr @"??0B@@QEAA@H@Z"(ptr %m0, i32 4, i32 1)
  %t5 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @"??1V@@QEAA@XZ"(ptr %t6)
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  store i32 7, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0D@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@J@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8D@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  call void @"?make_b@@YA?AUB@@H@Z"(ptr sret([32 x i8]) align 8 %m0, i32 5)
  %t4 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @"??1V@@QEAA@XZ"(ptr %t5)
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 24
  store i32 7, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0D@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBUConverts@@@Z"(ptr %this, ptr %a0, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8D@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  %t4 = load ptr, ptr %v43, align 8
  call void @"??BConverts@@QEBA?AUB@@XZ"(ptr %t4, ptr sret([32 x i8]) align 8 %m0)
  %t5 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @"??1V@@QEAA@XZ"(ptr %t6)
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  store i32 7, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0D@@QEAA@AEBUConverts@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@F@Z"(ptr %this, i16 %a0, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [40 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v45 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v45, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?make@D@@SA?AU1@H@Z"(ptr sret([40 x i8]) align 8 %m0, i32 6)
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0, i32 1)
  br label %L3
L2:
  %t3 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0, i32 0)
  br label %L3
L3:
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@F@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [40 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8E@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  call void @"?make@D@@SA?AU1@H@Z"(ptr sret([40 x i8]) align 8 %m0, i32 8)
  %t4 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t5)
  store ptr @"??_7E@@6B@", ptr %t0, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 32
  store i32 9, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [40 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8E@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  call void @"?make@D@@SA?AU1@H@Z"(ptr sret([40 x i8]) align 8 %m0, i32 8)
  %t4 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0, i32 0)
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 32
  call void @"??1V@@QEAA@XZ"(ptr %t5)
  store ptr @"??_7E@@6B@", ptr %t0, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 32
  store i32 9, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0E@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@D@Z"(ptr %this, i8 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v57, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8E@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  %t4 = trunc i32 1 to i16
  %t5 = call ptr @"??0D@@QEAA@F@Z"(ptr %t0, i16 %t4, i32 0)
  store ptr @"??_7E@@6B@", ptr %t0, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 32
  store i32 9, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0E@@QEAA@D@Z" = comdat any

define internal i32 @"?whole@@YAHAEAUD@@@Z"(ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = load ptr, ptr %v96, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v96, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 24
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v96, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 0
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(ptr %t19)
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?seen@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0P@@QEAA@H@Z"(ptr %m0, i32 1)
  %t2 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0)
  call void @"??1P@@QEAA@XZ"(ptr %m0)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i8 113, ptr %t4, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Q@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?make_p@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 2)
  %t1 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0)
  call void @"??1P@@QEAA@XZ"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i8 113, ptr %t3, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Q@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v77 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v77, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?make_p@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
  %t1 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0)
  call void @"??1P@@QEAA@XZ"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i8 113, ptr %t3, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Q@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Q@@QEAA@H@Z"(ptr %m0, i32 1)
  %t2 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = load i8, ptr %t4, align 1
  store i8 %t5, ptr %t3, align 1
  call void @"??1P@@QEAA@XZ"(ptr %m0)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Q@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Fixed@@QEAA@H@Z"(ptr %t1, i32 5)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Made@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3000
  call void @"?note@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8B@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = load ptr, ptr %v23, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t3, align 4
  br label %L2
L2:
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  %t14 = load ptr, ptr %v23, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 16
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 100
  store i32 %t17, ptr %t13, align 4
  call void @"?note@@YAXH@Z"(i32 2)
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BConverts@@QEBA?AUB@@XZ"(ptr %this, ptr sret([32 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %ret, i32 30, i32 1)
  ret void
}

$"??BConverts@@QEBA?AUB@@XZ" = comdat any

define linkonce_odr dso_local void @"?make@D@@SA?AU1@H@Z"(ptr sret([40 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %v47 = alloca i32, align 4
  %v50 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v47, align 4
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v50, i32 1)
  %t1 = load i32, ptr %v47, align 4
  %t2 = getelementptr inbounds i8, ptr %v50, i64 24
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"?make@D@@SA?AU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 2000
  call void @"?note@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0P@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fixed@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v88, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v88, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Fixed@@QEAA@H@Z" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@D@@UEAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

@"??_7E@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@D@@UEAAHXZ"], comdat, align 8

$"??_7E@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8D@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t1, align 4
  br label %L2
L2:
  %t9 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  store ptr @"??_7D@@6B@", ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %this, i64 24
  %t11 = getelementptr inbounds i8, ptr %other, i64 24
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  store ptr @"??_7D@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0D@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@D@@UEAAHXZ" = comdat any

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

$"??_8D@@7B@" = comdat any

@"??_8D@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 24], comdat, align 4

$"??_8E@@7B@" = comdat any

@"??_8E@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 32], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

