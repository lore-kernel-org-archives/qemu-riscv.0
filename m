Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A02606A6A8
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 04:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vn46p3xc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiOVE-0002Ib-4P; Mon, 28 Dec 2026 23:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVC-0002I2-2N
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 23:07:58 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVA-0004t0-Do
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 23:07:57 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3bcb3cd4095so390468a91.0
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 20:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798517274; x=1799122074; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mig3lukE6PmWgCfHkacBFNti14gYX0G0dI9UKtcJ/SQ=;
 b=vn46p3xcLqGXgYxtQ9HbVCb4sAmfVwFmi4VmzQRj2J8ZztAxow66DWXBrrDsWuvypo
 diN/arxKz4oxKoJU+YZbl/8dM6UX1hsmipp8f9xm2snVOLyHrgCF5EYXpior3y+VMBp/
 mzx/svFqAOsoy7Rc/5hY1/6H6izpN0QM730dtvVDmecSAk/67O+/SPWBufxtdBN/STXs
 alvk3sslRLf8sUEvs2gHJe8uOHuZUz95CEwJZXqdMCLIn+dxJllzVKGMTuLwDe9dSdEb
 IADKJj6c5E0TWIvwJKgMHdo57gVKJ8h2ifBLIYD3THy8CImcSLLRZb5P08fmNZwpKyid
 O98A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517274; x=1799122074;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mig3lukE6PmWgCfHkacBFNti14gYX0G0dI9UKtcJ/SQ=;
 b=2nloQfDtsfsNZp/oBj59KQjHct3o4CbSTDuQeFFclpbWhyzNLVZFYVzo2GSzuGFZOI
 NpI/DT0OhEEqUxJ7JJNQvPHeTfbuhdv/bA1qgIZ8Ti3KkEdIxMdnFj01deehfNl/Tf7/
 QgkyoF0bxdQLENfnv2BbwL7ycy/vZlA/4manEMusSotC65AANnXu2bkWJPTfw6bzoAvs
 k/qnjaefYsCKh95v6ekIWUGC4PX70qrThxionXGfG/ojfGUnfa2rW7ZQTg79y7mNacgt
 E7F9Mb1wK1eBT+5mbz/cqzHZ3Q42k9SiXbD0Uw0y5OzoJIA7xbFyFTHfp8rit2axtVX4
 oGBA==
X-Forwarded-Encrypted: i=1;
 AL+hErENB13gdIpgJrSeLdzZuW3XG1g2i6kMjsFDjjoQtrs3EnExASsKS6yUINLxTtpXDuUc1od96uwiG4+1@nongnu.org
X-Gm-Message-State: AB4q+uEjKptI5Q7tTFg2PREOcUtN3IPOSJ6YnRkB/fqT1nmI7LZXlklH
 Vv26FLGGKFBfREkDJhzy/kGV40d8EgHUur61f5ILT4J73dLbm8RkYuqm+qbp+4nk3uFxPgpD3HM
 U1KQAENg=
X-Gm-Gg: AZFdTZePajeJ4qqQ5/qQp0D2hNEVtChdl/zlFQQPFkVzNWfPwKp7+xoYmslcqRhhB5z
 fcTjPDkpnP7Y46tDdQPI+f+LSO+0E1+j3ouRv27XQjkTqx/ohOaEf4GTV3yljOEgDUu1BXSD+BB
 EvqYUausZyOCTrE1mcE0292l/dtLIGlqO08ZOVIBkiDhOziuO57NoyX8Gm218sNMeLwjY1bC5m8
 iEiuy/aYq7X7Ul/Ux5iX+6FnJxmS3gUiEPtVf6w/PcmbTKenTFtWsMUqLyKbapB3FsTbA+78WfT
 kC70WJA3+xAKqJ4pcPn3hulmzyr4TeBGntv4bGlvr8VUS9BggwDDDKAjLf1pgMrcLoZmyOT+Ocr
 4oViAnV2WvEk5KErowW54BFm1mB/mSaWNiG+Wd4rR4wALaqCM4kgr8fCIEMV778P9Z/TZHChIWq
 //11uY6ExmIkwUiKNifa06Pl1gEZGWKob9972/jIyY/okg+siUn6q+yoVrIIHbjisN402y1Z2xD
 1Zp6SVRgN5bWgN4sXHRuX3qSjEO+OEhNXox+UAXePz1ghDlkxCbHMGkdKdnq1ZVmV4Y3MWCsCkm
 SCPR6h13paMg5UYyg0gCED91zheqTS6kKpR8lkyTjPfbf74zK97IOhAs16vtRCfrfQ==
X-Received: by 2002:a17:90b:3f0d:b0:3bb:ae46:1294 with SMTP id
 98e67ed59e1d1-3bbbb7c6b6cmr18328088a91.39.1798517274303; 
 Mon, 28 Dec 2026 20:07:54 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm45816560a91.5.2026.12.28.20.07.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 20:07:53 -0800 (PST)
Message-ID: <db1c6f75-f979-44cd-9f05-37ee3253a0b3@linaro.org>
Date: Tue, 29 Dec 2026 15:07:46 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] tcg: move gvec min/max opcode lists to file scope
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
 <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1029.google.com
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
> Move the opcode lists for vector-vector min/max operations to file
> scope for reuse by the vector-scalar forms.
> 
> AI-used-for: code
> Signed-off-by: WX Chen<wxchen0913@gmail.com>
> ---
>   tcg/tcg-op-gvec.c | 44 ++++++++++++++++++++++++--------------------
>   1 file changed, 24 insertions(+), 20 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

