Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7208606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z62iBUn6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxe3-0003DU-7b; Tue, 22 Dec 2026 06:03:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdx-0002um-Di
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:57 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdr-0000hJ-Gm
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:57 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38af265f23cso1044726eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937370; x=1798542170; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xbPK8CjBz91/mV2bkmX0MkM/GhGa7pIYk+F3HaGozGw=;
 b=Z62iBUn6nQMLGdxgzmJZCVYTrioth1rfQEVWDnuBi5xYC1YuVi0uZwkDpBHdW2BUU0
 09/Nx3Ai1TC42Wzo7upt4KQoocDNlZpM5GaTdBSmIy0MzNqaxWsHIs5Fs8tOebX5JKxM
 yGSe45vCeDq2AjAA9AijyF25za+1nBSQ6uaZr9PdMTXuz96oy4+pIhQ4H7lWyYSeYBn8
 BMKNo9wa6JQwkykV00Mn0tMhYv0vUDcN+vlnYbFTdS0EyGAqi9BK/bPKGrxZ9cBiNa1m
 NI+zebL0zHrFy+948Q6WcPin/pbztwY5Zrn6K14MzU0ArJQf97dBDwlOgAHDASnYnK60
 fl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937370; x=1798542170;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xbPK8CjBz91/mV2bkmX0MkM/GhGa7pIYk+F3HaGozGw=;
 b=UnTaU/bR/jz8P7xGJThGJIFuRQQqTJZzwc37EiOa7OH3vMRA9JZwFOUwupbaJ+nvWb
 L0NXOlXx9uLPwOl1OPLOoNfZTi05oKn4RShQscUmiKzwugS3Pz3Kon5+w8+VTuL84fEU
 NaWOedSs7YyvUG0FnrxrfFTPL3tAhObLU18VbjDNIRrTeOGqb5JKsmCuAoMrd6/eeeF+
 +YFFac3EErf+bI6ZPn/I3rBl/UYM/XZqL9frtvDOJ33bJ2A5P63s5m0qFZduzpjWzb2u
 aXK4e0tbu9eZJbfjeIENy43p4NGMOLjmglr8nOoLOGIVpEowCUx6XjF9ASQdeNMkoNPJ
 xAng==
X-Forwarded-Encrypted: i=1;
 AL+hErGZjMDoj0l01rXVVsmWOBLMe89SKHjts5FpOq6hwv2nEb8gTOex3XBOKiPNQzPsAWvvSVxmTZmPoebH@nongnu.org
X-Gm-Message-State: AB4q+uHncIdxQRPB3YTR7Tq1LjqfXb/M5MD0zg1fGzbFMgzLOIZmtO4T
 KBDn7YIOXzXFPeJutLHEbgaqFssh+BjzcG+PEk8sNkd+ZNfrBZFrJF6axbLFl/5LR7o=
X-Gm-Gg: AZFdTZd9JEww8n8Op1yvAX8RmpKKekzzGjjG9krC1CrJroMbA0AGX5bwfnfp2Itg64a
 AQu/feN8iEDksCefKpy6gRD9BBjDA0UAkjsCEcPXlGuIEVeSL/ZZCgqrv/HY2CO8gNf7px0HZYi
 f2w4BQzwtlSIoFI0u9KotNZ6MWRRWw53WdYBisg7K1d8XHSiC6+rvfdh/MjuvkuTBk8AtXQLOEg
 7FHyCClYBW2KoKP/MaiqpS/comld5qx3bdwDCssG+XPthvpQJsGxuN2zTpORZTFWPQR8lLjPeXt
 03j4U0gcF4lBRiAyL1iUz5PY/b3Nu6qCsMkBLChyniAIgR1F+p94g8nLbFuLZwT0k7MLNP3ju6J
 8x8v5pSD/+Mssm6W9ex/ISpVBVGL6uTTTfvCGOGPrPaHsGOMP9e9tMm6c38Cx7E2UodHbf6+mNv
 23g3qz9vMpYzC+2GnTmR8msAQBWBrO2TQ95X9/CaU3VKWo2fSaKeoavbnCgSVfs1hn0A78ygcDf
 mA0taqy97vOaqvdAASrzerL9GUd++T8hQzWquYBtzBi3L5f5X3wIy0h9ibpdBSU6/b4IkUbW8k1
 cr0rY+P+ZM31M0yDHomsLNsbRj61aV7R+vr9X31Bn9DHzRPUOyAtGS8=
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id
 5a478bee46e88-38b18358707mr2071402eec.16.1797937369717; 
 Tue, 22 Dec 2026 03:02:49 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 17/52] target/arm: Make check_watchpoint_in_range static
Date: Tue, 22 Dec 2026 22:01:00 +1100
Message-ID: <20261222110135.3769238-18-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This function is not used outside hyp_gdbstub.c.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/internals.h   | 1 -
 target/arm/hyp_gdbstub.c | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 394cf1c189..c2ea4d7551 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1999,7 +1999,6 @@ bool find_hw_breakpoint(CPUState *cpu, vaddr pc);
 int insert_hw_breakpoint(vaddr pc);
 int delete_hw_breakpoint(vaddr pc);
 
-bool check_watchpoint_in_range(int i, vaddr addr);
 CPUWatchpoint *find_hw_watchpoint(CPUState *cpu, vaddr addr);
 int insert_gdbstub_hw_watchpoint(vaddr addr, vaddr len, GdbBreakpointType type);
 int delete_gdbstub_hw_watchpoint(vaddr addr, vaddr len, GdbBreakpointType type);
diff --git a/target/arm/hyp_gdbstub.c b/target/arm/hyp_gdbstub.c
index dda6946dda..c91efa7495 100644
--- a/target/arm/hyp_gdbstub.c
+++ b/target/arm/hyp_gdbstub.c
@@ -182,7 +182,7 @@ int insert_gdbstub_hw_watchpoint(vaddr addr, vaddr len, GdbBreakpointType type)
     return 0;
 }
 
-bool check_watchpoint_in_range(int i, vaddr addr)
+static bool check_watchpoint_in_range(int i, vaddr addr)
 {
     HWWatchpoint *wp = get_hw_wp(i);
     uint64_t addr_top, addr_bottom = wp->wvr;
-- 
2.53.0


