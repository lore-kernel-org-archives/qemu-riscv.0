Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD610606A33B
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtaH19Om
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgVr-0002WZ-8g; Wed, 02 Dec 2026 04:20:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVN-00023Z-9L
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:04 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVJ-0007G5-39
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:00 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6082411a91.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203195; x=1796807995; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9kZQvYR+pZmLAUoKqPxxcErABgoUElqzVfXVVSEigVI=;
 b=OtaH19OmRzAaOPBctSFRyS/k3I9nsb3Z7gfZCzUyDuimCDgZHI3geSxGoFqoLWzwky
 xlNjzkPF29GWPaRCEavIMfiSU9VKC09Lo6U40yE3RM80YGIqmpqoy2xdZ4rORB/IbE7Y
 Xjb/rNCBoCKpxq0H5KtWXBcwBd9K/ynx2Tyaq6ks44AipII7A2RyVVARBtYbibWNgkkj
 LjWX8inkZgslR+gkOqMSgvGQt+bOmLeEnj/H/WVyBxTjlBntVsicA2rO+DV1LcBlioj0
 tJUYJTpT5qZv76vfsF2Q0FJk92ZNR8NdrOA/XW3kgEWbjPQxxLgZA3x8L5ShMU0N9BkB
 P+2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203195; x=1796807995;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9kZQvYR+pZmLAUoKqPxxcErABgoUElqzVfXVVSEigVI=;
 b=yP8Qu7HspHK/Ig2EG8uGD88guYhtue9+dloKiNbbBc1LYNAEjduD9hAXZQHJaaF41w
 vg5ChBxm0W7xu7alWcoJ1fpoe2DoE7y9EtUenKXvkydmo5uVIShpuUZtPgmwG7kU0dzJ
 25gWw0zwWzP59I5E4VjHxYdEa+VPaxfXz8s8jOJ/X24BseF3u3CZ4362aQysM4ASCdJi
 8pL8I6AeS57+CYPT0CHUAqikrtkPD3dt1hOh7KD8PcIGh8phZ4TtUwcpVYWxRfCq+Tsa
 up+/WqmicTPabsm4s8y+DgjsKKHLpn/9iOI5BYvPeyaJHt0H2iO2YqGnk0OdEp8o5NKI
 ya6g==
X-Forwarded-Encrypted: i=1;
 AL+hErGKCKihknemiyiDKt36VMploCK3webOlfkVT5ttW6XtMf/cd6/JJOtKjPS3YBEtBIJblMCt/ahwZOtm@nongnu.org
X-Gm-Message-State: APuU4Z9KwJmDynpnsIyrrkMiL/OL7izEcnuPKmfF5QKTnZCZ12F+z6wy
 ikN4eFRBAfpZgAu1uVOqET9neLArJaiYcUk5k/LfjqpgxrxWBnOpLlTN
X-Gm-Gg: AZFdTZc9KZ5XwgstqhVgKccHcI9R77gCiLzJw/16yJoiBLPskzxcdg95DNuXmqhSkR9
 xp276qU33OwxyeoltZKpb84lxx88jLeMPtyOPAjOycoX8GQORZ6nFJPyoKlt9JGPr82tqXlsvKX
 gd8TpFpG2DKpOq8c5rnzhySjnKnQuaQNRo78PD4mylqPzjRMxCbwUZZ7B0EfoLi2xo8uGvf8zh9
 wCgG2xKuqCxhv1YQ34nvOlYXtZuI6AL9PcCVjRWXGfj6y5sjE5akbm1B1I1WMJjh1XJ9qip5/dn
 rp+Rt+ME5LQhb/ZpAJHixxcMhMPlIOKQB01gIy4/jX78B1Pa88e0CrbKTVDk7lZ089U+6n/Y19w
 daiG4c0iUVQAI3AXVwmpYL3Q9LJjlqYPoKhV6V5NW/bGnUZzk1LoHfRZfpnu29HCmvBnWW1WlCF
 DhMo0/gdiyTWsMYVcLuCNZLT/Ud4eg54R+ujgfuKZv60vaslfjUZExBzhqti70XnCYHWpQagKei
 LyZhVZcaVlqxf7N0e5cuMCBdtEPfaYH91sw1A/zJw9o9FGEODzBlE7g7Gg/Z/D75fIEJp/zdSPT
 2MuU7WjpaoeCIkDrAlipH7N6eqKzav0PT8WrM07Y933+DEmRHzRwQWXjpRyvbzf/aDTxH/rfCvm
 kQTMWD9pY3Oj/xJb89GDA8Zlqx5LgNpkENpn3NkZeJdZXToO9HWexWw==
X-Received: by 2002:a17:90a:ec86:b0:3b3:ab75:c940 with SMTP id
 98e67ed59e1d1-3b41c9b2ddamr40196694a91.18.1796203194704; 
 Wed, 02 Dec 2026 01:19:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/11] hw/ssi: Convert SPI controllers to Resettable interface
Date: Wed, 02 Dec 2026 09:19:51 +0000
Message-Id: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMBBE0atIrydgAlHwKuIixoq2iDOkowji3
 Y3OpuAt6p8kiAyhpjgpYmfh75qhPwX5ya0jFA/ZZEpT6TxKhFWEICXXL1CDtqE21vkQHOXTLyL
 w8Qbb7m/Z+hk+PRW6rhsRohUUcgAAAA==
X-Change-ID: 20261202-ssi-resettable-d15f725acffa
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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

Convert all remaining SPI controller device models in hw/ssi away from
the deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (11):
      hw/ssi/bcm2835_spi: Convert to Resettable interface
      hw/ssi/ibex_spi_host: Convert to Resettable interface
      hw/ssi/imx_spi: Convert to Resettable interface
      hw/ssi/mss-spi: Convert to Resettable interface
      hw/ssi/pl022: Convert to Resettable interface
      hw/ssi/pnv_spi: Convert to Resettable interface
      hw/ssi/sifive_spi: Convert to Resettable interface
      hw/ssi/stm32f2xx_spi: Convert to Resettable interface
      hw/ssi/xilinx_spi: Convert to Resettable interface
      hw/ssi/xlnx-versal-ospi: Convert to Resettable interface
      hw/ssi/xilinx_spips: Convert to Resettable interface

 hw/ssi/bcm2835_spi.c          |  7 ++++---
 hw/ssi/ibex_spi_host.c        | 10 ++++++----
 hw/ssi/imx_spi.c              |  7 ++++---
 hw/ssi/mss-spi.c              |  9 +++++----
 hw/ssi/pl022.c                |  7 ++++---
 hw/ssi/pnv_spi.c              |  8 +++++---
 hw/ssi/sifive_spi.c           |  7 ++++---
 hw/ssi/stm32f2xx_spi.c        |  7 ++++---
 hw/ssi/xilinx_spi.c           |  7 ++++---
 hw/ssi/xilinx_spips.c         | 21 ++++++++++++++-------
 hw/ssi/xlnx-versal-ospi.c     |  7 ++++---
 include/hw/ssi/xilinx_spips.h |  1 +
 12 files changed, 59 insertions(+), 39 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-ssi-resettable-d15f725acffa

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


