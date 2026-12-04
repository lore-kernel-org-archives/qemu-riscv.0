Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5186C606A322
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 05:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKJy8tt6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZLx2-000121-Do; Fri, 04 Dec 2026 00:35:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwq-0000xG-8b
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:09 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwo-0001zP-26
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:07 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so308844b3a.1
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 21:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362504; x=1796967304; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GMnyZKJUA6VGPTIo9bRZ4rGZlP/rC+DzJYeHFCRVKIw=;
 b=cKJy8tt6gs53MWCimx27gCh/Ct/Wwl5IHJ0X47YVW0WMOeHUU26spp3//oxZBi14s9
 AHWOgwCjrR9AgmWBunj2h52mXQ8YtngqRfqPONNj1WE2Fxl/8cSODWCwOCKEkyNFqPOg
 yE4C+GvOgTPydwgdCCv2pQP95bI3WCLJ2IJMa9QT2QuUfgh1oTGZO/gCzXDp+z/ybCqc
 YVeBrJ4lOLqSHtuO96B002kZFtF3QTPcQUj6AocJVkuz2ul3r/aU3Ek0Y8Rrq4cF/pZg
 MGeSUUrzButFPhUBGfgnlAYRoAnb8JECpdSJLBA+QzBDfgwX7dMfTcbcHhaB4lAAclzI
 jIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362504; x=1796967304;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GMnyZKJUA6VGPTIo9bRZ4rGZlP/rC+DzJYeHFCRVKIw=;
 b=1M4CRVX5lzk2MrHX7w5kcP48zOgj8ucbYPDs/HXGDxOHkpRZVD8lVcFvowsSvgVfo8
 d8K1Vz1FKsbcn0oM1Nz4QwjVWi7Kbaj4mkTl+wAUjygfPUSxziTp0NuuQZF8snbxT5p7
 q/IoNl50xArq9Hlxeo6xebJb5mgOGdt/xxYE2vOAkOb0C28QH3E2En85yH5HXwkNFeu+
 EyO/dsjHaoPQuEfElejk4bO1NMZLV3IfLrS7h+5PySdq8wOq/3u3LR8UnwJPTCxOjia8
 ZxXiTzH+PCJW/L9i/sJQhHKRB6SwH96zvu3QxxwlXF4OtAQ2Kl7zBnY/KYfx0okJFSuy
 sx8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEDconIcAwB1U9GjP80Ch0EvW/kexcSX0k8A2UKn/DEHuGkKTf/qngiGe5/Jjdc+q60/i5V1OxmItgV@nongnu.org
X-Gm-Message-State: APuU4Z93KAXWedp330IT4zIxTgZfOy6uRyW66pqo+hx93VIIczq5eZ3M
 yzZAJl3zWXwzLUtY1reRxVg3I/rYm+YLoLER1jJMsg+Ph/aMK3OqF4uT6YTHTEfVW4c=
X-Gm-Gg: AZFdTZeqPB1noLE9xh76sOjVHKTovoLEIxcMSh0z+smpnD1cNFnmPTdOnJ+47Yrdu4A
 SJp9hN3Ty/iEFR9i4NUPqgCm7oiR99bipQATlhBdtHoqGhT3XeTaG2uN9XUVSKV69dxPyN7PZC+
 n8+Xk2dwObSmhE0x7l5UpMaJDSIaHUe6Xp5JARjtp6L1HJhOWKlDai5jqEk37n9+zFc2V6PkNr/
 ++5J6e0f/zv8cCUbO2zi7Iou2WamVQ95JTg9yXIBQd3vaEXe+tlmFvbmrPM70B+lF5WujJ193EQ
 dnZSVTXK9oaDmd0efCdOmcw44zibNi0rjpTGJconmZAWqIrJXKV5tjniwbdgYi9NTTghbep6m0U
 aoOoJjeo93s+91vOECiENVee3jZ4GdGmXRIlJLRxcb2/17dwvyRmYgft9AKkitC4RgqV5WLuZsv
 XaHaAVE+2IIGCFZhMRsXB0ZrE3lxkxrtmYoULMdZzpo9K7dGbxWq7oNbEV6hIhgswXvyP5CgWuk
 PzOWmhCsWA+Jty4MZAJbg9XZiGypCnksiaAe22JXnl6EM1iwEgLPRRibURDwvXb9UQ64DNndfJ0
 zj/LaNKE/6inannegrFrLbCYC4jpiAeF70ktz2QXYR0/QmDPRxYnwcR6oYS5EEf2CHkW2lvXb3M
 Z36u1uo10dSs8U9yLtjDARLZ5uFjeEiw=
X-Received: by 2002:a05:6a00:3912:b0:8b5:9654:d340 with SMTP id
 d2e1a72fcca58-8de2da10a31mr1050632b3a.33.1796362504510; 
 Thu, 03 Dec 2026 21:35:04 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:34:57 +0000
Subject: [PATCH 2/7] hw/misc/sifive_e_aon: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-2-76f33ab672c5@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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

Convert hw/misc/sifive_e_aon.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/sifive_e_aon.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/sifive_e_aon.c b/hw/misc/sifive_e_aon.c
index ff2a7c1823..cc7615c869 100644
--- a/hw/misc/sifive_e_aon.c
+++ b/hw/misc/sifive_e_aon.c
@@ -261,9 +261,9 @@ static const MemoryRegionOps sifive_e_aon_ops = {
     }
 };
 
-static void sifive_e_aon_reset(DeviceState *dev)
+static void sifive_e_aon_hold_reset(Object *obj, ResetType type)
 {
-    SiFiveEAONState *r = SIFIVE_E_AON(dev);
+    SiFiveEAONState *r = SIFIVE_E_AON(obj);
 
     r->wdogcfg = FIELD_DP32(r->wdogcfg, AON_WDT_WDOGCFG, RSTEN, 0);
     r->wdogcfg = FIELD_DP32(r->wdogcfg, AON_WDT_WDOGCFG, EN_ALWAYS, 0);
@@ -304,8 +304,9 @@ static const Property sifive_e_aon_properties[] = {
 static void sifive_e_aon_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, sifive_e_aon_reset);
+    rc->phases.hold = sifive_e_aon_hold_reset;
     device_class_set_props(dc, sifive_e_aon_properties);
 }
 

-- 
2.53.0


