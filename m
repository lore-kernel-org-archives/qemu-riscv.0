Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599FF606A31D
	for <qemu-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utexas.edu header.i=@utexas.edu header.a=rsa-sha256 header.s=google header.b=duVsipuV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xadfl-0003Xt-Mu; Mon, 07 Dec 2026 13:42:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <samarthsarda@utexas.edu>)
 id 1xadfj-0003XH-Ep
 for qemu-riscv@nongnu.org; Mon, 07 Dec 2026 13:42:47 -0500
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <samarthsarda@utexas.edu>)
 id 1xadfh-00013n-EE
 for qemu-riscv@nongnu.org; Mon, 07 Dec 2026 13:42:46 -0500
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-53dda625f63so2459031b6e.1
 for <qemu-riscv@nongnu.org>; Mon, 07 Dec 2026 10:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=utexas.edu; s=google; t=1796668962; x=1797273762; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WroKyS6ulgXDKN89UD3tYzMblryf1qZDZ/u/ST7uPnA=;
 b=duVsipuVsDtdh1kGS2hoG/fruu9QK1ex7NI726HKjpcrQpVrrA6mOKZPirzpkuUAXS
 8cisrBlu7jAiRmm6NIoC3tLw4X8gGnyhssagNho6Gz5JjaWpvMfLhPC4sPnrjJAzEMem
 jcZvHm+XR8kfZegae7dsnKdl2aoyYqYIJmEXW3bpPa+yptQPQ2rbiHaFF6Op3VENxV0/
 FVa5QjGssLJNqxtHw4qO/9Xy61UuwJBNN/GUlBX/DWzjR8Aou5kb4TnvHM/FI/9Fetdp
 bDBBI4BdjSEXRjxSxN8hyPKztj8DLm4+gxe/pfo1VGE7rPXcrPZ0eckBrfdeastangQR
 dScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796668962; x=1797273762;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WroKyS6ulgXDKN89UD3tYzMblryf1qZDZ/u/ST7uPnA=;
 b=S3GzwjgscjlnghZs18JmrWh1oLJxO99Zgb+h+jo1eAO28mSAGK4r+3P5IfykTIPpt0
 hPS6RCUTd7mjP6kqNFZ983FU9mNHoyOxnynA7yltY5DKMCOjcgtyxh7qYCV4qf852eWa
 kUsWrubX6iYX+V2tGJUOSBg18Q1zF4oBrIngxIE/scjup7Ew0YNQr2W7tv8bL85GKlQW
 61bT8TYh9/x33mBOhTKGxnPgSbrxtdY3pBa5jbCdF+16buOBV/KiKEqLvTqjqM3Zpwja
 wPwlXo77ZW4UjwFn6Sww5CcLMYzZI3FABh37SDrAm0aHQBPOG+N40xmtKtylqzJ2lfsP
 pfZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEkXDcc/bCKbmDXKviNH05zQJqBo/jyEHbXRfOGj4ih94dK0cUZAxw0JxfvbhZNW8M2ugcvG9W/buKu@nongnu.org
X-Gm-Message-State: APuU4Z9Jb3X7x6GlU1/nm52TWliYVgWtG7nh7Lu3UcuU61siNSH9cAmK
 Vu85LnWQX1IP7yXDRITFzONxkq9YrP/S0MZwIa2l1FVraQ6vtWDplaMiUuWYc8s0884=
X-Gm-Gg: AZFdTZd7x6/MLnrsKy5Q4fGhQMarEmtm0y48uWnoQVFftGUGuHr2SBXckVkdVtfsKCv
 02vMkPgxI5ytwyX0drGQ30AgAowNbmaUkNIInz4bmeOf0fCWQoUrjawsK0DhX2oHqtED+eIrqfc
 YgSJvlI7xlIUPe1z/6oAyvaS8rOTgtNyQibKlf616ZGfoewcsOg3BemSZOAQRt8KFu13o6WirCr
 DBnT+YMPdNOvyVTJvhjRbYKk2t4lrMNq+l76HHVSfwg+RvH9nLhDkREdXpFagMEV1ba3Y0xy8V6
 YELqPI4SIAdzVXLHs5u5O9ARJsOzhUXoqGBqfc6d7GU2l9oxCg4OYKAjLrPjjKpLTsOvYqhGmIq
 fhR5qwfYMAA4iftlJo4qEFGTgl0w4Gsb8WZtjjHCNHVgRlO9dNV1W8Tv3ZEYDg8AiEesJobdHSw
 dJL5hY86ed8GZbjAybk8DEcQGY2YDaaKkjSgRVCOY7ZVqjDjusa0HaZhM2boUr5/sPI6iwki9so
 bnT2wlcd+5+VVabtvp5Qz/EIxhQmlckOifoQk1AQuJE1Tkm6ZWdIgylGszQSzmJrfOlJlPrlyCo
 AaX3MLEnK/ft86nKZPerIjvrFZdS8wKblxsZk8knJ/qxIkSX5/hHCXH/NB9QFhlRGHIhPYdzAUK
 fOKvxchLSOBH40ojgBVDYiw==
X-Received: by 2002:a05:6808:c123:b0:4d6:9153:2966 with SMTP id
 5614622812f47-57f208b345dmr10152775b6e.55.1796668962319; 
 Mon, 07 Dec 2026 10:42:42 -0800 (PST)
Received: from ubuntu.. (nat-128-62-18-79.public.utexas.edu. [128.62.18.79])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f750f13sm7681668b6e.16.2026.12.07.10.42.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:42:41 -0800 (PST)
From: Samarth Sarda <samarthsarda@utexas.edu>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
Subject: [PATCH v3] target/riscv: Fix mnepc alignment for Smrnmi
Date: Mon,  7 Dec 2026 18:42:25 +0000
Message-ID: <20261207184225.8701-1-samarthsarda@utexas.edu>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::232;
 envelope-from=samarthsarda@utexas.edu; helo=mail-oi1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

When the RISC-V C extension is enabled, instructions may only need
to be 16-bit aligned. Some RISC-V implementations allow software to
dynamically enable/disable the extension through misa.C. That means
IALIGN can change while the CPU is running. When switching between
IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
when IALIGN=32. However, bit 1 must appear as zero when read under
IALIGN=32. The same masking applies to the implicit read performed
by MNRET.

Bit 1 of mnepc is being cleared permanently when IALIGN=32.

Our fix preserves bit 1 of mnepc if IALIGN is switchable
regardless of the current IALIGN value.

Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
Signed-off-by: Dana Coates <elladana.coates@gmail.com>
Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
---
v3: Replaced target_ulong with uint64_t for alignment mask and set bit 1 directly with 0b10. Changes made according to review.

 target/riscv/tcg/csr.c       | 11 +++++++++--
 target/riscv/tcg/op_helper.c |  2 +-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f..aa417f9e15 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5752,14 +5752,21 @@ static RISCVException write_mnscratch(CPURISCVState *env, int csrno,
 static RISCVException read_mnepc(CPURISCVState *env, int csrno,
                                  target_ulong *val)
 {
-    *val = env->mnepc;
+    *val = env->mnepc & get_xepc_mask(env);
     return RISCV_EXCP_NONE;
 }
 
 static RISCVException write_mnepc(CPURISCVState *env, int csrno,
                                   target_ulong val, uintptr_t ra)
 {
-    env->mnepc = val;
+    uint64_t mask = get_xepc_mask(env);
+
+    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
+    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
+        mask |= 0b10;
+    }
+
+    env->mnepc = val & mask;
     return RISCV_EXCP_NONE;
 }
 
diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9..001241cea1 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -543,7 +543,7 @@ void HELPER(sdext_ebreak)(CPURISCVState *env, target_ulong pc)
 
 target_ulong HELPER(mnret)(CPURISCVState *env)
 {
-    target_ulong retpc = env->mnepc;
+    target_ulong retpc = env->mnepc & get_xepc_mask(env);
     privilege_mode_t prev_priv = get_field(env->mnstatus, MNSTATUS_MNPP);
     bool prev_virt;
     uintptr_t ra = GETPC();
-- 
2.43.0


