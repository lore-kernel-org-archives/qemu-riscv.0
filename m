Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2848E606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WwWEeluK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQKy-0003Fp-PK; Tue, 01 Dec 2026 11:04:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJV-0008D0-2v
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:46 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJR-0004dr-Vz
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:40 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0918f9e6cso40054855ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140955; x=1796745755; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FRVhl9H8oL7geG+S5eucpF6LlIJWmxcuPpR6foWEM6o=;
 b=WwWEeluKJhDugm/KXAqJd9O0VtRjcjfQtKfedPcyw0ry+6IdfarTq+1mQPG7oJmM4/
 h1BIJvtp91GtC3noa8dnzwrQTTvzJHsUF87Vd90p6j0gjqW3IAV8u6jjn93fanz/ji2E
 Mj4yqEdTKsVNv4xjZnqWbFaIXvBsGQ9QfsRLyh5X+Ucz0grzTeI2WtPStuUtGRo66/PR
 JEQsDsavaDZYE1/oBkb8SQf3QAbn8QWgZTO+s02pyU8csNRqi1n8+dByx3oz6YEfiTZa
 ACLg5FLTSUMOcg5ttvSPMGfmikY4PDz/Jr7SUrX//zOhyfOgQJ5NqU0jH/04wzcnbkwQ
 wjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140955; x=1796745755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FRVhl9H8oL7geG+S5eucpF6LlIJWmxcuPpR6foWEM6o=;
 b=UNJRO0CIsaHbK6C4NCiOtnjjkhV7yncSWpKMA0IOmOOlXFNaxZH2uvWb6YHptfhWAG
 NC29rpjhpvJwSPJOBbCqf1cq38PcHmquUpasaUYH7uUZSPaujl8DHZOqd3d9VGFuWIRJ
 Wkr8CTZ3SZVkKYiyLAKjIZdlBmUS82Ty6KtY7MaQwbOovhfH65ZLc6IHefiNHpjiu0Zm
 9ZLc7bnzTbv5dtzR5Dxvgfx9yERD8DznKaUU6g7hDPTmkv1nk1sm8WKSrq9T4DGzdXO2
 8FTM7rZ3Ou1anaNSqxxgHigff3DdOBTI4aeyy+2+KP3IsUNtw7d3CJ25Mjr6k4dK1y0e
 c7nw==
X-Forwarded-Encrypted: i=1;
 AL+hErGoyBhOT+D5sJU9Rvu1BYKFgEo0VEgNWjQEJG6+wtUHO3Ekj6O165aepUC90sVe2weq1uZo2IIs30J5@nongnu.org
X-Gm-Message-State: APuU4Z85kWFMan/OypyHHp7nugX95/9jxeprSQHgWUNp1pOcEye0QWn6
 H8iznYcnH6tlGWM+C6MF2xkqNwb+oQNkrWWqS2AYtHiX278mjpEHZZz5PZNzBrvoziw=
X-Gm-Gg: AZFdTZdEMe9DDK8Rrz0bctIx7JIW9txdwpN+FoNhgnYg0KvfJPsuesuvojyM4M4PvcR
 DKnLkaDSp3AkpTN8tDuEhd144DB59IMw0n9zHC9oOKBx1X/Cow9rAlN13bbtcqomAsWQH9/GTpy
 A5BCZXm799urrM3BXa+Ib4Z9+ZUB1Mv0e+JIlumqjW0SIJAHUcrmZ1b4VUlr9rSl3ZP6bV6APCv
 sjMEHGJddimqBANAjd2uUr0fVJSdJTjiuc8tIS6huSVgxFC+IiIKCOjXR3U6sqoY7h89mBjJ9zU
 z8CarXszsbEVRb4oGnDNoxg8zn3Iq19mTWDKI6iXa7VT2A7EUSrG1TgYePdRSijEgZa8b5JMT4q
 A6BNBUvv4bzZitQTPjGWBHnniXpgCSr1RmN0Sw/sSf4jlTlfNZ2J/t1HEdO7fmQxKt14UJjs20G
 qhYgqPBqoP3IQzccmkOAocnnQR34dA8DunE9rI8bexdzjvgMnwgZNK1M0W8/05t+XFIgbkuYTwq
 lhCfRW+UfKlzYCUOdIBEKvQm1romRB/fZV2vh26dmxed4uxhK3royqq6YX6rXhsmo6bBjCSEQ7D
 xIbfz/GhlLQGz+q2Ygjs47FSXLx6rcFTkb20D0ZGgOxgYEzSndb+QE7aPqmfsvt3vyJegFZm2uf
 rp/mgJLuSNvUkfZXnY1AOVOYM+qKSf9U/nhgv5S3T10aVbHvt2zIacathSL5TQ2XH2F4bBG3ZqT
 EpXQW2Ay6P8bpT0yBUkdIQXOlMhQM6gfoBfOA=
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id
 d9443c01a7336-2f03f21c48bmr329557615ad.40.1796140954415; 
 Tue, 01 Dec 2026 08:02:34 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:34 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 27/38] target/riscv: Add implied rules for Zvfwbdota16bf
 extension
Date: Wed,  2 Dec 2026 00:00:47 +0800
Message-ID: <20261201160100.1911581-28-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add implied rules to enable the implied extensions of Zvfwbdota16bf
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 49ee8b3d1cb..69997c5d8b4 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2913,6 +2913,15 @@ static RISCVCPUImpliedExtsRule ZVFQWDOTA8F_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVFWBDOTA16BF_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvfwbdota16bf),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32f),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVFWDOTA16BF_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvfwdota16bf),
     .implied_multi_exts = {
@@ -3138,6 +3147,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVFH_IMPLIED,
     &ZVFHMIN_IMPLIED,
     &ZVFQWDOTA8F_IMPLIED,
+    &ZVFWBDOTA16BF_IMPLIED,
     &ZVFWDOTA16BF_IMPLIED,
     &ZVKN_IMPLIED,
     &ZVKNC_IMPLIED,
-- 
2.43.0


