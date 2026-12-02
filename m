Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990F1606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V32dUO+c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgv3-0006iL-FU; Wed, 02 Dec 2026 04:46:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguY-0006Yy-Sk
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:46:06 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0004p9-2f
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:59 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f02ee04378so99141115ad.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204742; x=1796809542; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kAKbqRLljNvTX8Q/SayCflu4emWYC6MTGKktrBfAMUA=;
 b=V32dUO+cEGawAEUDg3U+bMy0ZWS8Gy+/ZK/BgXJyXARrUBv/RsQvjoBIVLA7tvF8k2
 Eazfnm9mmzQJo5Zgv9njAEk1Idvq1BB9cqHbAh+X9r1dwUhix8FnbsfHwqmbSG/xh6gZ
 ZmLDM0O05JBjOmJLbkRP/w/75VEdC54h/IzqR6kPYGzoyiRtj/lunACwYIQ2GhHELsDc
 BP+eFRgTRIGNexmBC+66aP3Y8rJw+u7AcCncaKn0pjSYPeMwTdIiNJFz97aFRlMBzpoE
 N5x3c0fN0U3b3h0dc9hVeGayeyEsKQzDQJzk6SkRSTwiM7vsvHrylvPE468tNlC/ic+a
 mrsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204742; x=1796809542;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kAKbqRLljNvTX8Q/SayCflu4emWYC6MTGKktrBfAMUA=;
 b=X2yi/Ze3dqKYePuiw5DTAar6DpEnPDK0k64Lurpf5+AmD3KSQtsddUQ6ngWhCd/US9
 7teg88nKJmdPMc2UxCW00axeGzW8BoP5sErqw1gViqLJfnbKFW2/hbI3bhvzd8r7T+ME
 Ob57NmxGbV21DBAmvXEusIxNV77UrpsJwdDtYoCxyuG1VM/PpSTUa6On51R1O/cs6O2y
 koBhJJyeBy9G3G/AcnEcKwwcrOHInZggEkXdd6CnqluWjWQySuTiZqdYrj7Rw9PTig55
 rOQwcbedibc2ixnAFwtssGRY/fR7e6MVbdKmm1WGzhJavh6wTifjp9h+7c8HNshdio7N
 nT1w==
X-Forwarded-Encrypted: i=1;
 AL+hErEpILrt7IdXu3wGqobXi91t4CtBHwqBahV8k7TYflxQ85/vsXxBu35qQ8yWQubsWEB0P6jn0n0CAV7K@nongnu.org
X-Gm-Message-State: APuU4Z9BYPEaGQ2Je5cQ9vUB9FoHUKF1dTh+uRsJSmKTnOk8pWHrZrDl
 6+D+PKDEIFpakQMIwCeULrH0+EsVx2rFs3clDmMRyiHfZszF0wjiLFc9
X-Gm-Gg: AZFdTZcGAMcYxQFer0IUa6JjtaJxiHmg6UBGuXBl/tmoyZs/4nRbVXvlsLUvRN71TCg
 tomFXCJx5VVjre3JIpCd6WrmGuAGRyzNZw+ywiU2WS89o7OwKbgr3NUL2dX6QmQCbBvQtVawzId
 SGIMUxWpsynO/Lc1xrTDRJK8vJb9SpfamgSYHFi/HBQXW7aaUqA3KQSwNRF1rJBCtknfFNIxuOG
 0Q6cxIqODs9+9NiQWf9m1R10AT+OGocBqcKOB754HBRDjcLSxEco7MnX++2dhPbsdOfu2DkbKC+
 hNR6txeaoTfpb8NeqnDDro8gFf1avHDpdYsAQRMWHN9oTC4iJYjSdA6OQd2BYZ44x167Lduuf4J
 UPfP8W1iNIMbFNfnxPCNFCb72AdK6ziSviscPVLqyeRXbF7BVkuC4Wyg8OTb2hhRtq5L7f8AUmH
 w9N/817AhGPxC8yMzVKsPotivL17RsIZ9tOnlnlcYsMsB/RqjcuNl5v6q3VmlXxlEFCeLdZhpfB
 gJa0S7ITp2VItyw5oIi54bNwew/A7Hm4y11DpAjtoaQ30PArwT3tjXabUZKK3Np9izTACfwpFP/
 9RJh1Fvf9cm4nZHkvfVKsAxv1cEdJVOhvUitqi/VYEiuRAa2vEhvJslo5GCI0POxKj5sqa/1+lt
 45BAVJwE9zar8PKn5UQHA+dkl5gbsaV0=
X-Received: by 2002:a17:90b:1802:b0:3b3:cae0:2b6c with SMTP id
 98e67ed59e1d1-3b41c92c569mr44184474a91.34.1796204742494; 
 Wed, 02 Dec 2026 01:45:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:22 +0000
Subject: [PATCH 04/10] hw/char/escc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-4-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
escc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/escc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/escc.c b/hw/char/escc.c
index 7aae627..8e38009 100644
--- a/hw/char/escc.c
+++ b/hw/char/escc.c
@@ -340,9 +340,9 @@ static void escc_hard_reset_chn(ESCCChannelState *s)
     s->wregs[W_MISC2] |= MISC2_LCL_LOOP | MISC2_PLLCMD0;
 }
 
-static void escc_reset(DeviceState *d)
+static void escc_reset_hold(Object *obj, ResetType type)
 {
-    ESCCState *s = ESCC(d);
+    ESCCState *s = ESCC(obj);
     int i, j;
 
     for (i = 0; i < 2; i++) {
@@ -1099,8 +1099,9 @@ static const Property escc_properties[] = {
 static void escc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, escc_reset);
+    rc->phases.hold = escc_reset_hold;
     dc->realize = escc_realize;
     dc->vmsd = &vmstate_escc;
     device_class_set_props(dc, escc_properties);

-- 
2.53.0


