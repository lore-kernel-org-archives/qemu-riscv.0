Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1219C606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 00:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mKOhnes3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYuyZ-0006Lb-ED; Wed, 02 Dec 2026 19:47:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYuyX-0006K5-8k
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 19:47:05 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYuyU-0007Nl-3s
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 19:47:05 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so258250b3a.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 16:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796258820; x=1796863620; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yvwLqW0XPwD5aSYVanwW+0+KAzR4KlBDErbo/H2Fzwk=;
 b=mKOhnes3RUQFtO0FiwZwBoyZiFiWBIhdR6uMlp2/KuhsYdXK2XIXttRfzEpoOQjGxd
 0A5aXIwP4iTOpVV+qRhCOEJEb3irJ2mRQLvQeRKZgASDlCgcw/MOs97ZpAQjSTMzTRM4
 iJlK2RoZ8O7QJMO5/7+qKmNOFwi8tU6/y6zRAjGDWXa0gsJYXeV2Dv+HC00duQPnzwCn
 XgM2PuR8LHZQ+yydpGn4W+smVL6/raW3stgkxNat1SZNnmYvPzIhsvqeZVBEuZ+GbMqn
 /xmIYAJ6h1Sy+3rvUu/p1ueGRSlQjBkQ1rAw0mvkFTeQeCUMD/Gq2GqX1vD0qjtJuS6p
 OOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796258820; x=1796863620;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yvwLqW0XPwD5aSYVanwW+0+KAzR4KlBDErbo/H2Fzwk=;
 b=l4icczjaVE3nfgbrTiVuI00IGcfwegeXBRWOYHMOcsPnWT74oBZYpc1fY72PedOFC8
 VkWay51QkhuZ0T3Ac8CgCQ1YotN/wnd9i9tqvWMYuLjH0MkYqPFajpP9pBOmtXDMt58A
 z35la+OiXoBt+dWL5/8MLxGaNhbj7oFR0fXtDIOS9J8JH7IptxH4n2BvBcEPIgVOfKpo
 mmNuTX2QJ6qUaTdR9eJcNO8/AJx80Ek7NUd6yqLA+5+I7RSNqtqVh8Dgx8QaP6uz7HUz
 MYrIoRktwAtqDouRDvrsqvI4y7ff2NgLQng1x9Wz+F6HKWPPxgAZY9OXFd3MRZMuTTaY
 5Hlw==
X-Gm-Message-State: APuU4Z+zqrYWGiDsUFfNUnsPm1tmw5zMAXTjaBKdx/qrySjBeFuayYrv
 kasidxZdEOtnsBX5rxIQpfA9Dx0gk6s5gc50w5tUsTy+r/UM52Di2c1v2sZtPrSzDR4=
X-Gm-Gg: AZFdTZedaIzWKRjDRYFXVVBqmr8I2wjZ7GrBOR7ZeYN+PEy21CI0sWbcTavYQkMNLFJ
 36S1hpPaHPJXv/JgUTkOcKCdV52TuMtsGC3krDPapbsgF46R031GJ+yQqLEkwDXh3k/ipMQTmiv
 bndaUq+Yy6LAwfryj7eSn2RUucfnhnEJpRnsoDlWBIMbV6Rgku6Pp6ot8HlPVMfcYdL+rwuif9N
 lInM0lt3sIvZ6jY6K0FXsaTon54OM6z8kcFmwCo63ViQXklTmiZ7IbWr78fg1vYYCwJS8MzrLxz
 tFTloHXbHJOhXfiDu23SnDD+yEVSbf+604fhGeDXGyPerJLCvrBsoeMancLP4i6bIui8hBodYUV
 uM6tPR0+Vxr11kIXv9guJHyV5UdPV5lPccPmqM8FhxCa7wekzX/RvXfUju/7dest9MvIUnNZPQR
 SOQ+oSnv37Mb5wsqlojJPmDXcglbrz3Pu1P1XuMHgNyU9PohsaFPlXVSDHgK9kAgU5tNHQF4k+v
 u0NbUBo4uBmFdORoxZ9BZ37d/mBQfit+5aT4eek9/p253oroHPcnhLb9NucQxuVYNDOaLHabN+P
 3kG6CUk7VHHxBwBrcJRN86jGtAfL2YInj3i28qjO8cUttneZwvxcrcfAVQuAlVC//Kh5Xg==
X-Received: by 2002:a05:6a00:1c9c:b0:89f:1b32:29ba with SMTP id
 d2e1a72fcca58-8dccb2020d0mr325723b3a.13.1796258820345; 
 Wed, 02 Dec 2026 16:47:00 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c219sm22826068b3a.18.2026.12.02.16.46.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 16:46:59 -0800 (PST)
Message-ID: <7c5e0c0c-cef0-417a-8cef-4fb07d911d87@linaro.org>
Date: Wed, 2 Dec 2026 16:46:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/24] accel/tcg: Update TranslationBlock::cs_base
 description
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-s390x@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
 <20261126233604.67722-25-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261126233604.67722-25-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42f.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 15:36, Philippe Mathieu-Daudé wrote:
> Describe the current TranslationBlock::cs_base users.
> 
> Commits that introduced target use of cs_base:
>    arm:        a378206a205a target/arm: Move mode specific TB flags to tb->cs_base
>    hppa:       c301f34e798e target/hppa: Implement IASQ
>                ebd0e151149a target/hppa: Include priv level in user-only iaoq
>    microblaze: d7ecb757d199 target/microblaze: Ensure imm constant is always available
>    riscv:      55b490b58fbf target/riscv: Record misa_ext in TCGTBCPUState.cs_base
>                1c88ab9e77bd target/riscv: Use the tb->cs_base as the extend tb flags
>    s390x:      303c681a8f50 target/s390x: Implement EXECUTE via new TranslationBlock
>    sh4:        4bfa602bc222 target/sh4: Handle user-space atomics
>    sparc:      b453b70bd8e6 sparc fixes (first commit matching cs_base = env->npc)
>    xtensa:     5d630cef4f91 target/xtensa: rework zero overhead loops implementation
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   include/exec/translation-block.h | 15 +++++++++++----
>   1 file changed, 11 insertions(+), 4 deletions(-)

Maybe it's less effort to rename cs_base to flags2 and leave it be.


r~

