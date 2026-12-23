Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E17606A334
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EwksE9PF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jlek9Gbm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIoF-0002dm-4J; Wed, 23 Dec 2026 04:38:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoD-0002d1-Fm
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:57 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoA-0001Gg-TR
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:57 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN8m2xA3175005
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=kx+z9yrRCwB
 4AERgfEYYTYbCw/rtdQDZ7dr3nGev3A8=; b=EwksE9PFREOor7IMVbFKaYUJ+ST
 QrNl59Y+oS35QvGLjF/cb7y5figWmQf7nlag/NeUsFKiIyJSA2uEBRA5j68u3eJ1
 0jObsKZ8/vuHzAXm4vdKcGx21uG+9ozMvqg/CTnGLzqHUEx2+/WEbLM7gksqlutd
 wWit4yQ+ykU6XgKhtMVTczyWPUU41e0CGRTvQDq/Zy1Tf+xzNezzmtJUVfgL8Efw
 cSl4UKak7glKSaXRBLP07cUrwvmVNEOJtU6xEapX+6PSUTfSa2dqgjdsxblNiJVo
 +3bnNfjKPa+n6EqN+E4xmRP1Pz4ocKQ1dA5JBGwFkg7vgNGYSTZe6RAxqfg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yr6c0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:53 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-95370f75e01so231777385a.3
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018732; x=1798623532; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kx+z9yrRCwB4AERgfEYYTYbCw/rtdQDZ7dr3nGev3A8=;
 b=Jlek9GbmNKOMkQfdNyc+mG9BrtSoGZmbNpAf/1muDnduWv5XlB7djRI4sixn78ZDc6
 ISlFH16tBjRHrSoC8R2bJcKKsBQd0VWqmAc3uGV6eJpZ1DAHBvWM0mkXZp+yFMWX04x7
 nda5xmdItGtqPTtejwQPhmU4KZ36ewPvPAf2p3STJ/6rFl0g0V/gYzzoZKlCN3K0UHuU
 lzFzpcMpd3+sVfyI21bC3XOIsm79RUVKF37PZ7jmhUiZh4HumOMFZ6WghKWuj22qzJyT
 yu7iT/mPX1u3FV93ZRz4cAyOvaT4sAYzM6TzxAydG2HrfIc7S94Goav1w1fVcOMixPAo
 x9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018732; x=1798623532;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kx+z9yrRCwB4AERgfEYYTYbCw/rtdQDZ7dr3nGev3A8=;
 b=f6gtquPk789C7HvbssTucseo9uwVV/QY84llXiT1Nc+hnSjw5ad9hAmuGd/21xap+Y
 D2eJECURJxwqgKhVcNhJq3lYBljnwxpIQVeTwrKcHWVErekov5x6H4WRvAio7RGL7Xda
 icWANUwhkzlpGHzOEX9//7kGJvJPKPPX+kvG+zKm12hHmFgKbkbtpbI1BdH/Jdnnw35y
 eVmBFlAvpBzcNYOHjsNhyO6x5oxVlvbBK188gl6gGvhS3+rXtcAtCBIm0a3s/XgZ+R02
 rYRGqOspjnOLLzMr3ARCDT/LSTXHOQOcdb3yVjf5VPu1UIv/HH+5sS0I3qdwSQKL/lW0
 wc3w==
X-Gm-Message-State: AB4q+uEE5DeyU2BThzEepq2V2mFTQEhAoZlN+P9+EM8js2+HLylv+20m
 4/7+lGBOCAjRlnuuXOgbo0mVHeSf2iVf5P0N1B8u5cDC1Cc9SvJMg93hasBSEQIesEqlKSvOW83
 3rk9VzZj//u8pPAxS9bbf0Ljy20hyjEAr9xXLilV7RuNmZmLRWakPB7gMhg==
X-Gm-Gg: AZFdTZeiR0htg1TbT3UhOH+czyDkbWammCmmTPjIVZU1iKK6SsRjaTqluwHil7k5ao0
 6wq/CpHXgs9ZYBE2FEMsMjbI+DujZDwZrjwT4H1LlU5xwBWObhkVX3CbwF06JQIa6CvbIFQPazc
 uNqd1LdkSxJJNIRiUzYf2uiMpit21t5h/pQUsvlwkHCYbulYQz0j/1H6zhHYWBMT3xcej7m8Vrx
 V4e8ue1RECESVDf+fP7IVpwro5kM0aIQ7SYZjYBF519LbKI5RorVgraTpvovHSzD0egcs/a1avs
 9xtKIi9I89uWWwsoWJvhZVzMm6zieWqq1VVRM//EHkgEijsc5utxrPf/2j5iaZiNObNwrUKitg2
 BVRmFUoludtfHXghXJCKtOnR2hX3sOLfChHYemB/tBONvEeaqHEgRrnDzcJvdNC9rLJTMcl5xSb
 71Hflf+lpU5iWWhnw/nHc=
X-Received: by 2002:a05:620a:4081:b0:94c:aa27:bbe9 with SMTP id
 af79cd13be357-9562e1ea9b4mr879716385a.57.1798018732359; 
 Wed, 23 Dec 2026 01:38:52 -0800 (PST)
X-Received: by 2002:a05:620a:4081:b0:94c:aa27:bbe9 with SMTP id
 af79cd13be357-9562e1ea9b4mr879713585a.57.1798018731742; 
 Wed, 23 Dec 2026 01:38:51 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:51 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 09/12] target/riscv: rewrite vsstatus read/write callbacks
Date: Wed, 23 Dec 2026 06:38:20 -0300
Message-ID: <20261223093824.55556-10-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 0-Hl7Bq4BW9HuFzeW3Lpq7gmV7yz0SjA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX/lEnEmoYfXdL
 QEYkVEXyOibT3CZ8YnZFqIodQm32hsgUp06gj8f3Lq3TcMBt78Rr1nyhgLc+BmUcKLWBFyV95LU
 IVHHifU1XUAwh1Bvgt5u55EEG59iDks45ghusoVNyxqhxCiXaD0VWGp/MZcHjSOR20ERQhDJAMM
 Fysti6tqclz1FR6+rHThoea7NpLXu9A7bPChBLYk3pBY+i/ZVIUspXQX+SQPTDg8Gfz1wcWAFax
 8NvW6vCp5JEB8lCe5CHerwIulWNIScU+iOcqjKta9Q63fgIToq1/X7cRF0MAEdUt7T+A7pyYQFm
 V+llPjF5nNVF5uA0OBzyETGduox9/Vte5t/36vKaT9tA+7op5rfki3W50AGTtp62JfzG6u9+X5t
 bOvfIYdoRzBQfYPB0ImCmd1Vd2Anbfu3xQfjgaorNhk0eQGzmnhmA6zkVcdOkEVzDXM2dnAH8MC
 pEWwVJEocHOJ5h52hjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXwt9+hU6KqEco
 Cbky4zl6BVxLPemu6eVVhYkWKktw549RM+6SP3yLnudFKRP4C5O5OignxiDDd03a0RIIIGECMLp
 srFnhUQPxT8nXQf++/V+pZuBTeb8wRA=
X-Proofpoint-ORIG-GUID: 0-Hl7Bq4BW9HuFzeW3Lpq7gmV7yz0SjA
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2b96ad cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=9bsfgT7YrAR-zHIdMeEA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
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

write_vsstatus() starts with a full set write mask and then attempts to
clear the bits that aren't applicable.  Unfortunately it is missing a
lot of WPRI bits that are being written when they shouldn't.  This is
particularly bad because these writable WPRI bits in vsstatus are
spilling into mstatus during riscv_cpu_swap_hypervisor_regs().

Given that vsstatus has the same layout as sstatus, use sstatus r/w mask
in vsstatus read/write callbacks.

VSSTATUS64_UXL is deleted to make it clearer that we're using the exact
same bits from SSTATUS, i.e. use SSTATUS64_UXL instead.

AI-used-for: tests
Fixes: 8747c9eeb2aa ("target/riscv: Add Hypervisor virtual CSRs accesses")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4787
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4589
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/cpu_bits.h              |   3 -
 target/riscv/tcg/csr.c               |  45 ++++++--
 tests/tcg/riscv64/system/meson.build |   5 +
 tests/tcg/riscv64/test-vsstatus.S    | 152 +++++++++++++++++++++++++++
 4 files changed, 191 insertions(+), 14 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-vsstatus.S

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index cd2d51da84..36ca758eab 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -733,9 +733,6 @@ typedef enum {
 #define COUNTEREN_IR         (1 << 2)
 #define COUNTEREN_HPM3       (1 << 3)
 
-/* vsstatus CSR bits */
-#define VSSTATUS64_UXL       0x0000000300000000ULL
-
 /* Privilege modes */
 #define PRV_U 0
 #define PRV_S 1
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 52752f0610..ba81199a9c 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5710,27 +5710,50 @@ static RISCVException write_hviprio2h(CPURISCVState *env, int csrno,
 static RISCVException read_vsstatus(CPURISCVState *env, int csrno,
                                     target_ulong *val)
 {
-    *val = env->vsstatus;
+    target_ulong mask = riscv_sstatus_rw_mask(env);
+
+    if (env->xl != MXL_RV32 || env->debugger) {
+        mask |= SSTATUS64_UXL;
+    }
+
+    if (riscv_cpu_cfg(env)->ext_zicfilp) {
+        mask |= SSTATUS_SPELP;
+    }
+
+    if (riscv_cpu_cfg(env)->ext_ssdbltrp) {
+        mask |= SSTATUS_SDT;
+    }
+
+    *val = add_status_sd(riscv_cpu_sxl(env), env->vsstatus & mask);
     return RISCV_EXCP_NONE;
 }
 
 static RISCVException write_vsstatus(CPURISCVState *env, int csrno,
                                      target_ulong val, uintptr_t ra)
 {
-    uint64_t mask = (target_ulong)-1;
-    if ((val & VSSTATUS64_UXL) == 0) {
-        mask &= ~VSSTATUS64_UXL;
-    } else {
-        val = riscv_update_xl_field(env, val, VSSTATUS64_UXL, 0);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
+
+    if (env->xl != MXL_RV32 || env->debugger) {
+        if ((val & SSTATUS64_UXL) != 0) {
+            mask |= SSTATUS64_UXL;
+            val = riscv_update_xl_field(env, val, SSTATUS64_UXL, 0);
+        }
+    }
+
+    if (riscv_cpu_cfg(env)->ext_zicfilp) {
+        mask |= SSTATUS_SPELP;
     }
-    if ((env->henvcfg & HENVCFG_DTE)) {
-        if ((val & SSTATUS_SDT) != 0) {
+
+    if (riscv_cpu_cfg(env)->ext_ssdbltrp) {
+        mask |= SSTATUS_SDT;
+
+        if ((env->henvcfg & HENVCFG_DTE) != 0
+             && (val & SSTATUS_SDT) != 0) {
             val &= ~SSTATUS_SIE;
         }
-    } else {
-        val &= ~SSTATUS_SDT;
     }
-    env->vsstatus = (env->vsstatus & ~mask) | (uint64_t)val;
+
+    env->vsstatus = (env->vsstatus & ~mask) | (val & mask);
     return RISCV_EXCP_NONE;
 }
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index df7346ef77..fabc369e0d 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -241,6 +241,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-vsstatus.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-vsstatus.S b/tests/tcg/riscv64/test-vsstatus.S
new file mode 100644
index 0000000000..968929e7a7
--- /dev/null
+++ b/tests/tcg/riscv64/test-vsstatus.S
@@ -0,0 +1,152 @@
+/*
+ * Test vsstatus read/write behavior and its effect on mstatus/sstatus
+ * when entering VS-mode:
+ *
+ * 1) vsstatus.SD (bit 63) must read as 1 when vsstatus.FS = Dirty.
+ * 2) M-mode only mstatus bits (TVM, TW, TSR) are WPRI in vsstatus and
+ *    must read as zero.
+ * 3) HS-mode writing TVM | TW | TSR in vsstatus and doing sret into
+ *    VS-mode must not set those bits in mstatus.
+ * 4) HS-mode writing SXL = 3 | FS = Dirty in vsstatus and doing sret
+ *    into VS-mode must not change the XLEN: sstatus.SD must still be
+ *    read from bit 63 in VS-mode.
+ *
+ * AI reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4787.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP_S       (1 << 11)
+#define MSTATUS_MPP_M       (3 << 11)
+#define MSTATUS_SPP         (1 << 8)
+#define MSTATUS_FS_DIRTY    (3 << 13)
+#define MSTATUS_TVM_TW_TSR  (7 << 20)
+#define MSTATUS_SXL_128     (3 << 34)
+#define HSTATUS_SPV         (1 << 7)
+
+	.option	norvc
+	.text
+	.global	_start
+
+_start:
+	/* Allow lower privilege modes to access all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f	/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	lla	t0, m_trap
+	csrw	mtvec, t0
+	csrw	medeleg, zero
+	csrw	hedeleg, zero
+
+	/* Subtest 1: FS = Dirty in vsstatus must set vsstatus.SD. */
+	li	t0, MSTATUS_FS_DIRTY
+	csrw	vsstatus, t0
+	csrr	t1, vsstatus
+	srli	t1, t1, 63
+	li	a0, 1
+	beqz	t1, _exit
+
+	/* Subtest 2: TVM | TW | TSR must read as zero from vsstatus. */
+	li	t0, MSTATUS_TVM_TW_TSR
+	csrw	vsstatus, t0
+	csrr	t1, vsstatus
+	and	t1, t1, t0
+	li	a0, 2
+	bnez	t1, _exit
+	csrw	vsstatus, zero
+
+	/*
+	 * Subtest 3: go to HS-mode, write TVM | TW | TSR in vsstatus and
+	 * sret into VS-mode. The ecall in VS-mode brings us back to M-mode
+	 * where mstatus is saved in s3 by m_trap.
+	 */
+	li	t0, MSTATUS_MPP_S | MSTATUS_SPP
+	csrw	mstatus, t0
+	lla	t0, hs_tvm_tw_tsr
+	csrw	mepc, t0
+	lla	s10, after_sub3
+	mret
+
+hs_tvm_tw_tsr:
+	li	t0, MSTATUS_TVM_TW_TSR
+	csrw	vsstatus, t0
+	li	t0, HSTATUS_SPV
+	csrw	hstatus, t0
+	lla	t0, vs_ecall
+	csrw	sepc, t0
+	sret
+
+vs_ecall:
+	ecall
+	j	.
+
+after_sub3:
+	li	t0, MSTATUS_TVM_TW_TSR
+	and	t1, s3, t0
+	li	a0, 3
+	bnez	t1, _exit
+
+	/*
+	 * Subtest 4: go to HS-mode, write SXL = 3 | FS = Dirty in vsstatus
+	 * and sret into VS-mode, which reads sstatus.SD.
+	 */
+	li	t0, MSTATUS_MPP_S | MSTATUS_SPP
+	csrw	mstatus, t0
+	lla	t0, hs_sxl_128
+	csrw	mepc, t0
+	lla	s10, after_sub4
+	mret
+
+hs_sxl_128:
+	li	t0, MSTATUS_SXL_128 | MSTATUS_FS_DIRTY
+	csrw	vsstatus, t0
+	li	t0, HSTATUS_SPV
+	csrw	hstatus, t0
+	lla	t0, vs_read_sstatus
+	csrw	sepc, t0
+	sret
+
+vs_read_sstatus:
+	csrr	s9, sstatus
+	srli	s9, s9, 63
+	ecall
+	j	.
+
+after_sub4:
+	li	a0, 4
+	beqz	s9, _exit
+
+	li	a0, 0
+	j	_exit
+
+m_trap:
+	/* Save mstatus, then resume M-mode at s10. */
+	csrr	s3, mstatus
+	csrw	mepc, s10
+	li	t0, MSTATUS_MPP_M
+	csrs	mstatus, t0
+	mret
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


