Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD69606A327
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 20:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gBAPMwko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY7oY-0002jH-Uy; Mon, 30 Nov 2026 15:17:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nq-00027b-LF
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:16:49 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nd-0003aC-SS
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:16:45 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so139916135e9.1
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 12:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796069787; x=1796674587; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=19j/VJP51/sLC8HkS7xPLPXx4gT5Qz26M2deoe+NLXc=;
 b=gBAPMwkoLnQ4i8r0Beq1rn8VrCzn4kR9XJt93w0GgxthGz1tj7N/YI7B7qQhr9KbAP
 nuE+effWj/ntdoLA1PwJBqb0S/uan2+5fno8dCmtUU0/FW5eDMz/mHL4e1qLnQIofUdA
 qrYjkMyd7Yd09LZJYxGhJ2W94Y0AAQ6jwqmxnPHw0bFpHssiqPprAdQxI32DWGWF8VEn
 4HQvgNl+bEJVxEppac6B6Rv1SquZg3dgJMWPoNtWphKaecHY0LX9E5b19Jlx5EG+vrI7
 KoN/rxaZcz8aS49N7FrhWwavdeJ908IHJHw/+hJ9AFLCl4xZFf8Wow6glborRvQ4lH6Q
 lhBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796069787; x=1796674587;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=19j/VJP51/sLC8HkS7xPLPXx4gT5Qz26M2deoe+NLXc=;
 b=j8MepkpXY546SLJ8D6rbLy3XzjvAARkEVCOykyvwBc35bDNee5Yn7qXzGTk9YV4QKQ
 wIGqUFTHH4IEcRshrZdjlDBO6sastkh0ughX17LfwQviBhRBTlxV8gniqgGSnT6yVKeK
 6I/GQ3y0oj6LmKizU79FVxvfVqI9rWjXF1Pfmz91TVk8z3SBuJlkoP3jAPythu+5prxY
 gKq5joB4S6oyag4QbmR+T4UqCEfEAFIk4DbfACgy06KgOkFhTdib2m8VF9EW5+iD76eo
 lo/bckLP9mAuktjgW4pzvf1+a8VjWj/DpUWZgRQ5vTadbQnHbuIkeI+AUdWWeAJFOGfh
 PVcg==
X-Forwarded-Encrypted: i=1;
 AL+hErFB6yegxCJhl4q6caFTU1MW6nbUVVE00DSPxHFpgfLXZgdJj+YwpRbgW/JYa5Hc8oK8t0YTYvHj3OIa@nongnu.org
X-Gm-Message-State: APuU4Z/X3GUdXFwYh9iekSEcB7H5xzwI5trClCqjyIX8hFS2K8/i5hRc
 nyuj/O18zTuB4g+wLCUAqhUqr70PGb95lz2ABw/gDQ7zO8LCYYifeIhvasfISCA2FH8=
X-Gm-Gg: AZFdTZeUISPcgNeoeyTRROxHYTc0Lg/euB9DC+FMWK3JC4WeXLrzGRP00J9OyE5jCbI
 4n5fTDqNRXI/UuFFdAv3pFtg9v5TGHWTQ1jz1SWWA9HrUYk5NR+w/j3v+K8pqYwp9mrg4KqrGiI
 BIi9IT/Ob/+x3D3AUZjSxUw+gJbZoSU4QDP2FxHl3q6v0EZ6SGHDvTLYGOBBJa+Ah5x3lh5p2FJ
 NaIRno3niYYYZwMKQlj6A7IDFW8wlVV2Njnxw0OSbVH8C3cN2dxZBYUC4RNvG1nrBggd2vKzcmj
 YwlVge+SkZyG4euaePZZ5WQNAdj0GEB+3x3aUz2zK/HQFDQWM0dd0TNFSkAf/ePZei9WuJ88bRX
 qz1gF/2h0aLC2e4vXdZUUj1F+uYKgPmBiKKt9y83p0rpzmfgcnpofCvOBmIFr3Ijnk50Ozw3nsc
 S+PXh2/ykZbckJjhviDwN7vNXRPOLPLPLm5T4gzLfnaMuniLWCKAkG1DvKxB0LN+2R938Lq+ANd
 m0/PLYKc7baC7BovMh6qtNewC+HmEE+44i2AoHHs00h3bQuG49XivvQehjzq6nQZ0dk+xoV7ze4
 Qc0ukQu+AAFCDgDii+uYvZAVnKMfWQ==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id
 5b1f17b1804b1-4bb8880b88fmr689586835e9.10.1796069786861; 
 Mon, 30 Nov 2026 12:16:26 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442693sm877373825e9.1.2026.11.30.12.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:16:26 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id D89C95FA8F;
 Mon, 30 Nov 2026 20:16:23 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>, Laurent Vivier <laurent@vivier.eu>,
 Song Gao <17746591750@163.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>, Helge Deller <deller@gmx.de>,
 Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Chao Liu <chao.liu@processmission.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bibo Mao <maobibo@loongson.cn>
Subject: [PATCH 4/4] fpu/softfloat: gate hardfloat on working fmaf
Date: Mon, 30 Nov 2026 20:16:22 +0000
Message-ID: <20261130201623.159433-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130201623.159433-1-alex.bennee@linaro.org>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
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


