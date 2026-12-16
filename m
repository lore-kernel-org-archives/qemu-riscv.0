Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DD0606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEdsp41p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YESUtlz1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdd3r-0004By-7y; Tue, 15 Dec 2026 19:40:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3j-00048p-OV
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:39:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3b-0003KR-0m
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:39:53 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGSix3718086
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:39:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dVT8Sn3fcnH
 j8UeOB3SuwcOuxYpq2YNanrFg3iFK16w=; b=BEdsp41pfx7RY0kMZwTea8hJM9+
 rOPQF2FLKm0hb0bSlPgv3whqcB6SRNrjpTqL9u3J5AoFrKXN7hBHtMFpvS/DUrtR
 cFX+zpXliuCdp/7I+hh8o5vk9C3IrXoqdJvEL8jmeD0oKU3yldXNO8AIGsDu0Qtf
 5qdmbYvqumQtLZNuQCMJ2LPJfwUFlDBM48GkOdpJneo7ss+eGG6dWpWRUbWlpWDO
 Z0xusIikswxVUXDcRSVaaTldFhRxKDfR7ZpcjdII9HxdXgt+JMTiFExbfpjYZhEB
 NkRUTLEOfhaMMKi5FZGXW5tqoOk0/A6DUtVvxIy2yWV5nDnkYkTHNViRrFA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvgxm1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:39:44 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55eac9b7e31so17848561cf.3
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 16:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381584; x=1797986384; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dVT8Sn3fcnHj8UeOB3SuwcOuxYpq2YNanrFg3iFK16w=;
 b=YESUtlz1Sywd7Z1w2jQK/1VMG7p7QYBVcNMljxCUKGSw5pU/cPiaN2MtIfhh7uSvVE
 4yakkgNG7592cVt1WS/PFH8Y5h2/X1wAuePa5k3cts1YeBUo9jC2WJICdr0/0AQBCuWQ
 HBbMx+6q3oR5/7hjsVSBNLPY/ojuq14zWQ9eM6h8iHj2mJZG5lmUSQzueSxKIdn/0xhq
 aEDeMNCBvC6l4krDb3X3REXH+vEpMIINdxYvRhAzCmUIzcDe1St20AQ50h92WS4k/DIP
 Jf5iIEqGOc3oTUBtj1cQPGyrBcABYEIXb8nHW3oUXXG6fXIxwbL396kmsKHrerrlkllH
 Ch5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381584; x=1797986384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dVT8Sn3fcnHj8UeOB3SuwcOuxYpq2YNanrFg3iFK16w=;
 b=X/jtAZqhM3fR63FMpUz7jdnZatdbKEXhoORhlQjBIYz84N0rDiQw2FvnSU91w1/fJ0
 uIQ4IpLJQf7QSTwTmyqomXAAMpBCj9Oz1QZtEUC/4Cw6LN5Bwwzj4Maar4IFwIUcvLI1
 GDDcMueNHFs9GGzlYALQJnrEZRBo8iKdxdWxSEtiPEwpyAAweCKhNgbnBD0Kdyv8AuTH
 p9r6YddegcnuHQSXXzp9xgflEWZPnonyT1EJmVXk7M2vXtjESgWJ3Wn0G6Xb8FuG708M
 mBkq0T6t3KwdJFBTDC5KG2PB3wjXzlNYNiGb7kxul5voKXWREI69u34FMdgGA7duS8fw
 MQBw==
X-Gm-Message-State: AB4q+uHml/C+UjWl/dHFA75lrKYoFkVwDZrvV/6XZGpW0dNd7DqZjn9V
 6hlTjU27dGZPfZ8UnYLTtdKFdmMJAUb+k6fb+XuFzCnS0kHMQhXMBukkAmjJyKDw1AxwVISLmd3
 QEBpcsJ8gsu3Zhia+ZhOmJaMzUMB6xhOvisuZyqnzcMtuHN8uGTR4kf6edQ==
X-Gm-Gg: AZFdTZdlaFTCEYb+QQfzyleGEQRi6jBgadlhywdXHWOUYp69jrrVzgDVVz438PbN7XZ
 ho/WG8scoUyrEw9dg7/3q4udTvd4C75ZZB25KPLP15sI0MGK1EjWq9DpK6Fs+XQ1780tG694Czm
 0ZWl5WNy6O2H/RRfTm1qSfBwzQo9t/wif23owOgj/j5XSstn/kYajD8srNhpkbsKDWWuYHENDL8
 pbsd2Psc1EbVeVv8oTBAOJeikY43F2MeolRepwR2A6664DyruMlBP6Szy9XhbqCri8jpekWdc3c
 SHzENzapBdx+R9sS4HGpfqKXKUARZ5ktbFwW6IzojDVBqoQrd+XaRBM3MbafynGQcflZpUlDOkN
 0Y+gMGlyOcSJ6uNF9/vyd1BWe8/XW6SpJbAau3C1sVk8GHpHyTgj4ZvzCWl7tcHRl3HhRN1/+T7
 1WKzzlcsac3E16yZUk1UD28mxPV2o0NYRabHSC84LCFA==
X-Received: by 2002:a05:622a:251a:b0:536:699d:9a1c with SMTP id
 d75a77b69052e-5603db20aafmr20448011cf.2.1797381583964; 
 Tue, 15 Dec 2026 16:39:43 -0800 (PST)
X-Received: by 2002:a05:622a:251a:b0:536:699d:9a1c with SMTP id
 d75a77b69052e-5603db20aafmr20447761cf.2.1797381583345; 
 Tue, 15 Dec 2026 16:39:43 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:42 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 01/11] target/riscv/csr.c: make htinst writable
Date: Tue, 15 Dec 2026 21:39:24 -0300
Message-ID: <20261216003935.8783-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6WC/M/mQXVXo
 l/JjZ2MEwxEEJp8+8Il++8ukk37SyXsSZYejkmwjL7z8/0egu/DaXDcS0FWb7XRiHx/4LUu+92y
 51ySxWYCqhXt2SojsMeb2883mhBeQVU=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b21ddd0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=oGVVvyaRWdn_zYHP0wkA:9
 a=a_PwQJl-kcHnX1M80qC6:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: NYnWkuneMgL4Sf04GgUw83kC_NMO5oWm
X-Proofpoint-GUID: NYnWkuneMgL4Sf04GgUw83kC_NMO5oWm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX38+kiyj7SHRr
 NtPo2jvrk1UhaQg4w881NWx3HR7b1sXPDUkmj+6VUZVykt8HlsJCxrdMihW34gVrCLPfH6hfRbj
 mIP/Kn6EERygBKcxegfnRhqx2S6gDQZlXTUH9Xr4D7rwiArF0U76uY8u7+i6Z9flhPyEBDUZgp2
 csY+J18VD1HAYXMyAVGAojs/m94vRCF5HnaTcasnK38IgUyrLs8Ckx0w5r4EYXSAJJLKf6a1iME
 EFEOUDEEx5SmdC7Ybw/Ner6XEa6cvMtSTcsnkODyZuLVfJcZil2840f7D2Zt6w2+PgHV4olT2oO
 qLh4zUbS0TTXu+3kfczsS7ZUern37dy99l1CMGBkF4onB5OOdvuHkskDivhYN48/ycJ8lXp8x3R
 HO+0n1l79oO08YbhRlFHciu46XauBHJqtrIAWlbZTJTYKyHMUYc46gLj3X0fjnLgBRVGohimQRw
 /Is1CGHuUGnaNYXkKhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

HTINST is a WARL CSR and we can't just ignore writes to it.  We can
either zero it or accept the written val at face value.

htval and others accept the written val as is, thus we're doing the
same.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to htinst")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
---
 target/riscv/tcg/csr.c               |  1 +
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-htinst-w.S    | 54 ++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index d6a9956dc3..e1cd9afff8 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5403,6 +5403,7 @@ static RISCVException read_htinst(CPURISCVState *env, int csrno,
 static RISCVException write_htinst(CPURISCVState *env, int csrno,
                                    target_ulong val, uintptr_t ra)
 {
+    env->htinst = val;
     return RISCV_EXCP_NONE;
 }
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c6968dc37a..ad12c770f9 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -176,6 +176,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htinst-w.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htinst-w.S b/tests/tcg/riscv64/test-htinst-w.S
new file mode 100644
index 0000000000..c7eb64d0dc
--- /dev/null
+++ b/tests/tcg/riscv64/test-htinst-w.S
@@ -0,0 +1,54 @@
+/*
+ * Test if htinst is writable.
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
+	li	t0, 0x8000
+	csrw	htinst, t0
+	csrr	t1, htinst
+	bne	t0, t1, _fail
+
+	csrw	htinst, x0
+	csrr	t1, htinst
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


