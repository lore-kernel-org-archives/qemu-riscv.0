Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0218606A339
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSSJnZk2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRe-0002QT-MI; Thu, 03 Dec 2026 00:33:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRZ-0002Ig-L6
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:21 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRX-0001tI-IZ
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:21 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso3043301a91.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275998; x=1796880798; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a9gciEts1FoJJEMrplzJFycFV9+BZMmKIXA4M5NAu7E=;
 b=wSSJnZk2RcnGW1V59bMMyN6NizPQ5lC+66kt4NZWPIms7T4dkgW2qyZM7QzY3HqdRy
 ReY437hfa7Oej6RuPCnEDv7XYbT/Np81+9UMGbPnRkDMT2cDIQkul30W1hj6LMAWZ8Dw
 zi5a/RAp02bK5ZHa2skYa3mWH6Gg2NFBYT73jecRvGeMlbYF7dB/7hAs3vavq/LFqxdo
 o5kSmwNSDDMcolaSAKlSnO6RPzYEJ0kQIcNXkrZXaXXac6Gk03X9UrS9g2y2XnM+J1XJ
 FQoVYRJIQ2dcQXs9Wadk1dcTSHKjJwDvq7m0E04+1xwhqyHH+aMkn6u56W0tEc6I/sJ1
 HgOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275998; x=1796880798;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a9gciEts1FoJJEMrplzJFycFV9+BZMmKIXA4M5NAu7E=;
 b=Lp5zA0SHJHcQG2De+/WNGRtZQ4/QZD1H0Jn/plwWkgo/cNS+kbPAe7D5J5gPfV6ZS/
 AcrZ2Cxg/lCfMCTGfqWpf1maw+HF1ZszgC9wMRzdWo+SFJv4EbIUXn9KnWRDRwaINlmr
 w8y2Mmj7hAxLJONEM3Mamv4NWKAG6tSB705AJx2zkGb0LIcLD/qhHQqFBqsGw3Iuw5Ne
 MsYCYu9NEa1I+pnIabb/QlICuJaaRgWv6TxJ7yKBwd7mCurarnO8V2G78m42fyeNKXkr
 HZ1g8n2nw6RPhR5yrxn6QnOeBXZaXMzJL/oVNKIMplxl+ceKI+l4ea52lYra4p7+ZwNH
 9Gxg==
X-Forwarded-Encrypted: i=1;
 AL+hErE2alR3lBcvXdHKNC4NR9Fq06MgaxFmn1SKNpiDroFSpXB/AlY010HJVCTik7RjPcYA9GM0F3IWaIAG@nongnu.org
X-Gm-Message-State: APuU4Z+PsS08MgzuxMBNcXzuPgntpnVrx0BE+rqwgTlVAQ7IFgWkXmfb
 6VbLIyRbd1RKDpb6KMVH/RXBzkwUWIbyzct+kwUvLw8yjMrt7dz0hDPy
X-Gm-Gg: AZFdTZcNgu3mDA4W+c53OOWwCzmy8opKOOldWUi2Czgk+MncOIQmq0D08jOIzhBhwbo
 4+m1zrAznnXY+AWqTSMkjPYnXlNId8EhkxQ5qPny3Xpg3aulOz0YrsiaF5vNZ+HZfgcBWBElODy
 +aiawu2ufgHdyQCX2zzKyx8WqDG+g+NirohtwQET8JvhkRuR2mQxhONDsXDYe32QT6WAYKF59Cd
 nJrjVWGz+FjlOSe4mO1XpuocRut03Owb/A+mUjwJ15wFmWD6XYsIYKbr9mN4vqlO22Og8BZnhcI
 F9abVJ5CRnzerukr+xuxcGqI4c1JJycm6AntYjnQsYDVcKXTurcSmUw+yAKZen73Ci3p+D0mp8R
 P32wH4xSeohu+HPLRKXvMFlXAkDlbLV+3iubbm04Q70+62N8J9gTP2TGaWE0ypmuZ7nYeDcxd4P
 o+Tfpz2fnqqZJuj0ItX2IesOr0MCiwe1vylR8TZiQKM3HRrLwaYo9uPo3NvWoUPSannacyXGVtn
 nG59D5NoFaSlKBKJlIuNLM6GxMw6aVfIIXC07ADAXY2du4qNBdoeuJAg7nJ9a0U0ifl5QfM2ZjH
 paUX13QFvJXCewkezER2+reAflNe6r8cpynXhEnWdP71fUOEvjp46oha62dFKrsuiaPRZFilXys
 831wkwYGmCaMadcA52KKmooaWx85kIj/aYTGcMqYu9y1AAQndyJol
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id
 98e67ed59e1d1-3b41c8fe148mr37849412a91.20.1796275998224; 
 Wed, 02 Dec 2026 21:33:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:12 +0000
Subject: [PATCH 6/7] hw/intc/goldfish_pic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-6-d4a494311707@gmail.com>
References: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
In-Reply-To: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Jason Herne <jjherne@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert goldfish_pic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/goldfish_pic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/goldfish_pic.c b/hw/intc/goldfish_pic.c
index 16f351a30d..d2fd0206bb 100644
--- a/hw/intc/goldfish_pic.c
+++ b/hw/intc/goldfish_pic.c
@@ -133,9 +133,9 @@ static const MemoryRegionOps goldfish_pic_ops = {
     .impl.max_access_size = 4,
 };
 
-static void goldfish_pic_reset(DeviceState *dev)
+static void goldfish_pic_hold_reset(Object *obj, ResetType type)
 {
-    GoldfishPICState *s = GOLDFISH_PIC(dev);
+    GoldfishPICState *s = GOLDFISH_PIC(obj);
     int i;
 
     trace_goldfish_pic_reset(s, s->idx);
@@ -188,9 +188,10 @@ static const Property goldfish_pic_properties[] = {
 static void goldfish_pic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     InterruptStatsProviderClass *ic = INTERRUPT_STATS_PROVIDER_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, goldfish_pic_reset);
+    rc->phases.hold = goldfish_pic_hold_reset;
     dc->realize = goldfish_pic_realize;
     dc->vmsd = &vmstate_goldfish_pic;
     ic->get_statistics = goldfish_pic_get_statistics;

-- 
2.53.0


