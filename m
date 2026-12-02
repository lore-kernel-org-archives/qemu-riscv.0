Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D9F606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wz+ut19s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYfmM-0002sI-G4; Wed, 02 Dec 2026 03:33:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-0002ag-2Q
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:29 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0001mc-Bw
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:27 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b0ae87069dso5280982a91.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 00:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200343; x=1796805143; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/jPBNd4JVVJngQbODBtV6rrSo1kbD/tCN6uPwkjRasE=;
 b=wz+ut19sLhFtesnMMbfMSBxJmpp/SO1hj3TreY8YqmMS+xSKCr56KYyIUOZpcgZiDj
 wTj4jLicN1odkuuTlKkxJ2wt4WMPky8Ibfzc8nlfJAC1dgHQ6x34UuQ1Jj09i2bkXmrS
 IeUqN41bn9oyeVt2b7W8SD98kvCNTvWCFwdh6KSMpXX2gL3sXs/1qd18VXfA6cgFWxj6
 GfRK+99v/0DakV3dwzF/nrhFRYyfRzWzcfYYVpkH2zdD2+mtn8KoUTRf1s/zyWmPKyxd
 YDsqPT2EN6vB1oMHSXerYcwIzG0fBBF6XsDEEC2d72foWrE496B0Qe9eaBy08tJUx9Lr
 lc6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200343; x=1796805143;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/jPBNd4JVVJngQbODBtV6rrSo1kbD/tCN6uPwkjRasE=;
 b=LUNvlCJHTm1b1+8Wjx44ybRq+P1NqNtD1OqF5IXhSChe5exWmNoM4RW7jc6DsNdNmF
 /uNoLky5Z+IRvrJNGVvG7OOdccJDcCcNM7zuGsxDUGKHqCQUrGoKeq2kyoPndxL1FgVb
 WmRYDNqHdB5Z6jpxQHQ+VYt9R6xaBmt45pg3N59SYkMthX1rk+WO4ulhKIPuMiLK6TU7
 XN63Vjdms22v5KV42h2D6l0DvcTG4/yi6tjMDWLcihblZqH4K6TUxnODlTt8q42VuQEJ
 ArFCdT5Hnobxkx4lYgeIMnPdNMdcXXdNuhRYYBMNkOkWOCTBWtHz9v11jmmQ2suD02qM
 u1DQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEYRIH6c83m1FaVX7KLhqWX+C4Hv+he4pIKaU0Q771NoKjFuoO1rTZmOQFajcxJa0Bf3STr0JKvKK5a@nongnu.org
X-Gm-Message-State: APuU4Z/mSPRH46d2uOC8gtnfGyRcKNVfpC0dUOeG4y35BnmGKbsDXT2V
 ZkB+iPUzqIrrFqAt0AWAmR4yEhcnp8LtBkV7pk2w6rbiLQTvUUWYYJzqTjie5+af
X-Gm-Gg: AZFdTZdl4geSubELcz7Hdv13Wx7kCnQFcg+x6QFIspzur946/nri/tzUTAtB+T/jceq
 c8lR6ROeQEZC+n1QU0SUsSFNiq4hiaHi2C+xps3/zLJULgxZj74SUUeUrF+0Q8WFKyZyNbn+HRU
 6+cYpZ+Mhw4IbG07F5zLvi3eM0/IHNs9LMQfHZ2c+bi8PUHCKsz4DaCH5yc9MI1IxLZ52NpQp3E
 FIdhhm/VnkJojIkL/zR7Kfd7Rf4vg/7FYjUq9xRPWM9qi9MlZDx2L8hcWVGzOT2q4ihF6W7M9h+
 fOr8aFxE8nYJt3DOFZuuncbPU9zA37U5PKwzTC5gflA907wZwqFvn8X2xrKiHReGH5KAp0YYGcL
 DKLwJmL4KMqaPnUS0niYREMLdGh/+MRbiolr/mPIdHg0hsoLfuZKyfsIcFJZEq5AMZcigURON+j
 HY9fXTlWsdPgpYBb+kHqyyvusWnZ+EMN/yygQVi+krrpSpIe7scfC1INw/A+WV5IoKigCogpDbs
 OeD8rDhcMtVsaR2gfYopKXu7irZDG4fNYO/0TfVwXT3XOB3u0kkkN6kPM+uZjS2l0/ahWEohDfm
 MFJDOPJUXbVXvLs7N2FBeIGUyp72fYgzBySfEnspXwpnTM+rGjjKgu5PyepMYpNhsV9I9QySnY2
 TRKueum5LXMjDMenRQva9IP630ietUFVs
X-Received: by 2002:a17:90a:e70f:b0:3b3:c8dc:a109 with SMTP id
 98e67ed59e1d1-3b41c7abf75mr37292908a91.6.1796200342629; 
 Wed, 02 Dec 2026 00:32:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:15 +0000
Subject: [PATCH 07/12] hw/gpio/mpc8xxx: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-7-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mpc8xxx_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/mpc8xxx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/mpc8xxx.c b/hw/gpio/mpc8xxx.c
index 2e88232..e78eaca 100644
--- a/hw/gpio/mpc8xxx.c
+++ b/hw/gpio/mpc8xxx.c
@@ -146,9 +146,9 @@ static void mpc8xxx_gpio_write(void *opaque, hwaddr offset,
     mpc8xxx_gpio_update(s);
 }
 
-static void mpc8xxx_gpio_reset(DeviceState *dev)
+static void mpc8xxx_gpio_reset_hold(Object *obj, ResetType type)
 {
-    MPC8XXXGPIOState *s = MPC8XXX_GPIO(dev);
+    MPC8XXXGPIOState *s = MPC8XXX_GPIO(obj);
 
     s->dir = 0;
     s->odr = 0;
@@ -202,9 +202,10 @@ static void mpc8xxx_gpio_initfn(Object *obj)
 static void mpc8xxx_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_mpc8xxx_gpio;
-    device_class_set_legacy_reset(dc, mpc8xxx_gpio_reset);
+    rc->phases.hold = mpc8xxx_gpio_reset_hold;
 }
 
 static const TypeInfo mpc8xxx_gpio_types[] = {

-- 
2.53.0


