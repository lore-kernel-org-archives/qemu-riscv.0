Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5898D606A6B6
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeFfMR83
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRe-0002Qo-SI; Thu, 03 Dec 2026 00:33:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRZ-0002IQ-EJ
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:21 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRW-0001sb-CR
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:21 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cdb2e0062bbso5138932a12.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275997; x=1796880797; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H31AILzjXiztF3ga+8hoYRa/I10LRwy5TaXvR/r7QZg=;
 b=TeFfMR83iq0/he8/b/R0kdEGukZWOCEIthngfBjlxHZmw5Nh7F49FjGDRxbkNeMYcM
 T31hO8PQlTz4E76rw2KnFXkL5JLjtPJiWWFqSyiJgmAzpfu2a2RHXitT9BIbZASSkpo5
 d+CO+bwmh97SM1HhYYpjh07L+itAdmTBM7KdaXcbOv/qDdB7ol0qYRG34D+yxwqyyuzN
 a38W0dSx7oP21Hy6n+z1babqnKFPZ8HC8NpiMSqL5CT+ziYd+lkwjhRW/Af+Vfo10Hzr
 7UshiYhkkvNnLgEBQth3ZdWGwxLHj1vhp0jRQXDG2ra0dzR0Z5TYXf81o0wamBPse44x
 2Gtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275997; x=1796880797;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H31AILzjXiztF3ga+8hoYRa/I10LRwy5TaXvR/r7QZg=;
 b=h0PyiwGyAKLkjZ9mdVo6xPZWsWTDvZjm3BP9eaQQ1dcOQfCO17aZBiapN9O9vKYXhh
 nXWGVCHWu7FeP5vVMCnbBaXV5VQfEzk0b7WOK3Rwlh6tOorFctkq2+/1qH479X+VOBtw
 TfHbXYA2ZR22xZEtls5u5ebHNdO4F6m+94/MWvk9P8M10Z4zKRIhDf3BlJzBbdXjtf0Y
 MvrQsgMt98cQLicvPYYi8NqSdSLmA+LQiddKPkj0RHXBHbKh3piYhU0ejGc24blMEwip
 jGPoD3hCX6GeNZveDR8FOXhburku0zi/Bd/maM3zhDxRo/WCYf+Hpn/uj1OwqnEOsFit
 rtAg==
X-Forwarded-Encrypted: i=1;
 AL+hErGslfJZ0X5oM4PPuLVpMkLTj62yEJDMWikq7zgvz1+HNx4CQ7NXGZZZ4bxzVW6Bp0yaYpmWt1X3qAgA@nongnu.org
X-Gm-Message-State: APuU4Z/X4lyBsQObooBgMx0D4ujOiCqrPTjCWFSMrH0MDDX6vZ3+nsO3
 6I5z1bgl3gPyyvHuESt3Dwa3WdsBNY5DjLORznzKlcT7BWNC4Ms95Ft2
X-Gm-Gg: AZFdTZewk3MyhqSsCQA9af9+e2CrnqhqxioMgJv0xZjfE8SwOHgXy97JVhgbFGZIjKd
 CzUBreltRFiiBegcpmZi2RJZUbGMzTqR88j/VkoAuEhgCDUlLUCTlTHwE9F3Ql61FYsoJVfwLAw
 hDJ8A0cJIABL9kPsAdrMZtQz3/+0w9SEQQiouT4L/DmhPKHdRDjaxkElGky5tCskLxOeaepnEkU
 UqFBbPp5v4ZPcptz6eWEJFP8DFZQ2mUh65n2+fVVpzIE8QeM563sw6ssS6O+BfaIYqWHtmE6o5l
 +YiqzynkrwBM41w0WcIt/JiymQg3gLW3Y7LX85Cgf8FO5R0yZM6+yg+Al2G55xtZ/bVGZy2kKc9
 +f+VtmyNAzFs82Y9xjBwzsNAk5jH/JuwSrNNWiZCVDHMMOAE+EBPv85TC6ckwqd61avRKbV0bh5
 c1KBgJgAxvTDru3kIJylF9b3hJdIx9gkiiZl+mpkWNGMd7uT24qEhmBOp01R2k0Iwdmj5nycEKE
 k46rIvd0l9KqeeR6JwxUbr5m7n9t8far6NRX5KtGU10M5H5w428tfoR/PHR23xHZpGbcWv070Cm
 Z/hJAW5EbC0bJ9KeWV6qwkEwgD23IJ4zvy/mAS0hHsrZT9/iWf+JXGormczQiKwNJymdiUjAFmj
 4sVn02GZMGq1SDbfnV2KtplppN0zXKLI=
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b500a3463bmr27369805a91.34.1796275996803; 
 Wed, 02 Dec 2026 21:33:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:11 +0000
Subject: [PATCH 5/7] hw/intc/slavio_intctl: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-5-d4a494311707@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert slavio_intctl from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/slavio_intctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/slavio_intctl.c b/hw/intc/slavio_intctl.c
index c7bf38acd7..19b56dde0e 100644
--- a/hw/intc/slavio_intctl.c
+++ b/hw/intc/slavio_intctl.c
@@ -373,9 +373,9 @@ static const VMStateDescription vmstate_intctl = {
     }
 };
 
-static void slavio_intctl_reset(DeviceState *d)
+static void slavio_intctl_hold_reset(Object *obj, ResetType type)
 {
-    SLAVIO_INTCTLState *s = SLAVIO_INTCTL(d);
+    SLAVIO_INTCTLState *s = SLAVIO_INTCTL(obj);
     int i;
 
     for (i = 0; i < MAX_CPUS; i++) {
@@ -444,9 +444,10 @@ static void slavio_intctl_init(Object *obj)
 static void slavio_intctl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     InterruptStatsProviderClass *ic = INTERRUPT_STATS_PROVIDER_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, slavio_intctl_reset);
+    rc->phases.hold = slavio_intctl_hold_reset;
     dc->vmsd = &vmstate_intctl;
 #ifdef DEBUG_IRQ_COUNT
     ic->get_statistics = slavio_intctl_get_statistics;

-- 
2.53.0


