Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D100C606A32A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik2QO7Ii
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYh3i-0005pg-Nk; Wed, 02 Dec 2026 04:55:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3d-0005ht-Kx
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:55:25 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3Z-0005a1-Sp
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:55:25 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so2480918b3a.3
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205320; x=1796810120; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gYRLbxeeWlf79vfCgJsQMYh8vfD+6X751LggsFjNq/s=;
 b=ik2QO7IiKOhF72L3YuGRQfpIj7Kzq1lza5C3j7ClC/0yIlFqIqkgosf8ecZOP/89vl
 thlYM9r3FSnXDS37uMhRO95Vx1vdop7f8K3lrx7C5wMCDtgVeJkXxTsgfzsiDveReEPf
 dG7EJsTnUnGMYFP1vP5rfJpGD+elMFu6DKGEcheTmJ7xFfxb1q/AxLME3ZK7Gv8NYuwU
 VqmENJ/iIADhZ3R7255BlswrXrN2Ze7tDU1kfvWDy+EUJi+Rt4bRujav0Lan6eAJxGj1
 J01Dn4NzKagCtYLnjkQPuj8e6A/Mx0e8zvo7KkFH1X32Zk4yAfAT9iTQ88sYv9N6zrl0
 k0Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205320; x=1796810120;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gYRLbxeeWlf79vfCgJsQMYh8vfD+6X751LggsFjNq/s=;
 b=qJiWl6aUDZqMjnsFeqdWqn5HviJfmwEBvSVRfa8myAKqXrxkwk8ry/ATMNOOogbPt3
 mvozHyATSvv6cILZcSK22m5BPjg1Tq/MtbuAdP8RaTJgBvm1GLR11VEw7GoA+6KcL7uS
 /MaJjEqDyzz8au/5s6NFN7+HTVc9NGZc2OcVzb5sEFriY54oSzAqSe9WANxJiQVwa3mP
 rYgS5l1gHGmytlaF3ZjXIcPtVMJj5B4YKT32GtJ0XAR4A6LRqDWEbnRvgIiwG8XWQ7vG
 Ocs6CulKOKJxLh43KmJtI3PRZuKMt6PbLyLzN3KjCcu0wZG+QYTa3aYE5J1nmu//nryT
 r6lg==
X-Forwarded-Encrypted: i=1;
 AL+hErGZj03kmdD788t1Hc8SpiRMTAL+L5e/24VdDk4ohCO40Szr4LhSm3SuQ/QZPQ0+GTHuoJxoybL3zRg9@nongnu.org
X-Gm-Message-State: APuU4Z8+bgoeq18f3n5gPV3m4LFwoyhkwiECUqDTViLAZ4o3rzbmII5w
 ushR5aSZSq1plp263DQnbmiKQ18w2O+7QVxWXl+iYdWFdNE6KyQyfnQl
X-Gm-Gg: AZFdTZfOCSyhvOXr3uWTRqYkgd59UJ9q0CuQHb6UClOWRLFjBBD1U9+XHcLEpn9tjyr
 TWRNiw8PIvhGxDUu59jTxqL6QexygwFQ720B9kf9KhFkbfEPuKpgeu5D49igQH8nAPytl3R4dQM
 bRvUWxIUAFJHTktLfHSK1XSss6zynYgbfYYeeV54gQVDtKhJpwsQlmVu8Bjnt4KYdz+oaA9PriF
 f4nrF21wR5VthLoZ8vhr9ILD7nudhRwYofcN4hXY6Wvk5TriK3Z41XZ2FImhlEoEqSa3jwS4qHa
 1qYSJ3QoGFMQetuzCSR+RZGxEIluRsi1LPfNpH+54bbO1G8Bv4Sn1KD8LhvnzQu/oddlpdJb5AL
 RI/Eiz0PaOOGH1/IhkkdNbtq/R5CDoRhO8iEB5Do+nycKoAbZdq+RzJd+JFJTSE6bELcbzlP1Lw
 y7uz5ftmfmMyE1atr6UebSeGBVrJM5r1SkHsbVc3UV27jWN+5XmfvUZxu+zXhAobSE16z6blfL+
 Zso2HEB69G5G7JAXahLpgFCbhidWg1chMwyenn3HL83Xi3/yfktRRQAgM2x/xFQTPgEGjVwo1+T
 kffLdURRg+bXu2MRUtVjPFpBc0/09JC/3okZcrJZms5JWIn8Cm8J1WVMUk1+Ci/TiB/Jm5yzhZZ
 ed2H/kWcXFeLfHNORmFvynezLdotlz04=
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id
 d2e1a72fcca58-8c876739fb1mr37337495b3a.0.1796205320292; 
 Wed, 02 Dec 2026 01:55:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:16 +0000
Subject: [PATCH 04/10] hw/char/renesas_sci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-4-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
rsci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/renesas_sci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/renesas_sci.c b/hw/char/renesas_sci.c
index dc2810a..552fa13 100644
--- a/hw/char/renesas_sci.c
+++ b/hw/char/renesas_sci.c
@@ -245,9 +245,9 @@ static const MemoryRegionOps sci_ops = {
     .valid.max_access_size = 1,
 };
 
-static void rsci_reset(DeviceState *dev)
+static void rsci_reset_hold(Object *obj, ResetType type)
 {
-    RSCIState *sci = RSCI(dev);
+    RSCIState *sci = RSCI(obj);
     sci->smr = sci->scr = 0x00;
     sci->brr = 0xff;
     sci->tdr = 0xff;
@@ -327,10 +327,11 @@ static const Property rsci_properties[] = {
 static void rsci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = rsci_realize;
     dc->vmsd = &vmstate_rsci;
-    device_class_set_legacy_reset(dc, rsci_reset);
+    rc->phases.hold = rsci_reset_hold;
     device_class_set_props(dc, rsci_properties);
 }
 

-- 
2.53.0


