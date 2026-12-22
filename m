Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63B6606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 22:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q7q0Bfic
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg7wb-0008B6-Ba; Tue, 22 Dec 2026 17:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7wW-0008AR-4B
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 17:02:48 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7wT-0001Ld-S2
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 17:02:47 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso831287b3a.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 14:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797976964; x=1798581764; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aeDtJrn9MaRX+y4CO0+yG+9paJkh5gFxDsdEl8OrlfQ=;
 b=q7q0BficeE4h/gqMqjLcQqvliZiNGFHSXScdtHlXSH2xDPvX+rHlhv60wYyQ2b9q1I
 iVxIR2D/19jry//IlCQOPcLSj1/axhk18aTZiJvVw+jmvzsajk4JgHOjKle2TYgNP7Ck
 37ZEABh1hOOYoRX9R5FGXsy/WsgN8bz6LsmaKfcyn6qqQg/SvezYgRcb+SUD/YhxVA2l
 tzUtmfUBrdrBF8bKMSFgazk1hgWJZmIoiuWv2WI78h0W7ppCqPma3NDKDlrAeziJAsRA
 xw6ogB99yZESvGfcsURGx/0PGljQmD/TqD0bysOxZh105pxi6hHiVmVcKdJP+B3mOAOF
 7mog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976964; x=1798581764;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aeDtJrn9MaRX+y4CO0+yG+9paJkh5gFxDsdEl8OrlfQ=;
 b=Ho1Zog7a7Cl4fjCFyp+lrMhYYfBwI5fmaNNb1oLh/hESPB6+7cHHbQGSxVv0P/HpVr
 tdjfgHSaOJNgiAlBnTfvPxgG7CMPUw5CGeb3ATM15cj2BPjwlQ5LC0QNmg37gxwFngBA
 ybASqWt3TtAyq6kxTiKVEXNQvKv7OzbzfkGG5kuimruKEw1m9YjY97UW36Owo8VKT7QT
 jptVShNPOYqcF6oq6w8FP/jeNWhexTAg5Xyg+4H6eGGVO4F7QXInSAvRK38nNlzmcQiw
 GfxJhfoZt5xDDTlE2UA7KsLO4MD2s2CmXKZ1pK0oI/JUcwnw3Ibj/UsQLlWTynMvhHOD
 ZWlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLck/ZfT9DDuI/BxbG68cG/HoGq1KrBXTSUlETEdOIFYhcQSobd+62NF7+bn+6/TjSyEcEbXbLpYR2@nongnu.org
X-Gm-Message-State: AB4q+uHFzZ48qMHOYJVNTaMCQgmrUbkeSqidnXXgPmW5Tx3VK3t2Orjp
 z4PGqmlZzNCaCPggF+apZcuOqAwZ97p9oJuK25O/2RwpHn8pcuYusHy5cgsbRwQ9+dM=
X-Gm-Gg: AZFdTZdqlmtUYkF32AphgxeWZbDjtcLlfweU5m05su2BNTjlgRcy21iaMMl/WAXCHpc
 w0cQTHrbBTPFGloq58aQwHaHMva8VcZ374OEOpZVUq7hwDSZAwiYCUuJkbg8aTzb/9GqGiQAeQ+
 d0cclDpMn4vDsQ92Bo575IiWC1ysoVLhZgfBcxk4nzieOCTQkdyOwWiH51kYtbcfcIB/SCY5cim
 ktlES35g8uOedTScRATu/7mzlooQI515B69/2Qc9bt62TtI6bepoSfNPUBwzHBWzXqFmXsf2q3z
 XE41IJelORjXw1LS6XzVfsIQdpNpyTKsCKo58cV+DpnyvSoQSe/O2hcKefIPL8KoO+/uNzP74K0
 Y9VKt71Ny4cbuI1Shm8wSlHCkJZIfhjw/QEwi5V7iEWhxRU30xhk4HiymcedL9c16JziQk7MZwI
 FAwqNC3O6XKqFyJU3BoNDxg4aE02JAVcoHqnoEkCiODpZJ2sOXbqg1t+ZQ3ty2boT2AyAhIUDDT
 iABJAa9vIbxWdCresqiQb//XwgvrnuF8hzniS2HyukO4nsyPPfBBlDT9FK/VwWJXbrPdlXll3F9
 v8KMqu9ZoNLPk7YaP84zd7Pp2O/LRL/jkWm+PMfUWvW8Qjx9X1l1LCpL36QtiRYxAGGwsg==
X-Received: by 2002:a05:6a00:b704:b0:89e:37b1:b820 with SMTP id
 d2e1a72fcca58-8f274c06c82mr2120714b3a.2.1797976963959; 
 Tue, 22 Dec 2026 14:02:43 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246098690sm9259055b3a.2.2026.12.22.14.02.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 14:02:43 -0800 (PST)
Message-ID: <c6c941ff-f178-4ed1-9e74-53755ff1b2d3@linaro.org>
Date: Wed, 23 Dec 2026 09:02:36 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fixed byte order in unit-stride vector
 accesses
To: Chandragupt Sharma <chandragupt.jsr@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42b.google.com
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

On 12/20/26 06:29, Chandragupt Sharma wrote:
> -#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H, LDSUF)        \
> +#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H)               \
>   static inline QEMU_ALWAYS_INLINE                            \
> -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> +                 MemOp endian)                              \
>   {                                                           \
> -    ETYPE *cur = ((ETYPE *)vd + H(idx));                    \
> -    *cur = (ETYPE)LDSUF##_p(host);                          \
> +    ETYPE *cur = (ETYPE *)vd + H(idx);                      \
> +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> +                size_memop(sizeof(ETYPE)) | endian;         \
> +                                                            \
> +    *cur = ldm_p(host, mop);                                \
...
> -#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H, STSUF)        \
> +#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H)               \
>   static inline QEMU_ALWAYS_INLINE                            \
> -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> +                 MemOp endian)                              \
>   {                                                           \
> -    ETYPE data = *((ETYPE *)vd + H(idx));                   \
> -    STSUF##_p(host, data);                                  \
> +    ETYPE data = ((ETYPE *)vd)[H(idx)];                     \
> +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> +                size_memop(sizeof(ETYPE)) | endian;         \
> +                                                            \
> +    stm_p(host, mop, data);                                 \


This construction is being done at the wrong place, being repeated for 
every single vector element.  This should be done before the vector 
operation even starts.  Preferrably at translation time.

Compare Arm, where we have two separate helper functions for each 
operation, based on endianness.  We choose the BE or LE helper at 
translation time.


r~

