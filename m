Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B86D606A322
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8I/+sRq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZLxO-0001WE-IC; Fri, 04 Dec 2026 00:35:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwt-0000yW-CP
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:12 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwq-0001zp-0Q
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:10 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so391876b3a.3
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 21:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362505; x=1796967305; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C7HmQfJTMR5pzNVZwlO2y0WIUeMXsQEiF/W9xoUgL0w=;
 b=h8I/+sRqaOeAl9sAyrx9rIgytDk5T0EuXsjSDjAtt25B/fVrb5hE+orRQJuVuQJzf0
 P3c9WD4I1ztHiwDEP0QfTsSHLCv+PWCzqpgklLkIzeGYStcTrHkLD0OFI7DBh+aSaiR+
 iOofEnsN1tp2Eb5p+PkvrXnwb17zEE1Nxd7ui29BbNQC2vJxWKliP6FRQKgAH9rZyAmH
 XAjyAcrzwAib4jPEFawt2hGpGv8RO5pzgv18Zd5vAxBFmW9LzDHd1IucZnI6Nxs0NEXJ
 a0S+Z+Pi/WJ8dmjw1lsrRnisMmpY/SGBz+I/cVlHVYX2j9aom/YuucnDuO6MPAKK0F5h
 tL5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362505; x=1796967305;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C7HmQfJTMR5pzNVZwlO2y0WIUeMXsQEiF/W9xoUgL0w=;
 b=YpJ2ji5JHZC2x2RUZzN1JFil3wu1kesK7ntZfaebHeyUaY/CoSParxdXGWv2k+FiDV
 KtkzQMwdpRSBrAphWuHXgLZgAlN+gPAxs1xaaSRA85kw94DIEfAFT2NDDOMepcOTrceK
 d1Thwu5eGr6gjwIauWwjxFNFj2QrctHBkwPXrlNPchTJSCnO+Aa4nBy9FwBb5YfUDorf
 t3nmDeZDW9PryHlawLJoFWk4dVgQF++FQlj0MTOC0Id+N5RRxPn5eAnCTritToqWyjOB
 y9trAOz/tffwiFMitP6mrPCN//ttbwKq2DMMm51PD8D4iS+YTw8NGWreNjwKkYzO/q7l
 PmjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF0hzYXOeV7uCT7ravEu0TyoQiWfS4qT+9RMKGbzSA7sZwPAKZn1G8KxN68ANdNjhGnMvos+0xLfW+N@nongnu.org
X-Gm-Message-State: APuU4Z+3ilHdzEWnNLRsnncE5hnJARhLTHS7dIdmDvBUyVbaN7vVDmT9
 2uTrERNKwF5DMwT19ZfVTu1khaU+kR+KyewGLZbXR7XLJ/IZYcJCCEUi
X-Gm-Gg: AZFdTZcLJqspBZKZ5utvAGX/lNow6oT74lsqc1g5be/Le3V8R2lCfJzUBI9+u5E99C7
 65bOACZCtBm7683PHIMIFWO1WFTLbL/bvbKjKpCTMtIgQXT3GThd5uFhw2LIhVh99zws3Mc1lKC
 osff8hGv7u7pw0BQKKAVWA2WSGOtd30BvXCt/YS9iyh6f2HxZtQNnm6hS6hL4pYd9jUC2L8QBZZ
 RukcuvvHOgByMTZM5c3HH60hXYOG8fAHZNqrtKTk8imsXZ5Vod38MUYzP01vYbcJ8B2PWvQ50f5
 lsim7yEwkeR/SBImApq6jjohMgRLZU5g1Rodm494X2dIvHjHSzvwDhyQ9BkyI2o/mrUVf49cc7a
 vSD4d9Fe+dtOo2xPYC2UnE1M5cjq7SKWd57M2idyz9EBPEaEa/1gYq/yASTLclFVVb/3Dy9ohRW
 0CEveEoPDAlgyK4pyMwUzbOATPkfG7OLQ3c5JpUX+uxeQGlFYokxj7g0wE9saavemJ6omMfNJHC
 arpCIA0gOtWLH8QLAeuxyTCAjK4Jp13qhOT02fgt3bhmHlv2EK3KFzpOEZsyMX1v5eEUu+gidbx
 BZhekeqWQyuxGLVlPDyWQQyInY2e44k5931ibC1L0xRQG2RqylMNY0TNVz7Sqocoef7ZlGmKMb+
 +5IHscEXT6E+9vI0nbZkoyzdDBs8jXYE=
X-Received: by 2002:a05:6a00:3ccc:b0:8a7:917:4388 with SMTP id
 d2e1a72fcca58-8de2c3710edmr1158680b3a.19.1796362505331; 
 Thu, 03 Dec 2026 21:35:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:34:58 +0000
Subject: [PATCH 3/7] hw/misc/sifive_u_prci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-3-76f33ab672c5@gmail.com>
References: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
In-Reply-To: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/sifive_u_prci.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/sifive_u_prci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/sifive_u_prci.c b/hw/misc/sifive_u_prci.c
index 4674d5925e..1ca1593374 100644
--- a/hw/misc/sifive_u_prci.c
+++ b/hw/misc/sifive_u_prci.c
@@ -128,9 +128,9 @@ static void sifive_u_prci_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mmio);
 }
 
-static void sifive_u_prci_reset(DeviceState *dev)
+static void sifive_u_prci_hold_reset(Object *obj, ResetType type)
 {
-    SiFiveUPRCIState *s = SIFIVE_U_PRCI(dev);
+    SiFiveUPRCIState *s = SIFIVE_U_PRCI(obj);
 
     /* Initialize register to power-on-reset values */
     s->hfxosccfg = SIFIVE_U_PRCI_HFXOSCCFG_RDY | SIFIVE_U_PRCI_HFXOSCCFG_EN;
@@ -149,9 +149,10 @@ static void sifive_u_prci_reset(DeviceState *dev)
 static void sifive_u_prci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sifive_u_prci_realize;
-    device_class_set_legacy_reset(dc, sifive_u_prci_reset);
+    rc->phases.hold = sifive_u_prci_hold_reset;
 }
 
 static const TypeInfo sifive_u_prci_info = {

-- 
2.53.0


