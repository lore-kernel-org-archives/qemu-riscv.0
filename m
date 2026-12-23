Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1F8606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RpTze5th;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuQBND/6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIo2-0002Wm-9t; Wed, 23 Dec 2026 04:38:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo0-0002W1-M5
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIny-0001DX-An
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:44 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pFI81020234
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=y60l1rFOXqc
 Kx0OY2ELQ1KN34kIOulgYGsrqps2p3xM=; b=RpTze5thN8SmjrQXfcZ8O3XMq6+
 q+k7cl9xa00s4qwSU7iqy/0aCFTcwbtXpLvRQG8171Ra7s6+kwsyf127Yn/0K2D5
 s+SWeuaGZ6kiRqMiQsJXE2mnWHpktfiAvHmP1AJ0miF1Pu63LqD4Dv4gDpI+36pL
 rIy6k92YHxjZFbJm2UfSIZKmb7wSK/lhWFfngvWTCutdONX7mu9dsAnrqkjhkvk6
 LHiPUfkeKCgbBT7quE0vNXWy10qst/B1V3ilpYUYXzaBv9Iu0+ixkZHU4ipQofGD
 h43+yqAfo/ZQ/VSaYDellvNf8YuA38HvpVdxPOYrHJ23FrROTj7N2+2cvlw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rq9p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95266775625so305604785a.2
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018720; x=1798623520; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y60l1rFOXqcKx0OY2ELQ1KN34kIOulgYGsrqps2p3xM=;
 b=WuQBND/6BV8B428Oqduq5mnlmQayglCN2jcryZecWrEGqy3W2FMmLTO08sDcyklAga
 2z9u2KSVMC1hjAlNBH7vssQ+DXo2dS73vzFhV/FGq6Cmy0hvkJIQJttCdD8+rfsZYFoc
 ndUFfhGdKb8RFTAywo3ZTOWG4LQSe40SdmWSy6yY0y9hicceek6NXLCDPvEZyFB4h7kn
 yd1N8WZ1W20TpcHFYV0B4d8Gkw6VvUfNwHKl2omwpartO4hc6onVhYZA7PSaU9bwneff
 xTssAEdH39KTZc6auBt3evPB3dcD6c1MFSSbYVXXUVeOuke22r7P6U9NzZocUr8vFoIu
 xnfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018720; x=1798623520;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y60l1rFOXqcKx0OY2ELQ1KN34kIOulgYGsrqps2p3xM=;
 b=aj+q+LBVQQ2c1criGMORrAoIX/WHzL0j9EwifqXmt2pUHOw8NVqBf4wBIlNIIEBEVG
 TIK0+jYvg8v6f6TwXcpFe0ll0/+MkumW9yhM4dE2Wt0HDOMT/bsCLXtjYMptGb+pccPc
 RNv1xgZdOY+GCE28PPWzeG3+627kuzac1IwdgBgaPOo5WXf5URsmQff29eHZDqwKpKS+
 IaHKyaE2gh5S7OA24nRxW+h1eYKWnYMeK4FJFrytK2W+/Xh5PhQdSnhydVHPzRAk0O3v
 q9oAfnzw+MmaRlWJCcI7SW57W0/1MfQkEfhUOC79EPYbqBkEItE1pFSGqGIS0DdKBDVu
 rIDQ==
X-Gm-Message-State: AB4q+uGuEWhoS2WyiA35Ukb7w39qyZyx4+fvWzEvDo+3QoS34lzJSM/+
 mSigQJym0DXL/+RnEuGYiaav9Rzf/viJW0clZKck1yHaJvidjYaslqdkQPWw1XbZcXGsYgTKTat
 BWgzMElW46N5M1zbGHhB/HGkZ4XoV6shu7PkfMmJOES4FPutwkoenoIiLoXxoVj0CRA==
X-Gm-Gg: AZFdTZcAFBiuQrTVqmbYWcmoNb8u40Tm0l1ApMtEFJJfxkF/DSVwV70pQ1ck2KQ8LrD
 sJSderz47cpkxgPtsCzvYsS8CEPrTW3FP3ZqszlHXtlUTYIuXDgz04ch4OH8vxeSQNJ1xzID0sQ
 oh1rlwrxzQc6c2zo9d07Gl5udmllcMTpavgXjvT7Xdr/tS84/0EMk49ymojJrgPiFADEWcXCzgn
 dgssoTek7ClDU70xi8KrFQZI2nylJZLuYkQBipOvGQ9Q5tz6TtL4sNcmbkD0GMyLCeczZk6C+rp
 WsJ4VbG9xPcuIZyXevKSmP9OQErEnhtSRhSa5X9qY6GzW3Y/764XvrQJfNT1WQzENXSyRuUbfwh
 GluhBNMyS/DkqEu8IGai6+p1jEgqDn0N7HLPcFwiHwUWZeBbBIXRliCKETZ52T2n/0zjd2zH06c
 qco1aJiS065ULuG7lZa70=
X-Received: by 2002:a05:620a:410f:b0:949:6b0d:7309 with SMTP id
 af79cd13be357-9562c6c7697mr879204385a.75.1798018720229; 
 Wed, 23 Dec 2026 01:38:40 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:949:6b0d:7309 with SMTP id
 af79cd13be357-9562c6c7697mr879202685a.75.1798018719697; 
 Wed, 23 Dec 2026 01:38:39 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:39 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 04/12] target/riscv: check mstateen/hstateen CTR before
 acessing (v)sireg*
Date: Wed, 23 Dec 2026 06:38:15 -0300
Message-ID: <20261223093824.55556-5-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 1HkBiFykN-lTjQAX3DSD1dos91ZmAJQg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5CTI+fcwmxMn
 uG69Jd9zAhhbGoQjzgVsLUTzraoVjeGlHHfiu46qYpQ6ltVU6OUmTJahsXiRJjjGsMo9uAHEIsg
 P5CK/E3CLMwVVVK6i1pt1Kyq0YRpG74=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX26WJVbUeJQuu
 E7vTHX2RDh3/30RxU01xRvXvzOCxyn/KavusAwXxx5y3+WOqnLl6ELxGav7XBUQA8msAXUa9BhQ
 QRaDUN2ZHtVmvk6e1kssVhF7xhxIp6j6d+gGdyJXJ9Do7SWj3puUElgB5vOYnNZ6xFvzLQ3Ypfv
 Xiy+dpoyzOKFtjRHIZkmaQq77uLDc6lXW911WHB4c4/f8oW5rZ88AxO4/9Nnzhn/KCjbFAb2suU
 e4GLQ1wO1gZhMLOgRB/z8l+zcwETdser85dveZVR2i7gBQWR52FzKVKT9aMZZTmPkCfx9+v1Q3j
 MJuCaGqYgw8jpo84pwewW+VWyLBO+9BhwOVzHj09h10PaVJswkF6DGEY1uGqrJycQRK0UQhI2uI
 LKuuVb7rzBWSWgnUp1pprUfY7u8217g28I/o2M7wHnGnbKdUr/kQK6AWegnw3y47eA4JN33Lfab
 7PkYfKSPGPy9cMWu53g==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b96a1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=QPp-lnGk0tLdSP6mLtAA:9 a=vPwIrafqE_kjCjSg:21
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 1HkBiFykN-lTjQAX3DSD1dos91ZmAJQg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036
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

We need to check mstateen.CTR bits before allowing access to
(v)sireg* when xiselect is on the CTR range (0x200-0x2FF).

The bug testcase wasn't helpful this time: executing it makes QEMU
execution hang after a 'mret' and no return code is provided.  AI was
used to make sense of that, reducing it to a TCG testcase.

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4834
Fixes: 8b6585219665 ("target/riscv: Add support to access ctrsource, ctrtarget, ctrdata regs.")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c                     |  47 ++++--
 tests/tcg/riscv64/system/meson.build       |   5 +
 tests/tcg/riscv64/test-ctr-sireg-stateen.S | 170 +++++++++++++++++++++
 3 files changed, 213 insertions(+), 9 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-ctr-sireg-stateen.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index d4a602a71f..3672cb237d 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -433,6 +433,7 @@ static bool csrind_or_aia_extensions_present(CPURISCVState *env)
 
 /* Forward declaration to minimize diff */
 static bool xiselect_cd_range(uint16_t isel);
+static bool xiselect_ctr_range(int csrno, uint16_t isel);
 
 static RISCVException csrind_smode(CPURISCVState *env, int csrno)
 {
@@ -448,6 +449,13 @@ static RISCVException csrind_smode(CPURISCVState *env, int csrno)
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
+    if (xiselect_ctr_range(csrno, isel)) {
+        RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
+        if (ret != RISCV_EXCP_NONE) {
+            return ret;
+        }
+    }
+
     return smode(env, csrno);
 }
 
@@ -467,6 +475,13 @@ static RISCVException csrind_or_aia_smode(CPURISCVState *env, int csrno)
             !get_field(env->menvcfg, MENVCFG_CDE)) {
             return RISCV_EXCP_ILLEGAL_INST;
         }
+
+        if (xiselect_ctr_range(csrno, isel)) {
+            RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
+            if (ret != RISCV_EXCP_NONE) {
+                return ret;
+            }
+        }
     }
 
     return smode(env, csrno);
@@ -506,6 +521,13 @@ static RISCVException csrind_hmode(CPURISCVState *env, int csrno)
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
+    if (xiselect_ctr_range(csrno, env->vsiselect)) {
+        RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
+        if (ret != RISCV_EXCP_NONE) {
+            return ret;
+        }
+    }
+
     return hmode(env, csrno);
 }
 
@@ -515,15 +537,22 @@ static RISCVException csrind_or_aia_hmode(CPURISCVState *env, int csrno)
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
-    /*
-     * vsiselect is shared with this predicate: only vsireg is affected.
-     * With menvcfg.CDE = 0 the counter range is unimplemented, so the
-     * access is an illegal instruction regardless of privilege mode.
-     */
-    if (csrno == CSR_VSIREG &&
-        xiselect_cd_range(env->vsiselect) &&
-        !get_field(env->menvcfg, MENVCFG_CDE)) {
-        return RISCV_EXCP_ILLEGAL_INST;
+    if (csrno == CSR_VSIREG) {
+        /*
+         * With menvcfg.CDE = 0 the counter range is unimplemented, so the
+         * access is an illegal instruction regardless of privilege mode.
+         */
+        if (xiselect_cd_range(env->vsiselect)
+            && !get_field(env->menvcfg, MENVCFG_CDE)) {
+            return RISCV_EXCP_ILLEGAL_INST;
+        }
+
+        if (xiselect_ctr_range(csrno, env->vsiselect)) {
+            RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
+            if (ret != RISCV_EXCP_NONE) {
+                return ret;
+            }
+        }
     }
 
     return hmode(env, csrno);
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index f3e3a90e1f..5afdfd3990 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -231,6 +231,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-ctr-sireg-stateen.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-ctr-sireg-stateen.S b/tests/tcg/riscv64/test-ctr-sireg-stateen.S
new file mode 100644
index 0000000000..8ef397e3e4
--- /dev/null
+++ b/tests/tcg/riscv64/test-ctr-sireg-stateen.S
@@ -0,0 +1,170 @@
+/*
+ * Test that sireg/vsireg accesses to CTR entry registers
+ * (siselect/vsiselect in 0x200..0x2ff) honor mstateen0.CTR and
+ * hstateen0.CTR.
+ *
+ * Smctr, State Enable Access Control:
+ *  - with mstateen0.CTR = 0, below M-mode, sireg access with siselect in
+ *    0x200..0x2ff raises an illegal instruction exception;
+ *  - with mstateen0.CTR = 1 and hstateen0.CTR = 0, VS-mode access to sireg
+ *    (really vsireg) with vsiselect in 0x200..0x2ff raises a virtual
+ *    instruction exception.
+ *
+ * mstateen0.CSRIND and hstateen0.CSRIND stay 1 so siselect/sireg
+ * themselves are accessible.
+ *
+ * Checks 1 and 3 (sctrctl) are controls that already worked; checks 2
+ * and 4 (sireg) are the actual regression tests. The exit code is the
+ * number of the first failing check, 0 if all pass.
+ *
+ * Reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4834.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATEEN0       0x30c
+#define HSTATEEN0       0x60c
+#define SCTRCTL         0x14e
+#define SISELECT        0x150
+#define SIREG           0x151
+
+#define STATEEN0_SE0    (1 << 63)
+#define STATEEN0_CSRIND (1 << 60)
+#define STATEEN0_CTR    (1 << 54)
+
+#define CAUSE_ILLEGAL_INST      2
+#define CAUSE_VIRT_INST         22
+
+#define CTR_ENTRY_ISEL  0x200
+
+/* Return to M-mode at \ret after running \target in HS-mode. */
+.macro enter_hs target, ret
+	lla	a0, \ret
+	lla	t0, \target
+	csrw	mepc, t0
+	li	t0, 0x1800
+	csrc	mstatus, t0
+	li	t0, 0x800		/* MPP = S */
+	csrs	mstatus, t0
+	mret
+.endm
+
+/* No trap leaves s2 at -1, which never matches a cause. */
+.macro check n, cause
+	li	t1, \cause
+	li	a0, \n
+	bne	s2, t1, _exit
+.endm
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
+	csrw	medeleg, zero
+	csrw	mideleg, zero
+
+	/* mstateen0: SE0 and CSRIND set, CTR clear. */
+	li	t0, STATEEN0_SE0 | STATEEN0_CSRIND
+	csrw	MSTATEEN0, t0
+
+	/* Check 1 (control): S-mode sctrctl traps. */
+	li	s2, -1
+	enter_hs s_sctrctl, 1f
+1:	check	1, CAUSE_ILLEGAL_INST
+
+	/* Check 2: S-mode sireg with siselect in the CTR range traps. */
+	li	s2, -1
+	enter_hs s_sireg, 1f
+1:	check	2, CAUSE_ILLEGAL_INST
+
+	/* mstateen0.CTR = 1, hstateen0.CTR = 0. */
+	li	t0, STATEEN0_SE0 | STATEEN0_CSRIND | STATEEN0_CTR
+	csrw	MSTATEEN0, t0
+	li	t0, STATEEN0_SE0 | STATEEN0_CSRIND
+	csrw	HSTATEEN0, t0
+
+	/* Check 3 (control): VS-mode sctrctl raises a virtual instruction. */
+	li	s2, -1
+	lla	a1, s_sctrctl
+	enter_hs hs_to_vs, 1f
+1:	check	3, CAUSE_VIRT_INST
+
+	/* Check 4: VS-mode sireg (vsireg) in the CTR range likewise. */
+	li	s2, -1
+	lla	a1, s_sireg
+	enter_hs hs_to_vs, 1f
+1:	check	4, CAUSE_VIRT_INST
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
+/* Code run in S-mode or VS-mode; ecall returns to M-mode at a0. */
+s_sctrctl:
+	csrr	t1, SCTRCTL
+	ecall
+
+s_sireg:
+	li	t0, CTR_ENTRY_ISEL
+	csrw	SISELECT, t0
+	csrr	t1, SIREG
+	ecall
+
+/* HS-mode: sret into VS-mode at a1. */
+hs_to_vs:
+	csrw	sepc, a1
+	li	t0, 0x100
+	csrs	sstatus, t0	/* SPP = S */
+	li	t0, 0x80
+	csrs	hstatus, t0	/* SPV = 1 */
+	sret
+
+/*
+ * ecall from U/S/VS (causes 8-10): return to M-mode at a0.
+ * Anything else: record mcause in s2, skip the instruction and resume
+ * in the same mode.
+ */
+	.balign	4
+m_trap:
+	csrr	t3, mcause
+	addi	t4, t3, -8
+	bltz	t4, 1f
+	addi	t4, t3, -11
+	bgez	t4, 1f
+	li	t0, 0x1800
+	csrs	mstatus, t0	/* MPP = M */
+	csrw	mepc, a0
+	mret
+1:	mv	s2, t3
+	csrr	t4, mepc
+	addi	t4, t4, 4
+	csrw	mepc, t4
+	mret
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.43.0


