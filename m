Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A35606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 17:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLcBmscU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSFHSaYh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xix86-0003bB-2R; Wed, 30 Dec 2026 12:06:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix84-0003aI-7D
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 12:06:24 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix82-0004qg-0y
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 12:06:23 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGq1gl1696397
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 17:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OtKuEvSlP9pqvvcjF0TLQGeCjtBiZ8RXzMmLJD6c3YI=; b=kLcBmscU2u8JegY8
 Oh7LYYHpSgDKkrXXsf64RZPsaA466UvMfRVUxlR6Jnux0T3HwQ1czgsElZz+0OSq
 Hq7TEnHbxLGlRtcE60ToltIr79z8sB83gQ2cK2XGU0hHPJpHt1ml7C9CPEh1WVTu
 bNRB/H66lAoksFCyYD8WzeQQTOe/hnKuFD1HlItB1XtneNIm8ybHJx09ASDJgYah
 CVVZiRLnsHV04VzA+GXhEJu4kCrwVZgJR4/VhASWLxVxp4vzfJ1WrQ6HFRu/OPwy
 Gg9C2jFUWVWNSGRG7AEZXO+3f6VfTreLgBqyDRD1zGHURJrJf2HZvtPUhEbtXljw
 6wzw/Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpbf1c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 17:06:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-95452706a02so1016181785a.2
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 09:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798650379; x=1799255179; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OtKuEvSlP9pqvvcjF0TLQGeCjtBiZ8RXzMmLJD6c3YI=;
 b=TSFHSaYh1hLxgie4Rv+Nfd4I4u04dfNFFI7qWDGmeNfEMmlKRVwcMc6WfsL0F1abuW
 bQBA9mlsy+jMvylAqbqweah5cU7BIGbd0QgFzrafn9Wp4UMz1nHG5/HiZtp5JdtARZLH
 1qEsc72MjWllUVLILDRBPtU1p2/wEaJnQmCe/KG78PKHPG7KEgzNPVhbQ7qHF5KRlc+u
 N4Tr9JoIzkVYmcMr7qBhydrjlSRwowV0R48rZOG71J+LSg7lZR5D4+EOZ8lnqEJ4eQg9
 +j8EdonZWpVFBirL7JCjBcKxJpcAZImvZ3AN3/WYHAXtlUsMCMX0scMEMuMEW7fTzA6T
 dSMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650379; x=1799255179;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OtKuEvSlP9pqvvcjF0TLQGeCjtBiZ8RXzMmLJD6c3YI=;
 b=gN1EGQ9KJc/VCiTeeP2z7A2HCDaKVKQnfjraDZ+/zWrYPUShRqeHVzq3DOfqePzmqC
 y0UMFyOGjnmdFtiYzg2HeJ3Zx42TXbVCFoSKcneJGby5hMAEtMOBMEe8wdwTaKDOUwEO
 0VwjaTLPXNSZYMHvAnPdaBi29nWSyXsb4NPgzxbMl7piN7vTH5v6RkJ1IqRMHTG5MpHF
 vsR5hkRMUOh+5iOtewhHR7ACTgtXh41j4GYiTGMM6xvfdC3aqBAmI0rc7cMVshBRihwB
 FvibDC6MyjS3BajC9DEsHVQFvDKi3TmSBQVi/NC13XeDvrem9t8yZzpZiZmyOJ84cut8
 dylw==
X-Gm-Message-State: AB4q+uHcisGLN3G61TCaplsjxYzaT/JIXFEfycaRomb78XmcxaQld7X5
 ELhI9k5U8YR9ttbdrzMqS4qIWlwzRYwOgyUZ469NAKDj3ttBdPoPK5SjmW+3NSg7t97JhnV+ljs
 INk0Eb3CDE+NlOTXEI78MeeIQLBoJKDyYWON/WPr/tbqBeiTjSmJzDBYxEA==
X-Gm-Gg: AZFdTZcEBO3TNiBQG35hYQwz+FRGU3SyQTzjlcxBmaXVJCtquw2oCPq+8UcAUHeElft
 PiBaVeW/loOQxqcFzHSMxSi+6iNou22t0IfMZgZry+F1yKz4is5kvm3ODNmWNvdyJbjz9ZTUPco
 gsUIejGyBkAp+OG+ShHHFZpqu8r2Qo7Vlh9QumMb3D0aOkpmQPitZ3mFsFyu9zRQifDJBzG1RDS
 hIkcC+AOH/0YbRXiE1fYdM5cINZqKd+lNtlCOtNabW4d/jPjEHcgt0TNxiJp1RJHeyI+xWmnTnt
 RA5gSI4vzQE2tDETXBnGeDb2XLCZRVybcGewuiz+qJ1DP+ce55gpE2wcv5UpsfkyoiJxoLjVqFf
 /ARUU10Mw1usvf0N8vyEqUZRGhXm2q6+s9rQa7zyIZmg5PidoPYk94KH56toR/xoHrS0LHuTa34
 Y2FiO/RsaN+RWEeuKoLVOi
X-Received: by 2002:a05:620a:a802:b0:94c:9729:98e8 with SMTP id
 af79cd13be357-9562d371625mr3656251285a.77.1798650378618; 
 Wed, 30 Dec 2026 09:06:18 -0800 (PST)
X-Received: by 2002:a05:620a:a802:b0:94c:9729:98e8 with SMTP id
 af79cd13be357-9562d371625mr3656245185a.77.1798650378155; 
 Wed, 30 Dec 2026 09:06:18 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95316516c2dsm2437508885a.10.2026.12.30.09.06.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:06:17 -0800 (PST)
Message-ID: <07ed72a3-596a-40a8-9246-8f35d40ae2cc@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:06:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: read sp with get_gpr() in cm.push and
 cm.pop
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179863545110.2173482.14206466289824852366@10xengineers.ai>
 <179863756839.2253480.13948169520580941934@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179863756839.2253480.13948169520580941934@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NiBTYWx0ZWRfX0kmba/j4RpyC
 W4+RuparS2I8qSUXEVE2S2+Ol2zV3WdwGr3DCuz/6rB+GF1WoNPwTUXUxhJuNAZptEQ6eLCeKfX
 Vd0ptOm4plW2TIZEm7FwvmCnXC7H8Bo=
X-Proofpoint-ORIG-GUID: OO7MVuhkWmqUMPIWpgAjpnJBCMoFgj3u
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b353a0b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=TvOH_9qfAPfNRlD6NakA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NiBTYWx0ZWRfX3WYcdu82UcTc
 jV+scGzZvufkVorJyH1+ErBK3RYuDAEQfy0ky2qdEh4tHkrTs3xABfQ7v/5YZPDbNU9G2r+4uEe
 1HSr3SM1pjHiceDDoJKtBePfTg+7a1tazcKIISdp40vHqBab+fvzu74zWzcS9LKH5OacR4RlZSJ
 cVduTq5y2i6ismd0rG91MFWtmJGBZ1qemWHlMha5Zqrksu68jh2BM5fxpRnyMsEdW9b5uYZ0DWx
 hL77o4cHrDflZuZjnUiqrtHBSI3P49bhrQuxnSe8MBl+dD6t+L+dIkVfsHFD/nH3ucBSmD4JAwP
 UlWCLb4HRy4MdxDXUh+YBQVuvtl8LS+LLih4ed0nxdM/v1N5Na5RZBMsT5ay6FF45/f/ylEWGr7
 q4ks8RZwgQQgMGa7vxQw1IJ82Fn77xHKm4sgdsOB+oQJRC1tjiJAuCHWsJQokq3imG+qpKu62M9
 40JJWuLzMVGgu4MovNQ==
X-Proofpoint-GUID: OO7MVuhkWmqUMPIWpgAjpnJBCMoFgj3u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300066
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 10:32 AM, BilalAli10x wrote:
> cm.push and cm.pop get sp with dest_gpr() and then read from it.
> dest_gpr() is for the destination of an instruction: when the
> effective XLEN is smaller than TARGET_LONG_BITS, for example an RV32
> CPU on qemu-system-riscv64 or U-mode with UXL = 32, it returns a new
> temporary instead of cpu_gpr[xSP]. The value read is then undefined
> and TCG aborts with "temp_load: code should not be reached".
> 
> Read the old sp with get_gpr() and keep dest_gpr() for the new value.
> 
> Sebastian Hesselbarth reported this in the issue and suggested reading
> sp with get_gpr().
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3979
> Fixes: 193eb522e408 ("target/riscv: add support for Zcmp extension")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/insn_trans/trans_rvzce.c.inc | 10 ++++++----
>   1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> index 71b4ca54..5270b071 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> @@ -179,11 +179,12 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>       int reg_size = memop_size(memop);
>       target_ulong stack_adj = ROUND_UP(ctpop32(reg_bitmap) * reg_size, 16) +
>                                a->spimm;
> +    TCGv old_sp = get_gpr(ctx, xSP, EXT_NONE);
>       TCGv sp = dest_gpr(ctx, xSP);
>       TCGv addr = tcg_temp_new();
>       int i;
>   
> -    tcg_gen_addi_tl(addr, sp, stack_adj - reg_size);
> +    tcg_gen_addi_tl(addr, old_sp, stack_adj - reg_size);
>   
>       memop |= ctx->mo_endianness;
>       for (i = X_Sn + 11; i >= 0; i--) {
> @@ -195,7 +196,7 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>           }
>       }
>   
> -    tcg_gen_addi_tl(sp, sp, stack_adj);
> +    tcg_gen_addi_tl(sp, old_sp, stack_adj);
>       gen_set_gpr(ctx, xSP, sp);
>   
>       if (ret_val) {
> @@ -233,11 +234,12 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
>       int reg_size = memop_size(memop);
>       target_ulong stack_adj = ROUND_UP(ctpop32(reg_bitmap) * reg_size, 16) +
>                                a->spimm;
> +    TCGv old_sp = get_gpr(ctx, xSP, EXT_NONE);
>       TCGv sp = dest_gpr(ctx, xSP);
>       TCGv addr = tcg_temp_new();
>       int i;
>   
> -    tcg_gen_subi_tl(addr, sp, reg_size);
> +    tcg_gen_subi_tl(addr, old_sp, reg_size);
>   
>       memop |= ctx->mo_endianness;
>       for (i = X_Sn + 11; i >= 0; i--) {
> @@ -248,7 +250,7 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
>           }
>       }
>   
> -    tcg_gen_subi_tl(sp, sp, stack_adj);
> +    tcg_gen_subi_tl(sp, old_sp, stack_adj);
>       gen_set_gpr(ctx, xSP, sp);
>   
>       return true;


