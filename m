Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08C9606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YDKXBp3C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xebj1-00068D-Am; Fri, 18 Dec 2026 12:26:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xebix-000644-2X
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 12:26:31 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xebiq-0001H2-9G
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 12:26:30 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ed8035aad4so509607f8f.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 09:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797614765; x=1798219565; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lOnN7ZM6aL9rB+ihdlyI8z/COoANc9x5ISTfukmBBck=;
 b=YDKXBp3CT6hMeHS30Z4W8iagKH+ji82gOnLbkrOLQIFbPmaFWJkb+egrHEX1PfE/Ka
 SSaisvI8ydgHbWZ2SEMs7228dnhQN2WUOVuou7kepMQOmXBP54+NW0lf42Kn3QA30MS4
 yyNyA0adoauy6SlpVyYP6UgkMIcP+sQr4TuI6QtVMdAYwxEll8b0N8PBbORBcfDKS6Q2
 HLi1byTdEkG293IzTE2u/sIBXNMX0SSrukyI6R3xtD+2nMA0dPgP7m/EC5SSvai+hZL3
 3ezbOj1gw5HwfIIUFZtAa62BHa0STnVVaYHxPQ1xTrTgWFSLwOQ6I98BAq3u19X/jRG7
 XgOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797614765; x=1798219565;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lOnN7ZM6aL9rB+ihdlyI8z/COoANc9x5ISTfukmBBck=;
 b=ijL98T5I1PGbzvdx8x6Zfkai6A9t4InXrzkBAn1kD1rCbOyhdAsEeeTmtM1aZYo4B1
 fwBKrjN8XxsoDeKcz5kPAa7GDUqel9eU2DxSGeaqWz85L4WtZ+hX6forkyEWjyTzoy9m
 9wXvJdrX/vUXwpORt6rFR+k/sevmMa7atZQlk8kmWAzE31vNBGtM6P2eq8gDJHyUKQP/
 RSN/3OiymvWeahZNPopGz/assytqLNjdlpX+LiBs5Qe/XMT974ygY/fqdjSnMk9DWGll
 5oTAUg934IpHjqGUfBFFKPiRPR+FbMLyABQwPun98nR71a9rAmsXEmgQo2aXOKL0+0CW
 ZpSw==
X-Forwarded-Encrypted: i=1;
 AL+hErGU7M/yTwOfFCWO8ubMGabHDMF4+hGiqsraWJwnbzrI5GcZ3r52yYlgs75ZJ6JrphEoec60QRQ1yeVw@nongnu.org
X-Gm-Message-State: AB4q+uGS/kQppN5nsGsR9DIDeF65dSvcgaLRKUK2m4HGfA0aDHQm85uO
 4v+4Y0s+ImJNlhX/4sDgW99c0rBgZYOWL2YBbD/9kCU9UxEILOMx7gxBAdvCrg1Y4vc=
X-Gm-Gg: AZFdTZfS+80QspGaNnaItdglD3kv680UJm8H+b8+NWBsbCwHLhSt+OvW/+I95cHWAoS
 dC+squ3YUpsXiSC3Fof2sGQByQVjU/+UaRz9FiyNq1QgZ8+MPe4yeUs28QM+Y4XKeIyub6jdInO
 hUqh3QnrgpvyzBOd3dpYOnr31RL3j94rZsPeCcor5iRBJfi+HGvB6wvBz9UY4Og1qqEmnhSLLqW
 nTIoT5O5MaUszcgijJmTlPdSt8rFcaaXeAIghM91ShFrFaDDUR6lV2drruN/5Kbtm//reTeWg2n
 hJAqTYJX0D4q5+xkucf+WICZ8adOrxc3smHYUXvWIOxwzMP4vJTgHtleUrA7J4pS+7ZnMQaSukM
 mQKkqcJCZ2cT97/GwGHYVIqIRu79ldmtS8aYqpCCKzeNYfwFxs4SXHYGga3eV2OrMT6emxHzUz3
 FH2KKtmKN9rPbtHz/WvgO1dJhhX4zECule7uZo3rUGowEp77vlY/M7ptcyODeTIG4x3QMrEciX8
 PSQtT0/ALxxUpXkzQVK00SIictcDikItO8jDoiIpNyLLSgsL+e8Zo82xk38iJnTdE6fwhCtbz0S
 nh2rqrd4mkUIP0gvMbrQJvCxeHZlmoF7vhNf7aNw3adsWncAEw==
X-Received: by 2002:a05:6000:2c05:b0:48f:bf71:2ad9 with SMTP id
 ffacd0b85a97d-4ec1d6a63damr11903056f8f.41.1797614765371; 
 Fri, 18 Dec 2026 09:26:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm20049341f8f.41.2026.12.18.09.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:26:04 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9313E5F7F1;
 Fri, 18 Dec 2026 17:26:03 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: qemu-devel@nongnu.org,  Richard Henderson
 <richard.henderson@linaro.org>,  Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,  Philippe =?utf-8?Q?Mathieu-Da?=
 =?utf-8?Q?ud=C3=A9?=
 <philmd@oss.qualcomm.com>,  David Hildenbrand <david@kernel.org>,  Eric
 Farman <farman@linux.ibm.com>,  LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Bibo Mao <maobibo@loongson.cn>,  Palmer Dabbelt <palmer@dabbelt.com>,
 Cornelia Huck <cohuck@redhat.com>,  Weiwei Li <liwei1518@gmail.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,  Chao Liu
 <chao.liu@processmission.com>,  qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org,  Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>,  qemu-arm@nongnu.org,  Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>,  Xudong Zhang
 <boxzxd@gmail.com>,  Ole =?utf-8?Q?Andr=C3=A9?= Vadla =?utf-8?Q?Ravn?=
 =?utf-8?Q?=C3=A5s?= <oleavr@frida.re>,  Song Gao
 <17746591750@163.com>,  Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 0/9] accel/tcg: attempt to fix TB invalidation for #4669
In-Reply-To: <20261218144613.4022-1-kmehltretter@gmail.com> (Karl
 Mehltretter's message of "Fri, 18 Dec 2026 15:46:13 +0100")
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261218144613.4022-1-kmehltretter@gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 17:26:03 +0000
Message-ID: <87ik0qa4b8.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42f.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Karl Mehltretter <kmehltretter@gmail.com> writes:

> On Thu, 17 Dec 2026 at 23:21, Alex Benn=C3=A9e <alex.bennee@linaro.org> w=
rote:
> [...]
>>   accel/tcg: introduce STORE_GUARD and use in cputlb
>>   accel/tcg: always protect code pages before we translate
> [...]
>>   tests/tcg: add testcases for bug #4669
>
> With this series (tip fba0e962f1a1), a two-writer variant of the
> riscv64 smc-cross-modify test from patch 9 still executes stale code,
> in about 1% of runs on an arm64 host (also seen on x86_64).
>
> Diagnostic builds and a TLA+ model (not traced in QEMU) point to a
> store that checks the code protection without the page lock and lands
> after another vCPU has protected and translated the page. There are two
> ways in:



>
> 1. The TLB fast path: this is what fails with the series as posted.
>    With every RAM store forced through notdirty_write() and the
>    DIRTY_MEMORY_CODE test done under the page lock, 0 of 1200 runs went
>    stale, against 16 of 1200 with only the locked test.
> 2. The DIRTY_MEMORY_CODE test in notdirty_write() runs without the page
>    lock: when it says "not code", STORE_GUARD has nothing to hold. It
>    fails in 179 of 400 runs once every store goes through
>    notdirty_write().
>
> Daniil Shushkov's skip-unprotect-code.patch from #4669 also removes the
> failures in this test (0 of 400 vs 9 of 400 with the flag off), at
> nearly twice the median run time here.

Hmm so I guess this is another tlb_protect race - just on the other
side. However it's quite expensive to keep a no longer code page to
continue to force the slow path just on the off-chance.

When running a full-system emulation it's quite likely a lot of pages
will have had code in them at some point.

>
> The test, the diagnostic diffs, the run data and the details:
>
> https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h4-x8=
6/4669-store-guard
>
> Regards,
> Karl

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

