Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBC8606A321
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFC0dSd4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdhan-0008O7-NH; Wed, 16 Dec 2026 00:30:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhak-0008Lg-U3
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 00:30:18 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhai-0008M2-QY
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 00:30:18 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso999792b3a.0
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 21:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797399015; x=1798003815; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1sjdUbH4P7cW8+GHZuNY2D+TcIcIPOqg4AG8a29yi9c=;
 b=jFC0dSd4D/Rn1pXNbvkJM9UMNTZgjYGsWeBWzLLeU1psBcniRFRg9toH+AySQl9ifb
 gGaT2NVR7mpNJtrGf1jjQd9OxQzKBVZN9ppUAHi92IDxbNQl2kVxbz8J18YoI40IifD7
 XHl4knZXxGYON4N9UwHej/AXfIDrU2KWho3A+aT7M+UP7xgnqzqBDw/RQBLkDlS3EcNm
 LlZyDFcHPm+HKPqfRuepni3n624wgJjxvHMw0DMw8iKMDa/98cq1+0SuhzeNuPySavU0
 mak8dvX5v6ETgCFxLGIm1ACoBjuYcyW9QyoQob8GsphvjpNutp4oc1DfvNpvVOCcyDDM
 0+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797399015; x=1798003815;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1sjdUbH4P7cW8+GHZuNY2D+TcIcIPOqg4AG8a29yi9c=;
 b=BhzIfAfG3zC8bbFXYwYc60/wc/G6dqmJjANYyXz/mswZ9AfhkRZ3Xd0EoTGHvp3+By
 crQ3duPD0+73yqpJ7raFvgG/1pHRlcIwDlNVQDeu++51DjZbgxdlptkTwOh1LKhnEW0Q
 y9ntTKC0MHnMxcTRCoRTrWCmbW9EXSTQz8j3MROc2UUJG5Ww1KAmty7Y4KvgaFhITp6q
 9neO/jUKJM65xmB0e3KGPYPXunaqIVJD94+7cmhhgwXKGGcXwiND9Fd+67qrXY41yl5h
 +RY1py2AC2MwXQTfw8AI7YKRVBCQ4aTtcRk2Ls9EaU0IU6Ffo4hih9gpTEbh8Zq46jGN
 rEzg==
X-Forwarded-Encrypted: i=1;
 AL+hErFQoCwKo+FuUJO6875M0Uzl0wmQGsk5ym4T7iYyemd3WnCmbt8imtEsEgf/oyE4r8aYLTfOpFEF+Vzy@nongnu.org
X-Gm-Message-State: AB4q+uG6kFBv9v6w5B/hXSmO0tCBGywUzR5quogoatdIyZTe1cOoj+Fo
 uwxMoEgBXEEsg1JfRowAjbDuabVB+Ilu5pyBTS8r3GKdMwROedvyO6v2
X-Gm-Gg: AZFdTZcJXWE9SxMsvghwVJ94BWH9h7hqYRBM5u03eVs3Xz5RFB2dog8RFSkxbCffLBL
 VRInrA6pRFt7oKOQoOYIQJTp1yroAJsUPkJEgjh1NdSmNiEf6YCW9Y0hiQkUM9j0dUKbrBmKTyR
 2PeYL8QY+fifshkRDJFPL3EivON4aRN20gRM1ab1rSO9QkEA7k3aC+jibveISxaQKAZrUkTk0ut
 URNaG4YBB5NqmZFeopOiumBW08ZZc/VZxGROUyF2+lv3TB7jwcnBWOdxF8M4maLWNnfdnNspNMG
 CFUShOes0rleTvZ2db8KafkRkLBRk66ABVrCjgAjtlGRO76FhWSsc8lveXonDCaVubJrfHDwhPT
 EY0bHCjNfaeVCbf/V6q2aG4TqPmg0F5Db2ilWwLWwJJg4qociZ+Y8fWia1ivNWX9FQLqZ6BJzTv
 Qz6Sg372rdP4aj/onZvNs7guiyrkCCrbHvTylZB/Ca3Dx0jhBsorFfAFVKLFMQFgxS485RHQVW2
 uL5jsFxpJ5ui/X/mcRWEKJQdu27OXwgf8uBiicLmaM7t2r7wmEIgdZ64454y/hN5eZyAzPF2Glb
 giVuZVCWrWon+/+LRNPrWB24mUY7HE0g3B642hCXS0BFoQg7kEzLQurIZneec0AZsfq9
X-Received: by 2002:a05:6a00:22c6:b0:8e1:227e:1b99 with SMTP id
 d2e1a72fcca58-8f0a2e4dbcdmr1013571b3a.35.1797399015279; 
 Tue, 15 Dec 2026 21:30:15 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm3821107b3a.14.2026.12.15.21.30.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 21:30:14 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: qemu-stable@nongnu.org
Subject: [PATCH 1/2] target/riscv: Generate access fault if sc comparison fails
Date: Wed, 16 Dec 2026 15:27:58 +1000
Message-ID: <20261216052759.902340-2-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216052759.902340-1-alistair.francis@wdc.com>
References: <20261216052759.902340-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x433.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

This is the second attempt at fixing this. The previous commit tried to
generate access faults, but didn't correctly handle TLB_MMIO. As pretty
much the entire empty address space is system memory we didn't generate
a fault if trying to access that, when we should be.

This second attempt fixes that by using probe_access_flags() and
checking the return flags.

Cc: qemu-stable@nongnu.org
Fixes: d107b748072c ("target/riscv: Generate access fault if sc comparison fails")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4100
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/op_helper.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index db4cea326a0c..e9c0207e46d4 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -295,13 +295,23 @@ void HELPER(sc_probe_write)(CPURISCVState *env, target_ulong addr,
 {
     uintptr_t ra = GETPC();
     int mmu_idx = riscv_env_mmu_index(env, false);
+    void *phost;
+    int ret;
 
     if (addr & (size - 1)) {
         env->badaddr = addr;
         riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ADDR_MIS, ra);
     }
 
-    probe_write(env, addr, size, mmu_idx, ra);
+    ret = probe_access_flags(env, addr, size, MMU_DATA_STORE,
+                             mmu_idx, false, &phost, ra);
+    if (ret & TLB_MMIO) {
+        env->badaddr = addr;
+        riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ACCESS_FAULT, ra);
+    } else if (ret != TLB_INVALID_MASK) {
+        /* Success: readable */
+        return;
+    }
 }
 
 #ifndef CONFIG_USER_ONLY
-- 
2.56.1


