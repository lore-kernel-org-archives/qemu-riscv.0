Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020F4606A31D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 02:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPLygbDg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeOAE-0003lX-TK; Thu, 17 Dec 2026 21:57:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeOAC-0003jo-RO
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 21:57:44 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeOA9-0005T8-IR
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 21:57:44 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so14528455e9.1
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 18:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797562659; x=1798167459; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w+3uceMQurNNzg39T2wSAoBtsZWNGNFQTdRpIgQgY1k=;
 b=CPLygbDgeUimrSpf3n0MPimDCZGLeecBd0EKpCAvgHex8s+Es6tDAvSJOreJdfco/8
 8Z7ly7fYwN02EA0ZFpfYlGgkQHuCpuw5XYCQFgHUxH7wZXIVK/VGJn9WzZcU9g1k2oe6
 vHPHqIpVQXPU5+Lgl1f1xQXGk5E39X9BptPW5V7Dok32GS1V9WVKRgRYe3Sdam4VsCr3
 nuk3avmW4Wajyof+C7vGncw43jRMyU9cLQ/CoA65uT0N1FP9uVbsE98p5ou93vmq5P0X
 erNKYinDvkNvMb5EwHnEFAbQHuQj5NZ1kP730+itzj07wYFx5wOwcji/RuEWgftXStsv
 EYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797562659; x=1798167459;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w+3uceMQurNNzg39T2wSAoBtsZWNGNFQTdRpIgQgY1k=;
 b=qmqOpZ8HU8VWk/Wj3Z9/+ifNPWoPdkdYdS+wMBPhIYo/Foa9kpQyKS4rUum82Jb+B6
 uYVUoybioMVKF0FievU1ceQhHqSP6Gqn4wEF1mhu0sDCuaQZnXOm1KYpbWULSGiVO7CD
 2u8VY18ja6hlBMPS1fykgM6vDgCGBTBf78hOwSqAftBzVaMQm7JcoaF4qubWeFiNqJ+D
 lgqQNhPiGswEDXj7Ljqy4KMsOA+nLCWy788agK8FPjaFL3HNV+g6ldZ9gH4O7qhY01uX
 Q+vFY8sKPq1Cv1CBvXAE49yyIo1j2Silt3eGGyma1A4ZZwa7IxGEnD0NerwKWvUUEEX8
 KI7g==
X-Forwarded-Encrypted: i=1;
 AL+hErEwcTa5k/9mBBIkmHBad0ruLbKIkTHhz2lBtKnqUzhnwa+Ew8cPWtUMsRn9hkvwCHEHfhCTtz3RjpHP@nongnu.org
X-Gm-Message-State: AB4q+uGCdaBO+ijTqxCWwQxRo+Y8x7c7w361Z84ntWCun8UdwEhjlMzW
 6zCHN8nk3IHdjErs92q+QdldA/DP5vlsWPKZpqpKZ79FQ6lV1oYXBHUm
X-Gm-Gg: AZFdTZdwUdha1SFLYlVZkUHDQ3ejt1ztjHr+6l6HnU7PddnsqylXDnmYK1PRpI4cqYT
 0azvUJR3lyo8XCC2cqzM2cQWfyNMaAETqGuzK5RY8UBcLY4EvYg+piKX5lE7gmzZx+gPpk6gygy
 sC9WfVheoJ+yKlCgjQFFZtGx43c6ppwR5OnzrBpPI10Y3ZR7kE5v7Tmo2BjnAnoO8rbhPoqYKmt
 DmTNxMThOtwLToj014ZJunfjl7ps3mOmGd8Cv2JRk5FiB1lEcRo+XgOTe1jVCunxPwrYkXUepqU
 GZPQmre5fwGqERcrbYFoxdGTL/uOO8/nMPcIqHtWTirz3IirgWGLJT6ZMDGtv9lFd3VTeVSN9Kg
 bGEE62OqdwsOFxVczv2+i+irWrb5m6TetaUOZxlkBzMiZiSCJ2+Z58TFMykXvN5pr2IpeB2E6xq
 DFNMCrr5hEUo4Moiosma4yvMoWOgKc/vX25rAnt9fUGGPUIFR8H0X+rUud+9VzkCYIBbiFJh4be
 IyNCS7sA72ydCWiKr714ZMF8VboJnuv/wrRanZl+d+9dvwKSBcvCmooENnkOHuiXVuDwBISZOLH
 UyMG4mYen1ZiMbgx7EFcF152BJC5XuBhzshVIe8Ua6FllyrGlVdKT1GlqbyNZwFnwABgLcS2zfc
 nwULUVwAqAzYZF66Nl4PfuQ7yGfsHgW2WV03CmIX0HgkJ06qixt/YjRThLgnPg79LbmzeizR7BV
 ox9ZzGq+Q6+rFFueykGxghJDzX2YfAZbpKzxXcufP5v809tl/fQqCVpYGg2hw=
X-Received: by 2002:a05:600c:468d:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bd9e0df273mr62464955e9.33.1797562658564; 
 Thu, 17 Dec 2026 18:57:38 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a02-3100-a1e4-7f01-2809-be6d-6308-2bf4.310.pool.telefonica.de.
 [2a02:3100:a1e4:7f01:2809:be6d:6308:2bf4])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccbf3b0sm16701469f8f.58.2026.12.17.18.57.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 18:57:37 -0800 (PST)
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
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
Date: Fri, 18 Dec 2026 03:56:50 +0100
Message-Id: <20261218025650.52198-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261217232203.679653-6-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=kmehltretter@gmail.com; helo=mail-wm1-x329.google.com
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
> + * Mark the scope of a helper which stores to guest memory, whether via
> + * cpu_st*, atomics, or through a host address from a probe for
> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
> + * locked against new translations until the guard goes out of scope,
> + * so a stale TB can't be generated before the stores have landed.

The guard in this patch can deadlock QEMU because the page lock and
the BQL can be taken in opposite orders:

- On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
  guard keeps the page lock from the RAM part, then do_st_mmio_leN()
  takes the BQL for the MMIO part.
- On a device: its I/O handler holds the BQL and does DMA into the
  same RAM page. tb_invalidate_phys_range() then waits for the page
  lock.

It needs both at once: one store from a RAM page that has TBs into
MMIO, and concurrent DMA into that page.

I tested this with an x86_64 system test on the pc machine (-smp 4):
- CPU 3 keeps running code at 0x9f000.
- CPU 1 stores 8 bytes at 0x9fffc: 4 into RAM, 4 into the VGA window
  at 0xa0000.
- CPU 2 loops fw_cfg DMA reads into 0x9f800.

Results:
- base: 20 of 20 runs pass, about 5 s each;
- patches 1-5 only: 5 of 5 hang;
- whole series: 20 of 20 hang.

Stacks of a hung run, trimmed (655356 = 0x9fffc, 655360 = 0xa0000):

  Thread 4 "CPU 1/TCG":
  #2  qemu_mutex_lock_impl (mutex=<bql>)
  #4  do_st_mmio_leN (addr=655360, size=4) at cputlb.c:2497
  #6  do_st8_mmu (addr=655356)
  Thread 3 "CPU 2/TCG":
  #0  qemu_spin_lock
  #1  page_lock
  #3  page_trylock_add (addr=651264)
  #5  tb_invalidate_phys_range (start=653312, last=653315)
  #15 fw_cfg_dma_transfer
  Thread 1 "qemu-system-x86":
  #2  qemu_mutex_lock_impl (mutex=<bql>)
  #3  os_host_main_loop_wait

When it hits, QEMU hangs with one host CPU spinning. SIGTERM doesn't
end it because the main loop is waiting for the BQL; only SIGKILL
does.

This was found during an LLM-assisted review with a TLA+ model of the
locking, which predicted the deadlock before the test showed it. The
model and reproducer are here:

https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h1/4669-store-guard

Thanks,
Karl

