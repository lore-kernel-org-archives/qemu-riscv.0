Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA14606A681
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 20:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npGKrfPI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdvsT-0007z4-CU; Wed, 16 Dec 2026 15:45:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsL-0007vS-8W
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 15:45:25 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsH-0001KM-Nv
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 15:45:23 -0500
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-91e7af9a67fso15079896d6.2
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 12:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797453920; x=1798058720; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r2g1rdoAl5S2ihlq+RHRAN34f76f4e0PTea3m6g3TWc=;
 b=npGKrfPIrmPHyFFjY65PAC9L7YuDZkmlBEcRILA7MA8a4YZV0YgSPlA3lK/IOv8XJg
 rMn1jZsZYx9FAbkx5ef4F6b2BGpsW/D6UtnUFWlYq7m8BwqqPTtwV1VooTox1Lr8FmVE
 SZsP58DFKNSvG2KX2GiUXlGmrVwwgtEwrtXOFmOAzC6qKRZ6tg74bAvYuK+SfWLNENcs
 FCnsWfmgRBlJzrQXUMId5Gqh/4s1ycDiGUgDTYrsoyd4BVEpRCy1XNijQAlRtQ241bvD
 wKTHNk+XVcltMokj+dSEonKBNSACzxL5MmHme3EsRkjdpCUWkiX9nT2eSbH1YFlj/X6g
 D08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453920; x=1798058720;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r2g1rdoAl5S2ihlq+RHRAN34f76f4e0PTea3m6g3TWc=;
 b=u5F8M4hX/0ktHWKYBBA3Mx2MMlLzcl81Jznisk2HDXvcmBa42CMa41ALobc2GOd36J
 FTmfY/XHN1sutNVTJoSE/rjD5X4ihEzZ4Gh4QmKtY4IT/L7fUCdFh7sxMlcWA3cWrrRj
 ucOAtPuuUzG+RRytqx5zPrWo0XWe4GZF8illBIuAN5eW22v0pUd68JpvWSxzWFEhsGk7
 oDsJcdqv/Bd2Pk6HaxkRK3J0jUnXBjOBvSBsqQpnLmui1EmNWs3nYp40Yaux2O0BA5uN
 KCIfWMe34rQ2pAfEhSJfmVCCO35uWVMnh6yVd44+xvaiWz4AdH4jC/yztmO+a6R7qoKG
 fnjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErESQ6HqBVtfOdEaXMNJ46p9QQAdyTlt7gsxlELaOynYfS2A2B7KIY0v85+pMDokmt4pk9rDGDuHYo3Y@nongnu.org
X-Gm-Message-State: AB4q+uHorqz5H+F6Bqm1+dBmbPKq5bGvuULmVw17no7NU+fNhTCQ7Tx7
 LJ/jHJbTtWDxww4jbqferpsnHSBxBv65XTYoxfXzWKwY83lL7eSUlkFvbY2TqWSTahydyu9KodO
 VUrfKvIE=
X-Gm-Gg: AZFdTZdv+Y5oSzDFdNZkaYmF27PnbirgWPfmgv3Ze4XID5z/Xwp/jKfMzJj3Ucb0ULk
 fMnVldroh3UAteFuqPNuF5OoA5PoCtd1rMh0bViAbg7nVbWX4j1czWddiBQNda9c5HfzGaxZUWj
 hflLpr/syBr3iOj3HozPJVaSLUzS4B7oWU1fDdDsoc4DI0zfqLOfGM28TJe65X3pa9zp7fDRFfk
 KazJeNgCHR1QSrC9eT9Ie8SelvBI9bAwZ1vhF9uudHv4pv9jsLvM2VPXKNCutdUXYkR+9y64uNT
 XM6x12OOIbmtrU48u1D2Dle7RAaMtGxNLj/3slrt8/dHLus+Yvm8MpzqphV2FUwR4/9ZHS0VeZ1
 BlIU4rIVQpjOQoLv76k/wMakPc1INBB61uAl0fJgM9lQnFeNFIUIc8fl3wslM76TyDwsCfDSElL
 jJxFqw7Q/s6ZI7uJBC6qNocXgwktNgn95NNe7gO6FzZMtM772DCKRifH658QZV0XtgGDeRiMpO8
 BvtgQ/q7AE0B3pBOb9pd0oz7+MW5YjRZMCOqE40tRpqNhj1y8zSQomyfIYl0yXFsCkAZoOCgInu
 Ache+KY8XJfFeojReQTHSp/DwsNxBKWnUrWbXb03Z095+YEE6IficVWRTX9HI4kriBoWDH/zyRV
 h3SIV9AeXzA4mPxY5gxU=
X-Received: by 2002:a05:6214:4344:b0:91e:a629:ff9b with SMTP id
 6a1803df08f44-924367dc17bmr58673386d6.52.1797453919776; 
 Wed, 16 Dec 2026 12:45:19 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm27045136d6.42.2026.12.16.12.45.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:45:19 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Wed, 16 Dec 2026 15:44:25 -0500
Subject: [PATCH v4 3/3] target/riscv: add tlb_flush_page helper, use for
 sfence.vma with vaddr operand
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-riscv_tlb_page_flush-v4-3-4b5ace4c4658@baylibre.com>
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797453908; l=3033;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=1sjR+Uoi7Zi1h+or1EjPSfCNvZTC/LaaBONQRoNOKmA=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QL14/IBMnEnT8wd0q6OQG3Ja0P1uWIpdHP6Tc9mL0EN5KeCWE9TmTbCBytT9FCc7x0ASqJ0+ykq
 CAqApNRUhYwI=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=tgamblin@baylibre.com; helo=mail-qv1-xf32.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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


