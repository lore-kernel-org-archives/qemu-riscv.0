Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33726606A68B
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1jgaNuc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dllZ/QVi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xid6I-0001P3-NU; Tue, 29 Dec 2026 14:43:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid6H-0001OR-7D
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 14:43:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid6F-0003fu-0S
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 14:43:12 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTJarQW1870431
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 19:43:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 G9+mEk7KN5ycK7dM+lx1N8mdflahPfM74T2Qog82RUo=; b=S1jgaNucSsBiItA5
 o+CcJ4J/MGJIyMSYSWdKr3shxnjRwdqyTtqf0fGqLT+YByqXy8Hf4ng7uBbjN7s6
 c34yJ5i7H361j8O+73sr601aM176xDYds9VP8c1kpTkcdjXahUCmnJMpWQ3DCDp9
 HniIIsgjwSNX46Xh08TkT46K0KscbXXmdjv0IpVtdUmgzXsdoaMWPkpbbnFfiuqj
 T2KMKBZXE/WAgYxFfe0p8n8msaa9qTtw397U5qgY461WLotBNGCr6FEkR01Qrc0j
 PnPmrB51Cms5+ASQV1TloBEBOqD5hr/hV60tThDBvFNN+pNdXc6huC+qAnmvDlvd
 R3ZIJw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevr4hr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 19:43:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-560292e4c75so7353361cf.3
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 11:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798573388; x=1799178188; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=G9+mEk7KN5ycK7dM+lx1N8mdflahPfM74T2Qog82RUo=;
 b=dllZ/QViz9sPzi3d7Ro69q0MBaHYsCNxNqGldMNmTXZBFZ7y12CsNdmz85vY+EqhvP
 GFWsmgDu9T+uOxHoCm5VGxAAX5O4HPe+P8UtiZFwLDEkX5Mx/9RTo7N+F+L3ZPW5TEIQ
 NEDwIyoglkd6RI9qZHmb7wO9GuyfraFOUCxMdcNonAv3G7rqkBsuGY2dQ1MxxEKGO9NX
 J5NLHWdCrVhIuZLhBGtwGO3+bgLsTFD+tqo95mneGAEp+2rNc9nWmNZz1A3ofGAZ/wPa
 1LMH5sNWciqPm++3z+CxtxmFyBeJlgD2fXfclOd8YzgqgLCRkOgN90GUtF2VtJMDwsOJ
 AG/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573388; x=1799178188;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G9+mEk7KN5ycK7dM+lx1N8mdflahPfM74T2Qog82RUo=;
 b=WE/L5gWVBy7gxfXavz2vGGdftYfz5rGXuyC6ZBLN+AqoZtpCpLgKpXztRjMR0+C+26
 b88i4+y/0Fhtuq/k6gA9hmyVIrYUDzDRFWOEsVhwWqZJ3c6AVUCLB3qfC2SXGogo2WAc
 pepQ9nMhykT/qkCgbeKtTsWbs2hwM7ssJvIaoC7kt+NJcOGA/Nz2pBRQHbPGdLrXGNYF
 sJObMDTDHO/tNq715XoOEn1YzPHSgHRkvee2eMRPy1e4Nz5CHE2tWxlDLBuQjna330+9
 JLiDJeOZJU9apEIWXlwQByoXTxu87l6fmqklEV/UtyyVQr2TDFuH5BKLzwJDtBFbLvZh
 eqhQ==
X-Gm-Message-State: AB4q+uE7+MiIDOhE5UAg9te0qnqugZ9V5Yx4E+FUBbeibBHzsmjmBC8W
 tQQdAD2adS6Xcb5PIIWsLQdkB6aq1Z6nGdPEILU0hHuDBH3I6sU9c56smkp8ooOduLuJudJZ5hR
 WBTbitvyCAi/Vh1ytL0bcdJcKMDsVD9U6ZbuOJZsknRdv1Ew3UM1D+doj2g==
X-Gm-Gg: AZFdTZdVDtiTtVjLwOL9XPUentY4yY4STNxyZ4E0nUZpVqMSaEMNdqPAPR5pFmJwyKW
 0Oopd96AOz78JKktG559NJle32RYPQ/16umz2T/WaFySv26o2HuXZqFRmllv5JOZNdI9Z1ta0M7
 4GwSQZMRaKW2f/o68nDpvL0vlowjPre8VzAghoXCYBYVU0CuDqCeNCwtSJVax3FuCC4YrSnjWjO
 O/G5JkPpqDYCDidKiNtgruyKZAYSkyLhr6yeRwCjBd+/zi/Koxy+Ughd3mdxVXdvn8hhruKTFQj
 NlWc9KEaonMwBvU8zD4dBN5goxffEFRIQ7+rMrGIX28cl+5uurUih+wOinKqn4ZesSXXqOmTeGr
 wMn/4u2SagbVNGSAocIsrVBpRShyNrSsJKQ4m+Wq0pX99Se0G8y5rDNPvE7RHU/PAk/gfA3ZWb5
 h67cGs9QFnTbJbrrAnAwPQ
X-Received: by 2002:a05:622a:8c09:b0:560:3a9e:a03 with SMTP id
 d75a77b69052e-5608f4a2d15mr376591751cf.71.1798573387793; 
 Tue, 29 Dec 2026 11:43:07 -0800 (PST)
X-Received: by 2002:a05:622a:8c09:b0:560:3a9e:a03 with SMTP id
 d75a77b69052e-5608f4a2d15mr376591481cf.71.1798573387327; 
 Tue, 29 Dec 2026 11:43:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a6824a1sm249874371cf.23.2026.12.29.11.43.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 11:43:06 -0800 (PST)
Message-ID: <bbb73bc3-48fc-40d9-b3bb-f8739103e505@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:43:03 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: zero-extend rs1 for vclmul.vx and vclmulh.vx
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179846936839.1086697.10536346900533047019@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179846936839.1086697.10536346900533047019@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX8GWvQhva5wk8
 scGOUIA2mQAO0lZgaRDNdmiL+shCU6ZJIU63KbWdNAdU6UYP3KCCUbQ/zZdl2oWST+vB9ZRZIN6
 UMd7Ta10Ftmus7JlwUbrmux/4joSj6k=
X-Proofpoint-ORIG-GUID: 1hhdmdsbXH2g7_vI6mTC0Hs1gP2M1iAm
X-Proofpoint-GUID: 1hhdmdsbXH2g7_vI6mTC0Hs1gP2M1iAm
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b340d4c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=NfWdyXRC_9tHwuUdE7MA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX4yKHWbDFc620
 envPJqDiNH6CIT5dUMhf7nt7LxCLV3H7Pvk9jnq3HuW6R2arcP5iE0USm6EzBQtSytDLRMy5VA3
 5bQCWn1A/sdFmZXd/2XcdOebvMX8h4QXJm1CccMli1LrTivuzCDm4qyVEftJ10yNfpfnBikmsyH
 hSN+3d2uPCduU1ykrOAiTiZ8HLKLjG4an+gTlzCyhXV+Vs2LIqNZMfsAsVOoaeX0n0xyqZqIrHv
 yElZFs3KmbJUWp/QEhkkXwddzRViRN8L3XeqWkg32845rxCFxACVKUUMvo/by7vYlIgez7H3gKx
 JxWhiNz/8UHggL6NUz2jQp5aTaEZ1SWSahsiBvnRh1hT7tXIk/wgSbU00CfQop8v5juZHSZfJhx
 R+xxeZRVD+s0AdqBunvaEc5hkarU4W73GqgCJQrMyNj6VzyNRgTglumvYmN6ugXyafnE3vtCYWU
 aub83WV4kiYuhlKgO6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290078
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 11:49 AM, BilalAli10x wrote:
> The Zvbc spec says for vclmul.vx and vclmulh.vx: "If XLEN < SEW, the
> value in rs1 is zero-extended to SEW bits." This is different from
> the other .vx instructions, which sign-extend rs1.
> 
> QEMU sign-extends it in two places: opivx_trans() reads rs1 with
> EXT_SIGN, and the OPIVX2 helper casts the target_long value to
> uint64_t. So on RV32 with SEW=64, rs1 = 0x80000000 is used as
> 0xffffffff80000000 instead of 0x0000000080000000.
> 
> Add opivx_trans_ext() so the extension can be chosen, use EXT_ZERO
> for vclmul.vx and vclmulh.vx, and read the scalar as target_ulong in
> their helpers. Nothing changes for RV64, where XLEN = SEW.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5283
> Fixes: e13c7d3b5bfd ("target/riscv: Add Zvbc ISA extension support")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/insn_trans/trans_rvv.c.inc  | 13 ++++++++++---
>   target/riscv/tcg/insn_trans/trans_rvvk.c.inc | 16 ++++++++++++++--
>   target/riscv/tcg/vcrypto_helper.c            |  7 +++++--
>   3 files changed, 29 insertions(+), 7 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 98573492..a02bca09 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -1377,8 +1377,9 @@ GEN_OPIVV_GVEC_TRANS(vsub_vv, sub)
>   typedef void gen_helper_opivx(TCGv_ptr, TCGv_ptr, TCGv, TCGv_ptr,
>                                 TCGv_env, TCGv_i32);
>   
> -static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
> -                        gen_helper_opivx *fn, DisasContext *s)
> +static bool opivx_trans_ext(uint32_t vd, uint32_t rs1, uint32_t vs2,
> +                            uint32_t vm, gen_helper_opivx *fn,
> +                            DisasContext *s, DisasExtend ext)
>   {
>       TCGv_ptr dest, src2, mask;
>       TCGv src1;
> @@ -1388,7 +1389,7 @@ static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
>       dest = tcg_temp_new_ptr();
>       mask = tcg_temp_new_ptr();
>       src2 = tcg_temp_new_ptr();
> -    src1 = get_gpr(s, rs1, EXT_SIGN);
> +    src1 = get_gpr(s, rs1, ext);
>   
>       data = FIELD_DP32(data, VDATA, VM, vm);
>       data = FIELD_DP32(data, VDATA, LMUL, s->lmul);
> @@ -1408,6 +1409,12 @@ static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
>       return true;
>   }
>   
> +static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
> +                        gen_helper_opivx *fn, DisasContext *s)
> +{
> +    return opivx_trans_ext(vd, rs1, vs2, vm, fn, s, EXT_SIGN);
> +}
> +
>   static bool opivx_check(DisasContext *s, arg_rmrr *a)
>   {
>       return require_rvv(s) &&
> diff --git a/target/riscv/tcg/insn_trans/trans_rvvk.c.inc b/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
> index 32255d3a..d86ddda8 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
> @@ -58,8 +58,20 @@ static bool vclmul_vx_check(DisasContext *s, arg_rmrr *a)
>              s->sew == MO_64;
>   }
>   
> -GEN_VX_MASKED_TRANS(vclmul_vx, vclmul_vx_check)
> -GEN_VX_MASKED_TRANS(vclmulh_vx, vclmul_vx_check)
> +/* If XLEN < SEW, the value in rs1 is zero-extended to SEW bits. */
> +#define GEN_VX_ZEXT_MASKED_TRANS(NAME, CHECK)                    \
> +    static bool trans_##NAME(DisasContext *s, arg_rmrr *a)       \
> +    {                                                            \
> +        if (CHECK(s, a)) {                                       \
> +            return opivx_trans_ext(a->rd, a->rs1, a->rs2, a->vm, \
> +                                   gen_helper_##NAME, s,         \
> +                                   EXT_ZERO);                    \
> +        }                                                        \
> +        return false;                                            \
> +    }
> +
> +GEN_VX_ZEXT_MASKED_TRANS(vclmul_vx, vclmul_vx_check)
> +GEN_VX_ZEXT_MASKED_TRANS(vclmulh_vx, vclmul_vx_check)
>   
>   /*
>    * Zvbb
> diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
> index 9a0d9b4f..967a1e7f 100644
> --- a/target/riscv/tcg/vcrypto_helper.c
> +++ b/target/riscv/tcg/vcrypto_helper.c
> @@ -52,13 +52,16 @@ static uint64_t clmulh64(uint64_t y, uint64_t x)
>       return result;
>   }
>   
> +/* rs1 is zero-extended to SEW, so read it as target_ulong. */
> +#define OP_UZU_D uint64_t, target_ulong, uint64_t, uint64_t, uint64_t
> +
>   RVVCALL(OPIVV2, vclmul_vv, OP_UUU_D, H8, H8, H8, clmul64)
>   GEN_VEXT_VV(vclmul_vv, 8)
> -RVVCALL(OPIVX2, vclmul_vx, OP_UUU_D, H8, H8, clmul64)
> +RVVCALL(OPIVX2, vclmul_vx, OP_UZU_D, H8, H8, clmul64)
>   GEN_VEXT_VX(vclmul_vx, 8)
>   RVVCALL(OPIVV2, vclmulh_vv, OP_UUU_D, H8, H8, H8, clmulh64)
>   GEN_VEXT_VV(vclmulh_vv, 8)
> -RVVCALL(OPIVX2, vclmulh_vx, OP_UUU_D, H8, H8, clmulh64)
> +RVVCALL(OPIVX2, vclmulh_vx, OP_UZU_D, H8, H8, clmulh64)
>   GEN_VEXT_VX(vclmulh_vx, 8)
>   
>   RVVCALL(OPIVV2, vror_vv_b, OP_UUU_B, H1, H1, H1, ror8)


