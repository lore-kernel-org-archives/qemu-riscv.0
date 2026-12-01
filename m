Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CC9606A683
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=QZdsLKTx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQJh-0008DA-KQ; Tue, 01 Dec 2026 11:02:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIq-0007Ue-W4
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:02 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIo-0001pi-Ei
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:00 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so50934065ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140916; x=1796745716; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PomVql+Gi74diQmjarYSkN18ePdgrl5DjBoO8ghSqHc=;
 b=QZdsLKTxVT6A/+nyFCKK6kNUjZdatH8vZ4n2nCf8WqYh0TdRUTqmooxN2W1V7biAtZ
 BZZ7yiDA3Cl4p5Zagl1xfZGTL6YmYx3gU9l1NEX1ASdzH7B5gn7eg9+pH+avQEU1eX89
 OBfbrdfFZGgZfCXPSNo/b7pP3mmr41hpICa18wwfo5M9aeWMNOZ55iORZ/BidMRxZo8J
 8Hc1gfaHQpz/+FfNRUykQaW487y6+FqnX2dXCI2bn0s2mOiYZgApXL2+A8Tpjhxg1tm6
 7gVqY9JfqZfHO8J26t7v2Xpjw6IwEhQ23Qime1ZWyXF1xJ+OUFl9kLBeTk/mKG5W0oKB
 feRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140916; x=1796745716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PomVql+Gi74diQmjarYSkN18ePdgrl5DjBoO8ghSqHc=;
 b=HecEqXfjsor8HZTuxVUaF3ROyTHoFeh616Rny5ni5skOZxGLn0cpvq1XmV9Lj03pvD
 JnSq0Fv1hWklWDBo2d7dGk0OePb9iQkwdWHSiGgJzT1JEyKdVzmuDCJz/C8pGw8IP7sl
 CzMwlpf5RuitIiJ2wBURKqGYBoTvN4zVat6nqP6nwgjtV59GVnorfjFyYeMtxQCAP1l4
 LT5G032gIBOr1bMu6V08R1GEKx1DFqi0hguKUR3u0V3FbB2PJi1w8JpMH5h7i7X/0eO4
 omFTT5wKUr6F9M0nO27yLOpwVQ89eeL7R8yDeWENDRSSIPtagjkrt15rXGkKxpqgXSpU
 cRJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHDGXkgeY/7Q38E9Y37r83IjL9NXKt/7q8djqwriI+pYrknQJdJXyWZS7p/3XXxF2FUyOwYPO/upt+7@nongnu.org
X-Gm-Message-State: APuU4Z84S60eCklUxNfvGoJYMTt3e6ggw/bCt2lBxcRsxF85Jext9As2
 z/+M8QWBGJy+O+v9T6jac1+NzI2DoVcZmCbQA0AnrMIUcZDDIkj9b7C7jysoVTjEDjI=
X-Gm-Gg: AZFdTZcsNPdcbn0INLM3IG/Br0VCc5x9/WDiymSJqvws6vT+tCq5jwW3ebGyc2A3n4e
 fRpDeOOzAUPPip7I0EKU7vorBtr9rHndZKkcH+jTMDFwuLxY9+QYjo+gytdY1285fAop0zLUahf
 J9/xOaDn9tIgCDfHzQuis0IiVYgfA6AwZlnDV/O6wzja8f2AhN+ktMAWt8YNOv+76hTI5UOgrEU
 P2udTwQIcqAR+ff4ZTrutU7A3Lo5XAThdVd55EVOxPypD6E/tufDW9Xy3gqOPJ/IQrFPrb64B20
 IqMo6TZOzOiWUtWJkM+kpgsBjQ5oBUuHi62ij1ItBl+QtY9xSZ/ET42MVOd+VPCd+2JLuJO/xT0
 7j/7lbOa6LEOnqnupdz/0MpwOi0jN4yqwexy0xjzkiz0nu29aYNyct4XJYVucaKXAutGSwRUVB7
 HjFnxzJ4QFw8iv86cYUfEcTJvr72L5stN+bYBf4K0U3549RdaiQmzyTcU1Q5l6dHlpPXaekV7lC
 vxuSHePmyERGe0ULpIo1fZyEnAHIpg1wRHSZc4WSn0kkr7e/hSDQ2LgNCL8hmWvhhAlYOpkI3sH
 bgwBkiflZGJ7xr55l9c5zDOpbXqd1WiaEPt0HWCwVDRbN5WsBmh5s4EbQCjqEI7UsihqZkwb5bC
 Cg82Tq3jjJeIX3rg/lzl3mwNA72+PmLrXrdwnRHsIs6Q0EKPYVSGZRxgBgdwMZQdM8IlzZ8rrYd
 PrsYvTgzMHAD/Hig==
X-Received: by 2002:a17:903:4b04:b0:2e8:4040:792b with SMTP id
 d9443c01a7336-2f03f18dcbbmr380825025ad.22.1796140915800; 
 Tue, 01 Dec 2026 08:01:55 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:55 -0800 (PST)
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
Subject: [PATCH v1 15/38] target/riscv: Add cfg property for Zvfqwdota8f
 extension
Date: Wed,  2 Dec 2026 00:00:35 +0800
Message-ID: <20261201160100.1911581-16-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62d.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CPU configuration property of Zvfqwdota8f extension which depends on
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
index c606c41b6fe..2f9b9636838 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -236,6 +236,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
     ISA_EXT_DATA_ENTRY(zvfh, PRIV_VERSION_1_12_0, ext_zvfh),
     ISA_EXT_DATA_ENTRY(zvfhmin, PRIV_VERSION_1_12_0, ext_zvfhmin),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfqwdota8f, PRIV_VERSION_1_13_0,
+                                    ext_zvfqwdota8f),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwdota16bf, PRIV_VERSION_1_13_0,
                                     ext_zvfwdota16bf),
     ISA_EXT_DATA_ENTRY(zvkb, PRIV_VERSION_1_12_0, ext_zvkb),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 30c404863c8..b18abdd8b9b 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvfqwdota8f)
 BOOL_FIELD(ext_zvfwdota16bf)
 BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 91e009072e6..72ce0b4fbd0 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -706,6 +706,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfqwdota8f && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfqwdota8f extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 3320ae7370f..a5b6ad8c7cc 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvfqwdota8f ||
         riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
         riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
@@ -92,6 +93,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
     switch (vsew) {
     case MO_8:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvfqwdota8f ||
                         cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
-- 
2.43.0


