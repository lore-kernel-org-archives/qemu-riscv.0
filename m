Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74048606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhZ5OLbe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYyn7-0002hi-GI; Wed, 02 Dec 2026 23:51:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn3-0002cQ-HS
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:29 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn1-0002MA-MG
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:29 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so8827626a91.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 20:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273486; x=1796878286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=49iJz/6W80mnxSlHAnnMO3+MS/qQXwCEdXaPYoGq8lc=;
 b=AhZ5OLbeFaOKbc8FHOqpGzK81GEq3ogpjtgVQERflpwdQxs45LTYFlXfvbtxPG0uTw
 ZN4KHYZjXQ0kQMs7zIFNO+BmGEs0CEMK5uFSP1fVRlqTQNYf+PYAPZqxQc1fx3Kwz/wb
 WC5q1Zecvaii2L1xEA1LYjjuEZvEbHeXQ6cXZZXWP3eml+wLXexTkvNF/ofwWev23qn2
 XnqHjVg/7C6cVn8N9F0ZotI+RZKebZPaEXpMoZNNy0DChR3S2pkRRdZBQsbRXeeGs/ed
 BKwhDLvghd7g+77nj9/AOJCUZKFP9HRMmBXmETISskmz+S2wL8nJYvI4v2jdG4Mf0WsX
 al/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273486; x=1796878286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=49iJz/6W80mnxSlHAnnMO3+MS/qQXwCEdXaPYoGq8lc=;
 b=AR9HjwnViLSXInIaFg1hV4vLHQDCnCEEFelaZ/eV2oxeiD28Cv8SAd5RyUuHWXoLBM
 fQZHvz7l2E2mB1aeZAR+XXiZCuh0fiFMu3XUYXBqm526Hp3dJXyw+/+FIDa2nxJkkahh
 4csqz56KSFyCRtzSzvpFyudNAr05j0OCCLNr8zOr29btaC0VMEJosbL4HoBdgvJoU3Xe
 dVorkm2YM6/9m7M5HNIiwdzh9gtLgUjl8Gw/sh8ZTwOJ/yCNktHHDNfN4mYnlAjVIfHX
 zrFmv7pXyMCYDNVGldCna9yMRtWCAjbMrekB1RIZFozn5q8Cr/b84LykgrKXcP2PecvL
 fQgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEYrDbzjMFBcfRWIknbeSVtJaTXkV1ryBzMKzpGhj62Vq9/etG4M6S6vMaBn/cr7miwqJUJ6rMjyOwz@nongnu.org
X-Gm-Message-State: APuU4Z+4MRG6LWYIBzz8S1Uf5MuhDq4HpR0AN122NuoSP9cJucvDoC6e
 OyUFLip6JHTiWVQkQSvkpBCX7DEHes8lwKGgwe/8FyQUYz8RFjcW/vfX
X-Gm-Gg: AZFdTZdEEDXVWy76S1M543Pm2kVWpavo3800UEJScHUspr85eexdA32daYTH2M4rwW0
 LHtLp+cVMcav9cirbcJk+gyIlVfr0NBbU1bs3wgjsL0HinITI1jk4NTKBSUND84f8auezylSJWE
 +FvRZErzzTzzBjcbMc3CtJdc4P8pGA+sQ3kxbl3EuNjjz6QtrgyBPeXEEE3RDfmiWuEgSaxxjBy
 wgiZBFbmqEiKelNAi/tzfQiyj00wU404bwXjSDD/in9OjisUNHxS8agGdhF+YcewlUDYfMnvTJQ
 mAwkLztx1V61GRs0pLpmjG73FR4deFbnm2tfU/PmMCU95ggo8w1L3Qi8haIp0YrJrchggZmeLt5
 XUW4unFa2no3WobWCkL94Qq4cRboRQrglPjofFGr5e537DFzeQls5P8hoPn/CKr7D/JwAEpI+XS
 3jK3/CldZrvkTjmjlZdA0bM8hW6+5S7C2w4cRZyNIdEkz0qxIRFWRP6DasZrDAVCQ118wZs1MtV
 TLa1WLRxng7NNzOvFxMjhpygdRGlZ3cuOk4cHvopqxkyK/k8RG8b4y/QVrtHTSMOI/lMRS0rjyE
 RBSeXSca+EcHIYDeNvGfNV91kYWiq4gLtPdFaWSJnpkjUPAlFD3zvp8wfoVTfsI9+9+5c3XI+82
 3dDWpmtVgOya3fgrkbyUvW952fUumzn8=
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id
 98e67ed59e1d1-3b41c9324bcmr39384598a91.39.1796273486114; 
 Wed, 02 Dec 2026 20:51:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:17 +0000
Subject: [PATCH 4/7] hw/timer/grlib_gptimer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-4-67415f7726c7@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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

Convert grlib_gptimer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/grlib_gptimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/grlib_gptimer.c b/hw/timer/grlib_gptimer.c
index 54998981db..7042388954 100644
--- a/hw/timer/grlib_gptimer.c
+++ b/hw/timer/grlib_gptimer.c
@@ -339,9 +339,9 @@ static const MemoryRegionOps grlib_gptimer_ops = {
     },
 };
 
-static void grlib_gptimer_reset(DeviceState *d)
+static void grlib_gptimer_hold_reset(Object *obj, ResetType type)
 {
-    GPTimerUnit *unit = GRLIB_GPTIMER(d);
+    GPTimerUnit *unit = GRLIB_GPTIMER(obj);
     int          i    = 0;
 
     assert(unit != NULL);
@@ -412,9 +412,10 @@ static const Property grlib_gptimer_properties[] = {
 static void grlib_gptimer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = grlib_gptimer_realize;
-    device_class_set_legacy_reset(dc, grlib_gptimer_reset);
+    rc->phases.hold = grlib_gptimer_hold_reset;
     device_class_set_props(dc, grlib_gptimer_properties);
 }
 

-- 
2.53.0


