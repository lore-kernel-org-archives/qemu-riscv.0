Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A40606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=USmG/ir2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxes-0004oI-AJ; Tue, 22 Dec 2026 06:03:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeR-0004Qb-Ok
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:29 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeP-0001nx-2i
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:27 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-3869f03af6aso756497eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937404; x=1798542204; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rEBk4KsBjmGXpFVTZ5bKHVgUmOb1LqRa2LgayGQiFmo=;
 b=USmG/ir2INVTVEg/zBbyDiu6aNlesMaEtHqwVxl2X9AV/mk4aplKAZyhvloLJBSmza
 FjsYKtl9W1JjHiNjnv3/2lEdrzwIGarc7GRiuYVw41+weTeC3breJx4apR4bUMQ+EJoq
 b749VPHaBzM0FjlmcHHJt8/i2KujxVSQIDqImSz5Tok80s0LoZk8lxKgyKsgRDq8Noke
 N9+CiLT1umemXethvNvdES8cijxzvIRgiZE2NKuch/uiztNka99ubrEHn7U4Z1S/igz5
 L/fjNEeyZ7ItYHJY4p6JR3Ql8wca9giPwGOVKll335wHdkbpxaUAtdnR5kzPpXPXrXVt
 euUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937404; x=1798542204;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rEBk4KsBjmGXpFVTZ5bKHVgUmOb1LqRa2LgayGQiFmo=;
 b=CB03guLjHRVhl5Eu9On6kQ6ihMET5PD4SVBRjFpajBmo4XdJgfF5yg4W5EHEZ7rOS6
 gjAkU6UcgBtpwR/iptTIkTFMiz2KKz93Rf8gqHOdYtXiNMnf/cecOQkg2XM9nZzUhpai
 9cOD3YM95f7vgDNbjby80yMzkqSl+Gj2o4tBYZuB554vIpOxi2USBhfCepPH12nujicE
 awN/YaGweuUR19SFjsWuE4D+Y5oTwcg4x2vJ115XWt0MRQGA+atRfF28Hj7SkbCVqE6w
 b3DoA3uOCVISjRQ42UEnQoF5YEBeaBwKRBVtD9L0wrj1b+AVf8ablpEAOPphuFE0Ahlt
 0FMw==
X-Forwarded-Encrypted: i=1;
 AL+hErGvyK6ejvzYLCPz78wW5B/IdjC5zJpc9WOv/xOimWMseFmRB4z2BdQ7v2aCuVcggbHc5JO6wMwyqukT@nongnu.org
X-Gm-Message-State: AB4q+uHJyklBwZhEzl26oXPZedmofXufIPPr/3ozPi61THgFTjS8tBka
 c+V/IPZl5D9+cTWzqYO9APpQ9yZM9Z7+4kORsYWN9F7IACsqL0Nz1ABKiZ7SAaVAN9w=
X-Gm-Gg: AZFdTZex3g965AKTI8PgcLQP5M58/P65bd4wIx/QnKSBRN70OSqAL2H69nZ1amgkWuC
 sy0uLHleMQej/R/DB+zH39I/Dgdqlabmw9XP41zxs5eDe5js1gy7tyV+6dRwq7MHX/PqXz+ueba
 Ng6SKe4FOS9Oydj8vAnzl5SVboQ8/rA1z3JC5zLPXiG8GVuBwWqMtM/a7lqKt3Ril1XQoOjS5JP
 t+BNOBSL07ZvDuaprjRXmjz/LRiW5MTirne1FPs34LjWetk9BPoOJ4Zu1WCr+OxSU6WDbOqQyxP
 FKZSIoIIYSKDtdCATnxI4W5lYOTV25oHrf4mOLydj5CLzsAPrbavE69bVoiJF0YwtE4yJJmk4im
 ZnNOt3UI5x0WAeVWIIdJjX1nYoklQB1pr12Osjvt1Ks+E0VpczQwAxv86MYE5rKgLGLQVXf03Zn
 9i9XQfwVQBe/s/cADzoBpXUKir4V8YhtQ3XFB99q3Ln+LGZllpQasag3PHqsUDnwqe4TamTjzfp
 d8UW+e1WlQUjDSpEKOIG6ABCrHDN4QeCqFbmx8247hTYhqKq+UHfL7X8mqenLJtQOcamtAKyYJC
 nR1Dta3kkQsyzRuiIUXtxyYlPeElASL9mpjRHnUM98daZsKetMeA+a8=
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id
 5a478bee46e88-38b279310f1mr2251185eec.9.1797937403472; 
 Tue, 22 Dec 2026 03:03:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 25/52] exec/breakpoint: Add CPUWatchpoint.hitlast
Date: Tue, 22 Dec 2026 22:01:08 +1100
Message-ID: <20261222110135.3769238-26-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132a.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow the debug_check_watchpoint callback to see the
entire range that triggered the query.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h | 1 +
 accel/tcg/watchpoint.c    | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index 60fda8dbb7..fe6dd02bdf 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -37,6 +37,7 @@ struct CPUBreakpoint {
 struct CPUWatchpoint {
     IntervalTreeNode itree;
     vaddr hitaddr;
+    vaddr hitlast;
     MemTxAttrs hitattrs;
     BreakpointFlags flags;
     unsigned id;
diff --git a/accel/tcg/watchpoint.c b/accel/tcg/watchpoint.c
index a7ce5fa9dd..edd1d5708b 100644
--- a/accel/tcg/watchpoint.c
+++ b/accel/tcg/watchpoint.c
@@ -89,6 +89,7 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
                 wp->flags &= ~BP_WATCHPOINT_HIT;
                 wp->flags |= flags << BP_HIT_SHIFT;
                 wp->hitaddr = MAX(addr, wp->itree.start);
+                wp->hitlast = MIN(last, wp->itree.last);
                 wp->hitattrs = attrs;
 
                 found_wp = wp;
@@ -109,6 +110,7 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
                 wp->flags &= ~BP_WATCHPOINT_HIT;
                 wp->flags |= flags << BP_HIT_SHIFT;
                 wp->hitaddr = MAX(addr, wp->itree.start);
+                wp->hitlast = MIN(last, wp->itree.last);
                 wp->hitattrs = attrs;
 
                 if (tcg_ops->debug_check_watchpoint
-- 
2.53.0


