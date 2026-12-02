Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B4F606A323
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkg469uP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYh3Z-0005dD-FQ; Wed, 02 Dec 2026 04:55:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3Y-0005bZ-4J
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:55:20 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3V-0005YM-80
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:55:19 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so5235787b3a.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205316; x=1796810116; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oSxw7Bhxs6+6PWPgSQaOAU4HaYBupJlN7WXq745lkbU=;
 b=kkg469uPycwilZwLIBg2SdtcjxGdl4oKkfMMDSeJtgQxNxUzX8HxMXD6CSzcpvVFma
 uk2S+d8CoK6SslOZQXN8eCBCk5wvp4CasNJyV2GR6agqK7MUQ9OJ6re3mTjT8vmT/L/M
 UccXe+9NQQ+nbCpgwnj35X87rduuggdrjVFFIaGr+g0mGyTmqrwNvc8jrUVTLAETYs1s
 1vx9vUe0oTxTWSHO/E2bdbJTJObWcDdiOKeJfckcjzaS97KccNI8YWFTpx0TMiK3+Zj4
 GxlnZP3jszsOqhfiGYk9Z1SpDMq6GVRMpzEY0F4rZLC4cy6D99pghWJ+t2mTnRtdAApS
 GSuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205316; x=1796810116;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oSxw7Bhxs6+6PWPgSQaOAU4HaYBupJlN7WXq745lkbU=;
 b=ZNWYX87SmElO+WFZb0pVO7CViUbwKQEKEH++O4ovr3qrFq3H1g9TP+YNCyALm/M8qc
 aAl6DDLq3axDQxKuBNpGY7KflSVqezKw1sj1RYI73eIj+Iw380Bp8VR5cg5C5OMEGgQO
 PQGw+FYtKyNkdOg2Yyl79XtdZF71uhnXVBQ3dqDPj4tNTVv9OL/Povcrr3OkGf5WDRfB
 Z7cebFJ500nX/jkYsWbSAvuFqmoh/YbWDCXdbBeqvX7eLFzVHEf0Vw8SKtdhENAQu+Cz
 hTTRkfzOaZWsFfk+7Rl6fUFmw3WV4BIPtM9E+fTxiXp69ZW1Qsrz23eksF4yCW8gdUQV
 WaUA==
X-Forwarded-Encrypted: i=1;
 AL+hErEcrpCcw6IYf+Tg5BB+N7fZGZzdGNugzja4urOVHcsSvf3BPaZ6SJmKTMOUBzUFcSy/kHdM7VqP3oKc@nongnu.org
X-Gm-Message-State: APuU4Z8w65f7lco5uCgon+u8wtBNgs0TFP9gN8x2LnAftILicRy1FJ/O
 pqanxzkBZsWl1/Y5FapYOB2V7dxQO2dqaxS4ZR6RIyxKyC3gPfVJEq+Q
X-Gm-Gg: AZFdTZd0M1S9ztJz5McDOpxWZbSqVhJXDNqeeX5rv2g+jxHrJUf6rWiOM7J9a/CxqRh
 cWOj0Ia3psQv/ScITGJaZBrz3jmGn42uxsAhcNXVbWv86tmf/pMFw38osnWlXpXq31KP+oOcGTm
 K6gCdruYfBdz6znqfktqrjQS8YXBvn1U7IMkigxMjCUmHRsyWqrytUCvwuMHMMC6261sshiqgQP
 mt3wurDLZ3THuazl7XAHsh1HCiwdQ4pZHzw0q+wWLSKkS12d6Gu7iI6b2M6quEKkmpZe9ASIlCl
 xzx6wDgdeIfazcs9i737gARgUMkbT3SUc5OAObBSqNYvmnWBNhlAPAGHe4Ctzl9h9JPrpmc2ruF
 pidfSNW8WvECai8+ABQp+ooPnM+iH72IV1IfVFdkc+rMZx29nS9Vq503hIC2Iwjxn1008xJhgw1
 t/8wPLdhWHIU9b0UYpboyvSJlo8C7Q84U+Vv3rMhgqLvb5hoi2vqdtRb/GLH14YGGdHv/1MBt25
 xZnRuU30JqyKw3B/YQNVuSY2mqiyO0TOczLuaswV0T2fTyvhwu/HuokDYoCSht3tMH8I7jgEXSg
 Xkph9v9WwQlBey7oJDiTazI8lQ2w+/B4PJAq0wXj1AZUT8ITvdipnOW63t/kmJNiWl3KM3CH3Nk
 7zuQxO9yCQmwkPtmnt2ZvpWpiV2jhpGI=
X-Received: by 2002:a05:6a00:b8c:b0:89f:9ea6:1dd9 with SMTP id
 d2e1a72fcca58-8c87cc43d09mr37726689b3a.38.1796205315636; 
 Wed, 02 Dec 2026 01:55:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/10] hw/char: Convert UART and console devices to
 Resettable interface (part 2)
Date: Wed, 02 Dec 2026 09:55:12 +0000
Message-Id: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCUAxEf6VkbcBGLOiviIv7GDUiVZKrCKX/3
 lQ3A2fgnIkcpnA6dhMZPur6HAP6TUfllsYrWGswyVaGPobjNTY4Wkv5ARbeH+quSs5pkELhvQw
 X/f6ap/Of/Z3vKG0N0TwvfZXkqHUAAAA=
X-Change-ID: 20261202-char-resettable-2-59d3d2bba62c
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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

Convert the remaining character device models in hw/char away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (10):
      hw/char/mchp_pfsoc_mmuart: Convert to Resettable interface
      hw/char/nrf51_uart: Convert to Resettable interface
      hw/char/pl011: Convert to Resettable interface
      hw/char/renesas_sci: Convert to Resettable interface
      hw/char/sclpconsole-lm: Convert to Resettable interface
      hw/char/sclpconsole: Convert to Resettable interface
      hw/char/sh_serial: Convert to Resettable interface
      hw/char/shakti_uart: Convert to Resettable interface
      hw/char/stm32f2xx_usart: Convert to Resettable interface
      hw/char/xilinx_uartlite: Convert to Resettable interface

 hw/char/mchp_pfsoc_mmuart.c | 7 ++++---
 hw/char/nrf51_uart.c        | 7 ++++---
 hw/char/pl011.c             | 7 ++++---
 hw/char/renesas_sci.c       | 7 ++++---
 hw/char/sclpconsole-lm.c    | 7 ++++---
 hw/char/sclpconsole.c       | 7 ++++---
 hw/char/sh_serial.c         | 7 ++++---
 hw/char/shakti_uart.c       | 8 +++++---
 hw/char/stm32f2xx_usart.c   | 7 ++++---
 hw/char/xilinx_uartlite.c   | 7 ++++---
 10 files changed, 41 insertions(+), 30 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-char-resettable-2-59d3d2bba62c

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


