Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA60D606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLSc5ss3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYyn7-0002hn-Ur; Wed, 02 Dec 2026 23:51:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn5-0002eS-1C
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:31 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn3-0002TM-EW
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:30 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso9299311a12.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 20:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273488; x=1796878288; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wz1CXqkd/HzmTxN0DTuPisQ8iwi2qJINeqwzB7llW8o=;
 b=FLSc5ss3uGPF6W+ENM7gNeWc0DARxETt2WEcjiGlS/91WiwFHxTQFr8rQW/vUNYaPc
 23GQPzSh1r/1GO7DIxNpfF3jk2FSyAXW4reFd2WDN5Kc7EeQtWbLy1RYlNDuiH2ZHYNV
 gF7NEOx+EkFPccAJ/sYNuDXvpN9APRN5HJaOKptWEhQQcbGwGcK4Rifto9K7Uza+zmCw
 1CBgThlrl6wHJP7G2exCWF7ohQLX3XmASfxUQSsuDFZo100l+BMVYqxxVzk4+w7AWCZ5
 GpzHAJW15rMWKem0k3iEz442m7fSS0dfX/gnCOoFqp313ypg9oTtengrx9FKg6YBRZmq
 gq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273488; x=1796878288;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wz1CXqkd/HzmTxN0DTuPisQ8iwi2qJINeqwzB7llW8o=;
 b=1CHAYsQAIvDMUKvS6HhraoCaRiRkMDTC/yIoXdzFHG4ycZYjfXfNSBfL6+gq3V486D
 IygX7esLtSYBdc92RL86qnABYfTAHFvbxu8de8TeqfuahDoll2TJXGnHRGla5dKwwc5G
 zdCDVyGrBDcKyRFOCWc9iObWN0PypuIFVUPJfRb+LGlfgGH1RL0QoBneh7O5ZfXOLC4U
 mxmYs9j4i5OEQO1hsI/SLaBdjPO4fYD29OefgRmdMpFTleO03C3RHf4BYFlJeW+P3BmA
 6q7aQexfQxK/dgx9hCb+4n4T1SREr2hZ2GqRmvQrK8x6XBRWvOhnXS6J4lJcHkAoLs6q
 c5cQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFe6i7SDxns1IiclZjnJvjp4L/54KCiPmZLWvPfemKJKJblMrxH42+TQtjb3bqpu5DEBRB2GzfpCyXj@nongnu.org
X-Gm-Message-State: APuU4Z/vwyVt2HNDUbBFMnI4TpmT9T1975ExIXkX99VE06VhvPPlYrsS
 SmwjROrHP5QaaW6L/eF3wbu2pn+4mSEOgIO01SmEA91gNij3V3IGHWky
X-Gm-Gg: AZFdTZdBekz2/C5VTnZUEY5vuzjSqw5YGo1YyCbMcJ1dIgi44cjWKXdjYQwBAVtX4Br
 9GFOKT3dQfrlRfVWnhimQ41eHwB3DPXpZkUMFjp5//dNCW5YTLUHSjZWYUSGV/VpwC2+doVD/O/
 gIQlruzf3vAfabHz9mgV39QQps2vtd1XFnXWxxucTqua+9pAyyec2ym1xHi1eiYtHxU8G97lYIV
 ZQBBaHdAJ85z0VpvdUq2oS90DeDcJHNBD1JsC/Ic8A2/mJpfn7gqThERs0t8IZtLdobEPM5Z/Vu
 +shoL+Vva2l8FwGmM7gQHaMACUboerg5ob3SvaqFDiYLZHd/45BVGUSXwp0Qe80roKf2G/2mxEe
 IvZsJovGRjW3nXLvbM/eoRXF0d1RCg6/5BwndY8IBDE6joFpbPAfUGQ8omk1cKFoNoHHPKJ0FDJ
 vfV0JLosenIP5vtf09/BGzizW2wkFZTSa7JsiORCwf8v8gtX63Qssu5H1OcHTGb+YHgOx11lQG7
 XXwWDf8mx2qVEoUR9IJE70mjnItNCR+l0k6Rg/28cKlFW2PWsBjNW1j1Mn6l4U9PSXx75F7r7d2
 PqTvv0CTgWDzr60ajiih7YSGN9mdRLU3y64IvlQP/JqLn/H1DpCeHuGPu2JZRxDKQ+hFzGiqKhj
 ldooGM0RRhtlG80AZDkdQejd4SsCtQAM=
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b5029e13e8mr20683338a91.8.1796273487951; 
 Wed, 02 Dec 2026 20:51:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:19 +0000
Subject: [PATCH 6/7] hw/timer/renesas_cmt: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-6-67415f7726c7@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert renesas_cmt from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/renesas_cmt.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/renesas_cmt.c b/hw/timer/renesas_cmt.c
index a5cc7ebd27..aeac5e5461 100644
--- a/hw/timer/renesas_cmt.c
+++ b/hw/timer/renesas_cmt.c
@@ -212,9 +212,9 @@ static void timer_event1(void *opaque)
     timer_events(cmt, 1);
 }
 
-static void rcmt_reset(DeviceState *dev)
+static void rcmt_hold_reset(Object *obj, ResetType type)
 {
-    RCMTState *cmt = RCMT(dev);
+    RCMTState *cmt = RCMT(obj);
     cmt->cmstr = 0;
     cmt->cmcr[0] = cmt->cmcr[1] = 0;
     cmt->cmcnt[0] = cmt->cmcnt[1] = 0;
@@ -260,9 +260,10 @@ static const Property rcmt_properties[] = {
 static void rcmt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_rcmt;
-    device_class_set_legacy_reset(dc, rcmt_reset);
+    rc->phases.hold = rcmt_hold_reset;
     device_class_set_props(dc, rcmt_properties);
 }
 

-- 
2.53.0


