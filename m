Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37C7606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0h7VvcP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqpkxgwg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRbY-0007s5-5G; Wed, 09 Dec 2026 19:01:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbN-0007q0-Nd
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbL-0002x8-31
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:37 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9VTc3135513
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=KLC32xtd5yl
 P01Zf3+38wptR4N5v6A+6hzRUBSW/5XM=; b=G0h7VvcPtOCNeG3Um06gruOV6qD
 dbiaLBg9K/XSdRna3pQOh+BfUvGngxmHd1I1SxyhIhF322Ci+ugAxSP99qHfkWd4
 75sSP8B0IdH0yFy41tLrRH+8yWeaQgtEng9Ckd6bmqSmMvuZVltdDB0OwaBUaReI
 192fTv7xFJ6S/yITjqPKTMti9YYPgYVs8W61oYNxxsiyVP4z+Ub+r0BZw4t8UNMs
 6W91235A5vXsucPld4EbnYcgJ0nCh38FRG5xq8LeFq8lJ/BB3GyGqJ9LNVELnLIR
 4Tq0LbphcclZVuwxtVjuOhcx+rFyNg9M/aYw/UOj9AIsRcG7ybLH0BgjqCg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521hm1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495dd0f07eso265733185a.0
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860887; x=1797465687; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KLC32xtd5ylP01Zf3+38wptR4N5v6A+6hzRUBSW/5XM=;
 b=fqpkxgwghW34vSBKGGNk6hqYFrvau52UxVTi81q6hvfWZzqQ4zZKUGEVoNehmD/NLV
 c798YBsq4L+Z2q1GWkaLjV2yrZ2nLGcqpJjgQi34bOtPCSd+M2mJNBSQa7sSpyyUOtwF
 bQ2TI6lhVaewZ4uvfy9Z15O24zJGXOt0LwPDY6XzsnOyK3ZA4L1zK6kRouyOQQyoxJzg
 okKRRxLLTTcG90UcDyZfMJGeEw7nQW6bsMk9MFCya/O+z2kabJUiLCKKr1Y/EvufC759
 mhnBMOutZ0Aon2hdAv/EDTaZBszFmKTR6aGZbdubflltS5Tnhm870LYAuTdc9CZarGo1
 ypSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860887; x=1797465687;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KLC32xtd5ylP01Zf3+38wptR4N5v6A+6hzRUBSW/5XM=;
 b=2KZnHIbKJLQgXjiMWlfu0bMOUlCpsp0ovc5C7rfqlFxwNXw1mLNsCu4eD6z4cplCRR
 nIfEDSdV3md8s+gqvEih9SLPWmeeFfiHmx6+PxrKn8Et+DhUscM643+sIlpY0EzG0BjF
 bXRFJ81bysneKR6qp8dhqvVEv3gm6WmBoyVIIuqpbduuezXSZ9B3YdB506w/XKea6vhf
 HzF3t2SMIqqZDUiABXX2NsInes41dTK5S3e3ce1yG6pgzldcOY6/Mwecs648/NPQOOGz
 NR45TqzZ2gRetB+fLVyURxj3rvzrB6gqFhGDFeuq/Z0eWHSat9Cpc4vl7DabGu6YtqPN
 TLjA==
X-Gm-Message-State: APuU4Z+CGdMbbgqiRY4G7HrJkir95+vWxD22PqHsPFtG89qX1M2p8b2C
 LAbl9p9Shb6pRA1KLqnxqZ5ojjJ4uNiU8Yw+nN5JUXXHmIpnGhVHxp9vQylEyNxMpWV7j/q6u4w
 5hwHAjuULqtFPnfzWmpp9/bCwstYBu/9FuBxzUTlEnZ6jvggv/s9OVtUsdw==
X-Gm-Gg: AZFdTZd06/gkmumeXIZT7MZFvWZbKBUuKtyJ/D/B5w/U2gKASoI1vBPK7+S2f9IXZbM
 rBAyO7cLv2MTkntemsBXOSItLsgEM+2b+QjN7xsBpNT9uGi90Jx+UAM+CCgQEV9F3xCa9ncuLNW
 J5a79QjpBrVkg6mMcB0p3bqwST3WVBIaL6KYi3jfbdIsGh+qoofzhBKcckLq/fnHX4ZcohRoG2r
 lm8yRAFLTAF/f43xwkSDdof0O0fQ/cVj0TuwQH+6oFKs+3aj2vI/MlzXL5jriUx02Qob7XSIzq4
 xUiDnMDD+EUy6kILKVNP0l8q7SJlRra4SBwF5jEaHbNJRRSscqMpacoRAGTISglZq7gnqy093cq
 xtpP8C5VuTG4on1cDM3FbyMkipYJF3JdvHq/kF+iqhdFS97xj//A/hvzWYmvXl9g5/XG7ovdYEu
 Y/KCir8Zl0Neo=
X-Received: by 2002:a05:620a:6609:b0:949:9cf0:bae5 with SMTP id
 af79cd13be357-94ac2e82d42mr823039885a.69.1796860887383; 
 Wed, 09 Dec 2026 16:01:27 -0800 (PST)
X-Received: by 2002:a05:620a:6609:b0:949:9cf0:bae5 with SMTP id
 af79cd13be357-94ac2e82d42mr823031385a.69.1796860886814; 
 Wed, 09 Dec 2026 16:01:26 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:25 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 01/12] target/riscv/csr.c: make htinst writable
Date: Wed,  9 Dec 2026 21:01:07 -0300
Message-ID: <20261210000118.1212-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: R65_W_cXWIEvo0WOzUMdro__yh0eoYQu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX3l34Hps792mQ
 wPQFpgxyFylxSBUM6iFEZhlq2TF4h8ADYTHMifoxtq+v7IGF5Q0pKUjTXDES5+91aUfgFjlXQze
 I/vj5K8diqI74gLxH8zxqJDj9rAoP8YXrcfeU64PtfXyAxSu/W+Eg7KlD4Z6xSW2vMwI+dKy7jR
 TvFn6XjQtKV9B2t5bzxokyOFP85HhfkvOC86XLe/fAtxflGiVg1DRCNrpvHDchBe7jAddsQlg3d
 JesGcKNC/U4PpAeQ8dh8MpO+slTrmFtSp8aJlmsZrISBF6/wG9ywGM7wnTRmGVZUAb0jrxwpixj
 xlcidfLWUeSwza4uY1uYEtzndVmK447uZ0VUDr6OMP+XHoF81DQ4FmFLD4soe5J1k0So0RWxnwK
 j8HcKLdzdZdfoSOqct1Rj92hEAYdDKSewdGv+orFdfQ2kI71NxlXuipdw6/uHhLwfc7Vc5/B8UX
 cmm97zESngRdHOhrGcQ==
X-Proofpoint-ORIG-GUID: R65_W_cXWIEvo0WOzUMdro__yh0eoYQu
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ebd9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=oGVVvyaRWdn_zYHP0wkA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX/0IJZU9pnJN+
 oE8sxK4KdwqL6FVnd2foVbzp6B0Xu93880yHG0RCRl2QMwebH/0zEMYaRooqMnCW6wD/H+/dkeT
 QF1+OqYLU4Tb2LOPBkGpAytYVTP/ARk=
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

HTINST is a WARL CSR and we can't just ignore writes to it.  We can
either zero it or accept the written val at face value.

htval and others accept the written val as is, thus we're doing the
same.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to htinst")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c               |  1 +
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-htinst-w.S    | 54 ++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index b4288b5576..ea093606a6 100644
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


