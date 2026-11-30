Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C8E606A320
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 20:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a8WPO1HM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY7oa-0002ob-Lv; Mon, 30 Nov 2026 15:17:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7ne-00024E-Ax
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:16:48 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7na-0003Yr-Tz
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:16:33 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so50257635e9.2
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 12:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796069785; x=1796674585; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=O1ZaBvBsMUQVx8t30I5Odm9qEXS4fmbEnap7mObskkU=;
 b=a8WPO1HMuucEW8fQPnteZnH+1Aoxo2UviCDGiRg5x5bwrCx+cl+cI6Iudlrm4ALgbP
 STHq2v39rxC+KNrcIkF8sNU/Mt2xLQmqABqo2x+8ydDnnL8KlaqALjvoMTzzMcKtdpkg
 0J8v9NvEA98CaSc5Tiak9DzQ5bQO+5/BFMSZADH6UtJH/eSXHxCpIvR6wRjYqt2qK4ZT
 Aeca/p9OPBROOX5biVM0LlEuuErMr1rnKyTs4VvY2wbz1O3tYOWjyfkv7vVlj71FNTy/
 5ZfRiXbxfbFL8vBEC/o6hUNdmWle6/hYNmy57LSk4g30y1Dy3fCTxdPNiWlJOA/4qoVS
 pBrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796069785; x=1796674585;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O1ZaBvBsMUQVx8t30I5Odm9qEXS4fmbEnap7mObskkU=;
 b=SbMpbmFHY82sL2spgcGNT6rq0RvNpPEviv3pD0Hul25N4YEmcc69xCcPwVtLs1LLZK
 dQLwBcINPyKf3RAmrT9xr2phNKpm4k+AyF3GRd+RReDbq//cMlt5pBqJztnhhy7LwKL9
 KrtF4zCgP3MTlMP0kAo2NkFP1XXU66o/5cRnS/klMz+MwLbzHh97kkKdDsGJ4uu3rCUA
 rcJS88sRYrQdh+19x5nOUWGRhgl3PUIClWBzM4kQQ0AwGkJ33wRXcHjdaCMUfP0X5KxY
 r2trsJO3kO/Oovf+0++T1Ho0XszbtXLao/ais3LY2gnMRgaN+kTBypbE5TDMWvgi8bxZ
 Iy9A==
X-Forwarded-Encrypted: i=1;
 AL+hErGXPWamC5fkBvceJET6Aj6Df+pVtbM+3hAetUGydzdRdwIUMoyJY/6smhGPNLExl+O4JrnO0q8J8ywM@nongnu.org
X-Gm-Message-State: APuU4Z9dcaQDUUHNjK6Ub5YQ6f5p/AsZGfkJQsvxjeJ76JBunFYWLjCh
 8bmRe5vxVkDQJMnnNl/0Y7+VfEMBpmfuoL+I6+y3Gk66Htb3cGVenuT92obogT9NeWM=
X-Gm-Gg: AZFdTZdFUSbPmIuvdiMo3PGK2ZuxrmFvncEPVqLc/VP9eEWEGr2m68o58gcRtsuOf9L
 UHX1gXSjemIGwyJ29JgUbQP6pRAabECIVD3eTk0E1sYLB5WIFLzr9C9SWw43GFrY7dtLQcyq7AR
 DaLj1cRbVPblnTJcGl8kjycV7GaZaD9q9SJ9GWxzi/kI2ckwJ55va9bodM4DtdnJmb5x5k0we8d
 Wgu39yrgtVn6uF0iEe4x+mkRHu4Mj/mfpEZFyx6DTUdAhyiIbJTTR92QpJJ0RC/ef6vYs5pUjlP
 xDrtXeSeUwxlOQXjkKsrnfRmiA3zzbK1yVsgqXdRySiF4Dey0cvspJOWPlm4h0GDeUlJ/AIx652
 pPleEI8IZY95wjF3B76H8gd2ap6UeU9L4vly/D736JAubpUuDjwdlWKO3FpKIv2Qa2MCRllndWd
 ps1hsBqq924JmNx1SkCEvgn+NMVV3HgkWDQO5Hx5O/M6PLcn4wn8ImyW+2zZrLlUBpNs8R1ddPq
 1sZY1RKfLbjreFg7EiA50nrQSydYCu2eKQU+idKtcihGoI9KOW6OyKXyuOHn16fcfnTm6Q7L2Xo
 CFFA8frvslE8GMN2EYicr78mq+4m
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id
 5b1f17b1804b1-4bb88922c6amr637131245e9.15.1796069785100; 
 Mon, 30 Nov 2026 12:16:25 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb905f1489sm654151095e9.0.2026.11.30.12.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:16:24 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 549215F8CE;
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
Subject: [PATCH 0/4] [soft|hard]float: tests and bug fix for #5203
Date: Mon, 30 Nov 2026 20:16:18 +0000
Message-ID: <20261130201623.159433-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x331.google.com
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We had a bug reported that fma fails on some platforms. I can't test
the fix but I took the opportunity to extend the TCG test cases to
cover a few more of the fma corner cases along with what is hopefully
the fix.

Alex.

Alex Bennée (4):
  meson: expose MESON_SOURCE_ROOT to scripts
  scripts/tests: add regen-reference.sh
  tests/tcg: extend the float_madds test case
  fpu/softfloat: gate hardfloat on working fmaf

 meson.build                           |  1 +
 fpu/softfloat.c                       | 10 +++
 tests/tcg/multiarch/float_madds.c     | 13 ++++
 scripts/tests/regen-reference.sh      | 87 +++++++++++++++++++++++++++
 tests/tcg/aarch64/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/alpha/float_madds.ref       | 64 ++++++++++++++++++++
 tests/tcg/arm/float_madds.ref         | 64 ++++++++++++++++++++
 tests/tcg/hexagon/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/hppa/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/i386/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/loongarch64/float_madds.ref | 64 ++++++++++++++++++++
 tests/tcg/m68k/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/mips/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/mips64/float_madds.ref      | 64 ++++++++++++++++++++
 tests/tcg/mips64el/float_madds.ref    | 64 ++++++++++++++++++++
 tests/tcg/mipsel/float_madds.ref      | 64 ++++++++++++++++++++
 tests/tcg/or1k/float_madds.ref        | 16 +++++
 tests/tcg/ppc64/float_madds.ref       | 64 ++++++++++++++++++++
 tests/tcg/ppc64le/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/riscv64/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/s390x/float_madds.ref       | 64 ++++++++++++++++++++
 tests/tcg/sh4/float_madds.ref         | 32 ++++++++++
 tests/tcg/x86_64/float_madds.ref      | 64 ++++++++++++++++++++
 23 files changed, 1247 insertions(+)
 create mode 100755 scripts/tests/regen-reference.sh

-- 
2.47.3


