Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033C3606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FoASgJ/k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q24a/70T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRc3-00086r-Dc; Wed, 09 Dec 2026 19:02:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbq-0007zP-M9
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:02:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbk-0004py-1w
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:02:04 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9UEi3135482
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=h6/gyl5HUPT
 dgv0Z3bvEbwFF9uUaHfXgyuh2v/44vjU=; b=FoASgJ/kNl++secrabV1+4INq+b
 GdKe25HEaFmE1Rg25486DQL3HjrZtGpMu5TXeA/OHDV+PkHFavHw+inkhRoKgBJv
 5W7udzVi7KNhQR6/rjREfA4xAbXAq9Ha+wtbqYuM6f+aRVF3YMueteIi3FYZjayY
 OShj0ALMsDjiXnZPiVFKpHoDMr3Et9fblgXjfJjQFT4I0gHKzNtz9F9UF6vJGgDD
 JElY97ft35dWu72FIrzBK48RxHb7Gp3nL1DGX78XIlTE87vA1gHGvFn43Xe8/ORY
 hbl6E/k5hduX3Zp+EIRfuNaHBvJ21Vm3Nr12StuAxeGArvd8NYcaARVj0zg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521hn7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9210bbc04abso29168286d6.2
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860908; x=1797465708; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h6/gyl5HUPTdgv0Z3bvEbwFF9uUaHfXgyuh2v/44vjU=;
 b=Q24a/70TY4rPRFks573Ynxy+d9TQQH8kwSuZTcO9ps1qGbbWP73ln7rA4R+yEZJJvP
 vmAGsJMUaE0+4erQHxXSRp1Tapbg8gW/b3b0+BfZxt/zcQpIzH6FXlNx55oy7sjp/aIA
 EXUSZdsYUqoiZcA3j9gX3YHJ2/xVIyU1CapaYbK2sfSS6zw2FAha3MwM+q8ZMzPqTWrh
 pCd8kogS0qimReH3qiCfPHAYb8CxkGiEcJXtySkxWi9j+qiRoCwrDa09OeTIyvTfs9Rl
 4zwqW3XQ9dcn/+5J9ALqDfUhzEppODOFQTtJv2CrmqFmTN7f0T62IhrTBxhaNhbtryVU
 vFnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860908; x=1797465708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h6/gyl5HUPTdgv0Z3bvEbwFF9uUaHfXgyuh2v/44vjU=;
 b=sOiW4DH407X0JXWpWjWpvNqd19L3YQAAeS5T2TY+9Xm3cIkzCYlPSaKUV4Cj84ahJu
 76jXcrTu4HlO76FVx2dGJS04JcB3euWbQhz9czs8OLTJ2dZ3BPxR24igZNOW9U9N0Jfi
 lfxemkFe0W7KIGHa8g15dvU5zFSoI9/69VMf9QaxWGRZtaXKzdHv43lQzclP9D+HWHdB
 epd6enA8hxHyNd8GSZ3t8Y7pCqbtjIzeBJo1fs+vr2cHOtcIdN2XrcLo882wjevXTsn3
 jlobX2uQ1YqSxWXaW0Qh3I6KyIUZjmtsACFJtR5sfAMUKkx8RojOXZSOCnHGg4Cdlx0T
 ViUA==
X-Gm-Message-State: AB4q+uEJ7TkumsaKQ1dSKrHyHA0Rve0eygkkzsqtHh5i8ejJA1wNaJDb
 zwq/F1JO7vylDoa01KsPNI140QmzqkWj9R95ZxZleBL9cWptX6gUz0shvuJuTi2nak0fLkzs7gz
 hHOl2mrOOOQIhbj5azZsEHReIG0fh4wTWPFE3KJ570sGwyIO1lnnrWbvu7A==
X-Gm-Gg: AZFdTZeMiNjgQ3n+r91zYy9VWFfdIho+4QTCcg2GGqyttlFYkF3C3RYayJE1KeKIwAo
 uXqHmcMFqIdi4L4uCOQpvdgrLW1EYX/nvre7rwu7PxGEYWh2TXN+NTe5uQcWBWe57Atl8IT8ctO
 11eO278UtvuXu5FRY152ge4FrxPJQvmLbBi4tSFxLcIP5IpSgjxCaV4Nhibxn3lGvRuVi/4IAUP
 oO+WZhv2HsojkP8NvpOjWs351BPnPMru5UqQd97KUXl9nIailmNmRCeRdYsWOYAr+XWoYtB1Xn5
 OSNFprKorilqjThtpjpNAZLcxm4GMA4wwmJtjrVdMf1drqxIcoZbnsx5SQFq/I6284x4K/8B7yY
 faFkpTl2FayJioOgD4D3vrmF9nuKKeGp1LTXMDUzyw+KuZ2jTDgmFhxt5DvRf9epQENOsyzk2ox
 7qPQsTyZsDh+g=
X-Received: by 2002:a05:6214:20e2:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923c35e27afmr71739096d6.6.1796860908155; 
 Wed, 09 Dec 2026 16:01:48 -0800 (PST)
X-Received: by 2002:a05:6214:20e2:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923c35e27afmr71738576d6.6.1796860907481; 
 Wed, 09 Dec 2026 16:01:47 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:46 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault outside
 of get_physical_address()
Date: Wed,  9 Dec 2026 21:01:12 -0300
Message-ID: <20261210000118.1212-7-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KjjqQlbnyXhuDY3qO1aQv4fmL08E-ZUX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX+mtMvJk6AyTr
 eFBySjgkn9qW9bit0PPnEPobMOQ84WqALHvRk2irSOfpL47BVoJ25bLkMpgB6rOrld+XIZ3lx6+
 8RqF9wtO6lAn8ikgHBRpFiEaclJ3hVXiSwUecFPFuaGMaU7uDzNgqpueTzbYE+1a+aB16LPSvZ0
 9EGOAZr71NKq4yqPLWKM+Ra/0fzxRbf/mk1SMUfK1ANh2Mydh8q1wlQgCZWAGXX3egkrhQt09tC
 FcmVvXXdbQNZUmNKypF18Puy9uZa6nxnhzZ56QqgeEHLc+JlX4Vua4KUMzjJgIU+MLBNEPIXCIG
 NUyE/OJJK/iYtV/4O1+unOO6ctZJXcPrmNoXfVUs3Wk/ap/JWy+PdAfggmR1unL+Qjmi8Gq5pZ8
 xgYOpDW46bJSTLpAKC34813n0aANfjfdqMctGduTfNjdlqq67sve82Bug/Cgpq0Ys0s4Ixr8mse
 1ufECOkP7R4Ez9Apydw==
X-Proofpoint-ORIG-GUID: KjjqQlbnyXhuDY3qO1aQv4fmL08E-ZUX
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ebed cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=8UK8DiPDI-Qv_SLvwecA:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXyxn5WBrKk0zj
 PN11hfpxcz7d5pcRWkUz7YhJJeBMuYp1BmZU+1pRkjARGpi86LYuH9sJznjQMgDf7AaTpyh0OG7
 X0h67r2qVHb8N3TdGHHbAy3CFUnYZu8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in the second
stage error path.  The issue is that the function does not have enough
info to do so.  get_physical_address() sets guest_phys_addr_fault only
when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for all other
cases.

What we're doing in riscv_cpu_tlb_fill() is setting it again for almost
all second stage errors.  Commit  6c9a34424713 ("target/riscv: do not
set mtval2 for non guest-page faults") attempted to fix it but it fixed
only for PMP errors.  All other errors being thrown by
get_physical_address() are being interpreted as G_STAGE_FAIL errors that
would set mtval2/htval.

Even if we change the existing PMP check for a G_STAGE_FAIL check the
code is still moot: guest_phys_addr_fault is already being set by
get_physical_address() for G_STAGE_FAIL errors, meaning we're just doing
the same thing twice.

Let get_physical_address() be the only place where guest_phys_addr_fault
is set.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c        |   5 --
 tests/tcg/riscv64/system/meson.build |   5 ++
 tests/tcg/riscv64/test-htval-zero.S  | 114 +++++++++++++++++++++++++++
 3 files changed, 119 insertions(+), 5 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-htval-zero.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0689bb731e..7676132ddc 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                  * level exception
                  */
                 first_stage_error = false;
-                if (ret != TRANSLATE_PMP_FAIL) {
-                    env->guest_phys_fault_addr = (im_address |
-                                                  (address &
-                                                   (TARGET_PAGE_SIZE - 1))) >> 2;
-                }
             }
         }
     } else {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 3eec2cc6d0..8f6fcb3fb8 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -191,6 +191,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htval-zero.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htval-zero.S b/tests/tcg/riscv64/test-htval-zero.S
new file mode 100644
index 0000000000..fd1f71e87d
--- /dev/null
+++ b/tests/tcg/riscv64/test-htval-zero.S
@@ -0,0 +1,114 @@
+/*
+ * Test that we're *not* setting htval/mtval2 on G-stage
+ * guest page faults.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define INST_GUEST_PAGE_FAULT	20
+
+#define hstatus_SPV	(1 << 7)
+#define hstatus_SPP	(1 << 8)
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* Allow S-mode access through PMP.  */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	/* NAPOT, RWX.  */
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	/* Delegate faults to medeleg.  */
+	li      t0, (1 << INST_GUEST_PAGE_FAULT)
+	csrs    medeleg, t0
+
+	/*
+	 * Set a mock G-stage translation to an empty root page
+	 * table.  We want it to fault.
+	 */
+	la	t0, gstage_root_pt
+	/* PPN */
+	srli	t0, t0, 12
+	/* Sv39x4 (8) */
+	li	t1, (8 << 60)
+	or	t0, t0, t1
+	csrw	hgatp, t0
+	hfence.gvma
+
+	/* GVA == GPA.  */
+	csrw    vsatp, zero
+
+	/*
+	 * hstatus_SPV so sret enters virt mode V=1
+	 * hstatus_SPP so sret enters VS-mode
+	 */
+	li      t0, hstatus_SPV | hstatus_SPP
+	csrs    hstatus, t0
+
+	lla      t0, vs_payload
+	csrw    sepc, t0
+
+	sret
+
+vs_payload:
+	/* This should trigger a guest-page fault.  */
+	li      t0, 0x0
+	ld      t1, 0(t0)
+
+hs_trap:
+	csrr    s2, htval
+	bnez	s2, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
+	li	a0, 1
+
+# Exit code in a0
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+
+	.balign	64
+cbo_step:
+	.word 0
+buffer:
+	.fill 64, 1, 0xa5
+
+	.balign	16
+semiargs:
+	.space	16
+
+
+# Root G-stage page table (16 KiB aligned for Sv39x4, zero-initialized)
+.section .bss
+	.align 14
+gstage_root_pt:
+	.space 16384
+
-- 
2.43.0


