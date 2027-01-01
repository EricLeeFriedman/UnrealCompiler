target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?by@@YAHUR@@@Z"(i64 %a0) {
L0:
  %v104 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  ret i32 %t0
}

define dso_local i32 @"?bq@@YAHAEBUQ@@@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?br@@YAH$$QEAUR@@@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?bl@@YAHAEAUQ@@@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S11@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v112 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v112, align 1
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %v112, ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?by@@YAHUR@@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_S12@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v114 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v114, align 1
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %v114, ptr sret([4 x i8]) align 4 %m0)
  %t0 = call i32 @"?bq@@YAHAEBUQ@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?u_S13@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %v116 = alloca [1 x i8], align 1
  %v118 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v116, align 1
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v116)
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %v118)
  %t1 = load i32, ptr %v118, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S14@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %v119 = alloca [1 x i8], align 1
  %v121 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v119, align 1
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %v119, ptr sret([4 x i8]) align 4 %v121)
  %t0 = load i32, ptr %v121, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S15@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v122 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v122, align 1
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v122)
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S16@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [4 x i8], align 4
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %v125, ptr sret([4 x i8]) align 4 %v126)
  %t0 = load i32, ptr %v126, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S21@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v127 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v127, align 1
  call void @"??$?BUR@@@S2@@QEGBA?AUR@@XZ"(ptr %v127, ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?by@@YAHUR@@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_S22@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v129 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v129, align 1
  call void @"??$?BUQ@@@S2@@QEGBA?AUQ@@XZ"(ptr %v129, ptr sret([4 x i8]) align 4 %m0)
  %t0 = call i32 @"?bq@@YAHAEBUQ@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?u_S23@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %v131 = alloca [1 x i8], align 1
  %v133 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v131, align 1
  %t0 = call ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %v131)
  call void @"??$?BUR@@@S2@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %v133)
  %t1 = load i32, ptr %v133, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S24@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %v134 = alloca [1 x i8], align 1
  %v136 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v134, align 1
  call void @"??$?BUQ@@@S2@@QEGBA?AUQ@@XZ"(ptr %v134, ptr sret([4 x i8]) align 4 %v136)
  %t0 = load i32, ptr %v136, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S25@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v137 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v137, align 1
  %t0 = call ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %v137)
  call void @"??$?BUR@@@S2@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S26@@YAHXZ"() {
L0:
  %v140 = alloca [1 x i8], align 1
  %v141 = alloca [4 x i8], align 4
  call void @"??$?BUQ@@@S2@@QEGBA?AUQ@@XZ"(ptr %v140, ptr sret([4 x i8]) align 4 %v141)
  %t0 = load i32, ptr %v141, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S31@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v142 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v142, align 1
  call void @"??$?BUR@@@S3@@QEAA?AUR@@XZ"(ptr %v142, ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?by@@YAHUR@@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_S32@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v144 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v144, align 1
  call void @"??$?BUQ@@@S3@@QEAA?AUQ@@XZ"(ptr %v144, ptr sret([4 x i8]) align 4 %m0)
  %t0 = call i32 @"?bq@@YAHAEBUQ@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?u_S33@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %v146 = alloca [1 x i8], align 1
  %v148 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v146, align 1
  %t0 = call ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %v146)
  call void @"??$?BUR@@@S3@@QEAA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %v148)
  %t1 = load i32, ptr %v148, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S34@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %v149 = alloca [1 x i8], align 1
  %v151 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v149, align 1
  call void @"??$?BUQ@@@S3@@QEAA?AUQ@@XZ"(ptr %v149, ptr sret([4 x i8]) align 4 %v151)
  %t0 = load i32, ptr %v151, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S35@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v152 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v152, align 1
  %t0 = call ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %v152)
  call void @"??$?BUR@@@S3@@QEAA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S36@@YAHXZ"() {
L0:
  %v155 = alloca [1 x i8], align 1
  %v156 = alloca [4 x i8], align 4
  call void @"??$?BUQ@@@S3@@QEBA?AUQ@@XZ"(ptr %v155, ptr sret([4 x i8]) align 4 %v156)
  %t0 = load i32, ptr %v156, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S71@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v157 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v157, align 1
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %v157, ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?by@@YAHUR@@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_S72@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v159 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v159, align 1
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %v159, ptr sret([4 x i8]) align 4 %m0)
  %t0 = call i32 @"?bq@@YAHAEBUQ@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?u_S73@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %v161 = alloca [1 x i8], align 1
  %v163 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v161, align 1
  %t0 = call ptr @"??$mv@US7@@@@YA$$QEAUS7@@AEAU0@@Z"(ptr %v161)
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %v163)
  %t1 = load i32, ptr %v163, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S74@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %v164 = alloca [1 x i8], align 1
  %v166 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v164, align 1
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %v164, ptr sret([4 x i8]) align 4 %v166)
  %t0 = load i32, ptr %v166, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S75@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v167 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v167, align 1
  %t0 = call ptr @"??$mv@US7@@@@YA$$QEAUS7@@AEAU0@@Z"(ptr %v167)
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_S76@@YAHXZ"() {
L0:
  %v170 = alloca [1 x i8], align 1
  %v171 = alloca [4 x i8], align 4
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %v170, ptr sret([4 x i8]) align 4 %v171)
  %t0 = load i32, ptr %v171, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_S17@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v172 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v172, align 1
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v172)
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = call i32 @"?br@@YAH$$QEAUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?u_S18@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v174 = alloca [1 x i8], align 1
  %v176 = alloca ptr, align 8
  store i8 %a0, ptr %v174, align 1
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v174)
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v176, align 8
  %t1 = load ptr, ptr %v176, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_S27@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v177 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v177, align 1
  %t0 = call ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %v177)
  call void @"??$?BUR@@@S2@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = call i32 @"?br@@YAH$$QEAUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?u_S28@@YAHUS2@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v179 = alloca [1 x i8], align 1
  %v181 = alloca ptr, align 8
  store i8 %a0, ptr %v179, align 1
  %t0 = call ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %v179)
  call void @"??$?BUQ@@@S2@@QEGBA?AUQ@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v181, align 8
  %t1 = load ptr, ptr %v181, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_S37@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v182 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v182, align 1
  %t0 = call ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %v182)
  call void @"??$?BUR@@@S3@@QEAA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = call i32 @"?br@@YAH$$QEAUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?u_S38@@YAHUS3@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v184 = alloca [1 x i8], align 1
  %v186 = alloca ptr, align 8
  store i8 %a0, ptr %v184, align 1
  %t0 = call ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %v184)
  call void @"??$?BUQ@@@S3@@QEAA?AUQ@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v186, align 8
  %t1 = load ptr, ptr %v186, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_S77@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v187 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v187, align 1
  %t0 = call ptr @"??$mv@US7@@@@YA$$QEAUS7@@AEAU0@@Z"(ptr %v187)
  call void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = call i32 @"?br@@YAH$$QEAUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?u_S78@@YAHUS7@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v189 = alloca [1 x i8], align 1
  %v191 = alloca ptr, align 8
  store i8 %a0, ptr %v189, align 1
  %t0 = call ptr @"??$mv@US7@@@@YA$$QEAUS7@@AEAU0@@Z"(ptr %v189)
  call void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v191, align 8
  %t1 = load ptr, ptr %v191, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_S87@@YAHUS8@@@Z"(i8 %a0) {
L0:
  %v192 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v192, align 1
  %t0 = call ptr @"??$mv@US8@@@@YA$$QEAUS8@@AEAU0@@Z"(ptr %v192)
  %t1 = call ptr @"??$?BUR@@@S8@@QEAA$$QEAUR@@XZ"(ptr %t0)
  %t2 = call i32 @"?br@@YAH$$QEAUR@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?u_S88@@YAHUS8@@@Z"(i8 %a0) {
L0:
  %v194 = alloca [1 x i8], align 1
  %v196 = alloca ptr, align 8
  store i8 %a0, ptr %v194, align 1
  %t0 = call ptr @"??$mv@US8@@@@YA$$QEAUS8@@AEAU0@@Z"(ptr %v194)
  %t1 = call ptr @"??$?BUQ@@@S8@@QEAA$$QEAUQ@@XZ"(ptr %t0)
  store ptr %t1, ptr %v196, align 8
  %t2 = load ptr, ptr %v196, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?u_z1@@YAHUS4@@@Z"(i8 %a0) {
L0:
  %v197 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v197, align 1
  %t0 = call ptr @"??$?BUQ@@@S4@@QEAAAEAUQ@@XZ"(ptr %v197)
  %t1 = call i32 @"?bl@@YAHAEAUQ@@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_z2@@YAHUS4@@@Z"(i8 %a0) {
L0:
  %v199 = alloca [1 x i8], align 1
  %v201 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v199, align 1
  %t0 = call ptr @"??$?BUQ@@@S4@@QEAAAEAUQ@@XZ"(ptr %v199)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v201, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v201, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_z3@@YAHUS5@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v202 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v202, align 1
  call void @"??$?BUQ@@@S5@@QEBA?AUQ@@XZ"(ptr %v202, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_z4@@YAHUS5@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v204 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v204, align 1
  call void @"??$?BUR@@@S5@@QEBA?AUR@@XZ"(ptr %v204, ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_z5@@YAHUS6@@@Z"(i8 %a0) {
L0:
  %v206 = alloca [1 x i8], align 1
  %v208 = alloca ptr, align 8
  %v209 = alloca ptr, align 8
  store i8 %a0, ptr %v206, align 1
  %t0 = call ptr @"??$?BUR@@@S6@@QEBAPEAUR@@XZ"(ptr %v206)
  store ptr %t0, ptr %v208, align 8
  %t1 = call ptr @"??$?BH@S6@@QEBAPEAHXZ"(ptr %v206)
  store ptr %t1, ptr %v209, align 8
  %t2 = load ptr, ptr %v208, align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = load ptr, ptr %v209, align 8
  %t5 = icmp eq ptr %t4, null
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 2, %t6
  %t8 = zext i1 %t3 to i32
  %t9 = add nsw i32 %t8, %t7
  ret i32 %t9
}

define dso_local i32 @"?u_z6@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %v210 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v210, align 1
  %t0 = call i32 @"??$?BW4En@@@S1@@QEGBA?AW4En@@XZ"(ptr %v210)
  ret i32 %t0
}

define dso_local i32 @"?u_z7@@YAHUS4@@@Z"(i8 %a0) {
L0:
  %v212 = alloca [1 x i8], align 1
  %v214 = alloca ptr, align 8
  store i8 %a0, ptr %v212, align 1
  %t0 = call ptr @"??$?BH@S4@@QEAAAEAHXZ"(ptr %v212)
  store ptr %t0, ptr %v214, align 8
  %t1 = load ptr, ptr %v214, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 100
  %t1 = mul nsw i32 2, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 3
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v220 = alloca i32, align 4
  store i32 0, ptr %v220, align 4
  %t0 = load i32, ptr %v220, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_k@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v220, align 4
  %t4 = load i32, ptr %v220, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$?BUR@@@S1@@QEGBA?AUR@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 1, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 0, ptr %t0, align 4
  ret void
}

$"??$?BUR@@@S1@@QEGBA?AUR@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  ret void
}

$"??$?BUQ@@@S1@@QEGBA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BUR@@@S2@@QEGBA?AUR@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 1, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 0, ptr %t0, align 4
  ret void
}

$"??$?BUR@@@S2@@QEGBA?AUR@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUQ@@@S2@@QEGBA?AUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  ret void
}

$"??$?BUQ@@@S2@@QEGBA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BUR@@@S3@@QEAA?AUR@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 1, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 0, ptr %t0, align 4
  ret void
}

$"??$?BUR@@@S3@@QEAA?AUR@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUQ@@@S3@@QEAA?AUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  ret void
}

$"??$?BUQ@@@S3@@QEAA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BUQ@@@S3@@QEBA?AUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 3, ptr %ret, align 4
  ret void
}

$"??$?BUQ@@@S3@@QEBA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US7@@@@YA$$QEAUS7@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@US7@@@@YA$$QEAUS7@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US8@@@@YA$$QEAUS8@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@US8@@@@YA$$QEAUS8@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?BUR@@@S8@@QEAA$$QEAUR@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?u@?1???$?BUR@@@S8@@QEAA$$QEAUR@@XZ@4U2@A"
}

$"??$?BUR@@@S8@@QEAA$$QEAUR@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BUQ@@@S8@@QEAA$$QEAUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?u@?1???$?BUQ@@@S8@@QEAA$$QEAUQ@@XZ@4U2@A"
}

$"??$?BUQ@@@S8@@QEAA$$QEAUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BUQ@@@S4@@QEAAAEAUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?u@?1???$?BUQ@@@S4@@QEAAAEAUQ@@XZ@4U2@A"
}

$"??$?BUQ@@@S4@@QEAAAEAUQ@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUQ@@@S5@@QEBA?AUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 6, ptr %ret, align 4
  ret void
}

$"??$?BUQ@@@S5@@QEBA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUR@@@S5@@QEBA?AUR@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 6, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 0, ptr %t0, align 4
  ret void
}

$"??$?BUR@@@S5@@QEBA?AUR@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BUR@@@S6@@QEBAPEAUR@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BUR@@@S6@@QEBAPEAUR@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@S6@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?u@?1???$?BH@S6@@QEBAPEAHXZ@4HA"
}

$"??$?BH@S6@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BW4En@@@S1@@QEGBA?AW4En@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??$?BW4En@@@S1@@QEGBA?AW4En@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@S4@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?u@?1???$?BH@S4@@QEAAAEAHXZ@4HA"
}

$"??$?BH@S4@@QEAAAEAHXZ" = comdat any

$"?u@?1???$?BUR@@@S8@@QEAA$$QEAUR@@XZ@4U2@A" = comdat any

@"?u@?1???$?BUR@@@S8@@QEAA$$QEAUR@@XZ@4U2@A" = linkonce_odr dso_local global [8 x i8] c"\04\00\00\00\00\00\00\00", comdat, align 4

$"?u@?1???$?BUQ@@@S8@@QEAA$$QEAUQ@@XZ@4U2@A" = comdat any

@"?u@?1???$?BUQ@@@S8@@QEAA$$QEAUQ@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"?u@?1???$?BUQ@@@S4@@QEAAAEAUQ@@XZ@4U2@A" = comdat any

@"?u@?1???$?BUQ@@@S4@@QEAAAEAUQ@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"?u@?1???$?BH@S6@@QEBAPEAHXZ@4HA" = comdat any

@"?u@?1???$?BH@S6@@QEBAPEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?u@?1???$?BH@S4@@QEAAAEAHXZ@4HA" = comdat any

@"?u@?1???$?BH@S4@@QEAAAEAHXZ@4HA" = linkonce_odr dso_local global i32 5, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

