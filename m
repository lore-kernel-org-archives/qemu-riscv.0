Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58041606A695
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 04:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sdEGNy0+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiOVs-0002Sk-NO; Mon, 28 Dec 2026 23:08:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVp-0002Rh-1A
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 23:08:37 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVn-0005tu-Gm
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 23:08:36 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8f22638ba4dso3999119b3a.2
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 20:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798517314; x=1799122114; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WA8d7obrE7b715PTefYBrG5oS9tjyRM7FW6u8pWQrKE=;
 b=sdEGNy0+G3iFDq9ktugn/NmNkZwHBQyJadE6SWxS2BP0P312pg/wALbNTqEyC8uZlc
 rRbvBEW1UexXrq8DmvZyulOgO7ZLcYvtBC41YKkWz6SomBQB8WlfrZhmc9F7km10rj90
 PUipRDzsf6BLUcWQDgBCprWjQuuTcFQcIavAh3PCl7o7gQVMZ43rT5D8sKsNpHLbtMVu
 rYWRstsZ9YbR5EiK64K7BLCKurQWbjPfs6F39Rjz+8AVoCQtVdpYC5DOXxhQyCFXDdgw
 B4Ng+fiWXeV5mN1MFy7mhmCz2Z98K/zwPfOwfJYZBoHZI5xU2pMmGtENOxQBrUIuysfa
 otdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517314; x=1799122114;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WA8d7obrE7b715PTefYBrG5oS9tjyRM7FW6u8pWQrKE=;
 b=D0JzSOYbf5WiYU3BVSW6HHotHykhO0pd7RhV8rDN1v8VqHSMrnNvbqtfjB24vdEHpS
 uik5Y1LBK+egqig3EDBLfhIpmzMYkO/PqmQTl4fTc8lWQjwntA5O1382fhoQOGMj8smT
 U/MA4/2bDANTRTYKwPp99tiGjevS7xYAuuePf0FwA6R0xgAXM/0TOSPnq9gmZJAr+3jW
 +4icEW6FnGS/0INZlOAMfdSDW1Yn4vvch4ZJP5up4VU3o88Inyv7NFVKckQmXP+OSoQC
 FJtXuunSdno0BOO5DN4i8tOOXR6tFKTZVVcY7fKheer4qGEAZQVh2eN1BN2jb5kAhBJu
 WZdg==
X-Forwarded-Encrypted: i=1;
 AL+hErGSa92LK7dT5W64al+ZgWaWMaNz/QY75tqUAFbvqsZAWfAl2qtFVvqZF76u7wOt4sSF5CRSHN/1mU0Y@nongnu.org
X-Gm-Message-State: AB4q+uGzis+NYlyezETjLPnSF9cooxtA99ffU4Lcf3rxGA9zvHtzECb7
 6IIyNRNRELgsmmnz9Zpv7BWtLoT8OCFCYDGzZWpxJ3azNHc5hsob7Uh8UYl8rw8Kwfs=
X-Gm-Gg: AZFdTZceLbVC3T+mCOH/KaXd35L0zbzkQWxthzARm1OSes8qoEtrMCvzgQqoP8W6/Un
 nDGfUsf15WDsXc+bbaQ7gH8EEuAZRnv94avANrtBnI+UrIwtpfwSQJ3jhdQbFd3bIvruOYrh8Ph
 VU+3AMRvrdCZCWD1JLylFTxGTI7lNay5dPGLqXKH82PPp2AWvN0zOfQSjVLhykmik7LnJ8DisqA
 Spd6GdrsJVmaMhtE9M0dzfoBflZTDOUynu/K3gnD+XkQua0Srh09le4RU1EMlAmhQUs5uNm1VkX
 nhqZ3SoHPQ+frap+gXN3FxWmwEdfxudhci5M1/AEysu5jjCFQOX+DpSc5vedxwdfx3NIiY39ip9
 L2pDorwOhWSkE+G0gMY/q2OKuKa3FGxdZzYBiXTRh5YMXeJuEhxHEsZHcdXMjiCSUaHwyO13P7a
 jL3yGkNf1ygshCXyBoEQVfrLxWzUVR9LHddedGCbaCEsH9d3dL9KT8APiit0GhxZCZCBYWtmSLd
 CdmsMnK/WIXMRenszZCbgo8jzGfUbeyBb1/ZOKSfUpKQHCJF6r5GDT0J7NDf3iTGXpLrgILA3v+
 +O5AKxJjTpIOxf+JNW0Uc6/XTMgPJ4m0O3VOEAv3R70qjL06knLY1A2p5RNos86Odw==
X-Received: by 2002:a17:90b:2f47:b0:3bc:34c:e220 with SMTP id
 98e67ed59e1d1-3bc034ce506mr12476652a91.33.1798517313837; 
 Mon, 28 Dec 2026 20:08:33 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fd41sm21014161b3a.50.2026.12.28.20.08.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 20:08:33 -0800 (PST)
Message-ID: <2b65fd9e-f0b7-47d0-ac50-1e26e1376798@linaro.org>
Date: Tue, 29 Dec 2026 15:08:18 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] tcg: introduce signed and unsigned vector-scalar max
 operations in gvec
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
 <20261225-feat-vmin-vmax-gvec-v1-3-55a147ed3dd2@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-3-55a147ed3dd2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x434.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 20:04, WX Chen wrote:
> Introduce signed and unsigned vector-scalar max operations in the
> common gvec layer.
> 
> Other targets could reuse these operations for instructions with
> immediate operands, such as Arm SVE SMAX and UMAX or LoongArch LSX
> VMAXI and LASX XVMAXI. As in tcg_gen_gvec_addi(), a wrapper could
> pass tcg_constant_i64(imm) as the scalar operand.
> 
> Signed-off-by: WX Chen<wxchen0913@gmail.com>
> ---
>   accel/tcg/tcg-runtime-gvec.c     | 10 ++++++
>   accel/tcg/tcg-runtime.h          | 10 ++++++
>   include/tcg/tcg-op-gvec-common.h |  4 +++
>   tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++++++++++
>   4 files changed, 98 insertions(+)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

