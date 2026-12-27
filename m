Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE17606A31A
	for <qemu-riscv@archiver.kernel.org>; Sun, 27 Dec 2026 07:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=SX6EXA1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xhifE-0004EH-1u; Sun, 27 Dec 2026 02:27:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhif6-0004Dt-LG
 for qemu-riscv@nongnu.org; Sun, 27 Dec 2026 02:27:24 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhif4-0000O8-8e
 for qemu-riscv@nongnu.org; Sun, 27 Dec 2026 02:27:23 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4f1579078b9so1292975f8f.1
 for <qemu-riscv@nongnu.org>; Sat, 26 Dec 2026 23:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798356440; x=1798961240; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IAAa19iswoHoQJf6GTT2Q0+6yMjxMPJWzIrzD6d1fzk=;
 b=SX6EXA1PvT9KHhZb7nvoE18trxEPTFBcsgfAYxQZP0yXMaXAwq1iTi1i0j80EY7nmS
 e8kJdqSzF0Ylu1pu8GEmKV9w0EJjoO8kqGVleluBZjRoC15qas4UQ+Emqej5hMjmi5zu
 Zr/YqoOitfs6C64uIRPH+plncsipvhOOCLjfs3hmh4whlqq6RAbrzlF6LktSuK1T+vC6
 fE/I/TrvanM69/zMtkNC7V+vNZir59JTxsxcUVIIv/aElBMsJCFXn03L3trX+n9gXP9u
 IV/r+0pRuO2p8cU0lSaiHJwIxZ5DW4uqw+pLigZ9w8QTjS7qojxSN+FQlSgAGDdQNQsG
 Ev7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798356440; x=1798961240;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IAAa19iswoHoQJf6GTT2Q0+6yMjxMPJWzIrzD6d1fzk=;
 b=fiVbcnIMHCLCH1d6jSayGb0GCdkRHV3GBtBCe4m6qOuEtmRxAS+5l6vRkiKl2iyE3h
 6uedL9A55QbPhIZtN20xyuqk3rZrXGo6NEZt32NyO18qj4v8FVJDXBHECd0dGC+Bvw0f
 tNgV/Lrm3qdob8pSyjkEa+GV7yRoJczHKwBspuuIxK5ykS4rWqA+dFH6obFU7yM4wkl6
 T+38ABlSiGvb9lnwrJnRc2HEY2W7Egn82WbLRsJ1RkRlPVOlmas/LihK0QLw4iNGyL0W
 Mp6pmK+68T2gF2OAuSQZsKc8n0GodHKUo0JUcA8O5d5VVif0fmvLyQnciWWWOVaoL6XL
 KmCQ==
X-Gm-Message-State: AB4q+uGwqFA9EiTMHssDiy/atNqJTGTFxP8JJeLdeEsKPSXj9Js3QYVg
 Cpu+VSvdNnntNc08C8bxzo9akQlv15FrHgkWNbPvfS8FE/Bfff8INHWek5joaAPnR1U=
X-Gm-Gg: AZFdTZe7voPs21LjcAgMYafZ6KnHwZgvA+yIxIpcl13evob2lfPqCKOXoQYlmB6l1at
 YaIk+z90WXRuBxG/BN6A+7UPnATMLfFig2KGLrDGiqFS7iklnF1osJqK43oxV9OkmKjBa9SxGoo
 9/u8UiJ2RupGdZL0BLfIfaQpRQRUg+Q36mP8iw4uclKblxmacs/D/0qSHqYddNKKc5TAyce0xC1
 gBcry/ufzO2kLjnxaOvsYVTyL+QHhg8TcvmrMff9RFCbtEEXeWlI6hZQQWJKFdRcK96+mLcxfPg
 AK6fseKNkPyi63OeCnCSyD2fi7Lk9RYI4Kef1FRSYNnHg9XFg5GTjetk8lyu07OoYDqIW/xP17f
 ZhFLrFGXnpYbBc0ZfGcnQJMlJHsLsEXrwXh+niDh58vcC3lp/Pr4D91r8e6uAo99Iaz2lscM3zR
 t3BM1YyIrw0LdYAYyH8sKf970jYBKQA/HtxSW8FeSsQuIOI+ztO5oDzlPzouP1XNuK/G/VlZquB
 SQR7HVjS3LdwvVHUJh2NxKJ4x4KObmTYkMBLCG+r1X/y8O4MY3QjYWzPpNtfUH1U1ZPzLCYN3sj
 z0YK0YoQLuavH9yvtWAuZ0ha0cr9JgZt6jbgay3nnW68Jwi2qvZkIoCNkNZdrQ==
X-Received: by 2002:a5d:59c9:0:b0:4f1:5911:a30 with SMTP id
 ffacd0b85a97d-4f159110e28mr10405871f8f.31.1798356439754; 
 Sat, 26 Dec 2026 23:27:19 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm52317463f8f.44.2026.12.26.23.27.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:27:19 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: truncate vector load/store addresses to 32 bits
 on RV32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Sun, 27 Dec 2026 12:27:15 +0500
Message-ID: <179835643539.875759.8883092922731268637@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With an RV32 CPU on qemu-system-riscv64, the vector load/store helpers
get the base address from the GPR as a sign-extended 64-bit value, so
a base of 0x80000040 becomes 0xffffffff80000040. adjust_addr_body()
returns the address unchanged for RV32, so the access goes to the
wrong address and raises an access fault. Strided and indexed
addresses that should wrap at 4 GiB are also wrong.

Scalar and whole-register accesses are fine because get_address()
truncates the address to addr_xl at translate time.

Truncate the address to 32 bits in adjust_addr_body() for RV32. This
covers the vector helpers and the hypervisor load/store helpers.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5281
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/internals.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/riscv/internals.h b/target/riscv/internals.h
index 2fa4abc..fb20cd3 100644
--- a/target/riscv/internals.h
+++ b/target/riscv/internals.h
@@ -216,9 +216,9 @@ static inline target_ulong adjust_addr_body(CPURISCVState *env,
     uint32_t pmlen = 0;
     bool signext = false;
 
-    /* do nothing for rv32 mode */
+    /* rv32 has no pointer masking, but the address is 32 bits */
     if (riscv_cpu_mxl(env) == MXL_RV32) {
-        return addr;
+        return (uint32_t)addr;
     }
 
     /* get pmm field depending on whether addr is */
-- 
2.43.7


