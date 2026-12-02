Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B25F606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 21:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KYA5Bx7/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYs0q-0008RZ-HV; Wed, 02 Dec 2026 16:37:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYs0l-0008QZ-4r
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:37:11 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYs0h-0000YY-38
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:37:09 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b3a42a4bcdso5570365a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 13:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796247425; x=1796852225; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BwE6n5qQ4SIVIGhTw0Hd3EUBxyZl5JnQ5PdYacs+IEI=;
 b=KYA5Bx7/WV9Y4FmnZfWRSlbUPtcNlyb1zM8yce938VP0ybe86yvUwpUirpX6XzYz1D
 M/9mR+k7Wm7Ko1jNuXIqtO+4ypYt+8V8KhQPqGi8RFOP5rDDFZGMvsaYwJy+vkir9ltl
 0pZikeafgIFShlY6T1YSGUzb0DUfd7pSb5Ukqct6F7USBmN7djPBAuuO7KpnaEVb3Jhu
 rwwKm24uk7AWWroXKSgDyLPfhC+1zx7KfQ6/iaROW9Wl6c468G7EiI9ztI0pt1yWtpNn
 EtS3iWXi6sTyP2DpRQgz/4nZEHkIsEnBS2gNfMuLtQ1Wx158EDv64+cdlX5KK6iK4gET
 0TrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247425; x=1796852225;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwE6n5qQ4SIVIGhTw0Hd3EUBxyZl5JnQ5PdYacs+IEI=;
 b=CQeD42tgtg7SiZql8Zy4XMdCFxlNrgb2mrezqcuqvMiDUdIIoEN4C7soTUycW7ClGb
 zST3pFuTKS3Es8ncRkmvhYOQQNAbEQz10oDXlqJu41zwmBjhth3n4jsre7UwFwK2pZwZ
 Qq0CB7KOp3wclGz9n/sUfBsK5VxaolWPgqtJa22XfjffGbUaoedHVe9+dfuSiHxOiWns
 aAZT+7ZxZORUcbICCNLmAdWZKZca7quqANr7rf0B70QhoaD+lVaHNJ7zyelHUP4fMBfC
 sRV0wpqw1J4ll2sMyjC9KHQsqIMXPepvA93C3JZ4YV+AX3muDyAo2hzTkZLz9SPBaF5b
 9Fgw==
X-Forwarded-Encrypted: i=1;
 AL+hErGHpMAGt+JjQ9wrUOtSDflasG1qCHz+IHUrmx940kOJjRTuwcQwUJ4DLSSjd8gdIjA3EGtba8fSAsb+@nongnu.org
X-Gm-Message-State: APuU4Z8p2H7bRWTep0t6IBiw+GZ61w7cXnWZ0mNsazL1TUThEY9WGaoI
 Qqdym5ZL3KrKSZZTuG0IUBBMZkjiQAx1TgIPKch5FP2nbOfx+tLPuACP6/Y+XWq/2u0=
X-Gm-Gg: AZFdTZe2dcs8CaOBUSobAbZOhTkrTaAIkmXLhL1f9s/s0woa8DS/v7U3i4P5TeanG04
 mpyswKWp8xIMWZ92uhLNmCnDncg0+EnkYQJ9EAWaRUFQH3/icVxZn9roI9hsXVt87A+yaYIPxaY
 uWEoEhGwPvDAzw7Cbq9qWMcVb6aIlyUyc6HFAVIuBV9PH2TqRfNoTOOr4KCbaziVORs4NoxSzub
 QjMg/bzdXWQHO+1qGP8AimCDEk11vvhbzxSg2UM7a+rt7BKkTumiURIsVcDUNQnTGkEDJXeSfAy
 2E2sOerhld5r5zLRBHVmdBwNjmb9jjUexNIzal0sIcKP5VskX7Bpjn5CKAXK58vlodrv03DmaUo
 UheYFVDGB/7qYSwwHRdj9tYnqev3hnDNCZcqu6UxLRJRwrWXx2uol16+6FBtu7ZWRCspAC2NB7E
 V11U7KmHJNWolvBiCGHj8Ylwoq4wX4QutXI3cFFiEGbnvz5TycwtEZT6lrzLTdcwwpr5C/h0PkA
 jjJG7h+YeWs7xy2cL0STeyMHQd8qGLBCiMw62XRRT6ANkJMPxTSJzxd0CFUvIbLeLkgJwTD7qzz
 elO4Mvv8tmz2eznuGPMdOvm3MeZuTV9Kh2qR/m3D9HGCuTSggKJJNH8pbJpksYXO4INb8Q==
X-Received: by 2002:a17:90b:52cc:b0:3b3:fcd4:36f with SMTP id
 98e67ed59e1d1-3b41c966a8cmr40446515a91.43.1796247425348; 
 Wed, 02 Dec 2026 13:37:05 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d7a6b5sm868205a91.14.2026.12.02.13.37.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:37:04 -0800 (PST)
Message-ID: <52fead27-ea18-4eb8-865d-52179a7b8ad5@linaro.org>
Date: Wed, 2 Dec 2026 13:37:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/6] fpu/softfloat: gate hardfloat on working fmaf
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-5-alex.bennee@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201113005.394788-5-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1035.google.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:30, Alex Bennée wrote:
> We already had a test against fma to catch broken glibc's but
> apparently there are mingw64 cases that are broken for fmaf on
> Windows. Add a test to softfloat_init so we can disable if we detect
> the brokenness.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>   fpu/softfloat.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/fpu/softfloat.c b/fpu/softfloat.c
> index bc244a44ffb..4531de5e6cf 100644
> --- a/fpu/softfloat.c
> +++ b/fpu/softfloat.c
> @@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
>       if (ur.s != 0x0020000000000001ULL) {
>           force_soft_fma = true;
>       }
> +
> +    /*
> +     * Test that the host's fmaf is not obviously broken. For example,
> +     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
> +     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
> +     *   https://sourceforge.net/p/mingw-w64/bugs/848/
> +     */
> +    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
> +        force_soft_fma = true;
> +    }
>   }

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

