Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89233606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E43F4af4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3/Wr0eq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdd4N-0004jm-9w; Tue, 15 Dec 2026 19:40:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd4E-0004Yc-Jr
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:40:28 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd4C-0005vw-Hx
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:40:26 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFN4cnJ1241339
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:40:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Zj6+Lvp+jSA
 zOPGIvhOlqfMBWXJi+SmFZ+X1KuP6REs=; b=E43F4af4N/tKcKhTDRHjSUPNpfz
 brAk6/UAWa7xWeZklUIEFQSKSn7l9Y2zcaiRzuiYKTGx/Ss3qYi3iYX49nlLpbSq
 cWhp4kKIUKZqbmvauQIbon3itRJHcoANn8DmXTKCN51CpPwzr6LoswXUVW9pI8Gj
 //OvkkHQdpP9HgtHmvl6DX533tB7dlJvyPdSvci+l4nWDBn5zyDvI81Vig28yIuj
 MqQdboyZwgsxh9O1ZDZvHMgtWOvyBVdIMLfP8cT5nwxlAN4T5sYVL7TUmniqi8Pj
 o6VOKUw/cmYOV/DvN1B/4K/WIVFBa7Kw2pHqPjpSEMNaCvu0/Xp9dnLw9xQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8t2dq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:40:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5383d650f2dso22831881cf.0
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 16:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381613; x=1797986413; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zj6+Lvp+jSAzOPGIvhOlqfMBWXJi+SmFZ+X1KuP6REs=;
 b=V3/Wr0eq+JV6AudFdfryiydJbPOeIMzamz7L93otb+OUm2GnSpkOTHssN9IA2ktSlU
 ti2sKKgNDz6yZ0u1nmePCtTx/CfWGeLNHLre/fOw4384z7HFcSKFHI216hXAqYrwFAXd
 vdU8EtbZlPilY1rScNJxJzQx9HZxhbKgTez5hZsuVAuGNdFf/C+Y7EvIVCWty8aRCv8p
 DBiwm1PD9THi1OYTCQbbXXlcztpZBtDOZwnYzGrdLuAYPc2uB0pD/44aTzz2v6lcbYPH
 kjQIyvOtuy5+FgbupN1IJKsPuFJhoivuPPw56RJACXb65HQmLWneePo8coRKW+TF3HHJ
 1mBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381613; x=1797986413;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zj6+Lvp+jSAzOPGIvhOlqfMBWXJi+SmFZ+X1KuP6REs=;
 b=mwdKhxcS9sl6rF1nUvWqclVzCK26tXpQmu2Mm66Lh1ojDsmbnhUcAYfsN/e5CgaLo1
 qFZ5TCXeTEgUzQAb/pdZ2KtKDLLTwOT+l+IjeWQoWM2GXAhtmKQpFoP5JBSF1KZ2uxao
 CN11k9LPTLtD9hPEGiYE3Gp8jslpHH+VXcUNA//If2Y3DFsrf3TXXfckZDUVhRkG4TdP
 +BL7mir84W5xktz+wDdlvS6H36g03J4NsUSq6Gij7hQXvK4ippCHgP/KhTaVM72j4uYF
 GhMT6i5mu+4yakJjejHHWLd3nLOwW1LJDroRNHsJvC7fDp0VdcaYsUOFvsz5cycrrzJt
 Ulow==
X-Gm-Message-State: AB4q+uEO73A3KPofk13u/xYGqTNKhLUtL6TuRf5r735hNxOsfaEYsmab
 QHhHJZpTKEh72nFyH7cmkv0m770K5B0N2YFr+KTYYsMbzkMI86kmW2v3HjBguCi5HEDk/EB7m14
 iFrsqNdItzbVmUoSswWmFC/PioP54IFxNH/tGO0HTnyZG8zm+gKhsPsPdxA==
X-Gm-Gg: AZFdTZfLY25LfJz6HwNdqfHN0fcVyGLKcCprZvVzrzSc2+HZKnhEPzAo5o+tg5ENxOc
 IKwBuaUrJ4j8em2FkqOWWKiQQkTu8ipYh2BWxnHQ4u0xYEvuHhiQE6Rekx463qfkcqzlecZOPQt
 UTBdHsrVQeRKIFrlY68l/nTCscdNwd/WiYA4sKeka1XZvMnpep+3wPMh1woxzqylolqiifM5q9/
 NCrQ5sCXv4Q+iW92InFW6BLPfxWtsPg4YPXgC9ayHdEtaY/9YeFZARevDxoXmUBUBSZLrZWr+Hi
 oe/+F4naYRCp+46K2EtirIgd67uQnAbKCb+w8p/KpCHZKa1/XJ4ckpJHJNUav4GGrTrLR3w4QZr
 PKpq1LvY4TrgvZdjAFczz4LfJHs7fzNNQy9xOvGJCEiZmawf2to/EYgxckJzg0HQL8IR7DuAdAj
 TQ1go/mGbLhuZG5n83RYr2BU2vcA+31HgnzweFQ8Y4rA==
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id
 d75a77b69052e-5603fe3a1e1mr7035391cf.24.1797381612613; 
 Tue, 15 Dec 2026 16:40:12 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id
 d75a77b69052e-5603fe3a1e1mr7034891cf.24.1797381611902; 
 Tue, 15 Dec 2026 16:40:11 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.40.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:40:08 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 10/11] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV
 and friends
Date: Tue, 15 Dec 2026 21:39:33 -0300
Message-ID: <20261216003935.8783-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21dded cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=-e9U1nnUNZ2kS_uxPggA:9
 a=dawVfQjAaf238kedN5IG:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: H5ARyYLOeiyFR2rhCNMRdWos7Efe3T9p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9/TWsNcaT+A3
 r2lDw4r+NyRDEeM7BUUCYiGvErC/gSmwsj0bgmrJ3g8tg0K8sHlD1d6uJdfWtv0y4uSL+usp/8p
 GKBPUGO2XlLZ46vhM11kvMP2V0USoQI=
X-Proofpoint-ORIG-GUID: H5ARyYLOeiyFR2rhCNMRdWos7Efe3T9p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXzNSM9LcEjl+l
 6X9RvxHAoakN24dfZzOiGbx/ORi7PnvzvRXACmEpO2GZcOaSIMp9AWreOknl7582X851koRfW7N
 Tkm6dPPrE4k0yCBgffAxKpNg2uruZLt11v5fZooDGBOPKmsNAiqD28YDtaOefQ1jHf57Zu9ZWs+
 OzJkw0ZLpOQ80l4VRQ4Z0CWkhsrszvOvCrV5UWxHd96UTszPExXY2v9Du3aVs0h/S1fJMuBR47Z
 XkBjGsdH5P1nZhL5e/PVHDlE8Hrel/upC2qA8rvmLEVIiwC88KqvipU5JRCQDXeHw910/lg3QHL
 mO2ZoUlYCo/oK/gyJqms0AtcxCsOc3O2SK2sJd39e4PLsySTb228jWhFVRksjHJvR3lEjcYTNwL
 Cdf0/znsa6Mmr+8r46TDxI23yFHFSN01METCFUgvBCcHB1FLNH3rxljvcZkbeNb66Aglv2hGNLt
 4PsIYFLB+1zcZx7AxUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160001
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

We're not honoring henvcfg.ADUE and henvcfg.PBMTE when translating hlv,
hlvx and hsv.  This happens because our check is filtering for V=1 and
these instructions run with V=0.

Remove the env->virt_enabled flag since, for this case, it will allow
these insns to be handled accordingly while not adding any unintended
side effects.

As for the testcase, this is another case where the bug reproducer [1]
was too harsh to reproduce by hand and I used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4815

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4815
Fixes: 7a6613da99cc ("target/riscv: Add *envcfg.PBMTE related check in address translation")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c             |   9 +-
 tests/tcg/riscv64/system/meson.build      |   5 +
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S | 113 ++++++++++++++++++++++
 3 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 9eeacbbf69..44525e113a 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1216,7 +1216,14 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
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
index 0000000000..246be0c01f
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
+ * AI reduced from the reproducer attached to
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


