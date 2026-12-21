Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3A0606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 16:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fwt/nHKZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RivZQ/zX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfgKE-0008HA-CR; Mon, 21 Dec 2026 11:33:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgK2-0008Cu-JS
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:33:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgK0-0001VY-Qj
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:33:14 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQSu22416477
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:33:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7f/Xlw0BXszK8ACCdZWHlnN6Buxyw5KRrMsXtr74uS0=; b=fwt/nHKZI59TGA6d
 kxaZJ7kdlVUkVSBpPi3CulY4zOB0LKIE8ES5UPH5spGSzMXjG1i5lVTUESrqtgvb
 bkngqtKH/YYaFhYzsdIxLJSUQ7ODnLL33tOoSCLFf4TBN4dBy9BdOnvKEL62XAAX
 lPav1v2b0CCjlNqRNYVdFh9RfNYRbTn3JJcJJ6dNbMNwRkwxB4oeAEoJtuE5/BpK
 OlylCXX5w+r6WMxUv5IQS8ubOZNjUnaqfr6YAU8851S1NLw61xfbchLqcc0SwQhA
 dftT+ltraJt27QH1QJstNebyVFcPXV8+LY9plCCwQpMjHLHp9yaxEcIG5+FuMptZ
 BGkJ/w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xhh7f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:33:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b075c37beso1164774785a.1
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 08:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797870790; x=1798475590; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7f/Xlw0BXszK8ACCdZWHlnN6Buxyw5KRrMsXtr74uS0=;
 b=RivZQ/zXTuwnWb/rL9r93uBdShLD84yj3KudwPqy2ked1jwOLM7pJldRXUhlyKWQkN
 QMgUVSbGT1oggw7pFnRabEJhn5KYCVnREa20d4ZlTwbKzPEB1EryFz2gWjmqOo4s25pN
 CiBXJLbpKXE1VfEps+bzHqAgI6ieNJ3cBkkJf57H78eUnu7q4pIsC0QdhWdYgeMFDlv3
 wVU6hyD13qOj/BPcyJ+mE63pqCF4PqAPwAqjO93rSlOSaPdFjMzRkkbb7bKXwhsAvLxq
 lmwoMEQDjapZu/SymnGzRGBPsoD3i6Dv7X3o9FEKL0iyso0Iuo2m550/jK9YFz+q2cj/
 d8zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870790; x=1798475590;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7f/Xlw0BXszK8ACCdZWHlnN6Buxyw5KRrMsXtr74uS0=;
 b=P5+x5hcpp3BcAssn4+BfuOy1rqhIUA4fZBbjF9ewDyfFjVadhj0UM7H0oni4Q3PiOr
 JoqEoHQlBEixcI8PknM5Hu4g5t2B/eVnxijB6h86IrsexibYEb146DuX+eq1wlRn5OYw
 bU5ycme39WLCiNu/orXBO2SBaIWQOTESKNA6iNfSSk9uIyiiqLH/ohpGJEk7MLTtz+aV
 g8ZKD9dF3mrTm41OsrYnsnYVx+2Txng5SfrcoikBMLDcn3cDBmiLoxqYBe8lSdGl+EA7
 UCQ2w7cSIWiNlbM0OEAFjWJ2xgaSMw2aJqBN6zrO4L3cLxU/BgVw9vASnuEIBhSx72qg
 3vGg==
X-Forwarded-Encrypted: i=1;
 AL+hErGzWSteEDx6BC5QhsEl+aJWvtDzLzyJFd2T03342XeKdAHIaLaOJoIyz4RoT+OpP9Q6hGEzHO3HIeT7@nongnu.org
X-Gm-Message-State: AB4q+uEqoo60e96OsWOmyW0K4OWYuSL1EpZLTB3XWp/tp8lqNcSsB9UA
 clwSQvwq6xcOqLGuJzximy2F7TOFvnzSb64ePTg5dRJN9556UqIzxJuxAQD7ceqrUT4wYMGGwyC
 wKlE4WMa0IpmYpN4lyCGN5fUGSm1BJCV9KNL36vL8Os4zmx3gnoqm8/aGCw==
X-Gm-Gg: AZFdTZcarENkIyXPClT+BTAon+K6SrNdjw+2I4vnALnK0nbJdcx0Scd3OxD1Y9Kgw6M
 x3OTxSed9Bocv9oa4PZ/YjLsUhAZlorWs0hGC96eZZnv5wUZ3Uf4YJEIthzvMHag48i5rgqwek7
 3Nx1G/bqaWVtkomWtDO3TvNws3ld/qEumPFNcLPwI9YlPIbUtvXv0ALSAiWU3BSuKtCAG/yvrAg
 8U1hiwOJMlssflM9s3QxR1CbOR5PbUM8tKC6+8GeLe2EVO4ym5eXWYwV+OVdhhSRUNxXHctVPd7
 xjhm6GeBaM8Fyd8fve/dHsVyN8WNpm47XKOEQF9HVK/nIn7YgGcM7FqROcqU5kA+Y35mNXv1rql
 IFEQBCsjRVhMY3o+R25UXyM69Y3K1t8UBPjrbi1hx1SbuNUv5/ngGL2LW4hKJswnOfU2Ks/bWLv
 iB8XfxB96TvKIdRj3AXA==
X-Received: by 2002:a05:620a:4711:b0:94a:7665:6ea3 with SMTP id
 af79cd13be357-951dd7a3792mr1539628185a.48.1797870790144; 
 Mon, 21 Dec 2026 08:33:10 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:94a:7665:6ea3 with SMTP id
 af79cd13be357-951dd7a3792mr1539617585a.48.1797870789508; 
 Mon, 21 Dec 2026 08:33:09 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9527177d31bsm512982285a.9.2026.12.21.08.33.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:33:08 -0800 (PST)
Message-ID: <83063388-ac6d-48b0-8968-75c4373fe45f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:33:05 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fix five Bitmanip operations at XLEN=32
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>
References: <20261219-fix-riscv-bitmanip-xlen-v1-1-e6bedc577b43@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219-fix-riscv-bitmanip-xlen-v1-1-e6bedc577b43@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2954c6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=VvEdhsO9rs5wxGXgYuoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 0IUqe_5X1hUh9JoFbX7Om6-6HnWYy5i4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX7mhDRCNs0ocj
 DARolbmeDo9AjEUj7RXg//JDEjhE5U+fpFHsEFrZAQRTjx+R7pbvJf6iMCZOK9ZxUpWsVHr0krH
 cLVj2LTauTlD6psKIMazcqyXwCE/HJT6Hf9Bcc5UXncTHKPTDzWDbOsPF6dve0sDg957JkOcRuy
 Pdsq36gjd9AVS8RDa7J87kcQX4N+uleVeeRII2nI8QjAYJZtyX8X8JUvSy8NjTvk3ZWCPIQnA7F
 5lrSotcacjEjg1HbpKbiVYfH0sQ/fzDMRtkiqMVzMMocMjSNZwSKdYb8TIo807fh3Yyt+T8Pc8U
 fihQtJvDvzJ0yawmyVduVCK0Uf6/OEr/7hhziEUaAaeHLicha2yVKQyqH2eMCzcXvENWE1Ozyv0
 GVrkzxbl6a4ij0Bqs6xT3e2X3UIaosSpPuqKSjw+HB9xboXoGiSvQRTXRtkdPZWldBN91439zQV
 6mdy/7Wu+P0r6xwMdoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX+GbnZVxvRnID
 ZrCe1Z92t27doKN6vW3x4ul7VTNr4zaA0ximFV8yQ2EUWrL5FP2ihHzOjfrpruaSLvXBIRBjwQz
 /Wz8NpScWUt2xBab5daotTCUol5PLiA=
X-Proofpoint-GUID: 0IUqe_5X1hUh9JoFbX7Om6-6HnWYy5i4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210039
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/19/2026 3:49 AM, WX Chen wrote:
> The implementations of clmulh, clmulr, pack, xperm4 and xperm8
> incorrectly assume that the runtime XLEN matches TARGET_LONG_BITS.
> 
> This can lead to incorrect results when
> TARGET_LONG_BITS == 64 && XLEN == 32,
> regardless of whether MXLEN is 32 or 64.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/insn_trans/trans_rvb.c.inc | 23 ++++++++++++++++++-----
>   1 file changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvb.c.inc b/target/riscv/tcg/insn_trans/trans_rvb.c.inc
> index 82e715c7b7305101db7c3c1df2afd94557787fda..d33d06b148deb0c72dfc8cbe8a47c9dc66765f9c 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvb.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvb.c.inc
> @@ -481,16 +481,29 @@ static void gen_clmulh(TCGv dst, TCGv src1, TCGv src2)
>        tcg_gen_shri_tl(dst, dst, 1);
>   }
>   
> +static void gen_clmulh_w(TCGv dst, TCGv src1, TCGv src2)
> +{
> +    gen_helper_clmul(dst, src1, src2);
> +    tcg_gen_extract_tl(dst, dst, 32, 32);
> +}
> +
>   static bool trans_clmulh(DisasContext *ctx, arg_clmulr *a)
>   {
>       REQUIRE_EITHER_EXT(ctx, zbc, zbkc);
> -    return gen_arith(ctx, a, EXT_NONE, gen_clmulh, NULL);
> +    return gen_arith_per_ol(ctx, a, EXT_ZERO, gen_clmulh, gen_clmulh_w, NULL);
> +}
> +
> +static void gen_clmulr_w(TCGv dst, TCGv src1, TCGv src2)
> +{
> +    gen_helper_clmul(dst, src1, src2);
> +    tcg_gen_extract_tl(dst, dst, 31, 32);
>   }
>   
>   static bool trans_clmulr(DisasContext *ctx, arg_clmulh *a)
>   {
>       REQUIRE_ZBC(ctx);
> -    return gen_arith(ctx, a, EXT_NONE, gen_helper_clmulr, NULL);
> +    return gen_arith_per_ol(ctx, a, EXT_ZERO, gen_helper_clmulr,
> +                            gen_clmulr_w, NULL);
>   }
>   
>   static void gen_pack(TCGv ret, TCGv src1, TCGv src2)
> @@ -525,7 +538,7 @@ static bool trans_brev8(DisasContext *ctx, arg_brev8 *a)
>   static bool trans_pack(DisasContext *ctx, arg_pack *a)
>   {
>       REQUIRE_ZBKB(ctx);
> -    return gen_arith(ctx, a, EXT_NONE, gen_pack, NULL);
> +    return gen_arith_per_ol(ctx, a, EXT_NONE, gen_pack, gen_packw, NULL);
>   }
>   
>   static bool trans_packh(DisasContext *ctx, arg_packh *a)
> @@ -558,11 +571,11 @@ static bool trans_zip(DisasContext *ctx, arg_zip *a)
>   static bool trans_xperm4(DisasContext *ctx, arg_xperm4 *a)
>   {
>       REQUIRE_ZBKX(ctx);
> -    return gen_arith(ctx, a, EXT_NONE, gen_helper_xperm4, NULL);
> +    return gen_arith(ctx, a, EXT_ZERO, gen_helper_xperm4, NULL);
>   }
>   
>   static bool trans_xperm8(DisasContext *ctx, arg_xperm8 *a)
>   {
>       REQUIRE_ZBKX(ctx);
> -    return gen_arith(ctx, a, EXT_NONE, gen_helper_xperm8, NULL);
> +    return gen_arith(ctx, a, EXT_ZERO, gen_helper_xperm8, NULL);
>   }
> 
> ---
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
> change-id: 20261219-fix-riscv-bitmanip-xlen-ea9ca3f652a5
> 
> Best regards,


