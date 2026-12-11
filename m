Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD17E606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DiypG/G0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc5wG-0007G6-Jj; Fri, 11 Dec 2026 14:05:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w4-0007DL-Uh
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 14:05:41 -0500
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w3-0001dH-0D
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 14:05:40 -0500
Received: by mail-ua1-x932.google.com with SMTP id
 a1e0cc1a2514c-97ccbba8e86so340996241.3
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 11:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797015938; x=1797620738; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r2g1rdoAl5S2ihlq+RHRAN34f76f4e0PTea3m6g3TWc=;
 b=DiypG/G0lKtniVN7lsVzVb5XTeqmYrs319ntAxExtj6AVmsxauWnDN/U6B0QMn9mVd
 WMpgPNC7uHdDrVtUgvOMG6G/gy8eUh7u77gdMOedfvW7xon6fy2DAUSSQEkZxGiT8NoV
 WVXLOoYBvUUa7MTSdhGTrbdtfRhEcvGjaCkJxNAzpcovdsLfVtpC/f0MLj8UU+yOCbVK
 sk2somxojR+td26gDij32JB6P+QFrzpeM78prdmiO+XPErpC/K7ImTpVf+qvOR69yCTD
 k8F7yGLp+JvH9rjhqNTrjvZGdH+jgWO+7ZTWUqLTXfZD/kDhIDAH1Jz1ccTu8F19tiF9
 pARA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015938; x=1797620738;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r2g1rdoAl5S2ihlq+RHRAN34f76f4e0PTea3m6g3TWc=;
 b=M/6pmSajXD4/rvZEuR0qtMriDfCrCxiMXBILgTjjhmqcmji3gvxhosVgM05UUof8z6
 cj1uLffpYtI0nO8VYbCExQncAzyOtRynEz2hLuCydGFx5meRdSjvEpgkae5oR+tlmxPH
 gXzzcejMaU2yQDdiqMaUaSexX4R6O2j71pF3VfaUd8QC1k2/JBywILyTor4GNfnY7qhm
 +/BImnlbKwTAL44geKr7O7gv+2m6YGxzlqXEgk3IwgDsepVdaErjKgi01feWCQU1KVDj
 47G7nMVk04i51IN2TM/UnMZiH+4b0jxayjvGnUIXsOP2mkxXusHgeHctdWJ9Ai+3mi4W
 qShw==
X-Forwarded-Encrypted: i=1;
 AL+hErHb40Lc49MGtCUH6XhdpZuS0ey9t/t9eOGAo/gHUu2qgOpSTkEgC2IkJGylcraUR4nuxNPvlBiTi/fz@nongnu.org
X-Gm-Message-State: AB4q+uFN5LR8mtQ5BMiXovXd1AzDigA8sTWBwQmGTLyDn3M9WF8YZbVN
 rvEKH8wkMOo5rIIyYW7hH8tcbypIGw0u2JLCUPheMVoi94/jD9p2+dy2tilpz/DNmWY=
X-Gm-Gg: AZFdTZcfpTEUw2PK8PZ/MjpVeBGdN4zBG1gvRzsY0dtBYhoS1amlDl2lJ6RfumJrvOv
 lMIZ+yEdpsdKI/8PS4AeHZqg9Dq/YHD8SRVZ2qUEml4Za9o2TJ+YUKj8pAXD/wI9KW909CP5exc
 Q/ji8Y0xjds6ZFUopSdNwghGHHhGFWhwKyYQpAI5G2WYp0HtJ0OrOOjtDQ/fOEf0oTYdBgTlQPM
 6wXB/6iW+EnVoe8GjDzUhwhXoFPTctYcdruslX53h+GxvXwkC/aLc7pdGelvzktiTMfSuUJnRcW
 4+ElOn9wvFlKjxbRAWH2aWNFTMUU4B/KZrJkm0tJOKiml4MfyqHjdMAac1CKxblN0jwaeZJZ0Ml
 r//uT/V1Hw/E3Y8cPDgicCLaCBIALJDRreE9Ig6di7RnnuzZwcIxYs5JECWIKOKmCpEmXiC7Qu3
 nY/fIpAfhwOTdVQNcZ/zCXD0ceiFhZH3+O+WRJ03/lIQVOBHZpN06UC7vuZ9Jf8X52L6nQOTOZ1
 NlTXcLUJMzJbgE12i+Lc2khQT8oUthZymfijy12VK7oa66M/C0t2/NbihzU7Iw4Qyh2KrPB18Nc
 K9O9jhhr2A6obVgDyz/QyX1ooX4a545T2OGOd0nnUXsqh0TXdeEOaj0FEfRQ7h0NZPsHVBk=
X-Received: by 2002:a05:6102:e12:b0:7c3:8150:83e7 with SMTP id
 ada2fe7eead31-7db731004demr2833973137.9.1797015937979; 
 Fri, 11 Dec 2026 11:05:37 -0800 (PST)
Received: from [100.86.14.21] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7db72d5b798sm1406329137.3.2026.12.11.11.05.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:05:37 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Fri, 11 Dec 2026 14:05:15 -0500
Subject: [PATCH v3 3/3] target/riscv: add tlb_flush_page helper, use for
 sfence.vma with vaddr operand
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-riscv_tlb_page_flush-v3-3-1b9a6475d9ad@baylibre.com>
References: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
In-Reply-To: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797015927; l=3033;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=1sjR+Uoi7Zi1h+or1EjPSfCNvZTC/LaaBONQRoNOKmA=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QP0jptIcA/vMdyXG8X+/Ql5QoZKkUIwvqySu44kCoqrhvKbPv7owJVOV2IMlf7oc7hbQX6LZSaF
 tg73K8L8e1A0=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::932;
 envelope-from=tgamblin@baylibre.com; helo=mail-ua1-x932.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sfence.vma unconditionally called the tlb_flush helper, regardless of
the rs1 (vaddr) and rs2 (asid) operands, forcing a page-table walk on
the next access. Create a page-level helper counterpart called
tlb_flush_page, and use it whenever rs1 != x0, falling back to
the existing full flush for rs1 == x0. This makes RISC-V behaviour more
similar to ARM's equivalent (tlbi_aa64_vae1_write), which already does
tlb_flush_page_bits_by_mmuidx() instead of a full flush.

Pass get_gpr(ctx, a->rs1, EXT_ZERO) to gen_helper_tlb_flush_page(),
truncating rs1 to the current XLEN (and zero-extending in RV32 mode).
Otherwise, the raw register value can carry garbage above XLEN and never
match the address the TLB entry was actually filled under, so the flush
silently misses and a stale mapping survives. Using get_address() would
apply pointer masking, and the pointer-masking chapter of the privileged
spec[1] states that pointer masking is not applied to SFENCE.*.

[1]: https://docs.riscv.org/reference/isa/v20260120/priv/zpm.html

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/helper.h                              | 1 +
 target/riscv/tcg/insn_trans/trans_privileged.c.inc | 6 +++++-
 target/riscv/tcg/op_helper.c                       | 6 ++++++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 1cffcad580..0fb082dfe0 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -138,6 +138,7 @@ DEF_HELPER_1(ctr_clear, void, env)
 DEF_HELPER_1(wfi, void, env)
 DEF_HELPER_1(wrs_nto, void, env)
 DEF_HELPER_1(tlb_flush, void, env)
+DEF_HELPER_2(tlb_flush_page, void, env, tl)
 DEF_HELPER_1(tlb_flush_all, void, env)
 DEF_HELPER_4(ctr_add_entry, void, env, tl, tl, tl)
 /* Native Debug */
diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
index e22df6fbe7..20f9e99a47 100644
--- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
@@ -180,7 +180,11 @@ static bool trans_sfence_vma(DisasContext *ctx, arg_sfence_vma *a)
 {
 #ifndef CONFIG_USER_ONLY
     decode_save_opc(ctx, 0);
-    gen_helper_tlb_flush(tcg_env);
+    if (a->rs1 == 0) {
+        gen_helper_tlb_flush(tcg_env);
+    } else {
+        gen_helper_tlb_flush_page(tcg_env, get_gpr(ctx, a->rs1, EXT_ZERO));
+    }
     return true;
 #endif
     return false;
diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index 43192969d4..ba9042c682 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -679,6 +679,12 @@ void HELPER(tlb_flush)(CPURISCVState *env)
     tlb_flush(cs);
 }
 
+void HELPER(tlb_flush_page)(CPURISCVState *env, target_ulong addr)
+{
+    check_sfence_vma(env, GETPC());
+    tlb_flush_page(env_cpu(env), addr);
+}
+
 void HELPER(tlb_flush_all)(CPURISCVState *env)
 {
     CPUState *cs = env_cpu(env);

-- 
2.56.1


