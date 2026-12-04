Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D26F606A32F
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDZTadHs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZLwv-0000yH-Nl; Fri, 04 Dec 2026 00:35:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwo-0000ww-R0
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:07 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwm-0001wA-Fs
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:06 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so403869b3a.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 21:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362503; x=1796967303; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f0C5N3iwpKsK5+OpbNHALVYzCIkFk0kLelQt9VdFpMk=;
 b=fDZTadHsgxMtSSD1BFWclrUO3kY0JNziNcRdGUDqB5gFaXMV2jNjmpSj5MAzZFkJG+
 LWYY30yW58Jd08+CrYOBK3/qGHmRxBKSJaEtkvgWvDo8r5d1zceb7ynZgZ0OcAT23RzP
 YmkGorhSjWENctvPUSeVDFm9n57Cbtr0RgnqYUFWX6z8noWR885lrrouLiQSMwRAjzgv
 pNG7FD1SfBpekGSlkxPEbhCltufSjtJbwHxJyR+th2n2sy5ow3Fz+uLvRFEdSHLqm0Ol
 baYuC1QSWhmtLU4TfVbejAZXwaTTKX7Ek/u7reGHcm4Lyv7uKE8HO85q+t1wndEO5O+6
 mQsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362503; x=1796967303;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=f0C5N3iwpKsK5+OpbNHALVYzCIkFk0kLelQt9VdFpMk=;
 b=tft/lovsmBdSrz1JQsh9YPUcwydI9Bkzg+F76P7mzvbYgtZLbKhLLOXCurKt5jNzRf
 qq9WcODRxcUPL8SVTaKP2PdHY5Pk7p2XWdQQfEoR9tiDSeI9MdxZqueZ8D/3nXy9nBJw
 eaEqUvetwagRFOGnrAbQLdBHn0S5EdVTpoQxbhbtlRi9Zlh+YQ8y7r8EERnSaXRfh+UH
 FOXuyr4mloAMzR4ptYdkd9JBC/Hu1qb0jdkQYUI/184547rfM/O5cghS+ZqAlInFrHkk
 9s/HKsJzdKP8/qEvR5Orp/pMTBh3el0eph1X/8Ch2UICG+6Cql+HxbF97v1nc3uwzKaN
 2jWA==
X-Forwarded-Encrypted: i=1;
 AL+hErE6zaKLFi1ss8kpWwM0UbKIkwGbkrhnHDVJVCs8y7qM2gr2YcnnP25yvHlah5PBcY3F+gm1U3Q5dSUN@nongnu.org
X-Gm-Message-State: APuU4Z/h7cmAUikNVzqRWbw+btWUawiVxYBaRN5NNnQzlGJomJE+OIM8
 pdVrMhAYcyE/caeAXvcTqFCXTWpz7UyYrTXS9l8h7rEb7W11Ope96jUU
X-Gm-Gg: AZFdTZfuFgomZlnXdtHCnxZLgGVbsuRLsbalb3RG+gDHg4bpbRIuEoq1FtkHdvJQDOJ
 xLm24tJT+7/7aB/rQlzDCfCbzLREzZZpU4dBkahk8vs8WilqB8YYccZwV03LpapLnDPdtYnKmVn
 9A3mqntPMO/W6GptnxuhVFUVHs/Cfg55f6tEOlAuXtJ561VOLdGyIxKZQgKolLbEGMPs1LVyiNO
 RyHyUAbJGkWMRQ+wgjrerx8hxl/OYa5Hk8lfw9k+kX4P/LmJ1p9oCFefSdlSnS7ytWc8P+YEYi8
 I2dxL9jcvdukqWESefOeUTgBpjFLN6au+2yaU+9r+85fUETCctzvFsKf61TqMcfv0wi1DWgP8AM
 /+DOuak0U2d2yJ+zLC2vSHLV5J6ywNf1BqhkfqsxgGLnD5AHrHaKJCviTLVirpWe46BB+6jEVKi
 8CUax+wdfodyGNL0DYznUMbBYRcZgfeRdVbAqkJJyZx40t5WALe75ELrQqVroGkw8FobJaCsgqy
 JkNl3fPsJQ/unpNNrqkXw2IUJoVHefQjrS6UT4DJ4dVTMnzD5zlT2gn8Yb2Sbk1qIz7XA7Tyn33
 RetE4CjX7n0vU77cObuOukC72Zigfkj/cP11f2IcEEo/71S6d1mM4yftrDMrP+3EttKMrjopT8M
 41D9iIIGQMSPkXIZj7RRlKcEgrGVXdWvH3nvSqaiSD9brEUlQMN8b
X-Received: by 2002:a05:6a00:3906:b0:8dd:171c:77b9 with SMTP id
 d2e1a72fcca58-8de2deefe4amr1143811b3a.45.1796362502829; 
 Thu, 03 Dec 2026 21:35:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/misc: Convert RISC-V, MIPS, and Microsemi devices
 to Resettable
Date: Fri, 04 Dec 2026 05:34:55 +0000
Message-Id: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm0yDEiIVzEuYPjRGkXSjsSEc
 HeqLr+3eCsZVGB0KlZSLGLymhzloaB066YrWAY3xRCbMoaan2KJFYacu/4BVvfidTZuqjTEcKz
 aMLbkg1kxyuc3P1/+tnd/R8rfI23bDjtsuxR+AAAA
X-Change-ID: 20261204-misc-resettable-riscv-mips-63cd205380f8
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert RISC-V, MIPS, and Microsemi SmartFusion2 peripheral devices in
hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/misc/riscv_cmgcr: Convert to Resettable interface
      hw/misc/sifive_e_aon: Convert to Resettable interface
      hw/misc/sifive_u_prci: Convert to Resettable interface
      hw/misc/mips_cmgcr: Convert to Resettable interface
      hw/misc/mips_cpc: Convert to Resettable interface
      hw/misc/mips_itu: Convert to Resettable interface
      hw/misc/msf2-sysreg: Convert to Resettable interface

 hw/misc/mips_cmgcr.c    | 7 ++++---
 hw/misc/mips_cpc.c      | 7 ++++---
 hw/misc/mips_itu.c      | 7 ++++---
 hw/misc/msf2-sysreg.c   | 7 ++++---
 hw/misc/riscv_cmgcr.c   | 7 ++++---
 hw/misc/sifive_e_aon.c  | 7 ++++---
 hw/misc/sifive_u_prci.c | 7 ++++---
 7 files changed, 28 insertions(+), 21 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-riscv-mips-63cd205380f8

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


