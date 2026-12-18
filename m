Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FC3606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 21:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ffAJ+uJm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xefbp-0001KT-4s; Fri, 18 Dec 2026 16:35:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xefbj-0001Fe-Kz
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 16:35:20 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xefbe-0007Kg-8z
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 16:35:17 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b931543721so1484881a91.3
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797629711; x=1798234511; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xIcdyoB4jSaIxNkN3f/LeN65fjfiDzsqzS45ONHB/XA=;
 b=ffAJ+uJmkrhpl4G6bm5KQVn4of9J319qVlL4zRYOamMu5ueHHk1wCfwnDgzjWUENHv
 nLlQfEWOzKfxEjj1RohOoQmDCbkgH4YDAO15o6nm+HUsoZIbX88jKEY6cUY8lC6kENXc
 Wxu9cbeLcGAbGZA5SD68jA7WjiM5d0gPfA4rDx7986R8SdCqpYJ5tJhiG+ry68CHC78A
 VfF0Kcjlfl+Af9+kscPXCS7QzP/DXT7n+WL8M0SZuYFj67aiYx1iOSYZtXJq1iL9srBJ
 JHZsM/MovmcnzmGNv8IYdHNojo1F34H6mlxXc5FSEzplfiN4fiEqyXyZ/vT5/cp5hczO
 /ItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629711; x=1798234511;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xIcdyoB4jSaIxNkN3f/LeN65fjfiDzsqzS45ONHB/XA=;
 b=zXeMNQ+gmzgwQHaviGVCJrPWMy3lGTDvTPsp75xdy/mBZnZcURCks7jNLYcdtdvJd0
 9RcN/RdLP2ooTDtaf94rL7vM8Fdfl+A+/zjUiiMRZmbFbrw0PFJo6b2MdeQR2uVPov67
 3zPufi4+VWDLQK6+gUyKvBPYY5kB0JMHJGc13giywq6NmpB8JWspRFLjPuU8ry/zBsIv
 3BNqE+zWXjauhrFA4Ck1bAxsrfAWIxwn5Km4TspbMTbOXS6MZS2YX1M9bzzMyt0fkU/2
 NvC+BpEVAEUNSMz555bh86jkNTux+2jGGfX9+cqYBm613PdabyC3x//MeIVGZjWdq0PL
 1EBg==
X-Forwarded-Encrypted: i=1;
 AL+hErFbHfMWibbkMZjeCFubuMps1qxCcpaU6zVIoagWzH8kMIj807del1rv5avBWryFyvUE+iSwZgVdpUJq@nongnu.org
X-Gm-Message-State: AB4q+uE4sUbQiBS4azHe13M9K/IusaRFdp6riCZJyRwCeFcVcwWd1kSk
 mxqUO/tMRFkGXWnsMN2WTsvYclt8gxys42an5NBpU4jDjom0mHd8cvBZ9lELzXHF6yI=
X-Gm-Gg: AZFdTZfMcSVMYWipneKc5Lf1NttarQqNWJ07ucsXBQ0DM3Y0BobODVMtfwnIY3htLiG
 9capIefjJeR+2qBsGMT29D9AfqKe7apmQXfiEkeAJNUtyKxaPTbXO6VpkBxCu1WRA6Flk65/azr
 nZSvmGp6maunPJu72C1ebtqB71PZ1DYC35JsJyghNNQnDdEFzQuPYJv5EG/ToHgCNWqf6XJ1ryn
 lopN3Fv/OrriZRXojY8nitWIGzmxp1No80dsTWOQpCpo78q0Eix4JnIZIfNYX0tmm1DxZw+1kWq
 J0/pZc4cHwjzFGduSTj60EQi8OvYPcQHJDwPegZt72YOV0XODU6N5AHLkcqTVJEWcQatVPGZoO4
 4JXNMIr/Bv5aNlMTG8tW6WlC6yv/97eAKuls1QBNN/bOORLhJ/V4B11UouWckE6yLbjHJYUYJJt
 6aiH/B65AYMi+nbxWmUsQ7y+JPVetRytXAy1r0Ku2WWFwWnDvgZ2C10Lm785wprGPxRKr5tPR3r
 h6rjyEc4J0qlZdmBDejivaLuJpu9VCx5ynKT4i8kNiiqiw6jYR2HfwP5aBx9LsG5pggQAhdt1wZ
 uCvZ8peDEhiUj0dupzgm6H5pGGhhh7BURyXC2bgR9NRGrMcM71Ij2NXDB2sdORewEvA+dwjYCWk
 uUn8mTbnlvjmvzd5BkA==
X-Received: by 2002:a17:90b:4f8d:b0:3b0:9162:948e with SMTP id
 98e67ed59e1d1-3b98f685598mr2766005a91.27.1797629710871; 
 Fri, 18 Dec 2026 13:35:10 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79be2f7dsm11999573b3a.29.2026.12.18.13.35.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 13:35:10 -0800 (PST)
Message-ID: <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org>
Date: Sat, 19 Dec 2026 08:34:58 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Karl Mehltretter <kmehltretter@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 David Hildenbrand <david@kernel.org>, Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>, =?UTF-8?Q?Ole_Andr=C3=A9_Vadla_Ravn=C3=A5s?=
 <oleavr@frida.re>, Song Gao <17746591750@163.com>,
 Alistair Francis <alistair.francis@wdc.com>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
 <20261218025650.52198-1-kmehltretter@gmail.com>
 <87cxqy9xg9.fsf@draig.linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <87cxqy9xg9.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102d.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 06:54, Alex Bennée wrote:
> Karl Mehltretter <kmehltretter@gmail.com> writes:
> 
>> On Thu, 17 Dec 2026 at 23:21, Alex Bennée <alex.bennee@linaro.org> wrote:
>>> + * Mark the scope of a helper which stores to guest memory, whether via
>>> + * cpu_st*, atomics, or through a host address from a probe for
>>> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
>>> + * locked against new translations until the guard goes out of scope,
>>> + * so a stale TB can't be generated before the stores have landed.
>>
>> The guard in this patch can deadlock QEMU because the page lock and
>> the BQL can be taken in opposite orders:
>>
>> - On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
>>    guard keeps the page lock from the RAM part, then do_st_mmio_leN()
>>    takes the BQL for the MMIO part.
>> - On a device: its I/O handler holds the BQL and does DMA into the
>>    same RAM page. tb_invalidate_phys_range() then waits for the page
>>    lock.
> 
> When it gets hard to handle these weird cases we can always use step
> atomic:

These weird cases do not require atomicity.  Atomicity is only ever 
architecturally guaranteed at the cacheline level, never across pages.

We could perform the stores to the RAM pages first, unlock the page 
locks, then perform the stores to MMIO with the BQL.  There is no race 
here because we never cache TBs that come from MMIO, nor consider them 
for clean/dirty.


r~

