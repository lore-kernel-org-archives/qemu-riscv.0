Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E427606A692
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSn3/bMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgVz-0003Av-3Z; Wed, 02 Dec 2026 04:20:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVi-0002Jf-HL
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:25 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVc-0008Ft-L8
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:21 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3ae691283ecso6156359a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203205; x=1796808005; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gxOJl0E15vHt5jpRIsTqed2XoraO4pMbicI7gp9PiZA=;
 b=LSn3/bMVxrRF/kw4Dh2ZPWfSnJ/B7pZcyUmz970UxIvmJFx2PIrnW1tC1lWvBiCsS3
 yvX2Wesjxpmkc6/Ud387b6jYH7g/vc/yz7PnPoSs31gSbd/WJPFnsJhi2a4kniUgiqgJ
 L3QHEtPie2gGMwBx5b73WxQDHOqMbWWcQSnDkrotAjYm4h6E0LTt7WfiXzkeEiXjCahJ
 dsSvdbqFSqzlspWMc8mf8m6mfyti3oSze3reBu7QDhBS400wOYohi09z3FvTTLYErg4L
 l6P242hXxMsx6Aeu2A9YkzwY/MdjUyMm+PVvOZulRXTwSAnCS6OkEz4pFBydLMMXNI7s
 tcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203205; x=1796808005;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gxOJl0E15vHt5jpRIsTqed2XoraO4pMbicI7gp9PiZA=;
 b=0oyWwwgnAZ9xhM0bZeO/ZwGzEk0FI2iQX9lsiNgy9ARBo1KkT9vIbcxIaYYOt9XxNa
 hPX4+Iok6dG0VIJZXHB/QY4+KqEYHyKpsVN5RvgbEMIl3r02JB51JI9ByZMjLkFJRhdx
 fSA9wftL6S7+livtyOyduDDrYTZTTAuKw9vYHF/F/1/3J562MBoBNeQu5Wsc5f3JxP1v
 Z62ivOXzpWZc9YjbldtV99uhPircBOF0QioZY8/Jla2vph/XC193rqDDB6+JpL9DOec5
 A47z+oYRYOO4OT7BlGjrxBd8DUeUM59t1YKZwGd0xA8CE4meU146jd3aL9GcCAVZKSTr
 E/Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErHhKq3WNDL37g8Cj4tbZOGxLHOn+QznG5YPLdaLK1pqpBLKqrL+VKgQsjq1oqd68Lf9zMVGgqLy3Fp7@nongnu.org
X-Gm-Message-State: APuU4Z9If8Cc98+mYy5dxNMDN5qwFNU5d86GrVuG/Lfy49SMkJpzf28D
 aGU6s2TyBv1oWAwORjUEfQRkhyWzqOcASvsOa/Nj9kHHfCYLTSEfxMef
X-Gm-Gg: AZFdTZftC44J7qrsQ5cIY1vmVB+60MvCtddHAYB5wWIdERDghO94KQE89MusNUWMjer
 RaFXNAxGBT5NGggdQb/8FYUpppwZO1MdzHpEyF1a6InECwJsINttI02+8qpYNaJPgtHUZLxERRo
 DVayqi0ldodm7EdqNJ8HAq4AHFO0guzOlK0PZehu5yFihf1U1pzu78WSlgrM7V4SAdGYemsADhM
 S8NLcQbiETgxHydkHRNJmCusl4NUjDCMCLmijSHEGbA70b1d60N7fH2cu0YCHRxTfdwYXjExxiW
 4dhZucKcywaZZvJ7rEHIE4JdB+vXbzGxdnudDIHkcmf0IkZbgymiDyM9JDlN8KxHutM2O7nNTjl
 fZt2FukBVGUNSGD6qXhd1X2Jt94FFBe8e+Lqc8D+6iWrB+amvd/QFnotFaWiRhXYu/PU4Zemd05
 wz6F1zJGN68qF+AdbL27LEbNuKQyaj5R5OgvPu8D62WBkP/odGv5hpw922ek8KYyo9FUySMPWS0
 mg8rTr/5PkBSLOOpW8FYEebMN4gEb8dEov/9VceCDaWiBNGYLSBPZAssbBWxABamrq8vp968P7y
 a4yK1R02orPJI4prS+CAoButu7KCsw8+Z9ct9vOMPI5l+WyJWvLSZMNtCbR75eKuQ8kmSVmw42L
 DcrgwK7l0ve+tPbrh4/SPveeTnlmec3NhidC1fKN9K5m7ECshlFM7
X-Received: by 2002:a17:90b:3b8f:b0:3ac:b3c7:de04 with SMTP id
 98e67ed59e1d1-3b41c95f0e1mr27482475a91.34.1796203204989; 
 Wed, 02 Dec 2026 01:20:04 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:59 +0000
Subject: [PATCH 08/11] hw/ssi/stm32f2xx_spi: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-8-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
stm32f2xx_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/stm32f2xx_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/stm32f2xx_spi.c b/hw/ssi/stm32f2xx_spi.c
index da1dbb7..e37edd8 100644
--- a/hw/ssi/stm32f2xx_spi.c
+++ b/hw/ssi/stm32f2xx_spi.c
@@ -40,9 +40,9 @@
 
 #define DB_PRINT(fmt, args...) DB_PRINT_L(1, fmt, ## args)
 
-static void stm32f2xx_spi_reset(DeviceState *dev)
+static void stm32f2xx_spi_reset_hold(Object *obj, ResetType type)
 {
-    STM32F2XXSPIState *s = STM32F2XX_SPI(dev);
+    STM32F2XXSPIState *s = STM32F2XX_SPI(obj);
 
     s->spi_cr1 = 0x00000000;
     s->spi_cr2 = 0x00000000;
@@ -204,8 +204,9 @@ static void stm32f2xx_spi_init(Object *obj)
 static void stm32f2xx_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_spi_reset);
+    rc->phases.hold = stm32f2xx_spi_reset_hold;
     dc->vmsd = &vmstate_stm32f2xx_spi;
 }
 

-- 
2.53.0


