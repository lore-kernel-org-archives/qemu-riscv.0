Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02CC606A338
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CgmFUIQ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpL12Njf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd8wQ-0003qk-CA; Mon, 14 Dec 2026 11:30:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w5-0003dS-Io
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:30:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w3-0006Q8-ES
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:30:01 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB2au2658611
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=D+2tIosnI34
 3Mx7SHVPQ1vKcbnLFafp1NWDcKYZMWHY=; b=CgmFUIQ7R8rQj8mxCqgwNUBvSwG
 yzyBvb2fJ06tJrivOXZgblwCs0eP0wGJfRH7JUN4E3aLkxIV26Wab/CHZqtxgqbA
 LdleTYqWL+h+3SKWbXXzyOCR/OfwIB/0mOyraGsr0kmjCgvvrL5RQDcBK+HRyzzs
 RJA+Y6cm1khzwwAg4lpzleqtmqFZnWZ2D27pKdMxJrdiGDnGb0SOMQc5Zikr7Jli
 k5m+I6syenUHCgh+u6N2wq8Mq9LaEyRdfYBswEFTowJxfvzZLSrUBYmp2PDIEVl4
 /U7OzKaS0muUtUiNYqyV6q5njg/mJ8Sl5nLiRsUgMBrronjubFv/+RXUuSQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw20ph-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so784014785a.2
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 08:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265797; x=1797870597; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D+2tIosnI343Mx7SHVPQ1vKcbnLFafp1NWDcKYZMWHY=;
 b=cpL12Njfhs1fRJfYfj1iPRrwF41y/s1U4RvznoJGLBQroUS231LOlayxsqzCLecl4B
 1+C4/f4VOfzktkTziar3L+agaeVCjCAt726kI8mndbh4VsU7dCteVXRvLPaE6hnIenNd
 i7rM03vdU2v2sQHS9RWPzph+Cx7irUGAUmzVkI9g+2YBU67o9MSiR8CASsqnBXbX8gU+
 S3oDv8GRi06vroETecFoHX/qJ0AG9V6D3F8/jniVEHIzelOAt2ndYkgCUpaSPHuSK+Dp
 rkN+DNLEV2ANpqjuL42xKmqF2J+7ypebdmYxlBDCnUma/JnBgndAbBPrJqr7fzgnYfwT
 D8HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265797; x=1797870597;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D+2tIosnI343Mx7SHVPQ1vKcbnLFafp1NWDcKYZMWHY=;
 b=NfrFxMgVTEPpZOpxnAQ55IuNuzTHWaWvmOwxYrsNTdfDTlEplZtq5jymNCalFySW4p
 ycwEVBmsxJVmSu+iVoxk6/UNZ/0ZakXkEr1tXsTqK/OiAqNIhshk2T7sSbHcK4G3B36o
 8Z73CkG2A+SHW6EtrCL0YNe9faWQi8p2TS3q60Opm6j+EVGVr4YrYH9wD9YvqkvytF0/
 AmsEUCogW+sWWoDhYiR9C0icsh9PoDsSvMDCqftQkqk+lXhIujf9mbYrxrZVTYUBjUQj
 3rcepjx4PdMIRi2XcgPzC2lgdzkh1ce1HabcMbfcMFnN7aWeFAopfhrMN9BH0c2f6ZkV
 ad+w==
X-Gm-Message-State: APuU4Z8yObZULq6oEiMqN2BIiXMoFQORZqBaDGzfPEY0zyYYhIrm7O5S
 OPqA4hT/RUbJU2lf+QIyQrmUGDBYJWlJKVc1v+p9A753Vn4SvsiVTLIKeIe0IVayp84wvScoDpO
 CtYZa84rb6Ry+vezV9MHTbrkUtjSwV+XGhCH4aGJUHa9D1HuUmn3de8IoMA==
X-Gm-Gg: AZFdTZe7QMUftqr3NMpXrxNBpwD00oz2YErgo1wPf0VMkIOc+wohbaGDIhGyUS/0UNX
 JUm3xexiq/GaaWcD9eHJrEWY+AQizERKQmbibsdfPhcCRZVoHCsP9pWAsyduVRx+Ios2R4bQ18/
 wQ/VVQPiSSJz2jU4TdQhcWgev993icDAdBI9MqHRRaSs4lph28n/KmG+bs9bjVHkbBg0AYUhzj+
 oHXXnJfaadoxdL8plOC9e+ghabxMoh8l6xC0Uak2pfsKKqt/iIMrNqlJLAJk5VAZ/X8U3rA17lj
 4Jz0hlLoGy3hkKBLfGfEXlKV1cVvmLLs106Z+JhoUS+1clh2J2+GdeyOsQJivGZx9xT3DgE5awW
 NJ9oytIssi/XnmCzUyEs33czk+cJBS167cXPCsj/ZU395QQ+AYb8wvzIFauhx/kEoMRKALxfOVR
 Itrx9JxcE3vYfpO9O/w1Qv0s+FwF83qzUarzJ5UfCRfA==
X-Received: by 2002:a05:620a:8283:b0:94a:74b2:9a18 with SMTP id
 af79cd13be357-94b00382c4amr957041385a.54.1797265796666; 
 Mon, 14 Dec 2026 08:29:56 -0800 (PST)
X-Received: by 2002:a05:620a:8283:b0:94a:74b2:9a18 with SMTP id
 af79cd13be357-94b00382c4amr957036185a.54.1797265796006; 
 Mon, 14 Dec 2026 08:29:56 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:53 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 10/11] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV
 and friends
Date: Mon, 14 Dec 2026 13:29:22 -0300
Message-ID: <20261214162923.3653-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: RUcdbRqLZ4DxumCjedU7BFmucKYmkZ7n
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b201986 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=-e9U1nnUNZ2kS_uxPggA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: RUcdbRqLZ4DxumCjedU7BFmucKYmkZ7n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX34ZGwMDB1Ndo
 6NGbBIanmmehjO2ESAs2v45cyNetabrX+BXOauF+7RxfnWYftVcqzSSIZlpK3I/xQnVQaY7pOQz
 au4a90yvmzf4He5oqrmSEVuVKD1gMeG4nGdn+usln6hQb+OCv8BmRzpjyj8p5PxseATQmm0VaU1
 JKTGee1Hw3haODPiE3GI50T7NPaVyMpystY0WP3QH9MHLoV0D6dG2Gsj2h7yrMiXApUfZoJOale
 ZYYtCbNUtPtOskQzUzYiefBpCsYanMZodMAAYvZOqLgFrYrEAt6YMmiU74cCLHBPfuWxjH7GCnB
 EY7LTLM6OCZboLS1ExSsgf6fqRJ9GnoeLvqyFiItn9/BKGMNW/oq2rWpt1R3/EoDK82eyM5yifG
 1VB4h3jzjmrBZYp2XDmFrKWhCdIeyu+2rMiR3q7wMp83OfxPlPBM+6WkLuWrQCj7wmtsnJg/7W1
 mRN1Skoq3C+Kl5ScIrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX+xH39cX55r26
 wY2MRmp24neHsqJh5k1Ktd+iAufhBZ02ScfETb/vxAqHgis02xEbE6Bx4/bF8S4RfqE7XSL8sM8
 AeQz8e3xC9gpP0qgd57LldpVcjzBmbY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

We're not honoring henvcfg.ADUE and henvcfg.PBMTE when translating hlv,
hlvx and hsv.  This happens because our check is filtering for V=1 and
these instructions run with V=0.

Remove the env->virt_enabled flag since, for this case, it will allow
these insns to be handled accordingly while not adding any unintended
side effects.

As for the testcase, added this is another case where the bug reproducer
[1] was too harsh to reproduce by hand and I used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4815

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4815
Fixes: 7a6613da99cc ("target/riscv: Add *envcfg.PBMTE related check in address translation")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c             |   9 +-
 tests/tcg/riscv64/system/meson.build      |   5 +
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S | 113 ++++++++++++++++++++++
 3 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index a3af5ecf4d..12d9835618 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1214,7 +1214,14 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     bool adue = svadu ? env->menvcfg & MENVCFG_ADUE : !svade;
     bool svrsw60t59b = riscv_cpu_cfg(env)->ext_svrsw60t59b;
 
-    if (first_stage && two_stage && env->virt_enabled) {
+    /*
+     * We were checking for env->virt_enabled here too but that
+     * would exclude HLV, HLVX and HSV.  These insns run with
+     * V=0 but must go through these checks.  Removing the
+     * virt_enabled check doesn't add any other cases aside from
+     * them so we went for it.
+     */
+    if (first_stage && two_stage) {
         pbmte = pbmte && (env->henvcfg & HENVCFG_PBMTE);
         adue = adue && (env->henvcfg & HENVCFG_ADUE);
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 0ebd7d6fd3..4570708af4 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -216,6 +216,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hlv-henvcfg-adue.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hlv-henvcfg-adue.S b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
new file mode 100644
index 0000000000..14f8b37173
--- /dev/null
+++ b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
@@ -0,0 +1,113 @@
+/*
+ * Test that a HLV instruction executed with V=0 honors henvcfg.ADUE for
+ * its VS-stage translation.
+ *
+ * With menvcfg.ADUE=1 and henvcfg.ADUE=0, the VS-stage must behave as
+ * Svade: a leaf PTE with A=0 raises a load page fault instead of having
+ * its A bit updated by hardware.
+ *
+ * Reduced using Claude Code from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4815.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MENVCFG_ADUE    (1 << 61)
+#define HENVCFG_ADUE    (1 << 61)
+#define HSTATUS_SPVP    (1 << 8)
+#define SATP_SV39       (8 << 60)
+#define CAUSE_LOAD_PAGE_FAULT 13
+
+#define CSR_HENVCFG     0x60a
+
+/* Sv39 gigapage leaf: V | R | W | X, A = D = 0, U = 0. */
+#define PTE_VRWX        0xf
+
+#define VA              0x80000000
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
+	lla	t0, m_trap
+	csrw	mtvec, t0
+
+	/* menvcfg.ADUE=1, henvcfg.ADUE=0. */
+	li	t0, MENVCFG_ADUE
+	csrs	menvcfg, t0
+	li	a0, 1		/* menvcfg.ADUE not settable: no Svadu? */
+	csrr	t1, menvcfg
+	and	t1, t1, t0
+	beqz	t1, _exit
+	li	t0, HENVCFG_ADUE
+	csrc	CSR_HENVCFG, t0
+	li	a0, 2		/* henvcfg.ADUE did not clear */
+	csrr	t1, CSR_HENVCFG
+	and	t1, t1, t0
+	bnez	t1, _exit
+
+	/*
+	 * VS-stage: Sv39, root table with a single 1 GiB identity leaf
+	 * for VA 0x80000000 with A=0. hgatp stays Bare.
+	 */
+	csrw	hgatp, zero
+	lla	t0, vs_root
+	srli	t0, t0, 12
+	li	t1, SATP_SV39
+	or	t0, t0, t1
+	csrw	vsatp, t0
+
+	li	t0, (VA >> 12) << 10	/* PPN of the leaf */
+	ori	t0, t0, PTE_VRWX
+	lla	t1, vs_root
+	sd	t0, 2 * 8(t1)		/* VPN[2] of VA is 2 */
+
+	hfence.gvma
+	hfence.vvma
+
+	/* HLV accesses use the VS privilege level. */
+	li	t0, HSTATUS_SPVP
+	csrs	hstatus, t0
+
+	li	t1, VA
+	li	a0, 3		/* HLV succeeded, expected a page fault */
+	hlv.w	t2, (t1)
+	j	_exit
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, CAUSE_LOAD_PAGE_FAULT
+	li	a0, 4		/* wrong exception cause */
+	bne	t0, t1, _exit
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
+
+	.balign	4096
+vs_root:
+	.space	4096
-- 
2.43.0


