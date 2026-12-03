Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC4E606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNi2Wojn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRi-0002T5-7R; Thu, 03 Dec 2026 00:33:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRb-0002JX-03
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:23 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRY-0001ty-V2
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:22 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so6647385a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275999; x=1796880799; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EI/jcfJ14oh1Hb/h66lOcfGk+ayao/kG5Zs1FRAe0fw=;
 b=GNi2Wojn2mm/M8DmgA/raGPQv8Zayka8fF4uOHsRVHZuMaIMp1KfLwCRQWw+8AAt7H
 aesmdULdThC4s0PiXs9i69Bv0YH8HSEpI6pxPXBLdgfo7Fbs6JZ3Nu0F3Og4AXEzTp72
 YzUgTYp+dkVgbjnf22u5GAgRZOFv5kg0uAoELLwlYmtn4Lnqi+2mbMY5WbaKRYW++7rx
 9sHe7aHdHpqnkXGBeo6FXpNrXvq+zcLvvLC2ZeKnuHw2mKU6y4kI6g5p6wbCOovvNxpR
 lbPScJ9zLmsMZRJ0P4xJzM0NFAqStCfRcDECwJMUmq3E2tXKjC837PGqbkM6XC5/KuHe
 sSTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275999; x=1796880799;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EI/jcfJ14oh1Hb/h66lOcfGk+ayao/kG5Zs1FRAe0fw=;
 b=K/c+coxZXweENBcqWT+kj0N3uGOs9B9fEgcb/OU6XEMic6s7eo+4Bu+LkpLaeuADyC
 fnsOV7my1xd/N/+MBypElIbuTg4Xrnam8qU8jitSuzJVL2jMSAj601zKNl4RGc+njwu7
 0g997oOCy781prZ0/h2C6FuGYa0UwZZ6XreP/Zvtp4UgRH3NIUicigoop5EPaJ0Io8vM
 JcXLv3P2pBya3swfLZvY77wrB8Kvp1T+CUtFlfelZ0ZmPzjHqYRXLu/AVMu3pwMi/XCL
 i3RIUyp7OUFTiNIJTCRJtvvYpNA9S6AO/sPElOQVvVbOs34kksrFg5RtNhZTVIUw6oO5
 T8nw==
X-Forwarded-Encrypted: i=1;
 AL+hErGerrxhTiRNVh2H7cxDDadtwLeUXZLXrHCH6n/YuNcVfW2GqsZdO+CeIZerkBjpvvYljc8brd4RsckF@nongnu.org
X-Gm-Message-State: APuU4Z9aDd5XzXcd1g+HwOe5jyZeCOWmp9m5p1jNSBx0qe7tBLFe9DB+
 hwH1/ojs1ovf3Xbk6jvYCtazR/oiNPYTnW2sOD2FXdTgvAIP/C7DPjx6
X-Gm-Gg: AZFdTZePWVmISo+3TnZ2ATVyDc4oZ4RPgT4fvH63lCpyHhgAmXHZEnrZscGWN8eAa98
 NQeprsOPO1ZKtpZKARc87llfDh+d64v4DqaPcE3dSm6Wp+jgyBqlybgYQpz4ksG7Z30pAsF9Yso
 ImrL482yzWaWzedJbm1mSUvJQQ2p4XNahMG8G6IpPJ7Xb909xXOANJJK3/mjN0AIIhbhY2LBo43
 Wj7JSVbu801SnTPEBGofZZ3B7UrTkegAjRrSha97cmYI5Mw1okeFkl899TZY1aIs0euQMisgYC9
 B6S0EmvX6DO9oxGwz6TwBp2D1hN4t3UmNoQas6Yu23WbXERVF3zUMLN4oBCl5VhxbmglcSDzFmC
 7JjTrBsfjKmQK/7Y9JpggQCcqxvGhD2nOTeg7c8UmZs2o5hgq7M941SvbLPjNeRloydyjF6qMng
 lKbraQTmlzeTh8psHuTizBXnJC6o9XMuookpzJmr+yyFNEBRb842dqBg7YthI0TdjqshMPXqQs7
 YpQc01IzYYUcruDZS4/13m1LceM21ZvgBbcbxRbH5SPFVSXzjn4FpYucperyH0CbiCXuaFF4SeT
 YSs8F8k+78yQJnIuqi0EpIM5kGBqPQaO5nCA3/GB9lV36yw7h+7BW646gy/nnUQPgA/AoX92lvK
 CjKLHylY87yZHgnyA9FdTHLC1a5Z2toY=
X-Received: by 2002:a17:90b:4c07:b0:3b4:f92:ade7 with SMTP id
 98e67ed59e1d1-3b41cb20eb8mr45124472a91.52.1796275999424; 
 Wed, 02 Dec 2026 21:33:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:13 +0000
Subject: [PATCH 7/7] hw/intc/m68k_irqc: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-7-d4a494311707@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert m68k_irqc from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/m68k_irqc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/m68k_irqc.c b/hw/intc/m68k_irqc.c
index 47f626c0fa..c2a3f6416a 100644
--- a/hw/intc/m68k_irqc.c
+++ b/hw/intc/m68k_irqc.c
@@ -54,9 +54,9 @@ static void m68k_set_irq(void *opaque, int irq, int level)
     m68k_set_irq_level(cpu, 0, 0);
 }
 
-static void m68k_irqc_reset(DeviceState *d)
+static void m68k_irqc_hold_reset(Object *obj, ResetType type)
 {
-    M68KIRQCState *s = M68K_IRQC(d);
+    M68KIRQCState *s = M68K_IRQC(obj);
     int i;
 
     s->ipr = 0;
@@ -93,12 +93,13 @@ static const Property m68k_irqc_properties[] = {
 static void m68k_irqc_class_init(ObjectClass *oc, const void *data)
  {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     NMIClass *nc = NMI_CLASS(oc);
     InterruptStatsProviderClass *ic = INTERRUPT_STATS_PROVIDER_CLASS(oc);
 
     device_class_set_props(dc, m68k_irqc_properties);
     nc->raise_nmi = m68k_nmi;
-    device_class_set_legacy_reset(dc, m68k_irqc_reset);
+    rc->phases.hold = m68k_irqc_hold_reset;
     dc->vmsd = &vmstate_m68k_irqc;
     ic->get_statistics = m68k_irqc_get_statistics;
     ic->print_info = m68k_irqc_print_info;

-- 
2.53.0


