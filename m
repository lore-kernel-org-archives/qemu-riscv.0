Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43B7606A32F
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I1Yt9tTh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SmdKXBdB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd8w1-0003VQ-PR; Mon, 14 Dec 2026 11:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w0-0003U7-5U
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:56 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vw-0006Mr-Dr
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:55 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB8eM3972105
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Lmq+B6mdcO6
 cDonZqE/i8H6jUtBCvxKrXJn5wAErHuk=; b=I1Yt9tThjoNDS+6PsDoHja31uSS
 UrGXiXV86EqmDBB/RC+APlPqy/PpYO9NphlrpdL4FgYzV0yk14m3b8MAL8/LTNN8
 lwfyKus1nhoHpdbthedKCe2VOZ3FYnpCtRTQ9rU7CmT8TiQhzy7/0m4jL+bmHW7k
 QWHkASdzv5coWRMS1L+MtVRzZ/mpj6GwSxEIEM0aLa6FUOqoN4fUsUgYMdLCFknP
 mSKjuZzf1/gjdLow85bJ0fXa1pd4Yk9LgnztMs9huFPCb9xEb4zysWIEoNVVeLsQ
 xTZKf4T9h6GTTst0SdlJTXWr/TYZuBfwV8WebN1qaHBzwDFc2Asc/iY1U1g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99thc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94960131b4eso36143985a.3
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 08:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265790; x=1797870590; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lmq+B6mdcO6cDonZqE/i8H6jUtBCvxKrXJn5wAErHuk=;
 b=SmdKXBdB2/vwBcE966yT/xBVk7zKBhiLmaki0XIXJZgfzXeFNwoZOCuARcu0TuJ+D1
 YSNENqNn6d9ll4+gp7YpdmNtcZNYVgz9ATSFvOxfecJsgWfHJd6uPGWKyY/fCFKZEN9d
 wvCeCkerTLZ7abrbZlGRebCfPdbm9ABgM9nNhCnlQO0ieOBp/YbqoYptbBCJlp86rya9
 MQY2QTie6rjMtJpS4vfjafs93WNKBkyfdF//Gsf5pDZM0H4fIB3ICRAdOGQhpbXn5xSW
 X5BAKOHxE0oM1SkcDRnPVOOK71G3uFcokLQbMx1KfpzXngqu8SxdObVmVqT2STvTnet/
 bEdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265790; x=1797870590;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lmq+B6mdcO6cDonZqE/i8H6jUtBCvxKrXJn5wAErHuk=;
 b=GfpipjnTCfi+eQuGhd5sxBr6G+/mZVYbVPh7vCgIgtnOZFNDOJrj4YuCwhTMFwNWBu
 n1ay/Hos0yAxV3RhpVcOWs4t8hlWJaYuL9Bt7xwc9raczmGXw7Xybsjvmpk9GAohxe5Z
 CjIw9D+Ss31Ip62osAirmJBMzT1bKXp/ADKJDnBTnswJVC0DAH+1s+bp4qGifIz0d8Vv
 CjF3Kd8ZKO9t3C/fx+V+cPg1QQm9YZ6Qks38+nYbOpp7b3tXJ/kheCZNH5aABUfsPBeT
 dpd0GmVFSa+RwjimHe1JvV8shmfPcc1OVTqgH1X0jTqeP8Fav55V+JPUh6/QaXsw6TFH
 9PaA==
X-Gm-Message-State: APuU4Z+5IlGh5XEQ1lwiLoLaySrSKANlOuV0kfv6r6OhZngf3BfyXjWs
 7CQNm7UA9lJgQ0JHcufjhyEwsOdaWUhFUBXJCAy7ao7cPS2LbZmkV6+V0Ky2ED2V16SvNMYyCKT
 F9Cnd1RTZF/OFl78NHOhHf4REEDlb2oYfkccOD5IO9GLWZ1JqR/OFODVLLQ==
X-Gm-Gg: AZFdTZealGvRklds0klzi5MgQJ6ybfU8oNLKnXZGaCwTsRiloq3Q5UYWLbm0Xd2ZLVg
 w0SLpmAy/JW4LyhQ1w5Ywimy8616jzPF+LZu+s4Mbar+YLSoJTjFUW7zhU5FUBsVX9Jd9cal+0k
 hHh5ptUM3VJ7icWMfvZDjXwtY8nTeU3WwAYGsVKUwwbhCae/fCjljIDY7G4RvXkZnXtc3F80U/c
 bK3OgdBk8bkR3lefh6VWnM5WbM7u+1GpmUAX2Fzn8/qWkZYnjwTY1w2Usyy1VfJgbAdIY0Bqdk6
 HmCrC3E2Ir/nOL3wyy27aRVKvz5ada6JnHrU0Ccl0URyfbCd6AH1dl22WYeQUD9r9v8Rcq1plwy
 JXs5alrvOEcRKOrvJVm6toX0W7vdeZPBGGLQtrUKJ9jKV8YE4SqYUZVJVrtSbY/AHUMoTO3OBU9
 DbIYA17FDkiKccrXIg8rMaWujcVGe+tTEgshLhiS7xXQ==
X-Received: by 2002:a05:620a:4495:b0:93e:7834:3940 with SMTP id
 af79cd13be357-94afde8c1c5mr1299383885a.18.1797265789589; 
 Mon, 14 Dec 2026 08:29:49 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:93e:7834:3940 with SMTP id
 af79cd13be357-94afde8c1c5mr1299377885a.18.1797265788901; 
 Mon, 14 Dec 2026 08:29:48 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:48 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 08/11] target/riscv/tcg: use 'write_gva' to write
 mstatus.GVA
Date: Mon, 14 Dec 2026 13:29:20 -0300
Message-ID: <20261214162923.3653-9-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b20197e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=DjjEVpGfIuWZ0YuBNYoA:9 a=jsIOPlKlvTJSpphC:21
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: B8DL--4jsfE35O66SwyXKCbbYlsfQVfQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXxNpTYeV7CT2g
 Jj2EUkQtmq1NTVKbEI9/c1ggwhqPAGvx/5m1TKzRZ8oWo1fgcuPg4oJ9cyJdQXCcvCioARW4ghw
 iGWoSIpgAmizrb+kHdeKCi9fopbNXyu1myQ4BS57Y8iLLwFb/C6lRYVrMo/u31TGVPlVdtOiJMb
 kaspQjuFf3BVKpcATb11MW0TlS+D3fB8XuUrd3StcsLYS11X9AnQNZn73141tHG7sSTbx2Ao53J
 QsQS6K2UP6TBJisyvJV/ARQIztTQUV0MKN867amiBmGh8Sv8kTB4RDlJJZyT+FXSR+4pkIofmK2
 Xs3J9olM5UbsWr2P6jJylzGn+PchEziISase5oF9UBFSMvXH5+UeZo8alibPsOEJLb70aipOXbV
 UNTD6FtUZBD4nJVutgPa0tRWNmFbpQicZSsVRo1QjHsk8NnlDhF0xuBjQomsJ0bQvALOQkFgRBP
 f8qvKIO9fHwTwyQwdAA==
X-Proofpoint-ORIG-GUID: B8DL--4jsfE35O66SwyXKCbbYlsfQVfQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8xXUHVL8hktz
 0zyYcPXxsIJXKO95y4Wtjh2yUmPQ13I7WElsqbt7NTzLtRMCRunAlTk3dXfl3801PIZIA2i68P1
 mAylqIKZvnmP+ZsYNMf9vV8cJM/VDvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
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

We're doing some things we shouldn't w.r.t mstatus.GVA:

1 - we're setting it if we think GVA needs to be 1 but we're not
  clearing it otherwise.  This causes GVA to retain its value from a
  previous exception;

2 - there are cases where, with M-mode and V=0, we're still writing a
  guest virtual address in tval.  HLV insns are one case where that
  happens.  In the current logic, (env->virt_enabled && tval) is the
  only condition that GVA is set.  We're not considering the 'write_gva'
  flag that, in this case, is being set correctly;

3 - there are other cases where (env->virt_enabled && tval) can be true
  but GVA shouldn't be set.  An example is an illegal insn exception
  taken into VS-mode into M: we're setting "tval = env->bins;" and
  env->virt_enabled will be 'true' but the spec says that, for this
  case, GVA will be zero.  Note that in that same label we're not
  setting 'write_gva'.

Note that 'write_gva' is correct for both (2) and (3).  It seems to
be the case that this flag knows more about mstatus.GVA than the current
existing (env->virt_enabled && tval) check and we should rely on it
instead.

Always write mstatus.GVA with 'write_gva' if we're trapping into M-mode
and we have RVH.  This will ensure that we have the best guess available
about GVA, either clearing it or setting it.

Note: a small comment in 'mtval2' was added to clarify that it is
independent of mstatus.GVA.

Fixes: 9034e90ad995 ("target/riscv: Convert MSTATUS MTL to GVA")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4594
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c                |   8 +-
 tests/tcg/riscv64/system/meson.build         |  10 ++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S     |  91 +++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S | 113 +++++++++++++++++++
 4 files changed, 219 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0d19579fed..0e9a6daba0 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2412,10 +2412,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             }
             env->mstatus = set_field(env->mstatus, MSTATUS_MPV,
                                      env->virt_enabled);
-            if (env->virt_enabled && tval) {
-                env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
-            }
+            env->mstatus = set_field(env->mstatus, MSTATUS_GVA, write_gva);
 
+            /*
+             * Note that mtval2 can be set even if mstatus.GVA is zero
+             * (e.g. double trap exceptions) so this is fine.
+             */
             mtval2 = get_guest_phys_fault_addr(env, async, cause);
 
             /* Trapping to M mode, virt is disabled */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index d14a6871c0..c3b9d8a868 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -201,6 +201,16 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-mstatus-gva-hlv.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
+
+  'test-mstatus-gva-illegal.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-mstatus-gva-hlv.S b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
new file mode 100644
index 0000000000..f5fbe7df7f
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
@@ -0,0 +1,91 @@
+/*
+ * Test that a hlv fault will set mstatus.GVA.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_GVA                             (1 << 38)
+#define RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT      21
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	/*
+	 * hlv accesses are done with the effective privilege of the
+	 * guest, so PMP applies even in M-mode.  Allow all memory.
+	 */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	/* NAPOT, RWX.  */
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	lla	t0, trap
+	csrw mtvec, t0
+
+	/*
+	 * Enable two-stage translation (Sv39x4 in hgatp) pointing to an
+	 * empty (all zeroes) root page table in .data.  Sv39x4 root tables
+	 * are 16KiB and must be 16KiB aligned.
+	 */
+	lla		t0, gstage_root_pt
+	srli		t0, t0, 12
+	/* Mode = 8 (Sv39x4).  */
+	li		t1, 8 << 60
+	or		t0, t0, t1
+	csrw		hgatp, t0
+	hfence.gvma	zero, zero
+
+	/* Set vsatp to Bare, i.e. guest virtual == guest physical.  */
+	csrw		vsatp, zero
+	hfence.vvma	zero, zero
+
+	/* This should trigger a load guest page fault into M-mode. */
+	li      a0, 0x1000
+	hlv.w   a1, (a0)
+
+	/* hlv must fault; reaching this point is an error. */
+	li	a0, 1
+	j	_exit
+
+trap:
+	/* Assert that we got ourselves a load guest-page fault.  */
+	csrr	t0, mcause
+	li	t1, RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT
+	li	a0, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, mstatus
+	li      t1, MSTATUS_GVA
+	and	t0, t0, t1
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
+	.balign	16384
+gstage_root_pt:
+	.space	16384
+
+	.balign	16
+semiargs:
+	.space	16
diff --git a/tests/tcg/riscv64/test-mstatus-gva-illegal.S b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
new file mode 100644
index 0000000000..091443594c
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
@@ -0,0 +1,113 @@
+/*
+ * Test that an illegal instruction from VS mode into M mode
+ * does not set mstatus.GVA.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP		(0b11 << 11)
+#define MSTATUS_MPV		(1 << 39)
+#define MSTATUS_GVA		(1 << 38)
+#define RISCV_EXCP_ILLEGAL_INST	2
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* All traps go to M-mode.  */
+	csrw	medeleg, zero
+
+	/*
+	 * We need to set PMP to avoid that 'mret' to lower priv
+	 * cause an insn access fault ...
+	 */
+	li      t0, -1
+	csrw    pmpaddr0, t0
+	/* NAPOT, RWX */
+	li	t0, 0x1F
+	csrw	pmpcfg0, t0
+
+	/*
+	 * Set mstatus to drop into VS-mode:
+	 * - MPP (12:11) = 01 (S-mode)
+	 * - MPV (39) = 1 (V mode enabled)
+	 */
+	li	t1, MSTATUS_MPP | MSTATUS_MPV
+	csrc	mstatus, t1
+	li	t1, (1 << 11) | MSTATUS_MPV
+	csrs	mstatus, t1
+
+	lla	t0, vs_mode
+	csrw    mepc, t0
+	mret
+
+vs_mode:
+	/*
+	 * This should always throw an illegal insn excp
+	 * if we're not on machine mode.  In other words,
+	 * we'll go to 'trap'.
+	 */
+	csrr	t0, mstatus
+
+	/* If we're here we failed.  */
+	li	a0, 1
+	j	_exit
+
+trap:
+	/* Check for illegal insn cause.  */
+	csrr	t0, mcause
+	li	a0, 2
+	li	t1, RISCV_EXCP_ILLEGAL_INST
+	bne	t0, t1, _exit
+
+	/*
+	 * In theory we could skip checks for MPP and MPV to
+	 * assert we came from VS-mode (what else could happen?).
+	 * Alas, life is hard, writing ASM tests is harder and
+	 * all sorts of weird stuff happens.
+	 */
+	csrr	t0, mstatus
+	li	a0, 3
+	srli	t1, t0, 11
+	andi	t1, t1, 0b11
+	li	t2, 1
+	bne	t1, t2, _exit
+
+	li	a0, 4
+	srli	t1, t0, 39
+	andi	t1, t1, 1
+	li	t2, 1
+	bne	t1, t2, _exit
+
+	/* Finally, check if GVA is zero.  */
+	li	a0, 5
+	li	t1, MSTATUS_GVA
+	and	t1, t1, t0
+	bnez	t1, _exit
+
+	/* We made it.  */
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
+semiargs:
+	.space	16
-- 
2.43.0


