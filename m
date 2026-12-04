Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EED0606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pbbalt4U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZLxA-000136-Kl; Fri, 04 Dec 2026 00:35:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwq-0000xD-8F
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:09 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwn-0001zB-By
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:06 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso216122a12.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 21:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362504; x=1796967304; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xa7kkfYoRj7fnF1641TH3D7kH3sW+rJhxdvCSPDDDkE=;
 b=Pbbalt4USaV86uD3UzvU2wIP8FDe0amzXK5VsEYiQIb1C6hm3VyYDAoFDh3knsQeRu
 iAMXSkmm1i1uXnW+LA3q8GIDEPPguySdxBvWk+eh/KQS/M+KMXrKaOcAASS/8M4mIctE
 X0FnSbYij+81qsAt/ZdJGbO7dM3Yj6beyS1HeqTVvDv9XPu2yEL9c2LbZP2Kc4i+UoFx
 JDIgGYwvopAoITXG5Dbt7cvO7QSCzVs6BhnA9fSMXvsVC3xFT4pIq+8lvGxOPLjhIXAz
 wNMTPBB2x/V0BC7EfipKHe2lJ+B0xIdMOSKBsazGiW0LSOPumsdGmDDk22ba13TyyIXt
 0uuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362504; x=1796967304;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xa7kkfYoRj7fnF1641TH3D7kH3sW+rJhxdvCSPDDDkE=;
 b=RkFZ0jnQn4qUs9mrrwZVdSEb+LWZSnGYLLCp/uZsIPcDhgElGldfE1Nsjkbm//UHJc
 LpZl36w/1Te+zZtyo22dXuuTwzXgwWEy4BCgS6x41WVoSyC+ossq8Yn7lXheFUB2SKPh
 JLWvYo7iApmIAGMD5pu+5ZeRXw1dsVlOlT6KGqXxyccDo9uRl4B1LKPx1zA8htV9MLX4
 4hFSbsmQHZS3Hgbzr3v6Dx6XFW1uKQiZfzKkL5joc4ahZzO5UMw6gzBrzm4MyG5Spm9b
 +pyeEGSxbhxr/ACseewuObl/+K9Rv0296XLhIPzG8q04kIlKFN8ohR7HVSDteF2AL+54
 Nr4w==
X-Forwarded-Encrypted: i=1;
 AL+hErF9ytl/1fvhHEqOWMnO+7lr+4empiYOPObA/4mIkcZn07RtPW4Yi28nEECj0GI3vblFUNl4vyvUnv9f@nongnu.org
X-Gm-Message-State: APuU4Z80wCFrc8uOWSLKxpeiqO7gmDNAqTCzhC12O8c8gRQXdUXP2cP5
 anCG/JYVMIGv9o/rvrY4DsiBIuIbx1yfYENxDUhQ5WRWag8lSjSoOJyilZqycyY2
X-Gm-Gg: AZFdTZe816kpguTuVK3qdVrKy0n1z/KdO/pF02jIpr1hxC3vl9ULd3BgsHTRGntYVvO
 bJ0cLzaHbgWbFrCLOl7OEqgxgUm8h0gbLNwov45IEIgaRIrjYxMuYZNJfvk/Yqtj7yBwpuQRGfu
 lJBd1TwYP9oLqhCap9x91ywndD4vZRlD5Rvx0oRGQ9PomU+fyQR1IhpsuSjtAxbbwZQS6AlTiUV
 qgXavle/IXP/7PnrtS4NZcRDX5TbvFnj/4RU690P3FXY7/dgq7XA4Gm29rrrPEEPs5MeiysodQT
 4dvqf7VK16P58nvW0b6kZn8lg/JH53Rjj3D+4fjp8oAWb53GE7ct+BZdMdcFQg4V/rf1x2Wn5yV
 gOWPSjr4Mw9IYcmW5N/T5h5oyxvUbZ6sZZaiuIFI+mfL2xNGVbcAegiG4+N/ATmld/psep+a1RH
 Vkz3+5XojH75Rm8/Dd5+XgkcNHQ/wwHxdrFhn51BpOownCamJOKbwvdV/de+vS8q3u1PbKX45C5
 1eDyMuuWzEkgM28dNXjFkgLzhnm2YNMisg4GikIWAFeW54vvf9f3QPjrAVcVsNkPVOhCOyJWyjs
 /lIdcA5DsvkpNfeTqWPEYjoWhIyVZmpqZU51XNX884Amrh2MNiNgzwetD1rmk92zqfgl3EmHgSN
 aqdT0JOITG4Y6BjMR1HySBNvABQHMlAM=
X-Received: by 2002:a17:90b:37cb:b0:3b3:acea:46b6 with SMTP id
 98e67ed59e1d1-3b5e069a8f0mr802463a91.58.1796362503672; 
 Thu, 03 Dec 2026 21:35:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:03 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:34:56 +0000
Subject: [PATCH 1/7] hw/misc/riscv_cmgcr: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-1-76f33ab672c5@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/riscv_cmgcr.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/riscv_cmgcr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/riscv_cmgcr.c b/hw/misc/riscv_cmgcr.c
index 0390996f78..671288e97c 100644
--- a/hw/misc/riscv_cmgcr.c
+++ b/hw/misc/riscv_cmgcr.c
@@ -166,9 +166,9 @@ static void riscv_gcr_init(Object *obj)
     sysbus_init_mmio(sbd, &s->iomem);
 }
 
-static void riscv_gcr_reset(DeviceState *dev)
+static void riscv_gcr_hold_reset(Object *obj, ResetType type)
 {
-    RISCVGCRState *s = RISCV_GCR(dev);
+    RISCVGCRState *s = RISCV_GCR(obj);
     int i;
 
     /* Update cpc_base to gcr_base + 0x8001 to enable cpc automatically. */
@@ -222,9 +222,10 @@ static void riscv_gcr_realize(DeviceState *dev, Error **errp)
 static void riscv_gcr_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     device_class_set_props(dc, riscv_gcr_properties);
     dc->vmsd = &vmstate_riscv_gcr;
-    device_class_set_legacy_reset(dc, riscv_gcr_reset);
+    rc->phases.hold = riscv_gcr_hold_reset;
     dc->realize = riscv_gcr_realize;
 }
 

-- 
2.53.0


