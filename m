Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F8F606A680
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRoVVbit
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYyn7-0002hh-C2; Wed, 02 Dec 2026 23:51:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn5-0002gF-TA
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:32 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn4-0002Y0-Cd
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:31 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cc758830601so9929419a12.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 20:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273489; x=1796878289; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w2j7tp3PcrSWO3UY225TfwkylF+/zj4COYCDQmHamEY=;
 b=uRoVVbitrGblxeNGkDqx6L3Wq3cYBfdvueTkdJgL5+z+deeG0uHD8wPrKINgkJvWAe
 NBYG0pQ/YA4Elz2bWAUSTJS3I95ph/otH3r07Ck3uEP0q0T8pY7GA3TUPM2TwxUrYOjY
 OarRfg794pZ+4ksG0ov2s2W9bh/LMjPGjSQoRgGSDEW9t8HfIJjAcKQbOP6Hn/KMwofi
 HgAPrX9XF21nIB1iApcq+ZHzpr/4MkjD7bGzcnOBUQIrEHsYE18FEM8eTra5osVyDDbi
 gPLJi9u7tgUYlfCG3s+5VAIGKrp7X9FEjHXs+edPK4vMi55JlGWuWiRZHbVMW2TOyDBr
 wZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273489; x=1796878289;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w2j7tp3PcrSWO3UY225TfwkylF+/zj4COYCDQmHamEY=;
 b=iMZOmLuwtCJv+NAhcz4SY+lmsl2byzVansf7KyFPrJwhRTs0BEpOswKIN06QaHfTFu
 iwkh/YFYFrC0iozhfWWzjqDxkdbkJfKoeGG9tO20gSrai64s3eDlU6xN6D7dlAZ+3hls
 YFcMsNEdPmiHaB12hyo4fPCZwnWP6XlodSK2gGs4bUlfV3it5EyBPOfhYwDIERqCLCLx
 Kegm1/aPEzsh9fBhzBSKMQccYX0gypRVjOVmIzgY+aRXtTWybqhNQkpc6jUK28s7cEz9
 rdIiH5bXVkMPdf6k4LlQ8oEd7g9qWIsSXhuCkppm3IRlXDW3ieqgo2ENlqktA4cLQfs3
 6vXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHpl4aIL1+9TbizKMZmcb2Jb9ymT9YXfr0QaTz4BeR2cs+3x7gwfcNOlotWy+l2omvfYD4WVDuryMso@nongnu.org
X-Gm-Message-State: APuU4Z8gUVdBzGwoj5zhFGpPQabFOYgZd4N7O/ACQ7JzDGstT1zs7rPc
 QURK5h1+zV/6Xs3iWSG9K2qwZMeA5arEpX0DmPfxlV89dXaHtFxxGTGz
X-Gm-Gg: AZFdTZe8xjcP+O2/eKdo0Ogmfb0xl8EQ7xJl/aKwoSW/IeXhtv7dL3AIejhc6qwwEdl
 J4GDXzem3kNGlSmI4jyUCz7Pjcmr+pet1Gp/k3FWsS6CLGZ0rVsQmq4w84a3fiF5h0EvIS11sds
 mdIz88IE10N5Deh50a6byJgUvWiqA4TFmTvC/WCfAJhzM+iBrVqFxpkRx7meeOzUPWHdqCK5hk4
 jn9aP2lI8DEI6HVJ2XDyzy5y3xewk5Q+zGrmI2LxIDc5/1ZFIe9JeZBweXNoblmpI+bOzEgACq0
 hU7VouE5VucS5sXq7YT15NHwRoIWg73o0AsneFSpE17WEFCvSep6wLdPqIj/a69XqsVEWUFi4PU
 lSqRJU6OHAfyHEjCf65k6USqSBlq1xxtZMwjTGywOqtGOtzVxdmtO08jxukVUbm0tAHZV/a3uxd
 IG6f0eC3mS1xLkKr3gyWhVhzW4UZTgh0yHTv+y70KSyE0SbkIG2eouMX85qNMi6HMhndLkmSazU
 uCpG6cfWCLLSv9nihkRVfr7pQf6WQwoazeU08AfI3IuAFHHn5t/xepU2rxKqzCJm0/O1l93Kxdy
 YG5geu8FVHvzhGSc3tvsMURaKtp8yXUyDJUQukFudjtn4KikkmbyWGnmzDdhyl/JozND/1LxPjT
 sFYZTW8x0bT9B2nAD2/3pvPaY1DHTokM=
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id
 98e67ed59e1d1-3b41c96cde4mr46995779a91.47.1796273488846; 
 Wed, 02 Dec 2026 20:51:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:20 +0000
Subject: [PATCH 7/7] hw/timer/renesas_tmr: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-7-67415f7726c7@gmail.com>
References: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
In-Reply-To: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Yoshinori Sato <yoshinori.sato@nifty.com>, 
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

Convert renesas_tmr from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/renesas_tmr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/renesas_tmr.c b/hw/timer/renesas_tmr.c
index c917f70de2..f5f25abbc7 100644
--- a/hw/timer/renesas_tmr.c
+++ b/hw/timer/renesas_tmr.c
@@ -410,9 +410,9 @@ static void timer_event1(void *opaque)
     timer_events(tmr, 1);
 }
 
-static void rtmr_reset(DeviceState *dev)
+static void rtmr_hold_reset(Object *obj, ResetType type)
 {
-    RTMRState *tmr = RTMR(dev);
+    RTMRState *tmr = RTMR(obj);
     tmr->tcr[0]   = tmr->tcr[1]   = 0x00;
     tmr->tcsr[0]  = 0x00;
     tmr->tcsr[1]  = 0x10;
@@ -470,9 +470,10 @@ static const Property rtmr_properties[] = {
 static void rtmr_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_rtmr;
-    device_class_set_legacy_reset(dc, rtmr_reset);
+    rc->phases.hold = rtmr_hold_reset;
     device_class_set_props(dc, rtmr_properties);
 }
 

-- 
2.53.0


