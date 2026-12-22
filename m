Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD87606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CLJcGDDq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxcx-0001yB-Jv; Tue, 22 Dec 2026 06:01:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcw-0001xO-Gt
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:01:54 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcu-0004kP-Ed
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:01:53 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so1561175eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937311; x=1798542111; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XGBbgIKK06tcwSx6dV6id78cLbP8Qschc6n8IPJwWqU=;
 b=CLJcGDDq5zOPgk7n/ic2sZqup+rNpLj1B3gOE39984xAV2lyW8FHYmqtMUMVV5I7JA
 2tGRGWPnTyHjGM1OS0fxefhmr5jvXMcchxHNo2WfeFEZc303kaqNZORbr2u362cZfddU
 GniqjoG3sxYUnS4e2LEa0BdKBt+d1B/yakTE749agXPNUtxHnGL5MtvZCnbXMygaRIGa
 v6z+IgnWZwBH0TO1dK4MOzO+/MCJ4a6WGUYeI8cmWfCJdIdiKR+t61ec3KogXa+4YBCE
 axptfv4SXz3jTM9elSOTIzsNcOwvGd/WxWr81naGPo2lskgj1Rbw2HADV0Bl2jsGoyo3
 PchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937311; x=1798542111;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XGBbgIKK06tcwSx6dV6id78cLbP8Qschc6n8IPJwWqU=;
 b=ZnIamjQjacu+oh8FVxsdqsiJkzIe4d+ImSYV6vhhzBqIAPnRoxnySex8Lzu5G1ORFK
 039K+vpma/+Y15ZQKX9fws+epL1LcMHDbv+ES6awTpO/aj1kkj/dwqe9grQ03PRFRFBk
 XjqgmQBO4JM89/2cNlOmWrNDW8ObclzwIflqgL2tpvKZv5I3jj5uTHagaYvVY3qEp8tw
 xqbewg4nL1++IHuETY07PWQv/XxZ96Il1kJ0GXmaVoE4bT/JdSqAQr7/P5ZOmZzIm+ao
 4e7jUDvNKsWgGtHkoyxMo0xF6ziwH/wbDCh0TVllIjtIKSTEi7EknzMcSHtmkgREthhN
 M8cA==
X-Forwarded-Encrypted: i=1;
 AL+hErFPa0Q2p693dF54YyyasKg6PZVwhuvbv1nDgxeamzfNg9GhVnP0raFjVz8vkFo3bu1RdZsgyDjChZdz@nongnu.org
X-Gm-Message-State: AB4q+uEiOk8tztP23eob8oUlJ0bxIDt5joRYgeKrDDE5WRlFIoVrexBM
 yfGWpCC1I56MaObJzWaNhGTzY+I0P5brF/Q2nlhd7U2Cf6GH9Ffn9O7dGB/MT9B/HMo=
X-Gm-Gg: AZFdTZcuw5nmJTF4SI/ltx99u0Q4NaeIKM2R2eKw2PTKoQvHBcAJ3vhI8JfX3ICUmrP
 4sUu8b3w1kBwtYfjHa1i7cDJV0VPBpLNs83TDDnGgybr56qVkmBWS6yBrpo8Pw3syssRv4jj0KF
 KHZR85+YNhh/PPYtbTtKefz/ulo1HNljtjCRXzdPpKs6V9zto1Xn9yMq57K35w0uviZ8RXZlyea
 IBNnIOFvtVRVCvpeeuGqf5SiwgE6+ZdqxcoUBgd9WA+cz2F0vdJ14sg3pVcQfXg3wyNXj7YErfj
 4mIGlSDzhfkrTgiIGFDVkXYzzm8XdL4uhwBqGTaShjosVZPLDl5rBmoMFVTKQ6BOLW8y6D6kYIn
 1begyGOFj7CEq0f9DIQU9/J8sHE3roms5YACP29315AZIplhLOL4cHlP+BXSwVCSRmqdOcjUzaR
 PlewffQ/nLL2VCCZeGZNQQujrlz0PrTR0O9bFr/BSSgNHthWZ+MYLFXgq8xlsmxAUtUmZPmHPLY
 tCxad2YU2h8MN3cyDqHNK9Djc0QZ25udusBZOMkRj1glbm+sQeEwaGEePVxFxb4Uzcm3KiNSDnt
 qjXkMtRtvCmkaK2+fBfYaqRT51VxdoCG1h2sZ80bvCBqb5nYnrPofVU=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id
 5a478bee46e88-38b181e7639mr2249550eec.4.1797937310769; 
 Tue, 22 Dec 2026 03:01:50 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 02/52] exec/breakpoint: Move BP declarations from
 hw/core/cpu.h
Date: Tue, 22 Dec 2026 22:00:45 +1100
Message-ID: <20261222110135.3769238-3-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move cpu_breakpoint_* declarations to exec/breakpoint.h.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h | 7 +++++++
 include/hw/core/cpu.h     | 7 -------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index df772dfc70..e6aa630d17 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -43,4 +43,11 @@ typedef struct CPUWatchpoint {
     QTAILQ_ENTRY(CPUWatchpoint) entry;
 } CPUWatchpoint;
 
+int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
+                          CPUBreakpoint **breakpoint);
+int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags);
+void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
+void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
+bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
+
 #endif
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index f01cb89c80..0380a20b5c 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -1190,13 +1190,6 @@ static inline bool cpu_single_stepping(const CPUState *cpu)
     return cpu->singlestep_flags & SSTEP_ENABLE;
 }
 
-int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
-                          CPUBreakpoint **breakpoint);
-int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags);
-void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
-void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
-bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
-
 /**
  * cpu_get_address_space:
  * @cpu: CPU to get address space from
-- 
2.53.0


