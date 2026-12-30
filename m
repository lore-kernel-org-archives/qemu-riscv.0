Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E85A606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BttHFQhC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EPGjrd36
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xirfE-0000t3-3C; Wed, 30 Dec 2026 06:16:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfC-0000sS-9e
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:16:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirf9-0004ai-Us
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:16:14 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9luYn1405319
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zJV6D7xm0MbJYTwH03H0G4tuG0FwqZpsrFSdocAth6c=; b=BttHFQhCSiOCKITe
 1WciddvqaK/0o4j21pXSTVzIObZ/fT9hI6fusxsoyhHyLzNXgpOtTI+AhfiyOAmf
 D8pU4KnGmRUAX8AvpZJl2v2PAN1A77rsBwB7MACUqj7ITKAzfeLmQhaJL2fDUtyj
 CkyQZHEI4fyfsTCcChg/heR9gEwcGPHTRa6dHQAXFom6Sb6jstrnBFXa0vFA9yjy
 ocquVOyChffP57DCF6UEcmAHqkxuOx+oiQ/JCoULMwZB3aC5HUKJrtgwCwaTrjUr
 APUNs+NQdbaTLeUktNmBZlsAUtPYmbDru7tD9kf9u8mqkQlLF0bkvheSWWgiaafE
 cQYQNQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuays4mu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:16:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-56081472473so72238031cf.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 03:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629368; x=1799234168; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zJV6D7xm0MbJYTwH03H0G4tuG0FwqZpsrFSdocAth6c=;
 b=EPGjrd36Pi3gL+BJFal6Hya64QoRrH/feIdy4Nf9/5yrfLgciHtnfYFktdE7a3ty2C
 Z9XCdsuETAzZ31ZAkf8V/w0RaedmNPslxY+sfFPYENthuLffbuHuJjh6eTgK0ZFz8kL9
 BxOuaOYLr4POlMorJQyvndMdb1Md1Ng5v+kdGlN5uoZa8DSlzEbJnDMtTkcyB4LPNEcq
 VGer/oaF0fI7T83er10uJC4/X6s/I4Qr7cF/MIYdUG7Fahcy0yPGnAVQNhGVvvB13gg9
 tPU03SgW+VM2JtIxx7GyJYUZkOqd6onRc5HbYvbwVjRGio5q26Rh8iOYquXrKsjBqsFM
 3/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629368; x=1799234168;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zJV6D7xm0MbJYTwH03H0G4tuG0FwqZpsrFSdocAth6c=;
 b=ySXtgF60Sh3kbNLevVI3GHdjGs47N7v54gQWmZ+Z4KwslxpKY059BoePRk4HsfBBbn
 OIQFRI1Pj3+FLPvoOLuzWak0nWIulhG+aa1lHiAEey8G7nTI4SWfcC+mWsOOl3LRe6mB
 mpjid5Q9+zdJVlTh27ltxx7Jeedp7LpC5450Uh2H9Q39q9NrOsY3/prtpyyMxVAQmtEU
 ypHvNPt9qDK4Ti/nGaGYao1hxtELxW3ZRZnQB1frwWgkJSc78nh3PngpuuFMxEtozibY
 Bc1HAWQS/+qIyAksv46I99aSsqS6CrflaWBttxQvjdyOs51LXY9kxmqmC+tR97rCbKNt
 BN7w==
X-Gm-Message-State: AB4q+uEIyvW4sFb182jqW8S4Amem38vEEWATP3Yb9aRXICQyybSBVNHO
 nauf/yCLrTy54hy0z4ketoCuCFZSZqhDeiPb0Gk4FQve7XLRxQe9cmDRAYB03QgFW7++hFkI+DW
 fCsBTQdri6qA9Gdn7HXWkVjwBV4BZLhsX+zK0HIHnALCNIt28houRahJh8Q==
X-Gm-Gg: AZFdTZdggrH4cYvoG1mXttqmyFHZowC7QwRYo5w4bHsuIaHB7PL5lbTNVyzEr2djlJp
 lh5hv4Nc+3boFNJo/O5mthvl78KGWM8V5UKU87B2aGoQlPx/vVveQT1FZc/co5ysSpAEhxqqdGe
 IqOCiGZiFUt0nPdIQWmwL2kJFscBPRmYF276oKeY5DlzqH5yPuIzLRNJ7WNFRMWDu91nr0O0RVs
 PhzanJHbfZAPLeSnjmVB9B3VI4YBJ1+jEHs/2Qw1XsLB+a8sCfrYQoMzpmfZldlrOYtBzTdXT8y
 qX4gDOHU6lolH/9ShiYeDc8NS3Li4RRo+nr2vCWs0AbHKme218fVJPTMBgWJIq15Wv6XmiMUrCd
 zBnKZFbCD975gI9dSjefbtkYavdR4NA0v9Mf0OylnE3zWz0jlPfIMEB3cTfo/wsXR7kLtmM0k/Z
 qrqTTkcr51n7BwRz80yILB
X-Received: by 2002:ac8:5fca:0:b0:560:6dba:453d with SMTP id
 d75a77b69052e-5608f3be0d6mr433863371cf.5.1798629368433; 
 Wed, 30 Dec 2026 03:16:08 -0800 (PST)
X-Received: by 2002:ac8:5fca:0:b0:560:6dba:453d with SMTP id
 d75a77b69052e-5608f3be0d6mr433863031cf.5.1798629367962; 
 Wed, 30 Dec 2026 03:16:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246edc58a6sm278124206d6.5.2026.12.30.03.16.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:16:07 -0800 (PST)
Message-ID: <f43b7dbd-9844-46cb-b0f4-4929a1b5ea19@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:16:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] target/riscv: allow misaligned Zalasr accesses
 within a Zama16b granule
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179862047803.893444.2732522687925845030@10xengineers.ai>
 <179862108180.913017.7478931422772045300@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179862108180.913017.7478931422772045300@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX31nYvmno3wo7
 mOxqpqOSqxvOMb6OW48cRmL+m0KrMOacjdwQ8+kPCmgk1dANPsQ89SuG21YXQc6Pl7h5qST+FPV
 lh4NkD3FM0kB7i5fiXt7RR34Fzyo7Hs=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34e7f9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=ML881srlRBnSO4Xy7r0A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: _8NeO0ZrHn-uijffj7sE9eJzsVnYL3Py
X-Proofpoint-ORIG-GUID: _8NeO0ZrHn-uijffj7sE9eJzsVnYL3Py
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX9dAUI8Q77U6m
 rgf8gG7H3OYtpMHZsBruynDF5OMXrdss6/EyRD0r6M6QsG9gnGL8Dqb88lVeaXjAfgpHrRsFuBy
 01lnDoPmYqbDFbL0wrEa5eSaD7HYuCqv2ebkAf6iEmAhPg5iWcMM/T+SenT2ezslcBjC3fq9mI+
 Szk6gZe2j54CVVEfEEmTfMbWhhbQo+49YZPnFJiCgbpF83oUIMENsj72bX+j1UeeeWGytAJgIEC
 +0lklzlj4/V/SNKOfp74HKKkkKG2/xUlnDITdjfxYGTj0InX1nzXBr2teYpdS+eBiqONsnkYtTr
 QeMeT1vS1cRzO4wCW8/L5fclbYgpHodarCPovlNDMEb8KaJh2Urr3siD5hzvHOjnhJoCi4l2+j+
 Q4GDkPZcf3r96XaFjfZ3iab1X/e/cDbQMDAVywAY1KXtkqbWIatjwRAeBoQWXuy6JokcUHdvCjk
 f/Zjjv97DOOA58ggTeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300042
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 5:58 AM, BilalAli10x wrote:
> The misaligned atomicity granule PMA applies to the load-acquire and
> store-release instructions of Zalasr: if all accessed bytes lie within
> the same granule, the instruction does not raise an exception for
> reasons of address alignment. Zama16b makes the granule 16 bytes.
> 
> gen_load_acquire() and gen_store_release() always set MO_ALIGN, so for
> example lw.aq at a 16-byte aligned address + 2 raises an
> address-misaligned exception even with Zama16b.
> 
> With Zama16b, check at run time whether the access stays within its
> 16-byte granule. If it does, do it without MO_ALIGN. If it does not,
> the access is misaligned and must still raise an exception, so keep
> MO_ALIGN on that path.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5276
> Fixes: 26154585c69c ("Add RISCV ZALASR extension")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


>   .../riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 57 ++++++++++++++++---
>   1 file changed, 49 insertions(+), 8 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> index 28d9b13c..2b950651 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> @@ -16,6 +16,53 @@
>       }                                \
>   } while (0)
>   
> +/*
> + * Zalasr accesses must be naturally aligned, but with Zama16b an access
> + * whose bytes all lie in one 16-byte granule does not raise an exception
> + * for reasons of alignment.  An access that crosses the granule is never
> + * naturally aligned, so doing it with MO_ALIGN raises the usual
> + * address-misaligned exception.
> + */
> +static void gen_zalasr_access(DisasContext *ctx, TCGv val, TCGv addr,
> +                              MemOp memop, bool is_store)
> +{
> +    TCGLabel *cross, *done;
> +    TCGv off;
> +
> +    memop |= ctx->mo_endianness;
> +
> +    if (!ctx->cfg_ptr->ext_zama16b || (memop & MO_SIZE) == MO_8) {
> +        memop |= MO_ALIGN;
> +        if (is_store) {
> +            tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop);
> +        } else {
> +            tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop);
> +        }
> +        return;
> +    }
> +
> +    cross = gen_new_label();
> +    done = gen_new_label();
> +    off = tcg_temp_new();
> +    tcg_gen_andi_tl(off, addr, 15);
> +    tcg_gen_brcondi_tl(TCG_COND_GTU, off, 16 - memop_size(memop), cross);
> +
> +    if (is_store) {
> +        tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop | MO_ATOM_WITHIN16);
> +    } else {
> +        tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop | MO_ATOM_WITHIN16);
> +    }
> +    tcg_gen_br(done);
> +
> +    gen_set_label(cross);
> +    if (is_store) {
> +        tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop | MO_ALIGN);
> +    } else {
> +        tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop | MO_ALIGN);
> +    }
> +    gen_set_label(done);
> +}
> +
>   static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>   {
>       decode_save_opc(ctx, 0);
> @@ -29,10 +76,7 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>           return false;
>       }
>   
> -    memop |= MO_ALIGN | ctx->mo_endianness;
> -    memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
> -
> -    tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
> +    gen_zalasr_access(ctx, dest, addr, memop, false);
>       gen_set_gpr(ctx, a->rd, dest);
>   
>       /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
> @@ -79,13 +123,10 @@ static bool gen_store_release(DisasContext *ctx, arg_sb_aqrl *a, MemOp memop)
>           return false;
>       }
>   
> -    memop |= MO_ALIGN | ctx->mo_endianness;
> -    memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
> -
>       /* Add a memory barrier implied by RL (mandatory) and AQ (optional) */
>       tcg_gen_mb(TCG_MO_ALL | TCG_BAR_STRL | bar);
>   
> -    tcg_gen_qemu_st_tl(data, addr, ctx->mem_idx, memop);
> +    gen_zalasr_access(ctx, data, addr, memop, true);
>   
>       /*
>        * Zalasr annotations are always RCsc: per RVWMO Rule 7, the store


