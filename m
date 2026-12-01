Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DDD606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=leenkFOD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIv-0007Z6-WF; Tue, 01 Dec 2026 11:02:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIK-0007G3-0J
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:29 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQII-0007ey-6p
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:27 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f03f3631b2so59409655ad.2
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140884; x=1796745684; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=59hAZ3hl+5D0w+yAmU8+Ldwg8lWW7+dIIbQdEZFTcVk=;
 b=leenkFODuwHPJagu9bAQjeXsjPi4KXZm1jxiSQpTIbv4UX1rTsiOCiE/tg2PE1QpeY
 kx0IoVcaSKQrTRc1rnqa8EckevFeAAq0Tp1ZYS7euMzu6rQ9GkV9nWdk9eXA1HHb/OF1
 2uBEpK86Jlfpl1ettEr2xIr21BRM5xosc6Q2z4JY6DPMe2igVucbSinDxWTGCOxaX9l/
 ueiyNXT/DnSxm+n4q0WZZ4069hMY2AHdqG5WBhMZpKmy747S7nif3RN21DRKlir4LU89
 NAH0GG/S3QgTmoiA8sHKQJNTCfItLY+iNr4IjymW9PPAXMGcviDZdpi/9zbUO3OPK5yt
 n2lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140884; x=1796745684;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=59hAZ3hl+5D0w+yAmU8+Ldwg8lWW7+dIIbQdEZFTcVk=;
 b=bh5VmvhlMBxVbQcE4WJwrY2vzzcqtOcJa0sLBhIj2BB+QjzaFV2ytTkCYfb8DyCRae
 n1ppEYkAi3zbpZaLrI727C1AC0kwBkP5Mw6BFaeWF6ngjq6KJDO6+BwWaJ1bkSEh1OZw
 AAb/Lv5+68s/0uBpsxdsnudAC4sEdVfVXiwrAWEvBZGN//hasaWcwX02CsBqaSb1uiir
 reTrOTbYq5eg0jGAXx7ESoZLx+ylERYhFqQ4gtz9mKtVzUvfmYYMogn57ro5abbkgLbs
 PgryvAL22EU3fIwkbe0TaJlRXnjpwb818zzXkANuF0UjGMWR17L37nbmdG+5ZLsjA4Mq
 fU3A==
X-Forwarded-Encrypted: i=1;
 AL+hErGC53gFIlnMEKIW7zcnOnrxRldLWdfWi3TQAl0Jhewk9lhPBCsGEUQsTytSsZZdAHOgRD9ZvO77TqOG@nongnu.org
X-Gm-Message-State: APuU4Z977t3twin5BNizHsI1s3vJpPV95Uo1ss8j4nom2iUpbwq+w7Qz
 Zv+jQqdP12NevpXwhFL7xCW1rBMPfCbH7QZ7IlapKxlP4Z7skAkDgfRAglRplYSPu9I=
X-Gm-Gg: AZFdTZcbKNCExh/rsCEbVkS2tzNKyJT8/LZBe3BnHYssbl1RjgLBOeR90n/xYpQZDQ5
 Yvd7YT2SKvP4s6Ct6KvSyFVnQXp5z3fW3XLtWKc0kP7qH8gxlZDUom38YBqJskFfCuzY8Vx9sog
 NtryfzHpy0rbWEzV/sVluuv4NZqX9U1KMVAubbzFxvRjyHWG5DLrrHH8e1FqIp/BTuyiis7qV+c
 GT/P8XuGQ9WzAxcXz+ESbW7VK7KVx0Y8wWDrq5z5GxzOHFS6lX/xX35dXQbSug39Zf+Vk1XU9TR
 EW2WQmzBZfbx3KCpomndqrWaT6KI74I237R5KkS0JXF9BCtgubVLcOUyHkfwd8WctYAaUGAgwGi
 +MmZMCJ/TAAhwuryXp+RVryDJLwVZOKThy7HKAuv01i9K/dKmMkZ45RvF1yIm34WXFD4RQxBC3M
 C64wfrdwg3oVior9ys14AoFvExjrPvmCBnbEPBZdFfi8LABoqldhnYaI833U4P2HHQ0EBDOzrfC
 fBTiez742dmbtzKgg5mD9N9QA8lxfAH/apaV8tbM392/+jij0umDToP2FeEqL81ACLyo9sG2s8x
 7njtd5fGz97clebu8ogQU/PxCRPJeCKX5rmn5qJ9PpIFUHGngPT37Y+umFr3xRTsHVCbu7Wi8xA
 Xmh5bon1xLHDjtrDwZ3Dec9lgcsr0licoTUnJUvjyJnL3o6beqkuBeimiTlmfoYblKtiDO3luc4
 fypZaQvb7auO1fw04=
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id
 d9443c01a7336-2f03f21c48bmr329510475ad.40.1796140881432; 
 Tue, 01 Dec 2026 08:01:21 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:20 -0800 (PST)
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
Subject: [PATCH v1 04/38] target/riscv: Add cfg property for Zvqwdota8i
 extension
Date: Wed,  2 Dec 2026 00:00:24 +0800
Message-ID: <20261201160100.1911581-5-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x632.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CPU configuration for the Zvqwdota8i extension which depends on the
Zve32x extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 6 ++++--
 4 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 2e5c27639b5..6a98759b787 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -250,6 +250,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvksg, PRIV_VERSION_1_12_0, ext_zvksg),
     ISA_EXT_DATA_ENTRY(zvksh, PRIV_VERSION_1_12_0, ext_zvksh),
     ISA_EXT_DATA_ENTRY(zvkt, PRIV_VERSION_1_12_0, ext_zvkt),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota8i, PRIV_VERSION_1_13_0,
+                                    ext_zvqwdota8i),
     ISA_EXT_DATA_ENTRY(zhinx, PRIV_VERSION_1_12_0, ext_zhinx),
     ISA_EXT_DATA_ENTRY(zhinxmin, PRIV_VERSION_1_12_0, ext_zhinxmin),
     ISA_EXT_DATA_ENTRY(sdext, PRIV_VERSION_1_12_0, ext_sdext),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 85fc3ad8bb8..0c08d688ac1 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
 BOOL_FIELD(ext_sdtrig)
 BOOL_FIELD(ext_smaia)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524f..1c51ea94489 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -691,6 +691,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         }
     }
 
+    if (cpu->cfg.ext_zvqwdota8i && !cpu->cfg.ext_zve32x) {
+        error_setg(errp, "Zvqwdota8i extension depends on Zve32x extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 172ae0f11dc..4ba0a89f4b5 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -39,7 +39,8 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     int xlen = riscv_cpu_xlen(env);
     target_ulong reserved = 0;
 
-    if (riscv_cpu_cfg(env)->ext_zvfbfa) {
+    if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
                                            xlen - 1 - R_VTYPE_RESERVED_SHIFT);
     } else {
@@ -88,7 +89,8 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
 
     switch (vsew) {
     case MO_8:
-        ill_altfmt &= !(cpu->cfg.ext_zvfbfa);
+        ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa);
-- 
2.43.0


