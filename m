Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1665606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZj9kYpe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZodiP+A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIoR-0002lx-Ve; Wed, 23 Dec 2026 04:39:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoR-0002jA-4T
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:39:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoP-0001HT-AY
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:39:10 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pTmh2160841
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=kx0+dbUUUaD
 Tl7KR/lgSjpV+TND/e7vt6Lnwrbx1IMg=; b=gZj9kYpeWcd2Jte0tCvLxA74Tga
 aUHA2S1GOUGdRe/I2vu1l/QE6rnL53ZXtK9dEYETB2AasuIMSiKInwvSOUnHmzPx
 tGtrE9Z17ZyryIEuOiCs8NnCAhJeao30g0vUMcvxHFFsWlQf5Ijelajgt7u0dcxz
 gf9aQZmjGaTfG9t0JpNXkpgxe0OCqAus3q0URTk1C+gbSFqiBfQIOUMXgDm0lIzL
 ZL3uEsRz7EjwCXaF9Tz9MGsxOZToiwJtd4hfIhQ8ewzX/rVDjTopOetXdUvMmbYq
 aXY0QIgJRxrjHn1YkHbb6pCPSw0HJfnFv39ugFYhvii2WIFrq23Syufo9Mg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8fq1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953c4593a2dso79283385a.0
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018737; x=1798623537; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kx0+dbUUUaDTl7KR/lgSjpV+TND/e7vt6Lnwrbx1IMg=;
 b=WZodiP+AztIVR3CS01yAnU4x/ZzTW+FnGRDDw8XHZbxOw83G35ulj6J+aYyPquQ6JQ
 GLg+spamTdlb52rigtGJAPTnTKJjTF9oXzDn+f+BJDZ6L6U8+JYmi1vuPa6D0HoMAFAb
 gvDtMgtPoxPoZIPbt9zP7vKum7XY82GCGwhAT/jj5t+8kA9OJF7tYVKVLuFrGEDjoPib
 0whzjmevrYtvmFGNwdlmcT/qQr8IAUBx3vD4K5tvKoFJjD+hTjfyBneIcGIXUX2dpOXl
 HK0UYYSxE9SeUbuqjpdGQu2qf6VfHJcjXYWnfnHuy4qSIuEL1DgZAcbRzHBOuHDLPD3A
 xuug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018737; x=1798623537;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kx0+dbUUUaDTl7KR/lgSjpV+TND/e7vt6Lnwrbx1IMg=;
 b=KkkQM2grw4eTE9gA7iEhzah1v0JQKTJIxjUSiG0yunMAT4kEKmVXtLj7zYgxntOwSV
 bNj8Erwh8HozhNi9ATo46R+PldtjrFgesu14fqfEo5wu589x8h/pzMjjXYtPEcDlOM0n
 p/PgdKG7pErlYZteX9x7eTNkMaXgTAtRw3q3PjvIJorISfI4PZYDpGjTpJ4WaoKt7WWS
 e26WiST7iPWknvUyYh32rB2kpsW2EN5XAgKWHvSBqxIqaoFZPiynXQSWog2iG6pld8qn
 QcOffNi4FpcHNvesqFsjkRczJEIODbpJucyqRJ+4yFOgdBiYbmmYpsEAFfWP0dFNToxE
 ZeLw==
X-Gm-Message-State: AB4q+uGgTyKPu/7hocIfTaC3qWuGao7gieNBe2jL826VZcTwt/VawMHE
 gW2mGWxY8QEWvPRaRVsMcMlegqn1xuTZ65QFfdmv3SaoGorp6hMFqevFOc7oHO2pKoOX3qEeI66
 AcW3SmOFNQZp98m0FjOVlkZ42QlsZbnlAAav0Y62fjJf+TtZDaSfzuwzG/g==
X-Gm-Gg: AZFdTZdrSapEgzFyOA8QeNQ6g+o5S6Jews6hga6aN3mMONfMRP/Ii1hWh7mDU/PmXHJ
 RAxyX8cgMxtQsNKTfTMoXJlFFKQI448tCSvgD/wT7te+UTT8GtxXHN39D4ey1wRGPwBxizkPWQh
 WOA6jUSVHrdZynWKzKyySIj0ptChC+ZWO47A7OGYO7p8HD9jDQsoRel0wtS6rTFEFbopKfyIMY2
 f4sHVwsEG7iJDqyUfle5V2xF1UALq8IE8Zl1BmQzt8kErx79zq98Par9aZKnBgoYtDp9+YKhN8W
 zg7SwbO9MTyz16i+bMnX5GSWherZ816MUjT/s/2VQeOorKJZ5jBpADEBrG31mf94ONHP82C6dvV
 YM2Z7GCT1uVnr5YmxawaAYhe+jCvsfDuhUOOUocxjLFz0jfG7h7M+dvq9dLzZ4qj+sCpuCNMQfo
 F0GFtaQF81uY+Bpa8cwDM=
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id
 af79cd13be357-9562b5548f1mr951442385a.27.1798018737356; 
 Wed, 23 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id
 af79cd13be357-9562b5548f1mr951438585a.27.1798018736797; 
 Wed, 23 Dec 2026 01:38:56 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:56 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 11/12] target/riscv: fix mstateen0/hstateen0/mstateen rv32
 masks
Date: Wed, 23 Dec 2026 06:38:22 -0300
Message-ID: <20261223093824.55556-12-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX/wCvkaYsOq+Q
 n+gqeeOojD0TSPnZlbZK6rviq9MoL952d7ThwTo1viDXLnbWrawJo1eiSJ8K3gR6LIev79Mjqcr
 rTA8H5MzXMGlvGvVnPHnlISPLie4hys=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXyrWq9M+iY31c
 n/4DbD6uQuhVEytKs23ZMvcRt5DUvglAehO+1MMc5Q/x2zWxrNRJcUQtifty8HcM5ZnrYPi6mmH
 2sCWv0ZUEbHgkTr5yVj/18o5kP/QO7y4TQHfhnTE5jtkIPbyXIWrB8upKKAKuiSUxKANgyBkR5p
 sKAiTorD0FBaJaaY+x1+a9Dx1oBFek5Yj5orgxSEogrGibu3igwx0uLQ+kkxcE7QIWK+v2DjtfU
 i2QvpRwnOX7zx7YCS7PX2wGSK5ZGhPj5Fs3YVTHGpGLfH35sb1IxUxHWvm/Yrt4pnPB3TmUiWrv
 qH6pfBosD4d2jH83gISIDvTZhQYetvychRAj+xEIo+8W+de65L15Bvw+EukI8z6Gpde/fhPE2kN
 Mdd3xvQqSxWr5lXyBDwdVBacqV1PuqDtBFteTbmNFz+gQnjozJ2ZVQ/oviTIHo9w3aXKmE0FImN
 zoUGuaJ27H7esHCgeqQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b96b2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=RVo9yXnw4VHDGWvViMgA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: bn0gHtvapHBNBlKRNqafeX3puBKoRCz6
X-Proofpoint-GUID: bn0gHtvapHBNBlKRNqafeX3puBKoRCz6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-riscv@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-riscv.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-riscv>
List-Post: <mailto:qemu-riscv@nongnu.org>
List-Help: <mailto:qemu-riscv-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-riscv>,
 <mailto:qemu-riscv-request@nongnu.org?subject=subscribe>
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For mstateen0/hstateen0: SMSTATEEN_STATEEN (63) and SMSTATEEN0_HSENVCFG (62)
are not writable when running rv32: the higher 32 bits are supposed to
be written by mstateen0h/hstateen0h.

And, in regular mstateen with rv32, we cannot write the higher 32 bits since they are
supposed to be written via mstateenh.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4611
Fixes: 3bee0e40106d ("target/riscv: Add smstateen support")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c                       | 14 +++-
 tests/tcg/riscv32/system/meson.build         |  5 ++
 tests/tcg/riscv32/test-mstateenh-hstateenh.S | 74 ++++++++++++++++++++
 3 files changed, 91 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv32/test-mstateenh-hstateenh.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 39014963f5..95769c5057 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3887,6 +3887,11 @@ static RISCVException write_mstateen(CPURISCVState *env, int csrno,
 {
     uint64_t *reg;
 
+    /* Higher 32 bits are written via mstateenh.  */
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        wr_mask &= MAKE_64BIT_MASK(0, 32);
+    }
+
     reg = &env->mstateen[csrno - CSR_MSTATEEN0];
     *reg = (*reg & ~wr_mask) | (new_val & wr_mask);
 
@@ -3896,12 +3901,15 @@ static RISCVException write_mstateen(CPURISCVState *env, int csrno,
 static RISCVException write_mstateen0(CPURISCVState *env, int csrno,
                                       target_ulong new_val, uintptr_t ra)
 {
-    uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+    uint64_t wr_mask = 0;
+
     if (!riscv_has_ext(env, RVF)) {
         wr_mask |= SMSTATEEN0_FCSR;
     }
 
     if (riscv_cpu_mxl(env) == MXL_RV64) {
+        wr_mask |= SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+
         if (riscv_cpu_cfg(env)->ext_smaia ||
             riscv_cpu_cfg(env)->ext_smcsrind) {
             wr_mask |= SMSTATEEN0_SVSLCT;
@@ -4014,13 +4022,15 @@ static RISCVException write_hstateen(CPURISCVState *env, int csrno,
 static RISCVException write_hstateen0(CPURISCVState *env, int csrno,
                                       target_ulong new_val, uintptr_t ra)
 {
-    uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+    uint64_t wr_mask = 0;
 
     if (!riscv_has_ext(env, RVF)) {
         wr_mask |= SMSTATEEN0_FCSR;
     }
 
     if (riscv_cpu_mxl(env) == MXL_RV64) {
+        wr_mask |= SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+
         if (riscv_cpu_cfg(env)->ext_ssaia ||
             riscv_cpu_cfg(env)->ext_sscsrind) {
             wr_mask |= SMSTATEEN0_SVSLCT;
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 44388af101..c51d6c7320 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -57,6 +57,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'rv32,zkr=true', qemu_args],
   },
+
+  'test-mstateenh-hstateenh.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max,smpmpmt=off,pmu-mask=0xfffffff8,smdbltrp=on,ssdbltrp=on', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv32' in emulators
diff --git a/tests/tcg/riscv32/test-mstateenh-hstateenh.S b/tests/tcg/riscv32/test-mstateenh-hstateenh.S
new file mode 100644
index 0000000000..fbaea65000
--- /dev/null
+++ b/tests/tcg/riscv32/test-mstateenh-hstateenh.S
@@ -0,0 +1,74 @@
+/*
+ * Test if we're not clearing upper bits from mstateen0h and
+ * hstateen0h by writing mstateen0/hstateen0.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option	norvc
+
+	.text
+	.global	_start
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* SE0 (bit 63) | ENVCFG (bit 62) */
+	li	t0, 0xc0000000
+	csrw	mstateen0h, t0
+	csrw	hstateen0h, t0
+
+	/* SE0 (bit 63) */
+	li	t2, 0x80000000
+	csrw	mstateen1h, t2
+
+	/* mstateen0/hstateen0 bit 2 (JVT) */
+	li	t1, 4
+	csrs	mstateen0, t1
+	csrs	hstateen0, t1
+
+	/*
+	 * This will wipe out mstateen1h if we're not
+	 * handling the wr_mask for mstateen1 correctly.
+	 */
+	csrs	mstateen1, zero
+
+	csrr	t3, mstateen1
+	csrw	mstateen1, t3
+
+	csrr	s1, mstateen0h
+	csrr	s2, hstateen0h
+	csrr	s3, mstateen1h
+
+	li	a0, 1
+	csrr	s1, mstateen0h
+	bne	s1, t0, _fail
+
+	li	a0, 2
+	csrr	s2, hstateen0h
+	bne	s2, t0, _fail
+
+	li	a0, 3
+	csrr	s3, mstateen1h
+	bne	s3, t2, _fail
+
+	li	a0, 0
+	j	_pass
+
+trap:
+	li	a0, 4
+	j	_fail
+
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
-- 
2.43.0


