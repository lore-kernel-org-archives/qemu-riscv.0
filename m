Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D84606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbJyQ06p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgW3-0003Jq-0J; Wed, 02 Dec 2026 04:20:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVT-00025K-43
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:10 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVM-0007bX-Tk
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:04 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6082434a91.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203199; x=1796807999; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EMJkUbNYv35xFFyzjzT5i7uKyH/vauJ2BhFFnuB77W8=;
 b=JbJyQ06p3nTwnXqE9WgmgXLf6avI9/SNT23Xlx7v52Y9nx+kUyad5vtvLuxmxhpZOF
 EUxLaw1TZA84Uh1noLFZS9SOzD7nPhAx4DFIvlfcTLdb5iML+G0FO09p6zDbgGOURTBC
 7uY3nk2MhcZ6Ve2fNzjt+kwwPk5pk74J//4AgUlALk3+eTfN0RWOVRdkR5iTAA9lx2L9
 malNV0vMwu6xaVGlf4+BdaOTxs8j8WM6zdMDbG07l493p+0e+AvwwEzEI0tOPjomi2ey
 Yj6xQ423ZVvEY121dBig9gsa9EzAAtoXnRR8kGiYxNsz8DC3KsgC146217k8HbbVeVv4
 76oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203199; x=1796807999;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EMJkUbNYv35xFFyzjzT5i7uKyH/vauJ2BhFFnuB77W8=;
 b=IE+aaxEfQDbgSQ0x6F/BDevDCoph4c/f0aepx1GkWev70/XcXbRq3YXlvwvBMbbKeN
 W2orbzZOJXHxs6/O12rWtfnKuNTTtQtGN23eATxwvhRFf5OrKfiXk5FmYwM/m/0yhrC8
 HiJumloHiiphnKwLfT2Hkt2F+evhPPgV7R9ZJUK6xMehModT2ue9rZNKDQ74d1/836Uk
 dFtjBTUuI8SHAHXXjxcyfzsJjqv7uOxCIleG4CMODvEkClTzP28u1tx5BBXfJnlj4kx6
 ooXo/ZndkPjMchlz1NPA6gQX6DRlegLdJNVYPpzXh2+2WjBvfvdjZ1KhaZy7KosYjTRp
 UwXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGBET6+SC4u5eZiChm2uhGf3EidHd5r7NPIkYOmNQuk2tGfiUOcsRKtR+vx4zcvXTg5rgMBZsjX9XP/@nongnu.org
X-Gm-Message-State: APuU4Z/RnKfu3TDObEWDm82Hufxs2ACKO2y9Dm3Y5CNqXMk/sLZBmGgw
 1SpcKawwRe+kZEMrE6qwIAeWm8SZW5vS3p8/IntKZh6f6QQrS1rgu94k
X-Gm-Gg: AZFdTZfp7Y4sOSGm1e2t7ZmY7H5kUTOkDyLfWOnBewYlnqXLh/uNO7sCaDaZ9tvkNzO
 u8d1/wRJIEPJkk2G5g6BASgOWJupTORD0EL3ECSaIv3a0gyKf7ximOl9oJmP9RazBOpXvjSLfQ/
 5tMLXQUqQaSHIP3nkSZoreH5wHZLVbbNQSPXZCItcOkBrbhbANl+MJxTPNHMyy/RWLzGnZEZobX
 Lb0ggziqamDddNpclg4hHEeHkbRV8jsBAuhP8NC10zilrWe5TkV2YJEWjHKXDDaXJd3C9AS7WyY
 PVy+c4/9tGItgaJE62L1RrGEpBaqkrSPxXmiA7++frdSVF1SUyb6ADnINDZxhZ856IILgEX5JW3
 UknTsL5PjHtzrHyBJ/iQGcROu2QqzgVYAxjUVSKcFznhRsLr9eaUOWb+hbyVPm+kq5fdufJ0cr3
 HKcERQbry3KTG2FWw5MRrvMHKoGVo0gKi9aADGD3eM4ESvGpwIKOKQ1GpeLzlLocafQlA7RQqz1
 Jz9QLyUDIwkOr0HjtLpFdBojcsyieFhflLvBmkBc/QkJiNSyWe+HGnOgcD262Z7N8GE9NIfFDsb
 qq6rqlvj4xsYZZd5rVTSbbg4vRf1+fdqbtEsk+lcA2qNAFDeLb43oVpXZhfasPamPHcz1FN77Mw
 gq1k/OQZw5709GBeAtsFu+dkLUp2fszo=
X-Received: by 2002:a17:90b:4ec4:b0:3b0:9a0d:b825 with SMTP id
 98e67ed59e1d1-3b41cafdb88mr38862413a91.45.1796203198716; 
 Wed, 02 Dec 2026 01:19:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:54 +0000
Subject: [PATCH 03/11] hw/ssi/imx_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-3-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
imx_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/imx_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/imx_spi.c b/hw/ssi/imx_spi.c
index 8e014b7..6d2dd84 100644
--- a/hw/ssi/imx_spi.c
+++ b/hw/ssi/imx_spi.c
@@ -269,9 +269,9 @@ static void imx_spi_soft_reset(IMXSPIState *s)
     }
 }
 
-static void imx_spi_reset(DeviceState *dev)
+static void imx_spi_reset_hold(Object *obj, ResetType type)
 {
-    IMXSPIState *s = IMX_SPI(dev);
+    IMXSPIState *s = IMX_SPI(obj);
 
     imx_spi_common_reset(s);
     s->regs[ECSPI_CONREG] = 0;
@@ -478,10 +478,11 @@ static void imx_spi_realize(DeviceState *dev, Error **errp)
 static void imx_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_spi_realize;
     dc->vmsd = &vmstate_imx_spi;
-    device_class_set_legacy_reset(dc, imx_spi_reset);
+    rc->phases.hold = imx_spi_reset_hold;
     dc->desc = "i.MX SPI Controller";
 }
 

-- 
2.53.0


