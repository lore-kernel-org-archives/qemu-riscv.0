Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C95606A336
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 22:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YthX1Bkq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg89X-0002Yi-KM; Tue, 22 Dec 2026 17:16:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg897-0002TW-Hn
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 17:15:52 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg894-00073F-5U
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 17:15:48 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso597949b3a.2
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 14:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797977744; x=1798582544; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M2dK5REcEgsemA65DJvktC+l7hz0TqVD/l6dySiz1dY=;
 b=YthX1Bkqr3fPdgd4zVslA4m6p8o0My4BVgvc2pkoAK0qDgxvqAbNUIwwilNE3voMFJ
 CQ18MDwGJFJVjPsrybyaHN3AZlYQoYL/5ec9ViVTNcnFnWlrYtad9sh4cQP2bznif5Li
 /bzhcptyK9FyI5XVubgA/atyCFvIjdAHtFXsPuohZtyYYYTZomnamiWYC4GvenHkgmY/
 9zi2QckuL4n86+J5fnYzyf4nG3Qwb8Y4HBNp4Z2kBzXvJaoC5/6Wl8w/E5gpz0OvJxG0
 GvyYXPXcvzj5gKFUmMzLPc8PAtRzpcqMgxXDeqYfxfHT/epRN7NqzFAHnuPb3ggzXP2D
 UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977744; x=1798582544;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M2dK5REcEgsemA65DJvktC+l7hz0TqVD/l6dySiz1dY=;
 b=QBjHPvcP/ipPuN8r8SvwGPeO0bjY6MOvI8Rgqs5qKjiAyBrTyFXuJQWZdJfTI0jzIX
 M7bEcup42JFyvrOi1OvoysCzn6fc5O2wI7wjxLvYncPU96A8rbWsmwz6VVUyZJXoE9yP
 2hsKITAH1Qa15bY5u7WXFHu0JpmnYCWkAp6prN6QQnftkWEmy0QAna/Wwom7uDdUkzyA
 tDWl0WVpFhoIJ9cBnbT0t4ySKHSYzXbIVEqe9pV6BDQpfIgZDWVWwLQd1skgcCiPxrB8
 57TURHw23E1hyhwbTO5vseGqyMzoe4/jGa5AciU793EGbIXil09CEd+LqboK10wncMAZ
 /0tA==
X-Gm-Message-State: AB4q+uH6erVO92HGb+4j2tKtEKlPmY1LTfLMTpNLm2WXHkinaaxbeN4F
 qjPG5xokeMme3hXxia0qboL4pTjAca31n+PIQtuOIdrma5zHU3SEDocyZHRlttCx4ec=
X-Gm-Gg: AZFdTZdYcaWzi7rs/aCgEYlapjvpuKswTIsFET8yhuSJ/yDiiu9sdnBRdZjoDY2kgR5
 gILWCSCmn5xJGBL/VXL3WQcrf/MaU1pGrOQ8IYKEwaGezcwyuPfvRcFUZQsHnPbHpBGKScUULVP
 5C0RAKpCzOG0762leaWXcb0MW+wy3lOoIVZaCNG1ig8JuHzZ4q1L9jWTstKCf26syxph8ceVeKw
 mXLqbA+38sQGh1SD6yLlFtbIU+kqap/aubovSzfmk8ZCw7WL+v0Os/sHe+DkZbW2vkk6knaCaA8
 mqIOsw3y4RcXF8t0xA1b3a5sW+3YkEIWOYDJ/XzQ+PO3z0VBKRNbcfqpS8cS4xwgkCg3bWDd5zg
 xbZ3BV//7JKSj5qPCd1/nqSldYQOSIQ4YyN8dm3uqzcyaY9I2CSOAHnnx8nRlI4dXZW6YYHnm4y
 2u8uEu/nVmydWLJA19TK0Mf801aeN3r2xDdrBK/wLLIONPWb/QTNvIsl4RAJ6aBVdK+TcHXZZj/
 Vy8cWnAJZTpom6oNX8Ax+RbGkCa0JRdHsZF2p2DZEg8x4sRgEk1YIBrnflnTlQfOO9uujPhoXxX
 zzQ4Q0DN1Y7y0jdPsbxiz4/NVbDv+WjBVrWL2C4pva3whEoOt2C/SCdxCwolxbTEHUJTZzNk6w6
 rzGG2XgUgt5aNu5M=
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr3277499a91.38.1797977744058; 
 Tue, 22 Dec 2026 14:15:44 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b086e607sm18701990a91.7.2026.12.22.14.15.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 14:15:43 -0800 (PST)
Message-ID: <83dc388b-a1e7-49fc-bd05-bede8a4555a9@linaro.org>
Date: Wed, 23 Dec 2026 09:15:37 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/24] accel/tcg: Widen TranslationBlock::flags to 64 bits
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-s390x@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261126233604.67722-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42c.google.com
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

On 11/27/26 10:35, Philippe Mathieu-Daudé wrote:
> Wanting to support another MIPS ISA I realized all the target
> flags are occupied. When that happen we use @cs_base as extra
> jocker, but then I remembered we aren't restricted to 32-bits
> anymore and can convert TranslationBlock::flags to uint64.
> Hence this series. Doing so I noticed RISCV MISA handling
> could be a bit simplified using full cs_base jocker card.
> Notes taken while auditing uses also committed.
> 
> Philippe Mathieu-Daudé (24):
>    target/arm: Widen CPUARMTBFlags::flags to 64 bits
>    accel/tcg: Update stale TranslationBlock::jmp_lock comment
>    accel/tcg: Widen TranslationBlock::flags to 64 bits
>    target/arm: Update TB flags split comment for 64-bit tb->flags
>    target/alpha: Use 64-bit TB flags
>    target/avr: Use 64-bit TB flags
>    target/hexagon: Use 64-bit TB flags
>    target/hppa: Use 64-bit TB flags
>    target/i386: Use 64-bit TB flags
>    target/loongarch: Use 64-bit TB flags
>    target/m68k: Use 64-bit TB flags
>    target/microblaze: Use 64-bit TB flags
>    target/mips: Use 64-bit TB flags
>    target/or1k: Use 64-bit TB flags
>    target/ppc: Use 64-bit TB flags
>    target/riscv: Use 64-bit TB flags
>    target/riscv: Partially revert use of tb->cs_base
>    target/rx: Use 64-bit TB flags
>    target/s390x: Use 64-bit TB flags
>    target/sh4: Use 64-bit TB flags
>    target/sparc: Use 64-bit TB flags
>    target/tricore: Use 64-bit TB flags
>    target/xtensa: Use 64-bit TB flags
>    accel/tcg: Update TranslationBlock::cs_base description

This patch set now has conflicts with master.
Would you refresh please?


r~

