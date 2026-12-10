Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3BD606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z12BU2bv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GM0PNOHv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRbX-0007s0-OD; Wed, 09 Dec 2026 19:01:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbM-0007pt-Pd
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbK-0002mq-Al
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:36 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8EVn513212
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=0bGFfEJ8fj4
 sxFTaYj0VOR3d0Y2+EryBKw3/JaVCT2E=; b=Z12BU2bvYuU54bjRdBed+OXplea
 hS9U8dIueyRvPrIr9K4KervgihSTnyYbBVA+gxOwDMtvni/2Qy7Iv75oWmxR+9fm
 mSt/9UXVJKjQFtXUBestA+iNn+h7vXayYOq7kSpR7jjhuRv+vWBE5UsP1asGYZLT
 gLpyOIC45DcZLWzsTe8SVMOW57yy+5UppJ7mfV4sKgB6wQoVWCd//wNdkPrK86+6
 S8JtoJA3zDGTX7OjDfuEfljoForeJ9rIxYqVv8gaZY58Eva9ANQ68Sq6c5Slb/hE
 pahU+6Tck+GbFFmHdMPuPCd0TTwUXRlf2yPAhA6rmzqI9SKoACCadAwvNgQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k15ah-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-537548d4bc0so28035041cf.2
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860891; x=1797465691; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0bGFfEJ8fj4sxFTaYj0VOR3d0Y2+EryBKw3/JaVCT2E=;
 b=GM0PNOHvjWdTIZp0afcSDCcEDNP41YAvDJp2JLHj0QHI+TJv4wa3iNY3r/CA6YzP5V
 Dhi7fRK74+e7rp0IuHyyMfcdp0BGlb8MuW9Zf9PP0N5r5k3KlPYPGGTdQ+V1lnczyIyK
 w1PO04xSPPJGHwek+yHojC8QmjI55MvZfqKyGlDISylQxXrQqIOKQZD7VInJvkfWU1mz
 ell9P+iVihnWUKThiLHPrhXHQ96r420Q02TnuRALrsZAUNMnI6Jn4Vg7PL+A2OtOQ8fq
 8lObHvKFpkbay9EDePH/cuFfPKoG30Uq1B3+6Axh6ZQE7RKss72ZYXgJzU6e4zaqjHUd
 TDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860891; x=1797465691;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0bGFfEJ8fj4sxFTaYj0VOR3d0Y2+EryBKw3/JaVCT2E=;
 b=Rclnu6sZZaXq2Rhv7P/BBGAkCYfm4XA6JxdR4zYHPTuT2B0iAK3f5Pr2dVlywldqBQ
 qYKFJmVerh4QcCwf5NohHOWLdH6/RhE7EmlMd91AwXkK9iw00G3sx9sqDORkPFtgn0Qe
 wWEQ+/Gz0y5ouxfkka9JhPzgadMs8fF5NVDOOp46IL2EaUxTVsLj6DIb63fg6O891LSG
 EURLIW7qo9OB6AfCINy0xaXJNDkT9MEdin163JvZFxISl4w8asD4GYL7BQ05KaG0M6D0
 B6re5aMIZpW9LHvQEfkGK0gqkBuwkl1t5wcrReoJgZmaaVLEIfmDODKj0nBiRuJBvJvr
 nzyw==
X-Gm-Message-State: APuU4Z9bHqcQw05ijYjnASmUmpiMVCHcHabvv0fjG9n64n5oBd9jeT3K
 NAfaOFIguWQ/eYF9dImvMOy0yxXWT2rh88AK4mILDHB9Lt1wh6HTB77UrykZMKSGFQ7dTRBV2Wk
 pYvk6d77zoHQpqDIXehOTBb5Xs3BnQ3Sj3EYA7hUeu9C4HKABU61XBq9z8w==
X-Gm-Gg: AZFdTZfBS3dysgLZnI48wtv3gVdUmACyfE5BliQr9Z8LRMCTWcyYGkjdbKn4Mdv+yKI
 bHvR+DCmmzK7Ys4BHBQudzYAJspI9dYfF33TzO1KFjTaVPmVsYxIFHtTUeHw1XbdPPa6kwClBpG
 bCkhPYfUIv05bTcHUqvFU4vXzlrz8IUAYcqSlHQzmPwp6JVjxMY5028U2wYphmJtSARTOBSMYkO
 gcScUWoEooub2gdF/tM+0/EO6BcVG2UDcdfKvUbApc5H5Qva1Dagq6lRLcB1zlJf+i06GKetCca
 dAAx22s71fnUnhwr7teg0uzdlpRCwDXOHB26jBo6CFdm867p1WyYfKGqIAgIfxFv05Jev/sxB+7
 n3xHgFJRoxic/Qn0KCm/jmxTjnfhjdDNIGUfCt95OswSwPlutdiqu8SBDo7ENE+EYjW9BIdumVe
 cTgaKzSOdVZKw=
X-Received: by 2002:a05:622a:4207:b0:536:93e0:4b46 with SMTP id
 d75a77b69052e-55e7da224f4mr65762451cf.25.1796860890472; 
 Wed, 09 Dec 2026 16:01:30 -0800 (PST)
X-Received: by 2002:a05:622a:4207:b0:536:93e0:4b46 with SMTP id
 d75a77b69052e-55e7da224f4mr65761811cf.25.1796860889908; 
 Wed, 09 Dec 2026 16:01:29 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:28 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 02/12] target/riscv: do not write hstatus WPRI bits
Date: Wed,  9 Dec 2026 21:01:08 -0300
Message-ID: <20261210000118.1212-3-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: U17gRXZ-OJP40EWfPd-fx5sY5iCsjmmp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX2UWABdSAsavd
 BJ3JN2Y+sGHmh9KI5/r/CJsqr+DVO6/h1MP1/zzY+DlG7BoFDUC5JRVvoZnnl3QtAjuobtzQ7vB
 4bUNWR3aKlRkzkATGCtKlxh0zqpvnmU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX365A2hpdQpYM
 61byb6XSRSFrUu9XE0WvYLgaOlPfbNlJ6RC0nPXOd7YX/SDwuTiG45Cf9BMcZcsceZ2FThU2RgY
 8tSynlSDD/4Y7Kd3G6dpTx/fzLmjr2Hs032hSRWS4aYO4vaEeSKpqmsbEiSS4PIPv9vigE/wayY
 NhmwAukX/t1AQ/AKdY1IIxX4JjOoGsAbVTYURjn4UlpVZ4rRIksKtK4R9PhaRyKGBFAcTv3SSma
 dAgnwefJjPBstXvsSsHq+7FNT6+VSSYax3hjVl2OhQ+qLYSbGe6yp4Kj8AiZqeDKSZ3wD3xzTVl
 TpdgHaHUAqFfDrHyepSUsf+aO0ag6ORw1S3lq4ahzz65q8nWeRNVgyN8XP8ZVJfF+9jhNqhOg7h
 IjXyXSv2E4/cbBmF4IoG71wNlY4VoNDpUYNaf422TV6vvX4TeH9YK36O87cuXEHWPGTlyaBWk/6
 arirhrLuIkJH0jfCl8w==
X-Proofpoint-ORIG-GUID: U17gRXZ-OJP40EWfPd-fx5sY5iCsjmmp
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ebdb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=0PqAwW6PTsnvZlNPrLsA:9 a=kacYvNCVWA4VmyqE58fU:22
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

write_hstatus() is using a write mask that is initialized with 1s, i.e.
all bits are supposed writable, and we're supposed to clear the
non-writable bits.

This means that WPRI bits need to be cleared from it explicitly.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4954
Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn, m}pm extensions as part of Zjpm v1.0")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/cpu_bits.h               |  9 ++++-
 target/riscv/tcg/csr.c                | 12 ++++++
 tests/tcg/riscv64/system/meson.build  |  5 +++
 tests/tcg/riscv64/test-hstatus-wpri.S | 53 +++++++++++++++++++++++++++
 4 files changed, 77 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index dcd3f239fe..cdb6ebe032 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -717,8 +717,13 @@ typedef enum {
 #define HSTATUS_VSXL         0x300000000
 #define HSTATUS_HUPMM        0x3000000000000
 
-#define HSTATUS32_WPRI       0xFF8FF87E
-#define HSTATUS64_WPRI       0xFFFFFFFFFF8FF87EULL
+#define HSTATUS32_WPRI       (MAKE_64BIT_MASK(0, 5) \
+                              | MAKE_64BIT_MASK(10, 2) \
+                              | MAKE_64BIT_MASK(18, 2) \
+                              | MAKE_64BIT_MASK(23, 9))
+#define HSTATUS64_WPRI       (HSTATUS32_WPRI \
+                              | MAKE_64BIT_MASK(34, 14) \
+                              | MAKE_64BIT_MASK(50, 14))
 
 #define COUNTEREN_CY         (1 << 0)
 #define COUNTEREN_TM         (1 << 1)
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index ea093606a6..20eab5dc33 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4987,6 +4987,18 @@ static RISCVException write_hstatus(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
     uint64_t mask = (target_ulong)-1;
+
+    /*
+     * 'mask' is being initialized with 1s instead of 0 like
+     * other places.  This is fine, as long as we exclude the
+     * WPRI bits.
+     */
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        mask &= ~HSTATUS32_WPRI;
+    } else {
+        mask &= ~HSTATUS64_WPRI;
+    }
+
     if (!env_archcpu(env)->cfg.ext_svukte) {
         mask &= ~HSTATUS_HUKTE;
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index ad12c770f9..44b6994281 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -181,6 +181,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hstatus-wpri.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hstatus-wpri.S b/tests/tcg/riscv64/test-hstatus-wpri.S
new file mode 100644
index 0000000000..3cad84c8eb
--- /dev/null
+++ b/tests/tcg/riscv64/test-hstatus-wpri.S
@@ -0,0 +1,53 @@
+/*
+ * Test hstatus WPRI bits.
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
+	/* hstatus WPRI bits.  */
+	li	t0, 0xFFFCFFFCFF8C0C1F
+
+	csrs	hstatus, t0
+	csrr	t1, hstatus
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


