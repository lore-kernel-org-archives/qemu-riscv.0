Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6596606A338
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FAdog014;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nt/1f+N/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd8wU-000436-3m; Mon, 14 Dec 2026 11:30:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w7-0003gD-BZ
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:30:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w5-0006Qh-9O
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:30:03 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBENj4010023
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:30:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=6OER6fohvrp
 RdnXccyuE9eE6B2mQnDO+zSAJudpRhVY=; b=FAdog014cfAsNy6O7Z5JwsjcCF2
 mJY/83oXGykhbr9JqJuyxR6JWgmLMepcFH1UWV4YHri0FHkVK7K03wmlBF72lkMt
 ZyGFA69xfKPglrwr1oRQlph+vB2k1Xxr+QbixPvgGuj0mAczQsj32TPRwma3rqFz
 3aP6LQJ0+F/gEzD3jFLBUX3rOmtXRGYhsd3Cq/lgAtz6c/fFUhS2sfWmBA2stO0h
 aL7uZ8zoD8hjfWxf4xxW+BuJSp0fOLmvGt0i7vwzCMjI1pTOSzys3L3mJLP6ydj3
 foS7GJXk5PA3KxLOwHknfPR86FtE9q8Ki2lhU0BYyISH/xJRLt7u16q2lqA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksbej-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:30:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f32050e72so1135367985a.1
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 08:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265800; x=1797870600; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6OER6fohvrpRdnXccyuE9eE6B2mQnDO+zSAJudpRhVY=;
 b=Nt/1f+N/hzeCBpEv/X9nRceIszkWojry/Ro3MxF4zSPWVJ1GIEF9JmcZQoeyjVl/Jq
 RAIZff8n5Y2xTx161+S9BIjbXVNhubT6f7r1Su4DJGz+ikT8x5CT80rFvrRTrb0cwMKb
 qs43ptfXkCjw/flEj1G8Hsz+jRFraF+MzFAP80p2G0mT8hC4yPXdZHfwiL3le3ReNcJb
 RCWowm9AeDkciAgEeSZ5loXJJar6KozC6NQQ0uaCC58VIU1N4kXFiWU/5U8bYpjF5SiQ
 vVcX7aetlwRzMgXczR0/J68QwP3v/OVJMtrWnboHCVqfWQY7Fke4gg7yob4n7w3Czl1A
 SSCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265800; x=1797870600;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6OER6fohvrpRdnXccyuE9eE6B2mQnDO+zSAJudpRhVY=;
 b=OJLJzs9L3vZ5ou35wrROTbxVXNVExI3oSMGCyZHK5YslCWHSpH3ZCckuah4BwxcutZ
 s7bFlJtlAwapRGfyS9eb9ycwRLFmsK5egk8G4Q2bc5JDsbo4AlTGjbPZraYm/Iu9SpEt
 mc56Ns+c6+63W/5ANKMIeuTGOJLrCNxProWVQE6o6XrtwHAKyNxjpVqxcGB3QVZ772/Z
 UzVXwLp2b6QZt0qBKVRztMLHD/SksKR9EVueGfSB5CKhRVrSt/weiDo4uHhKfxQeAjTn
 XNW2DwSQFlGohIVp5D0+J8M/jNdDpoYW65w0LV2dmUgWdPfofLAGhBia8TO6vo/II2j4
 qFSQ==
X-Gm-Message-State: APuU4Z8YsbHbCKBIUg5SriK3AZwKyUO2twWOm0/8K0sh1q3WNFvZBETf
 x7h0HPgnxO4bnSFjSVM/+I6sKbi1yBOjZIeDsRjaU1VuMJG+TBnmEUQ6SFSI3YZzcp9mJVwHfon
 BbLEL1vkDyBD6eGpbMOlTbP/WdJqIDl+4180qk+eJAeZxoCJv5DhYwi4hWQ7hlWC3Kw==
X-Gm-Gg: AZFdTZc6DoYsaYAH5RgrESYHGc52YGLaT4fBDqOQfCVykIfGrS4Zvxrp9fwNZ+v2gb5
 sHJMEw4Tyt7MeuZCYz6c1A6BLkpbhZk+f7yqwN98gNuaYAE6qos8Aru56Sk5MGRo3A6nYiQWK3M
 uleI1s+k+qK9ww3WdsbCFXn2pQm56NqHPo1s3iXDvrBRMDI+ZFwViUKZQyFVhRiEP9hxZbmYBge
 Zbb1x7slHnxNCI3fcIHwRXiDlhJXeJqAS/GS5znRqUSTet/YEHAyWVC5EA5ktk2TsLjrVRWR9vs
 7Wz6iUZn0FeiSWkjOIkyVEU3OWWM1m0YNj5l+KmaJaSRXgKEWrwtCEVRXL0G9lgOeaRbOfb209v
 Zi6OhDyQ4rVzcU7EIPU9zfXL8Zld8ANeBjqzPrVhY3SToeORDG8xUQTDurGQpc8FS2osUkZsPGo
 Hoq78L/ZIkgOGw+F+nKUnB+g+Qt7FZ3x6LT3zqsd9cYQ==
X-Received: by 2002:a05:620a:3710:b0:94a:d268:9d76 with SMTP id
 af79cd13be357-94b003ad111mr1432755385a.68.1797265799558; 
 Mon, 14 Dec 2026 08:29:59 -0800 (PST)
X-Received: by 2002:a05:620a:3710:b0:94a:d268:9d76 with SMTP id
 af79cd13be357-94b003ad111mr1432748885a.68.1797265798869; 
 Mon, 14 Dec 2026 08:29:58 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:57 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 11/11] target/riscv: accept zfh and zvfh for fli.h
Date: Mon, 14 Dec 2026 13:29:23 -0300
Message-ID: <20261214162923.3653-12-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX5GTwmQavR7oK
 W9PpUOwfVIQh+NktzHHMNpz9y3LrWu8xHrulsij5d2so1uxOaqk9i/WifnH6Tp84BlUlRthHvMK
 p1mJEw1ryk/io+4Bb06IMi3MojD5iR2a0UUsHEotTpUhN4/KHEz7Z9s7EN1rpU3WlN6U1gjZHtA
 NqwMx/4JEOEew6eOPYRbI3O6OOkthzTQO3q8wgicpmickaifSD31tAXkJlaAqmuwZddA2zYBIR5
 RPYt2DdHFkY6ocms895lqc5Tkh+FA1o7vv42CZ44+YjX+BOV/Qf6meQpwgBFegqt8UUJv+KLYzw
 EAUCIvpQ1O8v3qz/XJv/2pj4PkE5nUUPztg3RJoLYITV75aD7X8kA7cQqQrERm4STcJfM1BXlAK
 IJmp7UXQvSAk3Z28ZfumYtW9ISDn3mQOviWi7wLo99k/52VsUNuCU+agxCt1goZzmvQ7jJln45S
 SO2XUACeOrzXZ2lW10g==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b201988 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=Xj61o7I1Ux-rYxCeRoYA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: KkjeBRtX8ZFZ5TJdlQCgfrUFcUXouaEN
X-Proofpoint-ORIG-GUID: KkjeBRtX8ZFZ5TJdlQCgfrUFcUXouaEN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX7Nc2ifBZDGHV
 otwh73QtyZZJxIo+4XpPJbaLwTXvOqoN4OjWHWlHPvQIA133+UFK1x1uACYnrZlxoJwIPAJtZE7
 G+mcbmYpxjq864MRBfCvS4GiwRXCvkY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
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
index 4570708af4..00f7aa486c 100644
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


