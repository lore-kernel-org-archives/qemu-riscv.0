Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9A5606A32A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TdBk+eXZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYM45-0004rx-C7; Tue, 01 Dec 2026 06:30:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3s-0004YD-U8
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 06:30:17 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3n-0000MN-CI
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 06:30:16 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso116842245e9.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 03:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124610; x=1796729410; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=36AaKjwnpTdPPDc6YyUzP1ooeT3Kfc3emEHE0paZdno=;
 b=TdBk+eXZxhBcCBoF45TUIOxwjhSyAp0yt7nQeicryFq+h51/z67NIh/haGOhjmCRpK
 wwxzl+l4NfAXVM7UZXYLinnEfjZz1nyeER0lNgZy+UUNCx56F6ldOPPNZSSsJR5QNBcT
 4cpspE8x8faa0ItqE7D9gcaSh1VV5rA97JfHfq9EWV8yrBkVdtahNm+s0LAjzMnLnnuS
 XPt3AXhkDslqjoZZCtcElwMo98f6HlLK8yLYfl49ZL1yyoKoxw93OYdgtFdGman8yGvC
 aGS1o6B2eh8EMuCYYWwXwIuZE8GwgsjN964X4Dhqe+HW5DtJZn3tLsOm+CTPSDu9/Ffm
 qHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124610; x=1796729410;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=36AaKjwnpTdPPDc6YyUzP1ooeT3Kfc3emEHE0paZdno=;
 b=wD/EMU+UF2kmCURC+hMLsioWAKiZq1D43LBdtYGMzlTnh+MURrFeQOBgeScBqnfnu8
 NICgofkKXj3VHbjgQE7QG5AMEbHQacjYKJ0KZpWuTcWp4k8sOAlz5rVZ7X9nqHOhkEYh
 R+q5ZevYpSgzlHY6P2pohW6K6AZ3jH0CPaY960Mm7n+XMdCbrbrW9cUhnLgwK6AD7TAP
 E25C6NiBK1nt9uu1fzXiD3ywnUo8SpG8rINxxGi4hyQFQGEJNk6la5gILOlLbiI+livl
 trghrgO5niWFFP6KQyrak2i3Q60P2HLenWqHOXbLAkMDhpD6FzLaPreAo4Bj6S44IaKk
 yvow==
X-Forwarded-Encrypted: i=1;
 AL+hErEfSvgnGXsajQy9gYZyCn3+yHS9tpsOvt9ULCLmNccL6OhOVtRjBrSCBrZFqK18x5uVrtZ2KqZLSvTf@nongnu.org
X-Gm-Message-State: APuU4Z84Grb4gi/DbjfHj+FhIiD5Yuis+9zoHCYN8A9mOrINx/eJQC84
 DlEWFgUTxc5fg5RHIzJqb6q11LuW4ucRkxdMUh6Uc5v3Cb7EQ2D3S6pkW/5fqSx39dU=
X-Gm-Gg: AZFdTZdsVQz3/c1bHB/AuNS7YRIsr2FfSBrxDZAgOKKc8Uh7nJQ8mzpiRnPr48jSo3o
 Qqv+lVyZYy8m451MiYEL3GMQSFPkC9cG8m1zXb7fSjJvIhq3Mz15did5z96hpfI5F7HThc2Md27
 8xA7UVQPHDtugI2CqU+9Zqi8NKwfRho2N+oQa+fw6btRi/Uh3tU7f31BNAttzTh6MCVVxjUf1Jk
 3Di9JwEex9yNpY1mchXGS41RMzb0imMKJniWVhkC2iu/zxMM5CC7u5iI9qVVJi+MY5Nk5IIHr6c
 2iqP8h0R24z58pRZnsp8KyQezslDg59LFst1mKy8YoVpB7oQlMFAuZdXUeZ/MSTs3zTeDCtLNdu
 S/LNenBK+B5wrrPCzdswug4lFHTrUAA70EZ1pUff07FQrRFR+MjK9CtUJWbjB0mNmhjfvvgEsVM
 W5e2u+DMAakSH61MmVHYjuIuE4BDLGjwHYmR7obKFrSTX/tXHZ57kNj6bQD3yks5ze3u7o6jzf/
 eEIg9whR7cMmM0TUiOBrVL3aY94h7RemMrGng1wfhUjI+zPFDDbKpFwEsg4ye8HFEHs+25mP7Si
 0kueKARYd+3ov4FWgHdReereti2Y
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id
 5b1f17b1804b1-4bb8881f47emr755582225e9.25.1796124609602; 
 Tue, 01 Dec 2026 03:30:09 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853ca452sm957893795e9.15.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:07 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EED695FA8F;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 4/6] fpu/softfloat: gate hardfloat on working fmaf
Date: Tue,  1 Dec 2026 11:30:02 +0000
Message-ID: <20261201113005.394788-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x330.google.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We already had a test against fma to catch broken glibc's but
apparently there are mingw64 cases that are broken for fmaf on
Windows. Add a test to softfloat_init so we can disable if we detect
the brokenness.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 fpu/softfloat.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fpu/softfloat.c b/fpu/softfloat.c
index bc244a44ffb..4531de5e6cf 100644
--- a/fpu/softfloat.c
+++ b/fpu/softfloat.c
@@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
     if (ur.s != 0x0020000000000001ULL) {
         force_soft_fma = true;
     }
+
+    /*
+     * Test that the host's fmaf is not obviously broken. For example,
+     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
+     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
+     *   https://sourceforge.net/p/mingw-w64/bugs/848/
+     */
+    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
+        force_soft_fma = true;
+    }
 }
-- 
2.47.3


