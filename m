Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD427606A327
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=V38iYcSE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIz-0007gL-MU; Tue, 01 Dec 2026 11:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIT-0007Kr-4B
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:37 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIR-0008WJ-EX
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:36 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2e9ae391a05so81180735ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140894; x=1796745694; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xnqm0s5YmaoJmbaFt8b3VTOnHjbommUxSG/K4xsBsis=;
 b=V38iYcSEhGOQoU1zY+l64BcL6xK/BK9Sk2TE1grRPNhOifr7L+IgyyjYMow/0N2hU/
 vXQ8Lsl3bS5xv0EcHhPgpjFhPTE3W9GFGzgXOiladYuaV56G3Dr/IeQQHLL9B8vsFJO7
 n6f9gLjUzMMYjaufx34oJQ1ogRkSpflFRYlTmT7DWR8SQrSAtFTb0JFkZ5vtArbKrThw
 YLDLHJq80Isdy+BjM77p+Em5S8wYCILpDorhxQhtmUJwLZl5MJjpi5ZMa0KwxMue1Lwz
 KHhrsO/vtSpTAfLKGFWLpDRMjzOKX6hqJ/ulkMAvPHmI46hQkmQPIkneS0bZ11Pxh7av
 srEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140894; x=1796745694;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xnqm0s5YmaoJmbaFt8b3VTOnHjbommUxSG/K4xsBsis=;
 b=QmtUumuZ90sIy0IVGR/UZjOGd+qLhcheyNAdEamTYn40NWziiIt9uYbf+CyZ6bb1x8
 tHo7IkW0QxHS9ddJEXnzgyi0v1V/SszHOh44KZbMuC0D4FfFWqFbPUqxSS5+rzx6SMBg
 5YB5iW3gXbmMuYqFQipMRcon54sKzKJ5zW774/p3Qg2IlB5k5AxiCd8uC0BsN9AI9dri
 6SuJtNaveYztrMS8p6rrulenmp8yUKsJ3r2p6nqtoAd7JIn7LfCqqbpB4sPCCWEQt4fI
 q6rHwSvXPi/yIdMXsSXq3bw8PTOM5YsNrr0y4cwk2OGoJ7NCOqfJtF7SAJ6kYYX+V5Nt
 gPQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEHQPdvNhZF7D3uCIWsRjUZ87cCC9JEExfsvqhDnDixEC6/C/NxV4t1JtqcPS6t/Iz4G8CddTgYch3b@nongnu.org
X-Gm-Message-State: APuU4Z9NarYXlY3Qc5rXMt0Hswbs+WIn42az6v8oT3BfJ9sET/pWhkyt
 zsJEerry5/MIXbe29PR9Q4v54ZKJpX3z2MnuMqcF04qjf0SzOeoPGzl3wV2xfkSdS6o=
X-Gm-Gg: AZFdTZdcMV2fmk0AW6Cn0Ior750C/Zbx0w6ZqPEhqbudUIAB5kws2kMfhAjj++x02YG
 QEKWKxzNeExea41FltO1HjYalW82hAl/F0nkZL+yZy/MypnNPjPBv+hdqbNHtJSE+DAztBPnKJa
 CvLOwcDGwbWiwHYWJuGYcBoMGkS/ZE+eUr3Tb/Eujgi8/0YMDcrmaveqMSwmAVGUoUX2aFfNotk
 tFt4ctqq4IW0nvZ82SMWhrPQqwffT6eIVE3kugrItLB9Qn5L2pqNvbg5eZ2sM+9ZwxQvJw8g6wF
 eZGvriITaJ/jrrmjhFUvCKwIa2ZXtHpKQWJ2ZkHqPeBl24SkIRzH3Z1+s+86/a1APluYS8ZTC0N
 w+b2iDUnDzbRgmVYbRQZQyODVqEhpqK2Qu9tz2wRcA2lLdjprWysTQ3EjExhJVC6hDBPnnxwpBO
 1E5cqfVlRcRaAQCYfErnvt0xpvka+k6ekpNus+DKtiRoEtck218d/e1lbGfjRpjoW2WA3XGLbYd
 eajkpEavRiRexQrlVJ5vBQiiBzF0qeV81TxYdfB2wZ9GUJAndP3QtVCpXCAyzkNjMxdQpeQmbA9
 jJdSzTwDJBLmSZt0olW47LTTG+v0V++PUa0k1TMkv1LiqzjlQCl1JRXEQmJvGYp4cq8N4XpxIcc
 eE4jnU8lKEoq24xIyLOXWK9lPuRXYwglKLJk8M+BhvH7pLAzywuff0KE1dbp745fmgrSx3kPJPH
 GV+SLH2K0m/l4moYdnVCVLJBd/nlSIrm5T9LQ=
X-Received: by 2002:a17:903:b4b:b0:2ef:d243:6580 with SMTP id
 d9443c01a7336-2f03f18f033mr279628275ad.15.1796140893937; 
 Tue, 01 Dec 2026 08:01:33 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:33 -0800 (PST)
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
Subject: [PATCH v1 08/38] target/riscv: Add Zvqwdota16i cpu property
Date: Wed,  2 Dec 2026 00:00:28 +0800
Message-ID: <20261201160100.1911581-9-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x635.google.com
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

Add CPU configuration property of Zvqwdota16i extension which depends on
the Zve64x extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 4 +++-
 4 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 71363c47d19..2edaeabf3c9 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -250,6 +250,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvksg, PRIV_VERSION_1_12_0, ext_zvksg),
     ISA_EXT_DATA_ENTRY(zvksh, PRIV_VERSION_1_12_0, ext_zvksh),
     ISA_EXT_DATA_ENTRY(zvkt, PRIV_VERSION_1_12_0, ext_zvkt),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota16i, PRIV_VERSION_1_13_0,
+                                    ext_zvqwdota16i),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota8i, PRIV_VERSION_1_13_0,
                                     ext_zvqwdota8i),
     ISA_EXT_DATA_ENTRY(zhinx, PRIV_VERSION_1_12_0, ext_zhinx),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 0c08d688ac1..8bac69a17f7 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
 BOOL_FIELD(ext_sdtrig)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 1c51ea94489..54749125acf 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -696,6 +696,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvqwdota16i && !cpu->cfg.ext_zve64x) {
+        error_setg(errp, "Zvqwdota16i extension depends on Zve64x extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 9cca73033f2..f273c8b0264 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
                                            xlen - 1 - R_VTYPE_RESERVED_SHIFT);
@@ -93,7 +94,8 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
                         cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
-        ill_altfmt &= !(cpu->cfg.ext_zvfbfa);
+        ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvqwdota16i);
         break;
     default:
         break;
-- 
2.43.0


