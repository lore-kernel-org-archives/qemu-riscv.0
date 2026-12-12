Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADB1606A31A
	for <qemu-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 18:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqjiOg0M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcRZn-0002Xr-KB; Sat, 12 Dec 2026 13:12:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZl-0002UU-M3
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:05 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZc-0005NZ-D1
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:11:58 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e10f298b25so105821b3a.2
 for <qemu-riscv@nongnu.org>; Sat, 12 Dec 2026 10:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797099115; x=1797703915; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=769Gm8QQcma5uHy1cWqu1dff+5KUiHK+fHirVpTad1E=;
 b=RqjiOg0MrGzH1DdbxAxEnIBnQJYTBY4E8OTh2D0uLqWbCg1mp+SUwD2usDBPSB5QNd
 vckDAxRu9CUBphxWGdMHcLESD/TSu84nXviVZgPFheOc8CWn+TXFaz5f8lahXgoPeLR2
 vuW8HQlyZEmAdpnl9KcTxotBFSsMKSQ40Iwt6nYGwv20NsVBNln+AO29SVryY6RFekr/
 69WQHFwXqbq4J2vYoA8QSSL6TIxuk/Z26CvK11gEJmWEnQgSKLOvdkrJyDuxNhw8bcwN
 ht6TjRVBHi/OwEqtVcLVNJPdSRnyJo7HlaXS/++5DUr9ng5iquJVY1OsuXfSu1pR9WS0
 Yoig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797099115; x=1797703915;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=769Gm8QQcma5uHy1cWqu1dff+5KUiHK+fHirVpTad1E=;
 b=utWdNO+79HuMhV67ii4N+59P0dQpf0ipXU+oCYe44GQyWmOSEBrM5RPKdlAX6HLV/1
 wmSz30OAOxlk37qcLvkyKVIwICwZf8/c/ZNkAuU2DB7w1Uio/W6rsnwb5wOwHeJSOQla
 haRL5LXlQq3TwB0Brl5KgN5Epe45y2ObQA73UZfC3QZDqw1A6Lspb7Ynn+W0B685vysb
 luNCz+tJt8a4aI/8Qa75c097PLuxZqc3SPn9ZLWdff9NGAhTyOqBhKDjyajS5Zj/xztK
 P25Cd/LA23VShOFhGNIYL/tXOjT0boo5aVP9UbswuetGixpxcnLbAYKA3NDKPvPXTXLq
 Lrwg==
X-Forwarded-Encrypted: i=1;
 AL+hErHVwmg2G9gFbRra77ChReoqbRog/wGF4HjJ2u2EEoaF9fN17BtwDjYTjnK2NYKNKdbYyLKC5eo/9sie@nongnu.org
X-Gm-Message-State: AB4q+uFKLLUj3Z+EGm969DWuyus7bD3Og6dmaoJWXGFBYk1+JXHs0XQy
 yOI55crB96GmwPWZgVLMbPs5VFMQ9aRiglUNR+pormTpSKfKNbjocwZj
X-Gm-Gg: AZFdTZeJwf4p9D+kRVPiEgp1MH6WyFY/TzozJSz6ybhf9xf9YiNN6BNjMJKyzSfNSgn
 H3uPQSDwj9YAoji6J/ggMj5Qrlb7KfeVE3rnmwuC2d0VKiIkV7PncBrJFwF7JGyfcnZxFX1u1k+
 j4OHf3zes7eRTTeBb63y7Wow0T1HIuZnV5eVpsFKYDT/9uYzfzh7mKHUmAd0owEOigcUcEQ/wsb
 WWuDgtvQjD/HCGoeCVypqsPa4Xew/lhEj8T1JdhGqHLB5r6fekVBFS6AuDr/r0GdZV/7dG8FAQF
 j/LuGko3KqDUR0lL6H4vScWODJb/YkDJ7jIkOU/pIGhgk++CCQaupK8yeHQ65aKlkXJCnySbaOn
 E2YIHRGs0xOAEDkvaT1trmxbOGrne9HuC/licL1r6unvCAQpbAm5uheTbgi1sYAnujWDLwveh8T
 dQ9ckXcj2mP6Za+OagWSXkVx6AF016FdfzUnggv5MByNkHJ7E/Gf8AlYkp7GHIzeApHRFSWEQWg
 Gl1dKOhP4LB5UGjCg8sEGcT2uunC19CfMz6lvzClvSWxn87fJr2+qnK8a/jc39fQK4Q6AyBNGA1
 LzgnJ3M98rJjKhCUHdbn5tiARVNeuHxo1jCOAMdc2qTjCwVADG19+b3QQeT72/pWPOSb7N9192K
 o/4lBXAmdrAbYPECe7ZecegJkiR+DXRGtOkiIR/9uGa5qyHOmkeVaAAW6qS9v7eh/hh046IAD2H
 hqoPE1Wa5WfNiSgFzyNTHS0JH+9uIuE7/ObQ==
X-Received: by 2002:a05:6a00:6b91:20b0:8a0:4f14:8a4d with SMTP id
 d2e1a72fcca58-8e89261a650mr5104651b3a.2.1797099114839; 
 Sat, 12 Dec 2026 10:11:54 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([123.116.41.212]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea89b082bbsm174690b3a.29.2026.12.12.10.11.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:11:54 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
Date: Sun, 13 Dec 2026 02:11:32 +0800
Subject: [PATCH 1/4] hw/misc: Add Kendryte K230 sysctl-boot device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-k230-sysctl-boot-v1-1-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Junze Cao <caojunze424@gmail.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=caojunze424@gmail.com; helo=mail-pf1-x42e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Kendryte K230 sysctl-boot device so
the K230 machine can select among the four boot modes:

boot-mode == 0 : SPI NorFlash
boot-mode == 1 : SPI NandFlash
boot-mode == 2 : eMMC
boot-mode == 3 : SD Card

AI-used-for: tests
Signed-off-by: Junze Cao <caojunze424@gmail.com>
---
 MAINTAINERS                        |   2 +
 hw/misc/Kconfig                    |   3 +
 hw/misc/k230_sysctl_boot.c         | 395 +++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build                |   1 +
 hw/misc/trace-events               |   5 +
 include/hw/misc/k230_sysctl_boot.h |  73 +++++++
 6 files changed, 479 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4..01ff63d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1890,11 +1890,13 @@ F: hw/riscv/k230.c
 F: hw/watchdog/k230_wdt.c
 F: hw/dma/k230_gsdma.c
 F: hw/misc/k230_decomp_gzip.c
+F: hw/misc/k230_sysctl_boot.c
 F: include/hw/misc/k230_ddr.h
 F: include/hw/riscv/k230.h
 F: include/hw/watchdog/k230_wdt.h
 F: include/hw/dma/k230_gsdma.h
 F: include/hw/misc/k230_decomp_gzip.h
+F: include/hw/misc/k230_sysctl_boot.h
 F: tests/functional/riscv64/test_k230.py
 F: tests/qtest/k230-ddr-test.c
 F: tests/qtest/k230-wdt-test.c
diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
index 685b7ff..881e46e 100644
--- a/hw/misc/Kconfig
+++ b/hw/misc/Kconfig
@@ -296,6 +296,9 @@ config AXIADO_CLK
 config K230_DECOMP_GZIP
     bool
 
+config K230_SYSCTL_BOOT
+    bool
+
 config SOPHGO_CV1800B_CLK
     bool
 
diff --git a/hw/misc/k230_sysctl_boot.c b/hw/misc/k230_sysctl_boot.c
new file mode 100644
index 0000000..22e2b24
--- /dev/null
+++ b/hw/misc/k230_sysctl_boot.c
@@ -0,0 +1,395 @@
+/*
+ * Kendryte K230 System Control Boot (SYSCTL_BOOT) model
+ *
+ * Copyright (c) 2026 Junze Cao <caojunze424@gmail.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "qapi/error.h"
+#include "migration/vmstate.h"
+#include "system/runstate.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/registerfields.h"
+#include "hw/core/resettable.h"
+#include "hw/misc/k230_sysctl_boot.h"
+#include "trace.h"
+
+/* System Control Boot registers (TRM offsets from 0x91102000) */
+REG32(SOC_BOOT_CTL, 0x040)
+    FIELD(SOC_BOOT_CTL, BOOT_MODE, 0, 2)
+    FIELD(SOC_BOOT_CTL, SPI2AXI, 2, 1)
+    FIELD(SOC_BOOT_CTL, PLL_LOCK, 3, 1)
+    FIELD(SOC_BOOT_CTL, OTP_BYPASS, 4, 1)
+
+#define SOC_BOOT_CTL_RW_MASK \
+    (R_SOC_BOOT_CTL_SPI2AXI_MASK | R_SOC_BOOT_CTL_PLL_LOCK_MASK)
+
+REG32(SOC_GLB_RST, 0x060)
+    FIELD(SOC_GLB_RST, SOC_GLOBAL_RESET, 0, 1)
+    FIELD(SOC_GLB_RST, WDT0_RESET_CFG, 1, 2)
+    FIELD(SOC_GLB_RST, WDT1_RESET_CFG, 3, 2)
+
+#define SOC_GLB_RST_RW_MASK \
+    (R_SOC_GLB_RST_WDT0_RESET_CFG_MASK | R_SOC_GLB_RST_WDT1_RESET_CFG_MASK)
+
+REG32(SOC_RST_TIM, 0x064)
+REG32(SOC_SLP_TIM, 0x068)
+
+REG32(SOC_SLEEP_CTL, 0x06c)
+    FIELD(SOC_SLEEP_CTL, CORE_SLEEP_REQ, 0, 1)
+    FIELD(SOC_SLEEP_CTL, CORE_SLEEP_MODE, 1, 1)
+    FIELD(SOC_SLEEP_CTL, AUTO_SLP_EN, 4, 1)
+
+#define SOC_SLEEP_CTL_RW_MASK \
+    (R_SOC_SLEEP_CTL_CORE_SLEEP_MODE_MASK | R_SOC_SLEEP_CTL_AUTO_SLP_EN_MASK)
+
+REG32(CLK_STABLE_TIM, 0x070)
+REG32(CPU_WAKEUP_TIM, 0x074)
+REG32(SOC_WAKUP_SRC, 0x078)
+REG32(CPU_WAKEUP_CFG, 0x07c)
+REG32(TIMER_PAUSE_CTL, 0x080)
+
+REG32(SYS_CTL_INT0_RAW, 0x090)
+REG32(SYS_CTL_INT0_EN, 0x094)
+REG32(SYS_CTL_INT0_STAT, 0x098)
+
+REG32(SYS_CTL_INT1_RAW, 0x0a0)
+REG32(SYS_CTL_INT1_EN, 0x0a4)
+REG32(SYS_CTL_INT1_STAT, 0x0a8)
+
+REG32(SYS_CTL_INT2_RAW, 0x0b0)
+REG32(SYS_CTL_INT2_EN, 0x0b4)
+REG32(SYS_CTL_INT2_STAT, 0x0b8)
+
+#define SYS_CTL_INT01_MASK     UINT32_C(0x00001fff)
+#define SYS_CTL_INT2_MASK      UINT32_C(0x0000001b)
+#define SYS_CTL_INT2_CLR_SHIFT 8
+
+REG32(CPU0_HART_RSTVEC, 0x100)
+REG32(CPU1_HART_RSTVEC, 0x104)
+
+REG32(SOC_SLEEP_MASK, 0x118)
+#define SOC_SLEEP_MASK_RW_MASK UINT32_C(0x00001fff)
+
+#define K230_CPU0_DEFAULT_RSTVEC UINT32_C(0x91200000)
+
+/*
+ * K230 registers marked Write_enable=yes use bits [31:16] as per-bit write
+ * enable masks for the corresponding data bits [15:0].
+ */
+static uint32_t k230_apply_we16(uint32_t cur, uint32_t val, uint32_t rw_mask)
+{
+    uint32_t we = (val >> 16) & rw_mask;
+
+    return (cur & ~we) | (val & we);
+}
+
+static bool k230_we16_triggered(uint32_t val, uint32_t bit_mask)
+{
+    return ((val >> 16) & val & bit_mask) != 0;
+}
+
+static uint32_t k230_sysctl_boot_compose_boot_ctl(const K230SysctlBootState *s)
+{
+    uint32_t v = s->soc_boot_ctl & SOC_BOOT_CTL_RW_MASK;
+
+    v = FIELD_DP32(v, SOC_BOOT_CTL, BOOT_MODE, s->boot_mode);
+    v = FIELD_DP32(v, SOC_BOOT_CTL, OTP_BYPASS, s->otp_bypass ? 1 : 0);
+    return v;
+}
+
+static uint64_t k230_sysctl_boot_read(void *opaque, hwaddr addr,
+                                      unsigned int size)
+{
+    K230SysctlBootState *s = opaque;
+    hwaddr reg = addr + K230_SYSCTL_BOOT_REG_OFFSET;
+    uint64_t val = 0;
+
+    switch (reg) {
+    case A_SOC_BOOT_CTL:
+        val = k230_sysctl_boot_compose_boot_ctl(s);
+        break;
+    case A_SOC_GLB_RST:
+        val = s->soc_glb_rst;
+        break;
+    case A_SOC_RST_TIM:
+        val = s->soc_rst_tim;
+        break;
+    case A_SOC_SLP_TIM:
+        val = s->soc_slp_tim;
+        break;
+    case A_SOC_SLEEP_CTL:
+        val = s->soc_slp_ctl;
+        break;
+    case A_CLK_STABLE_TIM:
+        val = s->clk_stable_tim;
+        break;
+    case A_CPU_WAKEUP_TIM:
+        val = s->cpu_wakeup_tim;
+        break;
+    case A_SOC_WAKUP_SRC:
+        val = s->soc_wakup_src;
+        break;
+    case A_CPU_WAKEUP_CFG:
+        val = s->cpu_wakeup_cfg;
+        break;
+    case A_TIMER_PAUSE_CTL:
+        val = s->timer_pause_ctl;
+        break;
+    case A_SYS_CTL_INT0_RAW:
+        val = s->int0_raw;
+        break;
+    case A_SYS_CTL_INT0_EN:
+        val = s->int0_en;
+        break;
+    case A_SYS_CTL_INT0_STAT:
+        val = s->int0_raw & s->int0_en;
+        break;
+    case A_SYS_CTL_INT1_RAW:
+        val = s->int1_raw;
+        break;
+    case A_SYS_CTL_INT1_EN:
+        val = s->int1_en;
+        break;
+    case A_SYS_CTL_INT1_STAT:
+        val = s->int1_raw & s->int1_en;
+        break;
+    case A_SYS_CTL_INT2_RAW:
+        val = s->int2_raw;
+        break;
+    case A_SYS_CTL_INT2_EN:
+        val = s->int2_en;
+        break;
+    case A_SYS_CTL_INT2_STAT:
+        val = s->int2_raw & s->int2_en;
+        break;
+    case A_CPU0_HART_RSTVEC:
+        val = s->cpu0_hart_rstvec;
+        break;
+    case A_CPU1_HART_RSTVEC:
+        val = s->cpu1_hart_rstvec;
+        break;
+    case A_SOC_SLEEP_MASK:
+        val = s->soc_sleep_mask;
+        break;
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "%s: unimplemented read at offset 0x%" PRIx64 "\n",
+                      __func__, reg);
+        break;
+    }
+
+    trace_k230_sysctl_boot_read(reg, size, val);
+    return val;
+}
+
+static void k230_sysctl_boot_write(void *opaque, hwaddr addr,
+                                   uint64_t value, unsigned int size)
+{
+    K230SysctlBootState *s = opaque;
+    hwaddr reg = addr + K230_SYSCTL_BOOT_REG_OFFSET;
+    uint32_t val = value;
+
+    trace_k230_sysctl_boot_write(reg, size, value);
+
+    switch (reg) {
+    case A_SOC_BOOT_CTL:
+        /* BOOT_MODE[1:0] and OTP_BYPASS[4] are read-only strap bits. */
+        s->soc_boot_ctl = val & SOC_BOOT_CTL_RW_MASK;
+        break;
+    case A_SOC_GLB_RST:
+        s->soc_glb_rst = k230_apply_we16(s->soc_glb_rst, val,
+                                         SOC_GLB_RST_RW_MASK);
+        if (k230_we16_triggered(val, R_SOC_GLB_RST_SOC_GLOBAL_RESET_MASK)) {
+            trace_k230_sysctl_boot_global_reset();
+            qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
+        }
+        break;
+    case A_SOC_RST_TIM:
+        s->soc_rst_tim = val;
+        break;
+    case A_SOC_SLP_TIM:
+        s->soc_slp_tim = val;
+        break;
+    case A_SOC_SLEEP_CTL:
+        s->soc_slp_ctl = k230_apply_we16(s->soc_slp_ctl, val,
+                                         SOC_SLEEP_CTL_RW_MASK);
+        break;
+    case A_CLK_STABLE_TIM:
+        s->clk_stable_tim = val;
+        break;
+    case A_CPU_WAKEUP_TIM:
+        s->cpu_wakeup_tim = val;
+        break;
+    case A_SOC_WAKUP_SRC:
+    case A_SYS_CTL_INT0_STAT:
+    case A_SYS_CTL_INT1_STAT:
+    case A_SYS_CTL_INT2_STAT:
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: write to read-only offset 0x%" PRIx64 " ignored\n",
+                      __func__, reg);
+        break;
+    case A_CPU_WAKEUP_CFG:
+        s->cpu_wakeup_cfg = val;
+        break;
+    case A_TIMER_PAUSE_CTL:
+        s->timer_pause_ctl = val;
+        break;
+    case A_SYS_CTL_INT0_RAW:
+        s->int0_raw &= ~(val & SYS_CTL_INT01_MASK);
+        break;
+    case A_SYS_CTL_INT0_EN:
+        s->int0_en = val & SYS_CTL_INT01_MASK;
+        break;
+    case A_SYS_CTL_INT1_RAW:
+        s->int1_raw &= ~(val & SYS_CTL_INT01_MASK);
+        break;
+    case A_SYS_CTL_INT1_EN:
+        s->int1_en = val & SYS_CTL_INT01_MASK;
+        break;
+    case A_SYS_CTL_INT2_RAW:
+        s->int2_raw &= ~(val & SYS_CTL_INT2_MASK);
+        break;
+    case A_SYS_CTL_INT2_EN:
+        s->int2_en = k230_apply_we16(s->int2_en, val, SYS_CTL_INT2_MASK);
+        s->int2_raw &= ~(((val >> 16) & val &
+                          (SYS_CTL_INT2_MASK << SYS_CTL_INT2_CLR_SHIFT)) >>
+                         SYS_CTL_INT2_CLR_SHIFT);
+        break;
+    case A_CPU0_HART_RSTVEC:
+        s->cpu0_hart_rstvec = val;
+        break;
+    case A_CPU1_HART_RSTVEC:
+        s->cpu1_hart_rstvec = val;
+        break;
+    case A_SOC_SLEEP_MASK:
+        s->soc_sleep_mask = val & SOC_SLEEP_MASK_RW_MASK;
+        break;
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "%s: unimplemented write at offset 0x%" PRIx64
+                      " value 0x%" PRIx64 "\n",
+                      __func__, reg, value);
+        break;
+    }
+}
+
+static const MemoryRegionOps k230_sysctl_boot_ops = {
+    .read = k230_sysctl_boot_read,
+    .write = k230_sysctl_boot_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+static void k230_sysctl_boot_reset_enter(Object *obj, ResetType type)
+{
+    K230SysctlBootState *s = K230_SYSCTL_BOOT(obj);
+
+    s->soc_boot_ctl = 0;
+    s->soc_glb_rst = 0;
+    s->soc_rst_tim = 0;
+    s->soc_slp_tim = 0;
+    s->soc_slp_ctl = 0;
+    s->clk_stable_tim = 0;
+    s->cpu_wakeup_tim = 0;
+    s->soc_wakup_src = 0;
+    s->cpu_wakeup_cfg = 0;
+    s->timer_pause_ctl = 0;
+    s->int0_raw = 0;
+    s->int0_en = 0;
+    s->int1_raw = 0;
+    s->int1_en = 0;
+    s->int2_raw = 0;
+    s->int2_en = 0;
+    s->cpu0_hart_rstvec = K230_CPU0_DEFAULT_RSTVEC;
+    s->cpu1_hart_rstvec = 0;
+    s->soc_sleep_mask = 0;
+}
+
+static void k230_sysctl_boot_realize(DeviceState *dev, Error **errp)
+{
+    K230SysctlBootState *s = K230_SYSCTL_BOOT(dev);
+
+    if (s->boot_mode > K230_BOOT_MODE_SD) {
+        error_setg(errp, "Invalid K230 boot-mode %u (expected 0..3: "
+                   "0=NOR, 1=NAND, 2=eMMC, 3=SD)", s->boot_mode);
+        return;
+    }
+}
+
+static void k230_sysctl_boot_init(Object *obj)
+{
+    K230SysctlBootState *s = K230_SYSCTL_BOOT(obj);
+
+    memory_region_init_io(&s->mmio, obj, &k230_sysctl_boot_ops, s,
+                          TYPE_K230_SYSCTL_BOOT, K230_SYSCTL_BOOT_MMIO_SIZE);
+    sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->mmio);
+}
+
+static const VMStateDescription vmstate_k230_sysctl_boot = {
+    .name = "k230-sysctl-boot",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32(soc_boot_ctl, K230SysctlBootState),
+        VMSTATE_UINT32(soc_glb_rst, K230SysctlBootState),
+        VMSTATE_UINT32(soc_rst_tim, K230SysctlBootState),
+        VMSTATE_UINT32(soc_slp_tim, K230SysctlBootState),
+        VMSTATE_UINT32(soc_slp_ctl, K230SysctlBootState),
+        VMSTATE_UINT32(clk_stable_tim, K230SysctlBootState),
+        VMSTATE_UINT32(cpu_wakeup_tim, K230SysctlBootState),
+        VMSTATE_UINT32(soc_wakup_src, K230SysctlBootState),
+        VMSTATE_UINT32(cpu_wakeup_cfg, K230SysctlBootState),
+        VMSTATE_UINT32(timer_pause_ctl, K230SysctlBootState),
+        VMSTATE_UINT32(int0_raw, K230SysctlBootState),
+        VMSTATE_UINT32(int0_en, K230SysctlBootState),
+        VMSTATE_UINT32(int1_raw, K230SysctlBootState),
+        VMSTATE_UINT32(int1_en, K230SysctlBootState),
+        VMSTATE_UINT32(int2_raw, K230SysctlBootState),
+        VMSTATE_UINT32(int2_en, K230SysctlBootState),
+        VMSTATE_UINT32(cpu0_hart_rstvec, K230SysctlBootState),
+        VMSTATE_UINT32(cpu1_hart_rstvec, K230SysctlBootState),
+        VMSTATE_UINT32(soc_sleep_mask, K230SysctlBootState),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static const Property k230_sysctl_boot_properties[] = {
+    DEFINE_PROP_UINT32("boot-mode", K230SysctlBootState, boot_mode,
+                       K230_BOOT_MODE_SD),
+    DEFINE_PROP_BOOL("otp-bypass", K230SysctlBootState, otp_bypass, false),
+};
+
+static void k230_sysctl_boot_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    dc->realize = k230_sysctl_boot_realize;
+    dc->vmsd = &vmstate_k230_sysctl_boot;
+    rc->phases.enter = k230_sysctl_boot_reset_enter;
+    device_class_set_props(dc, k230_sysctl_boot_properties);
+}
+
+static const TypeInfo k230_sysctl_boot_types[] = {
+    {
+        .name = TYPE_K230_SYSCTL_BOOT,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(K230SysctlBootState),
+        .instance_init = k230_sysctl_boot_init,
+        .class_init = k230_sysctl_boot_class_init,
+    },
+};
+
+DEFINE_TYPES(k230_sysctl_boot_types)
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 7a071af..0ba07b9 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -39,6 +39,7 @@ system_ss.add(when: 'CONFIG_SIFIVE_E_AON', if_true: files('sifive_e_aon.c'))
 system_ss.add(when: 'CONFIG_SIFIVE_U_OTP', if_true: files('sifive_u_otp.c'))
 system_ss.add(when: 'CONFIG_SIFIVE_U_PRCI', if_true: files('sifive_u_prci.c'))
 system_ss.add(when: 'CONFIG_K230_DECOMP_GZIP', if_true: files('k230_decomp_gzip.c'))
+system_ss.add(when: 'CONFIG_K230_SYSCTL_BOOT', if_true: files('k230_sysctl_boot.c'))
 system_ss.add(when: 'CONFIG_SOPHGO_CV1800B_CLK', if_true: files('cv1800b_clk.c'))
 system_ss.add(when: 'CONFIG_TENSTORRENT', if_true: files('tt_atlantis_prcm.c'))
 
diff --git a/hw/misc/trace-events b/hw/misc/trace-events
index 6c425ce..b6d26b3 100644
--- a/hw/misc/trace-events
+++ b/hw/misc/trace-events
@@ -465,6 +465,11 @@ iommu_testdev_dma_armed(bool armed) "armed=%d"
 k230_decomp_gzip_read(uint64_t offset, unsigned int size, uint64_t value) "K230 DECOMP GZIP read: [0x%"PRIx64"] size %u -> 0x%"PRIx64
 k230_decomp_gzip_write(uint64_t offset, unsigned int size, uint64_t value) "K230 DECOMP GZIP write: [0x%"PRIx64"] size %u <- 0x%"PRIx64
 
+# k230_sysctl_boot.c
+k230_sysctl_boot_read(uint64_t offset, unsigned int size, uint64_t value) "K230 SYSCTL_BOOT read: [0x%"PRIx64"] size %u -> 0x%"PRIx64
+k230_sysctl_boot_write(uint64_t offset, unsigned int size, uint64_t value) "K230 SYSCTL_BOOT write: [0x%"PRIx64"] size %u <- 0x%"PRIx64
+k230_sysctl_boot_global_reset(void) "K230 SYSCTL_BOOT triggering SoC global reset"
+
 # vmlaunchupdate.c
 launch_update_write(void) ""
 vmlaunch_reset_enter(void) ""
diff --git a/include/hw/misc/k230_sysctl_boot.h b/include/hw/misc/k230_sysctl_boot.h
new file mode 100644
index 0000000..ebf1cb8
--- /dev/null
+++ b/include/hw/misc/k230_sysctl_boot.h
@@ -0,0 +1,73 @@
+/*
+ * Kendryte K230 System Control Boot (SYSCTL_BOOT) model
+ *
+ * Copyright (c) 2026 Junze Cao <caojunze424@gmail.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef HW_MISC_K230_SYSCTL_BOOT_H
+#define HW_MISC_K230_SYSCTL_BOOT_H
+
+#include "hw/core/sysbus.h"
+#include "qom/object.h"
+
+#define TYPE_K230_SYSCTL_BOOT "riscv.k230.sysctl-boot"
+OBJECT_DECLARE_SIMPLE_TYPE(K230SysctlBootState, K230_SYSCTL_BOOT)
+
+/*
+ * PLL0..PLL3 occupy 0x91102000..0x9110203f and belong to the CMU.
+ * SYSCTL_BOOT registers start at offset 0x40 (0x91102040).
+ */
+#define K230_SYSCTL_BOOT_REG_OFFSET 0x40
+#define K230_SYSCTL_BOOT_MMIO_SIZE  (0x1000 - K230_SYSCTL_BOOT_REG_OFFSET)
+
+/*
+ * K230 TRM Table 1-1: BOOT[1:0] hardware strapping modes exposed via
+ * SOC_BOOT_CTL (offset 0x040) bits [1:0].
+ */
+typedef enum K230BootMode {
+    K230_BOOT_MODE_NOR  = 0, /* SPI NorFlash */
+    K230_BOOT_MODE_NAND = 1, /* SPI NandFlash */
+    K230_BOOT_MODE_EMMC = 2, /* eMMC (SDIO0) */
+    K230_BOOT_MODE_SD   = 3, /* SD Card (SDIO1) */
+} K230BootMode;
+
+struct K230SysctlBootState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+
+    /*< public >*/
+    MemoryRegion mmio;
+
+    /* Hardware strapping properties */
+    uint32_t boot_mode;
+    bool otp_bypass;
+
+    /* Boot & global reset/sleep control registers */
+    uint32_t soc_boot_ctl;    /* 0x040 */
+    uint32_t soc_glb_rst;     /* 0x060 */
+    uint32_t soc_rst_tim;     /* 0x064 */
+    uint32_t soc_slp_tim;     /* 0x068 */
+    uint32_t soc_slp_ctl;     /* 0x06c */
+    uint32_t clk_stable_tim;  /* 0x070 */
+    uint32_t cpu_wakeup_tim;  /* 0x074 */
+    uint32_t soc_wakup_src;   /* 0x078 */
+    uint32_t cpu_wakeup_cfg;  /* 0x07c */
+    uint32_t timer_pause_ctl; /* 0x080 */
+
+    /* Global power-domain interrupt status/enable registers (0x090..0x0b8) */
+    uint32_t int0_raw;        /* 0x090 */
+    uint32_t int0_en;         /* 0x094 */
+    uint32_t int1_raw;        /* 0x0a0 */
+    uint32_t int1_en;         /* 0x0a4 */
+    uint32_t int2_raw;        /* 0x0b0 */
+    uint32_t int2_en;         /* 0x0b4 */
+
+    /* CPU hart reset vectors & sleep mask (0x100..0x118) */
+    uint32_t cpu0_hart_rstvec; /* 0x100 */
+    uint32_t cpu1_hart_rstvec; /* 0x104 */
+    uint32_t soc_sleep_mask;   /* 0x118 */
+};
+
+#endif /* HW_MISC_K230_SYSCTL_BOOT_H */

-- 
2.53.0


