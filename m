Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C06606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 13:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ka+tTqZI;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Muc+PJ3H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeXuy-0002R5-63; Fri, 18 Dec 2026 08:22:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeXuv-0002PA-JZ
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 08:22:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeXut-0003fU-RV
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 08:22:37 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg56L2620388
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mloL7Em+GZ2woegJU2SzuG6X8MEYBgCUytVTaUS/dwE=; b=Ka+tTqZIgZ8TlW10
 +5fWClhG3xij7FybsIyESmNOaKrGuaWL7N/eM7Gk6RzD2zIJnc5eIwTrDGPAavaq
 7y3Zlc4K+dUgQilrPPCTdBdlmFFnKYZS7xhkxU3e4xcvdN53k+FAUNT7grr30sU9
 URH5XyGp5UZqHdc9AlZzGFvxR98a2DRU791aLUKPuDdNNU8jvSMVIBb0gJN4xcXx
 8bXmDakQM6KU07KrAaKK4HKNOZ1DKXDQUx4YweDSDC9ODEk30OHc8Q0v3RCtFdQ7
 oprTOKylP9zAqv96L+ZuVyWBLk+4la6fYts9fXVT8zBsJYiu8QoT3RQ7KyrBpFMX
 2d2yxQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abv23-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:22:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5602d358163so26771221cf.1
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 05:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797600153; x=1798204953; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mloL7Em+GZ2woegJU2SzuG6X8MEYBgCUytVTaUS/dwE=;
 b=Muc+PJ3HoEpGUnvGZjRjyaHWjlEO6ycfW/nG3tgn1+AWEDOmkFajjPZ7pJ+G15t8Zc
 uNIMCelOxeMkC5PLibh8HhYhtJV64I+fe9nvuvBrnQ4YWrDllNeT7mtpjRj9CG5nrU9j
 U4Ep+58SlcKEApRRP62gl1/osU4fwNA5PwDzYNG/ObEOj8LfxooFD/iWfYYASb0vZGnh
 YhaWeVaTZQr3gaZOllWcgbu2BeCBqLXIDNyFVGk+nqQLIpmIsMeOb+HiUoLdq4YK1i2n
 eXf3Q1csHQNhV5XhFdbQ8OIvMpGJf987dn02dufEeVeXOjZTA8yFv2UOzKc9nmf/P51d
 uTKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797600153; x=1798204953;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mloL7Em+GZ2woegJU2SzuG6X8MEYBgCUytVTaUS/dwE=;
 b=e8WO26f9sou9DeWvcYKvI0wg4vi+h1ca9LOyQotJvI/+Bp9YraAcPEvvR9fRFF9VcO
 1E6MYUU5YtsphOoT0Qh+otfqnYvUD/uv74FaqGF5TxkxelSNE+7zNUnwb+3flSpIGpB4
 myvuN2J0PXYfnMKEGxcKxKrNMNQZzPRycoSf0Q9dbhLo+03tfQ3NN/8mj8unVGvVjfyC
 sUBqeU+U+DvUJ6B9N2VkjT/6hvympxl+UE+p+xlp4S9h7+uVyoANsYQ81BgYtITwVquK
 k3T2Y0KFNuFV9omN4LPfZMZZcJmXvgjMwa02FcLM3KWIUpobZBGNJkpHp9u9XJ2NYNge
 zL2w==
X-Forwarded-Encrypted: i=1;
 AL+hErEtWs0FZpfuk8td/fhbjjtUxA3WV2QzXngJvHoXhVi7zZCKvCJLKN0djoVCbnP0t9UkyRdXykN4SmH1@nongnu.org
X-Gm-Message-State: AB4q+uGUmyWHMQ4ZEe29Vl3uJKgWzwgXFs38u2EIiad3bcbGWqVQE4uW
 LYHsXEqepx7DDBKfTRj4bVPC0Km24FNhwVU3ODPQnHbxiHQsistCDHuHCDUEoe3uag2OYTzWisj
 6F38QSdp/9lMW7oHWi6kxffhMbeiZ8LwILJtfwG3RoyEKPhP1dMQ3ovjW0g==
X-Gm-Gg: AZFdTZc6PKZYJ1tl3N6hIZMeItMNwiflrbPhH5j/b95MNP+06nlUkRBSGSgHcHE8tE0
 VoMAWAUVL9AKjrPB1/AP+xI3wXXIDU4b3gpSR56Imc1N6ZYwmG7IiZuoJs6NL3j1Vd+/LOclhn+
 OrPXbnX0rXmmV1D9dRRiiZxvtE4lgACtreM+8f2VKAIaIbMyyQL3CfwkQuTFS2/z6UxlBW/YbyV
 TnyghP/uvVuhAQfCoaaLqnyyc8BG03mnfKT4UskhOlbE1eWQi39FoxU8caL7HufghQSNw/+qhEJ
 WKmEU/ceRG9l6Yq/Eqg9qwAxSVu/9dnz/cwnctUrx43jZfAqsmIdJ6s2s3OWyZ80TXmFEenndeH
 oXWK6ez/RtaOucgUpsRsL51t20jY72eHElJ7jJmc1Q2HLCVNVu381M+IbldIDlvFFJJeGYG/s4J
 PbmNEqXzm6klRXCKzaR2LmDRmJIrGs68PZr/zdm3xLu+T8j0hLTco=
X-Received: by 2002:a05:622a:1a84:b0:560:2320:8ac1 with SMTP id
 d75a77b69052e-56050b0076fmr92218661cf.63.1797600153161; 
 Fri, 18 Dec 2026 05:22:33 -0800 (PST)
X-Received: by 2002:a05:622a:1a84:b0:560:2320:8ac1 with SMTP id
 d75a77b69052e-56050b0076fmr92218221cf.63.1797600152656; 
 Fri, 18 Dec 2026 05:22:32 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92455fd410csm34826976d6.24.2026.12.18.05.22.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:22:32 -0800 (PST)
Message-ID: <ee9e4d3a-385b-417c-b077-38b4bf0a1b36@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:22:28 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/riscv/iommu: Extract MSI PTE fetching
To: Zephyr Li <fritchleybohrer@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org,
 qemu-devel@nongnu.org
References: <20261217035018.358966-1-fritchleybohrer@gmail.com>
 <20261217035018.358966-2-fritchleybohrer@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217035018.358966-2-fritchleybohrer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25339a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=uJ3uQbJpOyNGPb6jDGQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX8MS1CJpwI8Mo
 4FphNM84Tq5LS6cXcSY97SqEwVktA3HzayT/PbUmXpiiJWvfFtqsDsOZWQZ9pABO1PQRzwAxn6Q
 d+WX+gX+3z9w6JG1uyZWJZtLnFMcVzw=
X-Proofpoint-GUID: JEZUE9EkxtTCj_i65G2TOEZoB9r6ra20
X-Proofpoint-ORIG-GUID: JEZUE9EkxtTCj_i65G2TOEZoB9r6ra20
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX9EN1ZNE8Tu1I
 qf/2w1FIxbUQKt6bv6KDPXdFDWCvvb4uWeEH+d6nK3VrCxOOfrKF/Kt7Gl0hhItGO5YXOCbbrdm
 Afec2T0QYcVdj8RzUSbnWLTEaNQytGeAhqysWWE1r2ZTYPq+us16hC+oT6IjTe5BUNx68k1i4Vw
 korIiX5G9/ThKgUOxICO3UgypdeVOK19atvv/c2qlDn0CZ/eovk21qSpeQNc9pfK9bZcheYVcCe
 3B04pezu9GktBUd3nWxijPnqUpOsUdvZ0KCP5Hz1hGheer5zV+rOs+EzrgunLU8vKTpg0PZfxK8
 KBrMgRrMJWF062kmXwSi5aB5mt1l0p7LBntaE5MOS2uSMVVHftWeUlxZhUgTRLgehGB+RdxJk5v
 V4Iz7XDol/0Us/dhCk6+PmZeSSc4VN3LI816Xy3ZPgp6JLVu/EbJ6vSy3Fpd7R8Oo9GS2m9KNMV
 LTfOhnmtJ7vvlUMtgqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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



On 12/17/2026 12:50 AM, Zephyr Li wrote:
> Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
> into a separate helper. This allows the MSI PTE parsing logic to be
> reused by register-based debug translation requests without delivering
> an interrupt.
> 
> No functional change intended.
> 
> Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/riscv-iommu.c | 75 +++++++++++++++++++++++++-----------------
>   1 file changed, 45 insertions(+), 30 deletions(-)
> 
> diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
> index 0e69707..df5e491 100644
> --- a/hw/riscv/riscv-iommu.c
> +++ b/hw/riscv/riscv-iommu.c
> @@ -641,43 +641,37 @@ static void riscv_iommu_report_fault(RISCVIOMMUState *s,
>       riscv_iommu_fault(s, &ev);
>   }
>   
> -/* Redirect MSI write for given GPA. */
> -static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
> -    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
> -    unsigned size, MemTxAttrs attrs)
> +/* Fetch and validate an MSI PTE, leaving fault reporting to the caller. */
> +static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
> +    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t pte[2], int *cause)
>   {
>       MemTxResult res;
>       dma_addr_t addr;
>       uint64_t intn;
>       size_t offset;
> -    uint32_t n190;
> -    uint64_t pte[2];
> -    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
> -    int cause;
>   
>       /* Interrupt File Number */
>       intn = riscv_iommu_pext_u64(PPN_DOWN(gpa), ctx->msi_addr_mask);
> -    offset = intn * sizeof(pte);
> +    offset = intn * 2 * sizeof(*pte);
>   
>       /* fetch MSI PTE */
>       addr = PPN_PHYS(get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_PPN));
>       if (addr & offset) {
>           /* Interrupt file number out of range */
> -        res = MEMTX_ACCESS_ERROR;
> -        cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
> -        goto err;
> +        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
> +        return MEMTX_ACCESS_ERROR;
>       }
>   
>       addr |= offset;
> -    res = dma_memory_read(s->target_as, addr, &pte, sizeof(pte),
> -            MEMTXATTRS_UNSPECIFIED);
> +    res = dma_memory_read(s->target_as, addr, pte, 2 * sizeof(*pte),
> +                          MEMTXATTRS_UNSPECIFIED);
>       if (res != MEMTX_OK) {
>           if (res == MEMTX_DECODE_ERROR) {
> -            cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
> +            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
>           } else {
> -            cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
> +            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
>           }
> -        goto err;
> +        return res;
>       }
>   
>       le64_to_cpus(&pte[0]);
> @@ -690,9 +684,8 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>            * defined.". We'll abort with cause = 262 for this
>            * case too.
>            */
> -        res = MEMTX_ACCESS_ERROR;
> -        cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
> -        goto err;
> +        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
> +        return MEMTX_ACCESS_ERROR;
>       }
>   
>       switch (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M)) {
> @@ -713,11 +706,40 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>            * In other words, bits 62:54 and 9:3 of pte[0] are reserved.
>            */
>           if (pte[0] & (GENMASK_ULL(62, 54) | GENMASK_ULL(9, 3))) {
> -            res = MEMTX_DECODE_ERROR;
> -            cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> -            goto err;
> +            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> +            return MEMTX_DECODE_ERROR;
>           }
> +        break;
> +    case RISCV_IOMMU_MSI_PTE_M_MRIF:
> +        break;
> +    default:
> +        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> +        return MEMTX_ACCESS_ERROR;
> +    }
>   
> +    return MEMTX_OK;
> +}
> +
> +/* Redirect MSI write for given GPA. */
> +static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
> +    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
> +    unsigned size, MemTxAttrs attrs)
> +{
> +    MemTxResult res;
> +    dma_addr_t addr;
> +    uint64_t intn;
> +    uint32_t n190;
> +    uint64_t pte[2];
> +    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
> +    int cause;
> +
> +    res = riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause);
> +    if (res != MEMTX_OK) {
> +        goto err;
> +    }
> +
> +    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
> +        RISCV_IOMMU_MSI_PTE_M_BASIC) {
>           /* MSI Pass-through mode */
>           addr = PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN));
>   
> @@ -732,13 +754,6 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>           }
>   
>           return MEMTX_OK;
> -    case RISCV_IOMMU_MSI_PTE_M_MRIF:
> -        /* MRIF mode, continue. */
> -        break;
> -    default:
> -        res = MEMTX_ACCESS_ERROR;
> -        cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> -        goto err;
>       }
>   
>       /*


