Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A51606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwnP0ozF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NhUpyBd+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRc6-0008AF-9k; Wed, 09 Dec 2026 19:02:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbw-00081O-5y
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:02:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbs-000751-Rc
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:02:11 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9NPZOA2749072
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=w4rivj+Agrh
 ZqufhAHNJ18jr/k/GcWmwdspCelzD7xQ=; b=iwnP0ozFkrGB3VKFM5n+bql2jcz
 5wnvS55YFG1rFh9H0mGd/LJwXIkJQsp2rijiQiK4GtQFc9RE69/rKAX1rtDnROZI
 SNvohGkfr6c3T8/SX/VHj0LBglBUxAJup/ZkBOBYatVJFbBD7Uns6Fsi+Yw3qWi6
 XWosNmeAhjERnikOI041cQ4V1bBalr84aqeU8SsG2Kfijrv9zeP00Sp8RBJnowFK
 1VvP89lWS4L2UsF+CwpN695exqYj0iWRuW2scoEfxHxFleVYW1ZYDXxL9BVde/qS
 9EXeRprp5NVYupoXtGLafpHT4KApN63AB9UQRZp3lHUxLf99/eh7VgMFkhg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b9kxp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:02:05 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921286add9fso1295836d6.3
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860924; x=1797465724; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w4rivj+AgrhZqufhAHNJ18jr/k/GcWmwdspCelzD7xQ=;
 b=NhUpyBd+tB69Z9xPLT209n4WEv8+86QMC641IJBDUjT2lyvoThuFEp9Ga84+opL1ug
 myJLBeTEWtes5FLiWyuPWUknk9nsxRNww/3+S0uz0eKAZItnKAxOSYc474qjOz/2+6T6
 XFlNCe4bcEntyNIQL0t1E6hx3YNLzB9BDnI7jNJgM9HJSU/r7yI4mZglhVYH7XhGtYm5
 C8gVRjjYWeUGVlpF2t67oHnkRtBbqD6+IjaKdh/4wkotMnSeyCwBg0QK39aLAeAANUoT
 yjURuXnvu6s8aALlTUHjWCHumi5NmFKLea1NwcndZmUMEsG+ZBqLYQBVZ3qmSDCEfvxM
 OBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860924; x=1797465724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=w4rivj+AgrhZqufhAHNJ18jr/k/GcWmwdspCelzD7xQ=;
 b=f8r+NaMcDAcEUGL4/Imk8laz52YDvL/STwiucc57EkIl+37hEcvj+g27dL+PpbCBOX
 ONcDD0CdVc3d9fbGi7uyYKkjwILCuH8VNEAb0v6tNbSES1bB3oQGK+a+U6KlpQasg2iO
 o5VGbjJlFb35xO1Kl121HlhBGJeSaQ5ixbx1rf3MVt27L8UdWgMMSnSMu80vbrMHy+uU
 /BvpEyi7DDgYsYvaJHcR5GKLxyRut+jFa2+6gaFzefh37+S26mIaCIRbaRiyoQ/UYe4d
 LAM5+e9ydj7Wpr+Ff3pV4K+r3pAyO/+hTRJmxPAWwEM/g/rC/ic2aZiYMPuD1hIkVbCJ
 /akA==
X-Gm-Message-State: AB4q+uEGpLNNGfApJ7Seq3NKALDMRszL0DgaZdqQVxKvdEStnyPgKeXd
 fSYvk7+a427nsIyBd02wyowXD67jJhI1ge/hOcBvbbdZTEPeAS9aSS/iq9qv9d8KkeHqCAbSW2K
 1SzYoP9zFzATh82q9x/7guiXmwVtMF6k79LYwlumexsprL3t2r0o0IGS7Mg==
X-Gm-Gg: AZFdTZfJ43jz/sPNWU9BZzRCaIW+oe73as46t/l08WM6qTfXVRlxM4HvL61CK+CcIn4
 Wh4XLCnCFrPVHatJNtNkSEPTNVCPuKii5DH0AXdhhUeMHjV459SgpaS1tpR/Uev0bR7dvomy9pc
 svYCVKUBEei87mjOzpRWmwrXfClwwiwjwuPp5TZYD/ygflNoLznYH6R5khacX0Q5EeUHNDpA4Kq
 QHQj6BtW9yRLCDV4O2I4sYvaIsMBZBdoifWQGyIXoYynJOxd8+HqnculGKfgSbOEJ8X4hBDD94y
 pLp+OBHsq/ud6D8UsxXeG5IjZxdqqdm11DOsAk9FkMITfEmYbMJ2xiwBLI3JNN9M3BewQpqIMDF
 FP9NEAY5s5lDYXxoIo496/bTdj0EJ4STrULDptGglTnaxc6aAyWLccHEAbChkvc03mmO6ur17SY
 Oq7z8Mwd59NAk=
X-Received: by 2002:a05:6214:3212:b0:923:d2a4:9f2f with SMTP id
 6a1803df08f44-923d2a4a043mr17981856d6.21.1796860924423; 
 Wed, 09 Dec 2026 16:02:04 -0800 (PST)
X-Received: by 2002:a05:6214:3212:b0:923:d2a4:9f2f with SMTP id
 6a1803df08f44-923d2a4a043mr17981186d6.21.1796860923768; 
 Wed, 09 Dec 2026 16:02:03 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.02.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:02:02 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 12/12] target/riscv: accept zfh and zvfh for fli.h
Date: Wed,  9 Dec 2026 21:01:18 -0300
Message-ID: <20261210000118.1212-13-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX7zJ5g89P4JzZ
 a1Tl134X/BsWHptXr5W+ELb2QQP8hZimxGCA2Z3+AMQY99iLB0L44Hoej1rbKHFzL5EPUPIQqe/
 olp/uwIbJs9t4h8USag2hrA//FRiWDw=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19ebfd cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=Xj61o7I1Ux-rYxCeRoYA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: A_CoUpwHF-57u29855TKzW47FB76q5T4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX9A8QqUxLGZ9I
 iDH49YH/yFw29d7Yu2nsyDqLZR07x5wDKAK5NOvOBTqUdS4C7S/AsONWVPBJWmKv7hyRR80JvN+
 FvHveJxj6LMO9MGVGUjizwF3X4RedCqMKJ0eqd2E9wKv49ggaPe0uBUrqrHSQDNQ06NgC0PCWxm
 a+CuP5YSJ8/KB6CLU1BQHBCdWkNoJ4ctI+FFRcVXEnex05nlgBiyXKIdvRu0wnaHl1IpSmh7wgN
 MxFJ32s4D4ATOwl8nBIbr7z0pitfdCppppg/XLhkMw4VIYrOhrNFlvQoznQw06d/JzGD7nat6FQ
 ktN5luYFphUlIRgJDJJcF2cFFf+haH46Q0aTtWfr0Br/kdAUYtToy4LctyOrUgFD9WJ7/pGs/zZ
 DMf1s9LYezujZ+gTneumGAV2d/LjZeme0HAjgEDK3mOk3RytVI4sECSgLeK68wrhJ3jluHm+n8T
 9iHr8drxdekjNNzdc8A==
X-Proofpoint-ORIG-GUID: A_CoUpwHF-57u29855TKzW47FB76q5T4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

The Unpriv Spec states, for fli.h:

"If the Zfh or Zvfh extension is implemented, FLI.H performs the
analogous operation (...)"

So, in contrast with the rest of Zfa half precision instructions, fli.h
can work with either zfh or zvfh.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4684
Fixes: a47842d16653 ("riscv: Add support for the Zfa extension")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |  6 +-
 tests/tcg/riscv64/system/meson.build          |  5 ++
 tests/tcg/riscv64/test-fli.S                  | 89 +++++++++++++++++++
 3 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S

diff --git a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
index fd7e2daebf..dd66055ad4 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
@@ -131,7 +131,11 @@ static bool trans_fli_h(DisasContext *ctx, arg_fli_h *a)
 {
     REQUIRE_FPU;
     REQUIRE_ZFA(ctx);
-    REQUIRE_ZFH(ctx);
+
+    /* For fli.h we can make it do with either zfh or zvfh.  */
+    if (!ctx->cfg_ptr->ext_zfh && !ctx->cfg_ptr->ext_zvfh) {
+        return false;
+    }
 
     /* Values below are NaN-boxed to avoid a gen_nanbox_h(). */
     static const uint64_t fli_h_table[] = {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index d3cc919e3d..20efa8e110 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -221,6 +221,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-fli.S': {
+    'cflags': cflags + ['-march=rv64gc_zicsr_zfhmin'],
+    'qemu_args': ['-cpu', 'rv64,v=true,zfa=true,zvfh=true,zfh=false', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-fli.S b/tests/tcg/riscv64/test-fli.S
new file mode 100644
index 0000000000..b362c7da98
--- /dev/null
+++ b/tests/tcg/riscv64/test-fli.S
@@ -0,0 +1,89 @@
+/*
+ * fli.h with Zfa and Zvfh but not Zfh. zfa.adoc: "If the Zfh or
+ * Zvfh extension is implemented, FLI.H performs the analogous
+ * operation" (fli.h is listed under Zfa for Zfh or Zvfh).
+ *
+ * Exit codes:
+ *  1 = fli.h raised illegal instruction
+ *  2 = fli.h wrote the wrong value
+ *  0 = success
+ *
+ * Adapted from the attached testcase in:
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4684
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
+	/* mstatus.FS = Initial */
+	li	t0, 0x2000
+	csrs	mstatus, t0
+
+	li	a5, 0
+
+	/* fli.h fa0, 1.0 (rs1 = 16 selects 1.0) */
+	.insn r 0x53, 0, 0x7a, f10, x16, x1
+
+	/* Zfhmin */
+	fmv.x.h a0, fa0
+
+	/* binary16 1.0 */
+	li a1, 0x3c00
+	mv a2, a5
+
+	bnez a2, 1f
+
+	beq a0, a1, 1f
+
+	li a2, 2
+
+1:	slli a0, a2, 16
+	li t2, 0x5555
+	beqz a2, 2f
+	li t2, 0x3333
+
+2:	or a0, a0, t2
+	li t1, 0x100000
+	sw a0, 0(t1)
+
+	j	_exit
+
+trap:
+	/* Record the trap and skip the instruction.  */
+	li a5, 1
+	csrr t1, mepc
+	addi t1, t1, 4
+	csrw mepc, t1
+	mret
+
+/*
+ * Exit code must be in a0 but the original testcase wrote it in
+ * a2. Copy it beforehand.
+ */
+_exit:
+	mv	a0, a2
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+.balign	16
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


