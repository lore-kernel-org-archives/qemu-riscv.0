Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025B0606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=YbEQ6Oo6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIx-0007aS-0m; Tue, 01 Dec 2026 11:02:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIg-0007Ou-SX
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:51 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIb-0000ye-Cq
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:47 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f020d0169eso59596855ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140904; x=1796745704; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sjFAk7FbtUQvpvHrBbIth1UiUEnXQ3CsjLO7l6HogBU=;
 b=YbEQ6Oo6NOw8ucAnJqQEA9neBok10tntzGdQJJNg3BcZn8k4lOt0NHiEHA35DvFny0
 hKSDabtjpy23JdpWP+CXVh1RSYSD7cyF0w8JMgLiecL9KpELrEiIuxwfSkcvJKgvBJu4
 BSxla/4CgHlYCDsSaA5wZCo2j8eYb+rWGeVxSp4sIjYbDI5kQINt5SaeXhr0Zi8V6J2N
 rRuO0GwweoV6gtnMir5bEkdKS+Q5pdG6+7o3qYvj3WsjMl5Km3S40joRfYfff1CnW6gQ
 ohLr1NKBR6AOT+mf4CLGhwcNSUBXvG0nQQyWBiP9e/USCTVhOby0/CvbIkvkM0scx+CT
 h6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140904; x=1796745704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sjFAk7FbtUQvpvHrBbIth1UiUEnXQ3CsjLO7l6HogBU=;
 b=PoAoobEbpD2lMW5becWumIhUuoIS7q2+llcEmVC0o1tl7R+5UKVhCpJzTIfiB+O73Z
 ZzxttApMBTv7GBQofbtc2sf2DG7wPw8wRZgUzAIYMZ2xRe+9X38/nOlquuKMGCO6TJ4C
 P232qKyHVaJ3uGYu2Oo6+wKgWGqzo9Ru+MLhDpi5B+1CLDs/DoOI922nEw1PMtghJE1N
 f2GfOnUBSsClJIj9I2LlxR/cRgM+Qq8yCPj1GzP6dyOoRAcIUCkfFteo2gVpiQkaE+iX
 KuzuUhtt76o/fZ3gWHLCGGx96twUSgc9Irc1lCLzjE9iP6VY0IAI1Ar+eLMIEx6xePT0
 tn2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEnwX99zqeO2Qz/nbcR9bbc5ZVGo8PEleanY76gMMYocvqwE/foMnVU88W7zg6EcvlYcHZZgF1Hesm3@nongnu.org
X-Gm-Message-State: APuU4Z/wyGVQlX+2zVRWU2BGiuMsRVAnRejnkOPtF8htlyPofJIj1+5n
 e26Ca/uHY2bRLbrM+23IWVy+M3gHbLBGUV0ebMDzKoyJjQX/t5QHMdZFmagr7kisu4c=
X-Gm-Gg: AZFdTZe5P8aTXAVoq9dRTW9/cxCHInv2ICjtHD8LZviZGNxbwNBeLfYs63zkmnRG6a1
 hIQSg7OagQq35sjSINzfhEgS5wd3CNefyy+axfUjx9VACVPW+Hv7Fb3kmC49xHOokZ77nqS1JzZ
 95ypDo0Llxb4qCk7SR/urB9dyc5yRE0CNv8eg9xkfJoqoDREMf4khgEepjfaGYlNFchbn5kIlg2
 JwEEYLyORPM6m+6/ROQDpWHip3ea8mHrKuTVYlXEgAEgYfWvR/OKD0mbvantDv2BjdyDdo81ytu
 zH/kJOTDVdm8cK231SGtCinUSLLnN94935oLRC9weqDugAmFQ8rop7Yt0a8oA1dJPTRz/zlFCXB
 HhdINm7y5zD+kS5f+NSf7Io+6Lx8GvURZAJpXcX4XDXGe24zdlTsvNXcKRqzeP0N4pEkIYKQ1q3
 PGxLvCxx6U8Of/YjWXRzb76qNef5oQGGPLp1d1sa0X2DUnAmfggJwxVvZAb31nNdWP4apeoKvue
 cZZx8uzo6w/xX8pT0Fr48PltEeQgj6+n+eoM7VovmVt+TxnSaWQVn+ADZ+wFQ/C3VElmi4teny/
 Dt4pgxlNoGQH/KseZFJut1hx3mv1xvHn2ejT/BtlkcmnmQZqB4ghpzjKu7jHtgHgwSMTXQ9cng8
 N7fMZbYrmH0Jlei8J0FUmwKCtp/Ols8q+yT8IX4AwSzcJw9YNXDMZ+ypdGU80eRmogzqjp+8M4V
 TvjIA9kSVX59kDk2bc2V7qVr7IarrsQ4hgk8g=
X-Received: by 2002:a17:902:cf0b:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f03ef59365mr378243055ad.1.1796140903643; 
 Tue, 01 Dec 2026 08:01:43 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:43 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 11/38] target/riscv: Add cfg property for Zvfwdota16bf
 extension
Date: Wed,  2 Dec 2026 00:00:31 +0800
Message-ID: <20261201160100.1911581-12-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CPU configuration property of Zvfwdota16bf extension which depends on
the Zve32f extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 2 ++
 4 files changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 652e508f12f..51986c44b05 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -236,6 +236,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
     ISA_EXT_DATA_ENTRY(zvfh, PRIV_VERSION_1_12_0, ext_zvfh),
     ISA_EXT_DATA_ENTRY(zvfhmin, PRIV_VERSION_1_12_0, ext_zvfhmin),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwdota16bf, PRIV_VERSION_1_13_0,
+                                    ext_zvfwdota16bf),
     ISA_EXT_DATA_ENTRY(zvkb, PRIV_VERSION_1_12_0, ext_zvkb),
     ISA_EXT_DATA_ENTRY(zvkg, PRIV_VERSION_1_12_0, ext_zvkg),
     ISA_EXT_DATA_ENTRY(zvkn, PRIV_VERSION_1_12_0, ext_zvkn),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 8bac69a17f7..30c404863c8 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvfwdota16bf)
 BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 54749125acf..91e009072e6 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -701,6 +701,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfwdota16bf && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfwdota16bf extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 936a9557b8b..ee327b30d7a 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
         riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
@@ -95,6 +96,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
         break;
     case MO_16:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvfwdota16bf ||
                         cpu->cfg.ext_zvqwdota16i);
         break;
     default:
-- 
2.43.0


