Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00E1606A338
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l7QZhhMs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxes-0004l9-7o; Tue, 22 Dec 2026 06:03:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeO-0004K0-TT
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:24 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeL-0001nY-Cp
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:22 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-386bd881d39so1329333eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937400; x=1798542200; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ll4O9QTVZlf1n08ib4jfobeD12p5SxsxAmVAg/y6RnE=;
 b=l7QZhhMsIig369lBPwCdDu5rvOY9sXpGbGCakGS041iQDLaPCJwCS+GlDgBzo0+MRO
 fiRwZFl07hDalCkNw/8WKQARNhXGpX1YgzNOC0UsifYJ2eGNGAj+4rsGCGzCO6I289fq
 hLkNvgQdJbBircOYqdZjJyK4GKXNdSO4VDIUfpgr+rMBFCdOlM483pVbQO/gzSmsKyFN
 HVnb+iYAnLBWjmXorAuTSpWyD4eK/tq76TuO/Qdn97EFJA09O8AbjYxJ87UsMRJGw7Xx
 HAsgXg6F/ZewL4e/jXsyNaOJddRuOLbt4lW2u8DhJNSdPUbKUMQWMWyAfw01WflcqxfB
 EwDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937400; x=1798542200;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ll4O9QTVZlf1n08ib4jfobeD12p5SxsxAmVAg/y6RnE=;
 b=1C5mWN/ztsuPTJ4qK6kg6Vm8bNYrRKAaWBxl+HqybQl7VF25uYNOAqgNUC/2H4WT8B
 54kGNZGcOfx682FA84DrlATpwi4EvTyIyJiegL7MoYg/ZQDAygA3yQzkFu/mlR/xKuMa
 bFB2GK+/FpRexvwJhiv3vH61oV66ewiIjtP2XR2gEqw5x47p2xc7xyd/grM39dOKowsx
 APJiD+Gdd7dN+OpSLOD0hPEAYuOa2UBUEapiVwyWJ4EbtrhklNWSwAKUhSDF3gaxEbr6
 qABYz2P6rnKTRkPRTQJVAeXCjlU8/qp+I+ebqbc5nZjWIPSkMG8sdV16GBurQZvZaEQz
 k2iw==
X-Forwarded-Encrypted: i=1;
 AL+hErGZb9Tbqp5xw+t2wzQ9WIMjn3vXZLQ9C4riczCVKTuWApXtFuLdorhqnyNJOroUNWs2+P49AsLlJ5/E@nongnu.org
X-Gm-Message-State: AB4q+uHQ2BiAcSzNNNHXjNhB1WbZMSvYU84zHi0amhOb1VCmc+uIZGHT
 Khbz0gi7JDFReRnmbG0YLH6A6Gmv6mdN4wUlQ1yI+JMkb95ASlrUkQWcbDzBYRLHd3E=
X-Gm-Gg: AZFdTZem9ejTu8IHAj8ef2KkjSMFHsVqh8eJbawcmeStJL+JWwyqLpq/VotkiUPfCkj
 Z0hoRkLg1DsFUK3Vo+KN7dE6ou3Uw3dFeVw08Cqzr3UHLeowwVrnzdbsmhKy83j0mKSEqewQ+4v
 JYEi+7jzieNKwfU3oO7ar3jTvXFa45YJqvshJx+yLZE3xOFlZIRImpP53zn3BQtFzp37nU2KTKE
 bJbPpIU9D6jPm+uc/jWGYtmlFwhzqURX2MFBSJIn2MhvYxEvn0fdsv/0L6LgutiF/nZSVFDZjhE
 qdmBEjOVL1tXlsqu4gxB2/yFLZZACPYInqKmtQX8VCk4IUDicsVHKXzkBMLhHyaXC4CstpCUl/g
 ZOEGLrw58oAUI0ztWDnk1O63v5rLJmlyjTBTsUcUPnQ13HVCAUo+VTOwc2GDwHX4DKJRlxNGIXV
 Cs/k308ltiyE7b7oPnLgrSeueZu3cOX4LzvarbBbcfn9WWzrIxBD9c7M7gpBzA8oGEcBBLZhe80
 X+MbSW4IWxssiFPE9RHfRM9iIgoaVymcTvkpihBwIwWz2t/Mr1XRjlY7cIBOI2A0X4lkCSIBF0c
 HUnaTel/UCiIou3vemp2JwXaXXfTVILu3aGz+t/8loo7fKP4dcLDDzY=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2185262eec.26.1797937399555; 
 Tue, 22 Dec 2026 03:03:19 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 24/52] cpu-common: Validate flags in cpu_breakpoint_insert
Date: Tue, 22 Dec 2026 22:01:07 +1100
Message-ID: <20261222110135.3769238-25-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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

Flags must specify GDB or CPU but not both.
Flags must not contain extraneous bits.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 cpu-common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/cpu-common.c b/cpu-common.c
index fcc9bc77a3..80a4a191f4 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -410,6 +410,9 @@ CPUBreakpoint *cpu_breakpoint_insert(CPUState *cpu, vaddr pc,
 {
     CPUBreakpoint *bp;
 
+    assert(!(flags & ~BP_ANY));
+    assert(ctpop32(flags) == 1);
+
     if (cpu->cc->gdb_adjust_breakpoint) {
         pc = cpu->cc->gdb_adjust_breakpoint(cpu, pc);
     }
-- 
2.53.0


