Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379B5606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh8Qrw1F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KdlPUcB5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdd3y-0004R9-Ho; Tue, 15 Dec 2026 19:40:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3u-0004H8-Cr
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:40:06 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3s-0004Z1-1T
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:40:05 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHW9d3169260
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:40:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=7F+yBwZpZyy
 71yMtlWF5Qxqhq3xIRY4EGcouJgCN9jY=; b=Jh8Qrw1Ffom6GNyUd0KIMII/w0y
 sKNYH6QlDqtyzBengK3KvdPE2d/ZqWHotn2VNZK+aXeN6lSjTekkJGJQ9AzO7uyg
 4gyKmQn5XEiaiHhIz70gQdDpqGtjazeOyZ8M60DetkEdtpgNMdVHbyxC8S0AYqUN
 WmX4ILW6OFYC5+NCzEIWvhVtHtN2+gu3zVwH+5FatmJ0QvGz0L7iSmm48KJmnkPa
 2jSBd4fMAEq0GyC2S1yhxk0JJmE9WAfFByzkVK1FzMHYj/r0mMRG+O32izE+hAvI
 eJ9W8TrGHidtKkv+o4b4CHzjj6hrNwjYNl6FdIEJ4o51LxPJ4EUewCOn5xg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yya9yd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:40:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5383d650f2dso22830341cf.0
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 16:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381602; x=1797986402; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7F+yBwZpZyy71yMtlWF5Qxqhq3xIRY4EGcouJgCN9jY=;
 b=KdlPUcB5t1a1ekVOwyyTQYsbRalLRO4meDXLj0IqWChlCwznNBK7WjTzUNHf75czk7
 upESy7dEyt7w9MrX4mFMUe+jsV7I4hXCe2nPy8H8LnEy87kZDzXKw9QweN5JHup4hczm
 J1kUrShxmyLb0pCdt/bpvSINw1PcIDx1e1YEKgLA66v87uEvCOYjKKqGrG2Vb+sw9S3N
 4tuf5t9vM2ew/ajMBzL3GLZ+VPtnyHnfyzc5T2Rr2UtSFebCuANGQ9aMYqAHc0WckrlH
 AangNqB6Gq1tiNE7kToRVFjGtEsIRnQ2RP6unifj+JlHR44/x9ehvaTX+CWP4jBnHSqh
 1SPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381602; x=1797986402;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7F+yBwZpZyy71yMtlWF5Qxqhq3xIRY4EGcouJgCN9jY=;
 b=XTDUivarZIGoqxdtqRGHimhl/kvW9UvH7NL8EP6LWImSS20Q/RH+vZ79LwtpoxaBJM
 d7eDDK4SLQChBZz/i0tA6rXUFAEioC8KJ1vk36PSyXTs8oDmTjCVbUrq3/SE2RPA7rg2
 4xp+x4OBvp5UCv05ioYP5WGrlk/67y88S6tgwWLQrVujfeTViJFADlm5SMnWj65JXYMW
 S58ShE6rN0Pwr4zHGylStdV+mDljUzdGQXYE6AutzQ9fpqo+YyMGFTGENWNGJFTJaTs1
 xOAoNgN4ArJud/thr1M3FY/yYbTmq5UmjL2vCuxndSV929MMTllIPhePDnFudULJGZ0m
 jXvQ==
X-Gm-Message-State: AB4q+uFADOAcH13Sk9O+MUSL5QR/yxKVJERbi80MsdXwsicaIoG6Lgjz
 dueLntVW+JVkCLF6T5Qxz9bYFKwJmBBLOMN24gO2I1izymY6DYTHQKeEStjJPz8wf2x8BQ3C/rj
 txnYf4e5KdyK1P9uz4BNXFB8rVIJdhUd0v8vMbujA/LIQ3KTx7HLYWKUN+WYor9EQHQ==
X-Gm-Gg: AZFdTZcMIvoKWL5fytFDzQDQ+O+TrbKZExaqykD5WJE3KVbzxrPG55TsdRcy27nxdOU
 qoKK0jm/tvoMf+CjXABDpAeR1fFsDRO2ozy6nr807Sb7dWMWtDngpxm8AecwgZq7yBQoIEnWUIE
 p25Vv+hDFiGK9cYLBzk4R1kWtRbRuODkSmsahH4f80Bu7d1ro/aYgWPEZEnANFQb3Z+LOsA/e+5
 Zo3mL0KFBpoXQLzz0Gg7xLPxD1v7spVmLxFC9PLCwn+XM/UN8SKQitmM09BXo3ZuXzS5q3I4jVS
 J00lytGf1JubP7CMt1m9sFioBrCSs+CnM1AdeH5/EknpVZAzsreIbEk3oS9n3tgDygif9E+qY+v
 Sgu8FpOAIvsFAq83+VK1ZWmnto52jnV/+aRzjghYxQ3/XmxAkivum9I2ZpMO/LNfKfqmh/UpveY
 GorGYgWU3BTltFUCf5YLoueehX4Qv4nk0+FMo2RLRCxA==
X-Received: by 2002:ac8:5984:0:b0:55d:3122:d2d2 with SMTP id
 d75a77b69052e-5603fd77184mr8322571cf.2.1797381601653; 
 Tue, 15 Dec 2026 16:40:01 -0800 (PST)
X-Received: by 2002:ac8:5984:0:b0:55d:3122:d2d2 with SMTP id
 d75a77b69052e-5603fd77184mr8322141cf.2.1797381600964; 
 Tue, 15 Dec 2026 16:40:00 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:40:00 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 07/11] target/riscv/tcg/cpu_helper.c: set write_gva for
 EXCP_BREAKPOINT
Date: Tue, 15 Dec 2026 21:39:30 -0300
Message-ID: <20261216003935.8783-8-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21dde2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=9YwRc9r0Z-DueCZgYIcA:9
 a=a_PwQJl-kcHnX1M80qC6:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: _PWz8UBsYSV84qYaq6B17Rd8GH-agFCr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3lu83/5SLhNA
 KPpMrI46POS9yz9oZwJkfjKG61qXYmu+c9d5Y58YBJmjAsJNq9M1H9IbQt6OJDOvxDFtY3vM+PJ
 IkkGOoXnuCbK+g+jjsj0njQ1S/NUo1GE31z9ivLjfOlbFc1RnhUToaNMeYV//JDl0/+I2DbU0Xh
 kS0qMKZQNQ7GkVrKBB6j6gxeZfp1FVjW+ctQ1UrQ7SY3SwXe48cCBPPu2Om/YCLORbfiZ9mTjZF
 AVM9uNp3grqPocS3E2rag7ivsVE0BwU9QfqpIdQjZFameG7P5fJtpDCxfYwMtLkXKfS6Jc0p4nN
 W9OJr5IyHzqMI2azL//fibh5RVhBW5ZcJS7+WsfNRo9ch5a0M8+Y6yqtyDEAnyswEBAP35i0YiW
 76YkBNtY2CMMOa4YpmkgZr69nYq8ZL0vLwEQj+rI6pWH0UiblDoekHAXor/our7+tFeKcinCadZ
 1WYTeNAbk6ZQFJ5DX8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX2OZ8p4m94iaJ
 rJOSfbOwFrptQPUgN70v0+X1oS/CMppHvyDCFbXPXwYxjeWIHq23oTRdGgpIGeHYDivodu9+Zvi
 NQnPKuuh382VZLcvOvCbmnAqN6dtins=
X-Proofpoint-GUID: _PWz8UBsYSV84qYaq6B17Rd8GH-agFCr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We need to set hstatus.GVA when setting 'tval' with a guest virtual
address.

Fixes: 0099f6053410 ("target/riscv/debug: set tval=pc in breakpoint exceptions")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4813
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c               |  5 ++
 tests/tcg/riscv64/system/meson.build        |  5 ++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S | 84 +++++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 59611e2f93..6c5492fed1 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2275,6 +2275,11 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             tval = env->bins;
             break;
         case RISCV_EXCP_BREAKPOINT:
+            /*
+             * tval is a guest virtual address whenever V=1 since
+             * no translation stage is involved here.
+             */
+            write_gva = env->virt_enabled;
             tval = env->badaddr;
             if (cs->watchpoint_hit) {
                 tval = cs->watchpoint_hit->hitaddr;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index ecf518d279..d14a6871c0 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -196,6 +196,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hstatus-gva-ebreak.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hstatus-gva-ebreak.S b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
new file mode 100644
index 0000000000..69eea6b4ab
--- /dev/null
+++ b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
@@ -0,0 +1,84 @@
+/*
+ * Test that a breakpoint taken from VS-mode into HS-mode sets hstatus.GVA,
+ * since stval holds a guest virtual address (the ebreak pc).
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP_S   (1 << 11)
+#define MSTATUS_MPV     (1 << 39)
+#define HSTATUS_GVA     (1 << 6)
+#define CAUSE_BREAKPOINT 3
+
+	.option	norvc
+	.text
+	.global	_start
+_start:
+	/* Allow lower privilege modes to access all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f	/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	/* Delegate breakpoints from M-mode to HS-mode; hedeleg stays 0. */
+	li	t0, 1 << CAUSE_BREAKPOINT
+	csrw	medeleg, t0
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* mret into VS-mode (MPP=S, MPV=1) at vs_code. */
+	li	t0, MSTATUS_MPP_S | MSTATUS_MPV
+	csrs	mstatus, t0
+	lla	t0, vs_code
+	csrw	mepc, t0
+	mret
+
+vs_code:
+	nop
+vs_ebreak:
+	ebreak
+	j	.
+
+hs_trap:
+	/*
+	 * Use a0 to write distinct error codes based on
+	 * what went wrong.  Makes for a more pleasant time
+	 * trying to find out why the test refuses to pass.
+	 */
+	csrr	t0, scause
+	li	t1, CAUSE_BREAKPOINT
+	li	a0, 1
+	bne	t0, t1, _exit
+
+	csrr	t0, stval
+	lla	t1, vs_ebreak
+	li	a0, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 3
+	beqz	t0, _exit
+
+	li	a0, 0
+
+/* Exit code in a0. */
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


