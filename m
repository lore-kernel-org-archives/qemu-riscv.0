Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E819606A6AB
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 04:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFid7kDt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiOVp-0002Rd-Ti; Mon, 28 Dec 2026 23:08:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVi-0002Qh-Tf
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 23:08:31 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVh-0004JK-B0
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 23:08:30 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8f242854902so4080556b3a.1
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 20:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798517307; x=1799122107; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3Kaq6W1/F3+Gz3ZBBFAk54Y+uPjhx/WMvVpKoSo9tCI=;
 b=iFid7kDtdq+3XrT9Tw6Nu/GUyu1TqqsVR2T5Hz6HkzlY2KfyQKoELMJ83tB/nctVLI
 2NoBSr1ob2/2czTpkI+Htkvq2P7c+m9Nwlzou7yHDW+/RxOyWwmARhy9qub5jSgwzOdg
 qaW1Je5vnFfa5BaxnFYtiWfCB1Al7pw2Trvb1GO0NKlfOlRAmVDB0o0hozBEGK1EfRrP
 GJPQNsCbMEAGZPoEN6XLGie39boaqrMT+GxuQYLv7HHQs6xVKZdkkCciwaH6jvW1TDqz
 gdiTkDRhdyaQ8Q4brnkCMULXn/WHQBJ6A8GUcEk+y0vF6iljfdVq6LKurk9BBoIfbHvA
 PRGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517307; x=1799122107;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Kaq6W1/F3+Gz3ZBBFAk54Y+uPjhx/WMvVpKoSo9tCI=;
 b=ei8/l0FX3kW0licqzM2qKz1Mvtfc2UOpLuaVAFfbmr9DnKTwEx1VKmXIyu0AOVSu+x
 AxEdOgz/a3xHvz//SKMAEQxtDguZkZ0mRJGSIr81/UZIJnfwwcf2cNGNemjyo+zl/2lj
 u1Xd75MjGQ6yLsTgEZ4V01rol5qPLrkbgCmC3KKsSwsokNZtLf7UMQheiSTG7JJbwWP5
 /ffG3l0V9y9u3Vi5V1Al3RWUlGQe6z07kigxy/DvEch2rfQdGiyNlhj6FQDqvfh+zSYi
 MszLSv+LWyRHmZPwOaxUy9IYvXovO0dePMi1ylCh3+/LAk5bURg5GdBXCbD4nA7SNpZA
 2/ww==
X-Forwarded-Encrypted: i=1;
 AL+hErGf7G/pTvMN9FZQ9YV8oQpg1O+Lyjz8+pEtTztcUkBUL2MFn2YJl6NnGNGjGZVVU72nRa+6nx6Xqe4Q@nongnu.org
X-Gm-Message-State: AB4q+uEmoAo6mQaT1ezKXgzFS3MebZSTRwNbfjSjJZs76nFyW+5jqrsF
 1F//xaOyghwBCJ5QW14U66q+km6iy/Kzi9avL77KgB50Ydbj3kfx+NsX8vQEmapWSYs=
X-Gm-Gg: AZFdTZeV6fjsFDrNHWbKKwVL2gwKsuE07gIrFhL/wMrZoibWbFgYz1+i96B6JbRmOVA
 Zl+XOPDUxXxIz/FQqjkAJ3sg8tW1TFmMOrV742c2Xmqqa1G6wH9CQHmhmDQsFsEMyeBeTW0PXRg
 kMfK312npEo1QzV/hfDthSKm4+dqe5eLjxf8pE2UNYM/2wTpPBoapWx9MKhIQl+4RE/R0iJSs/W
 AlU0z2ALeclVcTLrmc8kWW1BghRzEHlYDO0H6V4aSMKI8nJ6IFqJyTGim7Um8z05sSWDoHI4XzQ
 X6GUrfzZ6RuVwHPNBiFGAneqv/6j+eha/RgiTfTQVaIOVZGUBqToYxLlv3tXBzED/Z9ACRZ3BmB
 tQqxRJKpIJHbmzX2VbjsudJezkgYDg73vEwppkv0UnWhYOFTZj473VrAynLBGVYC2za2x0Nk/d0
 RXdTG8J+arKxJbRBM2NRR0/dse+BhxSQKMJBqby6cgkju6aHhb1B1nzqEe7OuOqUZVqFdEFea3O
 bRdYKSMv8YRuoXKcCeAsAfJgz5essy5rwq/IcYjFAh77vNK/K+XXzG1jApTAhx1qjg57M+SKyK/
 lrZExziX10qSZV9r1jZ3zV0LTTztZe9BuOk/FylvNs9cOntlEY1VymqrQDq2lPggng==
X-Received: by 2002:a05:6a00:3ccb:b0:8ee:eb10:b20c with SMTP id
 d2e1a72fcca58-8f274d79110mr16960709b3a.24.1798517307488; 
 Mon, 28 Dec 2026 20:08:27 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fd41sm21014161b3a.50.2026.12.28.20.08.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 20:08:27 -0800 (PST)
Message-ID: <3e039e4f-f48c-42cb-9255-1993d0acfb0a@linaro.org>
Date: Tue, 29 Dec 2026 15:07:55 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] tcg: introduce signed and unsigned vector-scalar min
 operations in gvec
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
 <20261225-feat-vmin-vmax-gvec-v1-2-55a147ed3dd2@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-2-55a147ed3dd2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 20:04, WX Chen wrote:
> Introduce signed and unsigned vector-scalar min operations in the
> common gvec layer.
> 
> Other targets could reuse these operations for instructions with
> immediate operands, such as Arm SVE SMIN and UMIN or LoongArch LSX
> VMINI and LASX XVMINI. As in tcg_gen_gvec_addi(), a wrapper could
> pass tcg_constant_i64(imm) as the scalar operand.
> 
> Signed-off-by: WX Chen<wxchen0913@gmail.com>
> ---
>   accel/tcg/tcg-runtime-gvec.c     | 24 +++++++++++++
>   accel/tcg/tcg-runtime.h          | 10 ++++++
>   include/tcg/tcg-op-gvec-common.h |  5 +++
>   tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++++++++++
>   4 files changed, 113 insertions(+)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

