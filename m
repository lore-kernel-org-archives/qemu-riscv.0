Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC3606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuiz6v2W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AiU4H3ZM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRbX-0007rc-BR; Wed, 09 Dec 2026 19:01:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbQ-0007qt-NP
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbO-0003Qp-Gp
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:40 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8EVp513212
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Ov8rKHR6SmZ
 twbUGMrMYHghJNhIQrQ85fPphBx2Cozs=; b=fuiz6v2WzAaplMn/N49NqI28mQd
 UPUcjofNtORHd+gS2UUE/TSV/zUmrO4jyFWjozdOerwZtsHC9iE3RCSfY8YXLtvZ
 V6nPCbUAYK6adn7qj6dkX6hDzV4Ahjf7tW4Hz0LwRtWrXu0whRPjLae/WqPO3F/K
 g4nq2l/Ve6f3zs6vEnBwnCxcxcj/gPDPpRYiEjHnNol0qlDbdq1J3JhCCQ7AMGrW
 cR27jpCir3NEZL2GxgCAryqcyi3i1CnJY47scjMvG6Z4Rf4eQrTKZeXH/Zc5Rk/i
 t83VJQimts7/vTRSolcq3Vco7uHrWh9rhFw59CULBsWd0jYk5sGFGav3dRw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k15aw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:37 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-920fb8b9859so42587866d6.2
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860897; x=1797465697; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ov8rKHR6SmZtwbUGMrMYHghJNhIQrQ85fPphBx2Cozs=;
 b=AiU4H3ZM2XStwv/Yn1s/1KR33ZxAYjjdET7uvjY8zF2VsaIrZ0siilVPnf/+mZ4U7x
 +u6rosnlfsdGMfVB8qIoRXGsHMK9VhbjA4EaLhgkL+9Rq9F0rW4bBw0ICzIqks61uR+L
 n+FSE4cYMS6Mug9ZnvaXhdQqeKOtcGcgsKkVQh/7O8DALYYUk49a3OPj9sUo2qJATc6h
 HOM7kT80LbOqcZzgmaHq39BQQ3T/k2ZUfK3rGPpMwzDJGUsu15pNnjANmpnEf8+4V1BV
 ATtTyAOuGmbVEbR4tDBnx5K1z2iL0crmPscALTq7IrQpzn96FMbU0hxuh4teUqtwPCf3
 erZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860897; x=1797465697;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ov8rKHR6SmZtwbUGMrMYHghJNhIQrQ85fPphBx2Cozs=;
 b=z2DzvOqUDHkYKq4LGRkRA/JI+dUlZQANXzoKdQdLyYofTqVush01LOcbypAI8+eQdQ
 OBWAQXb6Pi2yTVRS5nWlMOQmx2cwjyD9e9kN0d2DBfnf60EEldX7LDLf74UlQtZOBjQg
 pDYqOqehP66NE9+n7GFabLd/oa/1r4Kp98dmY2aOB88Nnicb56wS/MfIsbUD0eu9bq7K
 ZHrHlZu9Grm6ANB+P/tnfuSVQODUoF3DqviH6f2HeaAdj25NkdcYUwkNiwEwni1zcEXk
 B/uD8dU6UDIC0zDcxaMe3J0DZ6nIdt390RjI9YGUcjVWAhvnT+b5MMGdjlF/xslp+OPF
 WR+g==
X-Gm-Message-State: AB4q+uFWdEtweqqE7ncgghjnqxsw5DBE7pjOgIOzC0Uy202VE8MTY2D6
 JTY+TsXnxxwh8guUTPmlsVjSSu5kp+K0xwWXMkgdfjHkDWgkFahdR7P1S/EsGB35sO7FRbDJYKt
 y9GdmIf1D9bAAQGufYdvrEu3JHWH/NswnG+GaHLKSIIoxl6xxj7wOqyTwDw==
X-Gm-Gg: AZFdTZfZ+TMw0/bPjd04WZsHstgH5KBSbOEY6oIht7UE4pw7SiSa+MT06yle4ARVJex
 pYMn3uqmbvC2o27l5v2BjKVWrdb14v0b28pUuMKO03LdYJIxHez5jU4Krrv73VNhB3S1wClFRV3
 uSiXZspDTI6pQ5fvb24dPJgsmJIyQgorq2dJi0spBk1dLPswXlE4OPRMNNOlyYys7R6Z9SwkvcK
 /4OVsoe5u5/KUeHEjaQze+7AYazAmPpldBl+Ityl/qYpBGTZM2O9TEIIPoZueYYmrLdFdvLqiXS
 gCTSR8l9BnQW3nn8R/jI6DUuxf+xBGYQdwMwYzeAEIp78Pi3m40fJsbVE2kcBjABw0plXeonfqg
 n6Ta220yhQefYx3cLgYNzCOJGwFJZrZKGTEWxpO2DMGb+WKswJYiCv5unP4GsVGZYXl9z4ziDi5
 tU0DO7Fmqy3Ak=
X-Received: by 2002:a05:6214:5281:b0:921:dd0b:1c with SMTP id
 6a1803df08f44-923c36c1c3bmr68351396d6.36.1796860896466; 
 Wed, 09 Dec 2026 16:01:36 -0800 (PST)
X-Received: by 2002:a05:6214:5281:b0:921:dd0b:1c with SMTP id
 6a1803df08f44-923c36c1c3bmr68350956d6.36.1796860895973; 
 Wed, 09 Dec 2026 16:01:35 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:34 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 04/12] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
Date: Wed,  9 Dec 2026 21:01:10 -0300
Message-ID: <20261210000118.1212-5-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 0C3RECGGhhA_S1wZEyflTCLMgN27kYY6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXxV+KXYA7+XzV
 knxjYrf13gbZlZaavLxO8KGTovTfSi0AKeJcRB92uT+zvNumfWHQz+d/brtz1fhhQXyDxFaBEQi
 0Fj1T+ksABq253XuI1hCQc0A+0aA2xs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX6wCRoHIbZPVT
 E+S2NKE3vgYX8+aEO0EdxAK72nTs6y6g+PT+wt90iyCu38UVVgSLBynUGU2jgWeSCJpozTBfbIG
 Aem/Z93r5YBEstsgG9gfWmJ29LJz/sTM1/n4oFWkeBcamnMSU7JE2n1njSzQLECaFH8r7oljBqq
 DYeQiTcRUHObLylLi6K6hi73idMN+RjnAcyrrtpidK2mnVppRxnbLhe5RmLEtzIqO140bgXgwSB
 jM36VJdIRqe+rDEhKoOWmWwf6+JeE3/uVacJKbyALXKPcSG784GlSjpZ4qMf4OTgLzN7+e0tp7o
 HoIgb4k3eFTitgdeRl4Wwr3jb1lmcsjousihvzGQWCB/DPbbjNsyNipUPB1aRonDOkQbe1G4GUc
 b7f1KlaR5zlDQKq7dQPp9DO8Bo0XVYVEsPzByjK6lT1E1IoLHdu6YKwA2EI07sx/vTCgfnaxIyb
 XthHBmlE69P+sqGtIdg==
X-Proofpoint-ORIG-GUID: 0C3RECGGhhA_S1wZEyflTCLMgN27kYY6
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ebe1 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=jS83-VrMI4d8RT_UKe8A:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
Filter them out right at the start of the function to avoid using these
bits in the address calculation algorithm later on.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/pmp.c                    | 18 +++++-
 tests/tcg/riscv64/system/meson.build      |  5 ++
 tests/tcg/riscv64/test-pmpaddr-reserved.S | 72 +++++++++++++++++++++++
 3 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index cdcdea64d8..b41ba9cc35 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -599,10 +599,26 @@ target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index)
 void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
                        target_ulong val)
 {
-    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
     bool is_next_cfg_tor = false;
     uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
 
+     /*
+      * For RV64, bits 54-63 of the address registers
+      * PMPAADDR(0-63) is a WARL zero field (priv spec,
+      * section "Physical Memory Protection CSRs").
+      *
+      * Similar to what we're doing in pmpaddr_csr_read() we need to
+      * check for TARGET_RISCV64 to avoid compiler warnings with
+      * the target_ulong 'val' being a 32 bit variable.
+      */
+#ifdef TARGET_RISCV64
+    if (riscv_cpu_mxl(env) == MXL_RV64) {
+        val &= PMPADDR_RV64_RWMASK;
+    }
+#endif
+
+    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
+
     if (addr_index < pmp_regions) {
         if (env->pmp_state.pmp[addr_index].addr_reg == val) {
             /* no change */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 44b6994281..3eec2cc6d0 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -186,6 +186,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-pmpaddr-reserved.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S b/tests/tcg/riscv64/test-pmpaddr-reserved.S
new file mode 100644
index 0000000000..d71ec95f4d
--- /dev/null
+++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
@@ -0,0 +1,72 @@
+/*
+ * Test if reserved pmpaddr bits are zero on read and write.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	la	x8, dpage
+
+        /* A=TOR, RWX */
+	li	t0, 0x0f
+	csrw	pmpcfg0, t0
+	srli	x9, x8, 2
+
+	/* Reserved bits [63:54].  */
+	li	t0, 0xffc0000000000000
+	or	x9, x9, t0
+	csrw	pmpaddr0, x9
+
+	csrr	t1, pmpaddr0
+	and	t1, t1, t0
+	bnez	t1, _fail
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
+	.p2align 12
+dpage:
+	.fill 4096, 1, 0x5a
-- 
2.43.0


