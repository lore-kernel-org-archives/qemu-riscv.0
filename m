Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D97606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr1m3zf3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYVYZ-0001ZU-7U; Tue, 01 Dec 2026 16:38:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPy-0003Y6-UN
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:35 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPu-0003ky-S6
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:34 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so7759693a12.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 11:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152889; x=1796757689; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PkzH5P3FJqlfVOPtpxZiFmwy4sh8pU5DohDMOnTGzdw=;
 b=Jr1m3zf3M3XOhCKpL1bS4kQkxp8ZRMB/+B6LbAw1p5gAeHx5RWsZd4JAHjuDFV70I6
 mrrBMm4Bm/5ELC4mbJSwTpOLHrKRnP/tewzS1MDX4gWwQpjxG5YGvSHXNRrNQ9KLeC79
 dI+uKaJGG81oCfa6grxEpE/i3odiKsjGBARbi0hGGf5Q2rxQwzMzME7oCGeDyKIJae4P
 IrQaOum9jhZWQnkwh1qMGJ+DT02CBwrhBUMSxeAnbbZsiFUtUD85D4RlFQAnQd2+zSeO
 lEbRU4lOPBL1lNka3J23uFbSsQXWyBGKV8r5AgvUqrOvGFO4Wg/WdKQVz4fRuxtwnERd
 fKPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152889; x=1796757689;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PkzH5P3FJqlfVOPtpxZiFmwy4sh8pU5DohDMOnTGzdw=;
 b=Z9mQGV//+bklqgSgaouxTo06744ZwIN8XnEG0yZ4WU2ZxaNd5bdhJ5XW/ENECWJeOt
 0nSYeNqnwFkHZjfGOmMUoTiYXBc6avt34tx9r5JAtoKqXU2/bt1aIqOEebv64ykS9+Bi
 9kX0Q6oJ+wmSfPDS58f+ncuwTMUJt3J6YmhhM3H1aEwVV1z1wG0t7y9hWh8th2hGe4VW
 OzkzO2WWomQduVzALKR3C4dG+BD1Yqfd6c6TXkrRuNJg4gEpDMGyr4WLf1yRcEXAOOHb
 O4v1Oyuh367TQeSYq9eEACEZ5HkF2ItVg/YwDVPlkBBTb9NO3IoMazKRbeAwKFxaevGa
 ARFA==
X-Forwarded-Encrypted: i=1;
 AL+hErF209EVcnc+Z/xo+vUkyms1nmzxdP0DovQobwecrCZov0sOgsMA4ODG84bXzFbePUm7wa77B8VU5zvR@nongnu.org
X-Gm-Message-State: APuU4Z976gLtkQvV6r4droutFw2O4kYCz9HLVTIFxoVkGj5qsGRrjBKZ
 MfavqfZls2A77Tya/fy/lTuxqUJYSLDZ8QqVEictKOiXiN8OiXRWYA1P
X-Gm-Gg: AZFdTZfFN67GRSNqdOOhE+GkyDy/DrWcJlVSjzUKNmAf3R05Y/ynpDdoJqwKEkZuAL6
 0QwoECCc1apYh2e1gMROgyIk/XS2UJSq2TS9VbVVvNHi7JPvkc5Nj7KMNQZ1f47OsHhI90l9lOQ
 KKt3X2/+LFJD4FCwzyT1ps3pNF+lRoKF0NeE68ed0werHX1fkWWlhMB+mzr7MHh1GMYtOXznZxe
 pi/jeNsbGS5169qt6txwssB2S7KyIU0no+oE7Z2BFiF0RWzzrpnq9ZZcbc+1T3aWPmUH1z2FlFw
 bXiljY/+p6HlT9eY8G+0inzvdKgd6K3AGTi04oKk/nN8afNSlCTGEzBb6AqTJFScAJenz3hUnLV
 vv2DElhrm5h5Z2CJTntTHsS/nN/wZk0ou86MoFawGIizeSxcBAgHMCCnbipdz07k4jsnlxdPaPk
 3rF0+T9RXMI0gd68pQUdLsYCJI5CGTA4dlV3dBsSJzOiCQLJwZ3ySmFJlmPEsAN4vqFtlEdyFCa
 zuYsFd8paXlbpjF3+6cn16mD6nGUPQdr3YCCDHFI+MGYg/WUH8iUslJj41dwuhXqWm+D+K7olHl
 Q4WyWKiEZcYJVqt/Uy4pPVEj6K5tJTMcnpNthMT6uBn9W60rxR4ANvr33T0QckMxArON2XEsMgP
 bQuRSSKcH/Q6YHrxuKqz+PdImb/F3Lbo=
X-Received: by 2002:a17:90b:268f:b0:3b3:a421:7e00 with SMTP id
 98e67ed59e1d1-3b41c8d4831mr35457968a91.16.1796152889286; 
 Tue, 01 Dec 2026 11:21:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:25 +0000
Subject: [PATCH 3/7] hw/rtc/goldfish_rtc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-3-a447e795eaf6@gmail.com>
References: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
In-Reply-To: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:38:29 -0500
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
goldfish_rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/goldfish_rtc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/goldfish_rtc.c b/hw/rtc/goldfish_rtc.c
index 5354a6b..f57d021 100644
--- a/hw/rtc/goldfish_rtc.c
+++ b/hw/rtc/goldfish_rtc.c
@@ -236,9 +236,9 @@ static const VMStateDescription goldfish_rtc_vmstate = {
     }
 };
 
-static void goldfish_rtc_reset(DeviceState *dev)
+static void goldfish_rtc_reset_hold(Object *obj, ResetType type)
 {
-    GoldfishRTCState *s = GOLDFISH_RTC(dev);
+    GoldfishRTCState *s = GOLDFISH_RTC(obj);
 
     timer_del(s->timer);
     s->alarm_next = 0;
@@ -276,10 +276,11 @@ static const Property goldfish_rtc_properties[] = {
 static void goldfish_rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, goldfish_rtc_properties);
     dc->realize = goldfish_rtc_realize;
-    device_class_set_legacy_reset(dc, goldfish_rtc_reset);
+    rc->phases.hold = goldfish_rtc_reset_hold;
     dc->vmsd = &goldfish_rtc_vmstate;
 }
 

-- 
2.53.0


