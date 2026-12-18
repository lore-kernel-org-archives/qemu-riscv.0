Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09270606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 14:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpZPZdl3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeZEI-0005Ge-Mj; Fri, 18 Dec 2026 09:46:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeZE3-0005CZ-0E
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 09:46:28 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeZE0-0007n8-B0
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 09:46:26 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so27354266b.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 06:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797605182; x=1798209982; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WdZvUkW3wbCg1itlalLcXJJaQJMXeZrM327peQjxerE=;
 b=qpZPZdl30/IOZP+P33u33TAaU5Yx8wlHgBNUz9Wdn0ys6gQAcg42iD4xa3RcOo5fqy
 mSYzJW1D9HU80OK7KYunaQEAMgZz2OfQQfpgihHZLu5yoinhITJq4cHUmuHBUSl/4a1t
 9ou7Qc90gw8agEk4bvJJvBk9mgvy7GvHDexzo4Z0lkyJi/PcrlMIgt6mMHv9gHKc4tPc
 5w12C1lAwlg26kiAPNkLvd58I9c1GCLocJQquMS4WeI0GJO55I2k5413aluedYTeQTmH
 N/RFdJPtUYmm8OCjYvsZM+N+DfHH4XBWVrAr48D92ud1CUTYxMXl7W6B+S7KBQeUHY1d
 21LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605182; x=1798209982;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WdZvUkW3wbCg1itlalLcXJJaQJMXeZrM327peQjxerE=;
 b=IkEqeNY2/durHJYewLrfWFu59x1SOnvOuTzALmOZYWdJVTTLirhjfAFotP96dHZ04z
 sGeliPuh0SSxmYMiFa3AsF/hVZTPlhBLcd2e8POGXHEyNlP0+MAVFccDAJxb7bJu92Bs
 ZX7BAk79P34PIn+LfLA2WxCAutE00k7C4LyD1olH4Ww+ctvmjDQsqYoiR8Hd3g0/B8rm
 EA22plzZZtVhcVZ8XFi44WKp1eFoeQ/IJbcwACRkcKGXiLwYD+oHLkV6L3XTzSdJaHwp
 Tu3cCQ9TTMPe67JuOgUZfaFMLv1wKslCElswhdYaMb008Nt6fBAGOvfTkEGEoKC+NlTZ
 ncBw==
X-Forwarded-Encrypted: i=1;
 AL+hErFrFr2KkJ/vNQr5Oy0igFOb3+kTqE+FdpRVH3AxHbor1VoxVXQFkp7SubyoY1Sg0Q+6Pr/w1ndKa7qJ@nongnu.org
X-Gm-Message-State: AB4q+uH7TcfUUqktY+9YVkjukTGcDRETy62iYmSXYszuTSE4/SxnyfW8
 Vy+oFBvZazYjeMvwQR1Xrlt4z/sT054eirS0Hu3SKDNwBtZ4sykTR8qE
X-Gm-Gg: AZFdTZf0eZbMZAOyAAaMq5XsiwRZerhQDTSVS9crpjpeiiSJbeJwmTe6DbXYpFqwHrG
 iEB7jYg13kzJ3x4QaH//hbD/owwn+CZ2BCU419jn+v4IU0ffPu/SGGLJ8Cf+cPg8pavbW4qfGBz
 9o7ztdxO7wq/hRR6c/jvd0lcV1QPV0OXNW64fOeUmD4SIYIcV9lqBY6VO/uobF6ouaOtGIQO+4J
 AL1Q94xn5ue9qzGkitTTomN8Q/xld2VehgH2j8luCfkZSWHhwInr7YOc0dnwEATFfOLJGng0bPi
 ODIXXvkZfsGAhlWFURYhJbE2BBiopxvfcEissRyB1yICmKvSpPT9u8jJzrgEUOTCYJm9tZqNKIY
 emTRT2psmJvRwieoulHr2lfdaRsdxlPVO9j78XSZZ0whde7Hb2C84A0+30imgHIbpweMZVqdOm7
 VIDhtrSnGR0b7Lv4GpeRJLtWKcJ/2rilV2W28UgA+k19SsRZcJBb2ymjFqBqboqe7wAYexxTGvg
 dJ5nZf+e99dNeK93YouxlR+/oq4gQleIPuhQiquPy/2WFcs868/Pb6tjNbgaeahzXaShxF8+IbE
 GKMF2O5pgFxRJNYhHaNu802Aa2YH1lcVZsl5nnaSO17a1AxCVfSxOT6Xj4CGf1gehfvoD1Hbplo
 SPCvMtqSfHlFNJu8VaX/o51Ni9M3U9mMR/Z2Y9iNHU6VC5wXYkrvnnZ5CjWuDy4sHC/Hz+AZQVY
 r2N5TGNgj4DWYy0+M2ZUSkuuxI9xp6/hyAlen+LxBNd82NWUOm6Kh5W20c2Gw=
X-Received: by 2002:a17:907:c64d:20b0:c58:f229:4522 with SMTP id
 a640c23a62f3a-c58f2294883mr114750266b.35.1797605182176; 
 Fri, 18 Dec 2026 06:46:22 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a02-3100-b03a-9601-50b2-6cdf-b5da-2866.310.pool.telefonica.de.
 [2a02:3100:b03a:9601:50b2:6cdf:b5da:2866])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1e36sm9463637f8f.59.2026.12.18.06.46.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:46:21 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 David Hildenbrand <david@kernel.org>, Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 Song Gao <17746591750@163.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 0/9] accel/tcg: attempt to fix TB invalidation for #4669
Date: Fri, 18 Dec 2026 15:46:13 +0100
Message-Id: <20261218144613.4022-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=kmehltretter@gmail.com; helo=mail-ej1-x631.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 23:21, Alex Bennée <alex.bennee@linaro.org> wrote:
[...]
>   accel/tcg: introduce STORE_GUARD and use in cputlb
>   accel/tcg: always protect code pages before we translate
[...]
>   tests/tcg: add testcases for bug #4669

With this series (tip fba0e962f1a1), a two-writer variant of the
riscv64 smc-cross-modify test from patch 9 still executes stale code,
in about 1% of runs on an arm64 host (also seen on x86_64).

Diagnostic builds and a TLA+ model (not traced in QEMU) point to a
store that checks the code protection without the page lock and lands
after another vCPU has protected and translated the page. There are two
ways in:

1. The TLB fast path: this is what fails with the series as posted.
   With every RAM store forced through notdirty_write() and the
   DIRTY_MEMORY_CODE test done under the page lock, 0 of 1200 runs went
   stale, against 16 of 1200 with only the locked test.
2. The DIRTY_MEMORY_CODE test in notdirty_write() runs without the page
   lock: when it says "not code", STORE_GUARD has nothing to hold. It
   fails in 179 of 400 runs once every store goes through
   notdirty_write().

Daniil Shushkov's skip-unprotect-code.patch from #4669 also removes the
failures in this test (0 of 400 vs 9 of 400 with the flag off), at
nearly twice the median run time here.

The test, the diagnostic diffs, the run data and the details:

https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h4-x86/4669-store-guard

Regards,
Karl

