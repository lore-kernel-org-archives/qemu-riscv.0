Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2599606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ll/MNA8Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2E5pdXX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIo6-0002Zu-OE; Wed, 23 Dec 2026 04:38:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo4-0002YT-MN
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:48 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo2-0001Es-MQ
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:48 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pQUY872379
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=9Px178I8jvO
 uO/ZLQ+M3N6IOGNXwrO9HZD15wPYVCgk=; b=ll/MNA8Z9JT1k8UmSk5/LML8Bs+
 XPkCX9j4x/B8X1R45aTnAR+XDQRoVk9jvClCuCILYa1C+ZzE+yGsSZnlsmqes07x
 cLUBJvmjZbR1zxYnuimBoVCn4FTwXZPWymbo477Ir+Wt9AXy7oo56NUANGUN7hPY
 95ub0pPrwTeQdx05iH0/levwSGTQSRzsaiK2DlDtdd7zEWpPMUJIdbEGeR+lJiP6
 pDHgoElszD8Xa83ouL7eXtNJYzt4ic+DNJLk00bekoyCmHbGG07nF/PLUmhO3vKT
 NBQ7ShzEinIvMISSVy+x7mkJTCVz3ko7jgVXWTWlcGmNrAdA+g2dSEOQzMg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3jhw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-953fd87160fso78265385a.3
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018725; x=1798623525; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Px178I8jvOuO/ZLQ+M3N6IOGNXwrO9HZD15wPYVCgk=;
 b=V2E5pdXXum/DF+puaRc0HqIHFGUMJ7pj8rYdv2Z231Z7WcIDdODoT4TLGjA4C8A+ly
 /FNZrK+8oa3KJ0TsdZicYd7fRZ0qF7nXT5HKQ4xhtAOwFiXYRN3CwT5Z8xzM6sXK6Upl
 QXnOQAMn01ywga5k14hb7pmkSWiCdvNTdNKPLZlzuZhfZ0rtQQxTKS7GYCEx4bOb4rtH
 WWsFRTPDxrpqL26NjjbZKyqn1C3c6AHNA4sgd7RPlgSPAVNSRykm6ohDKwMT5mfDya1w
 OOCge/H9/iYxN7k5tbFrPhespI66a79gJDhBXdfnZelcibz00BN/+YrBP/nsFFzvu6fG
 dkgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018725; x=1798623525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9Px178I8jvOuO/ZLQ+M3N6IOGNXwrO9HZD15wPYVCgk=;
 b=ZKnHTXx5zWwTWRBv4u2I+aERtAoV3TgmxZTaydYG2yl8uu+1e7GyLBJE0P4sA52TW3
 ln5x7tCOxnkgB8m+8t+tt59aUNVVST6xBVw1wrlbFLmwf0zcx2tz+/aJCc+oV0pxugfb
 QQpx0U0HYSYVjbxE0OsIpIIs7G92WGqI9V7BAwL+gqCuulWUbhKbWND+Z1xKqlcaNYpj
 /0jj9dZ4c2nmshrntrKeWNRE5O98rKUHh595u8/42bv1cqgUQFKfCb+/Sr5wbnEoBydx
 Andn5ut6e5A1fBi+/EiUq37Sffx/yYprknl6OvvBA7pxitNR9m67/RBEnT+QgcouVyx8
 3/oQ==
X-Gm-Message-State: AB4q+uFuNTew7mIFLb9L2sfcvuOsftK6DfFX3L9ezqKh5Tf/FjzLk/Sr
 r4Qi0Qxqi1+iZY88y/FucKOJdqtfF2KopbYKHHg18C+70OkFE4GpQC9VxDtb00gRt49hfEVhbTx
 7Dby76BGWHH2ercn3fdRn98K192hmdL2CPi9hySAV91ATlD+VjV8bHM+M4g==
X-Gm-Gg: AZFdTZeRzdbyJ1a3pxMeRLOgd9VrNOCx+J9erlTEExQTdBO1TFi+WTgWwl9bHN3UoyT
 9X7EbDLpsMkZjVHBjYwALwmaGWntAdII5cQoNT1pJrsIjjeV+Wc8o8elYXap6xIjzF7JIzmf+Xe
 pJM4Kbi99L+3UJHj4rPNx5gHZjbP020MFCChOuH8OupX/jTEHs/mlhGIVTWMyv5Ncex8l5MtV9k
 jeZ0AL2OVW3Tg2y26hjO1yKZP0Ybd7ba7aZjicmXEN/HXxtOLjuy+rnthduW1Ri0Gli0/lWRn/D
 53AlbrS2TU/zjMH5NnsG4Mn8R0XrwKf7OMTPSTHhjW+7NmgreYHeeIDQmt8cegKe1FXLkK75bOi
 HXJnvFJx1Bd9Dn1SLCY/GL8QOpO3agQXeny6abOeGkLpsBEMeZdxvat8rcRVyHrKaRu3oTMdy/w
 gu4ksnssF/Jgs60aDOOkM=
X-Received: by 2002:a05:620a:45a8:b0:953:2649:e49f with SMTP id
 af79cd13be357-9562b55492cmr877332585a.19.1798018724979; 
 Wed, 23 Dec 2026 01:38:44 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:953:2649:e49f with SMTP id
 af79cd13be357-9562b55492cmr877329985a.19.1798018724563; 
 Wed, 23 Dec 2026 01:38:44 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:43 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 06/12] target/riscv,
 trans_privileged.c.inc: save opcode in trans_sctrclr()
Date: Wed, 23 Dec 2026 06:38:17 -0300
Message-ID: <20261223093824.55556-7-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b96a5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=wv_vVQYANucDUOjnhWYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 0-Jz4DWwhF_oIfW02PmW3vh3GmOkF9Ff
X-Proofpoint-ORIG-GUID: 0-Jz4DWwhF_oIfW02PmW3vh3GmOkF9Ff
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX1hoFHRQIo8yC
 gPSCUYN5jzf3E5RMNybBlrNCk0AtiXs0zgwgp91j/3PwndKcgPIlFpoCUdcPj2CJD0Bun8jgoX9
 jaFocru/2WMQ4Bu/0NjzU3coQyqFXXo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX3g0IPpIv9JjH
 K76yHGwwOCEOaeiEO28tVMq01T0YLgKeokbz7ZFNv6WYNqGn1fUBoURvawMDPRzcPsHle8i5R8S
 jrC2M3lPXMqpP8W9Nb74npD1lcvKyJH6OQio5qKfH2Ih1rdnliIjswNq5YRjBN5Sb5sTtFUEazH
 uQUmfW1CF7CRhx3N7Ietc7y/5wAaTbeTwfWuzHqTqW5uN+SbGS5I7ucYPfDTlYjS/HTwwLFStVH
 OsHAQKaOYBpC49T7QqgavJYtwiOVafVuEQlru7Du7OKk3CrbKIg90mrhWXIcY56qh2pJdVt5mnY
 4UZ5EfXX2MU6PtdrkqdRRZTR1QKl+lQgrSKZ1z8oJfWdyAUkkANpRcDY0lQdavNK8sD6MrGVQlN
 341jdG//hoAk2md6CLYvsdAT0Jy42/mkGkiT+nLrMoe8+vOfvHG9SIt6sZcMdqud1MuxYrI1843
 4h87rb9edvoULSvTyHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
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

We're missing a decode_save_opc() call in trans_sctrclr() and any
exceptions that the insn might throw will have mtval/stval cleared.

The gitlab entry mentions a "SsstrictS_IllegalInstr-2040.S" test but,
as of this writing, there's no attachment in the link.  The regression
test was AI generated based on what was available in the bug
description.

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4200
Fixes: 9e69e760fdc3  ("target/riscv: Add CTR sctrclr instruction.")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 .../tcg/insn_trans/trans_privileged.c.inc     |   1 +
 tests/tcg/riscv64/system/meson.build          |   5 +
 tests/tcg/riscv64/test-sctrclr-stateen.S      | 100 ++++++++++++++++++
 3 files changed, 106 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-sctrclr-stateen.S

diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
index e22df6fbe7..de629c45fb 100644
--- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
@@ -85,6 +85,7 @@ static bool trans_sctrclr(DisasContext *ctx, arg_sctrclr *a)
 {
 #ifndef CONFIG_USER_ONLY
     if (ctx->cfg_ptr->ext_smctr || ctx->cfg_ptr->ext_ssctr) {
+        decode_save_opc(ctx, 0);
         gen_helper_ctr_clear(tcg_env);
         return true;
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 5afdfd3990..df7346ef77 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -236,6 +236,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-sctrclr-stateen.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-sctrclr-stateen.S b/tests/tcg/riscv64/test-sctrclr-stateen.S
new file mode 100644
index 0000000000..70ac2553b8
--- /dev/null
+++ b/tests/tcg/riscv64/test-sctrclr-stateen.S
@@ -0,0 +1,100 @@
+/*
+ * Test that sctrclr executed in S-mode with mstateen0.CTR = 0 raises an
+ * illegal instruction exception and writes the instruction encoding
+ * (0x10400073) to stval.
+ *
+ * The exit code is 0 on success, otherwise the number of the failing check.
+ *
+ * Reduced from the issue described in
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4200.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATEEN0       0x30c
+#define STATEEN0_SE0    (1 << 63)
+
+	.option	norvc
+
+	.text
+	.global	_start
+_start:
+	/* Unexpected traps to M-mode fail the test. */
+	lla	t0, machine_trap
+	csrw	mtvec, t0
+
+	/* Delegate illegal-instruction exceptions to S-mode. */
+	li	t0, 1 << 2
+	csrs	medeleg, t0
+
+	lla	t0, supervisor_trap
+	csrw	stvec, t0
+
+	/* Give S-mode read, write and execute access to all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0xf
+	csrw	pmpcfg0, t0
+
+	/* mstateen0: SE0 set, CTR clear. */
+	li	t0, STATEEN0_SE0
+	csrw	MSTATEEN0, t0
+
+	/* Select S-mode for mret. */
+	li	t0, 3 << 11
+	csrc	mstatus, t0
+	li	t0, 1 << 11
+	csrs	mstatus, t0
+
+	lla	t0, supervisor_start
+	csrw	mepc, t0
+	mret
+
+supervisor_start:
+	/* sctrclr must trap because mstateen0.CTR is 0. */
+	li	a0, 1
+sctrclr_insn:
+	.word	0x10400073
+	j	_exit
+
+machine_trap:
+	li	a0, 2
+	j	_exit
+
+supervisor_trap:
+	li	a0, 3
+	csrr	t0, scause
+	li	t1, 2
+	bne	t0, t1, _exit
+
+	li	a0, 4
+	csrr	t0, sepc
+	lla	t1, sctrclr_insn
+	bne	t0, t1, _exit
+
+	li	a0, 5
+	csrr	t1, stval
+	li	t2, 0x10400073
+	bne	t1, t2, _exit
+
+	li	a0, 0
+
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+
+	/* Semihosting call sequence. */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.43.0


