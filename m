Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43326606A31F
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 19:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZrrpJLhB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=almzYtzY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xid1w-0008JD-Do; Tue, 29 Dec 2026 14:38:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid1v-0008HM-22
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 14:38:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid1s-0002eE-LD
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 14:38:42 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTJavVa4086544
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 19:38:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UqsG56RUnFovC1xBzLQ3mZw6D3HAeMYfNXLeYXElG1E=; b=ZrrpJLhBZSjCc9KU
 ciucTtTwcl5y4F2NaVmXr7Bu6F5CmCXDbpxo0Fm903BXxntSvKDSEzN0qN3PyF6j
 aHja6bAvxeST2BsXwsQf2VKC3GBnyoYZjgCi0K2TENAtLqSQ1w9bc+liX9WdDp0f
 wcHM+G4gKHmI+G8YHtDfdYLeXfIFoyPTsYYDUNqWrrOhtc+h0M4X0kggYJMpQgF4
 52padKLwqGnPQ7td4B8Z3XvwVBTBUKYA/RArDeE6yOi+jY0aDK6Iv15wJFqFWW1l
 VAfsPphvhICBX36SQ5UCAFiPXj0WLEpDMoF70+HK2KBZ4RgeFDBq82qeePUeIHw2
 R8/+tA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm02u5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 19:38:38 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92492ac44faso94859306d6.3
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 11:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798573118; x=1799177918; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UqsG56RUnFovC1xBzLQ3mZw6D3HAeMYfNXLeYXElG1E=;
 b=almzYtzYVsuxTsm6uPjarDhlVV8+tKSYX8bR/W0xGG75/43OpqnGO3DPc/W28+QXv5
 f6Igqqq/mpgSHgOvw+zZdfs20SlMqJbBhJcWu4nS7N5zZi9Y1xIn5XPHJ/y0YXSspsKF
 sylqHLo91842qKqC7S0b0akoTFI7KDqqFSD8naF65UN/DXLJ1FfU2UQ6cOdCK8hk1gDB
 7llxnvboTxPDGuzQjNA38OlWUpJyQft+MPhfVYayzK6Nbi4vnLGSRS7EFGfbExl7pTK7
 9rQSH3HZFxUj1mX1ukaIRT118EuM0cpdPEQNyoikIPNa2Fq/aV5ilN9GQsNieVrLOSp0
 42tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573118; x=1799177918;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UqsG56RUnFovC1xBzLQ3mZw6D3HAeMYfNXLeYXElG1E=;
 b=RAnNJOvr9MFt/bDbXWLwaO7aks2y4ihG+8Flp9NR1RxkPAQ9QmDBSIL6qZFgG3ydyv
 srKms6N8rqvDIgXN+eWP0nyhS9ESJMCEVaGCSdMsOUOY1NmY9rFW3XRbEMDSgIad8Xn3
 JZGC/zhazJsue46gnauVimXfEWdiyQiu6YsQ9BqqbSvFwN5zNryZIOjnwCfdWCyI0QzH
 qzVGnxS0MpzhEoBVwEeJj7PEeECKYfC6lphGUgpJiKl17GUvr/PAmvbSKWD+AJSyv3Rf
 ZEsZ3cw9HXG9Mswo63YiMChikb3OR4TunkIpwMDijHZHxPcKXcCD76rKDK0ONR5zTovF
 tSdw==
X-Gm-Message-State: AB4q+uFCdnXEfhqObbAR7d/+8pirn7cJLN9bpjwG8K6gmjjx/TuH84VG
 EJIRKBF/gC8p+7l+bCEPeJQZTWgXod5EdSQNJLRV12fnWo/nycyme7GdjjcidlefKxv6GkEyMKG
 JEem+K+QiiiKP+xx24z265WZXybWRN65FtLN+zoLjZ4a3IYWDgjMvtizXHg==
X-Gm-Gg: AZFdTZdEcwdyRmUkAISHj71bqVTh999DC4MKwRvEYKDoR8PsSAXeETEVGeqEeCPZ1+X
 Ex3m3gRGwPKCcDPJPrwLVN1/mz4vV5VjA6Yt3SNRUvpPyjMlcIAGlddEUzvsxfZoqBIu3so7cIU
 v9eisploOVEeG696QByzsv3Rh+sHBpwj8dHUZ4T2jZYIHqc+kn0/yhq6/GIfltu3LDu84xjZsiS
 lDHAHFcHvGp0+S3wd2buRbc/axPS7w4Txj+umnunIXLlDkgSNu1VePpLYF6kMr2H9Aj/LtCWMyy
 gPd9ebseMjbdQp876s8lhZdVFSFVPL8rJnPc4GhOgCa2HXYWSF/tyoay8En44axMih2Lu4pkezc
 +Ol+ukTqKoctriPnnHPWD71eznprcav7mrjYGxgbPaox5v4VcUsX2O9T2WtK53/ZtJYaRLN1pSy
 x2rR9mMD+oDRBmKaePeoxe
X-Received: by 2002:a05:6214:3210:b0:926:5d9f:5597 with SMTP id
 6a1803df08f44-9265d9f56dfmr306076456d6.53.1798573117724; 
 Tue, 29 Dec 2026 11:38:37 -0800 (PST)
X-Received: by 2002:a05:6214:3210:b0:926:5d9f:5597 with SMTP id
 6a1803df08f44-9265d9f56dfmr306076056d6.53.1798573117220; 
 Tue, 29 Dec 2026 11:38:37 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9247e60325dsm251794806d6.28.2026.12.29.11.38.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 11:38:36 -0800 (PST)
Message-ID: <a791bd26-1969-4d42-950b-c0e8de40a409@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:38:33 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: allow misaligned Zalasr accesses within a
 Zama16b granule
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179847538467.1475985.10657379173124544441@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179847538467.1475985.10657379173124544441@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX5NyNiXwc9gTM
 WYf21GavY5SH//CtrY5Mea8nZzElRIAdTerePgIn1ztaYpXRsTij8f0EO9qvqogUQUFhf3LqICy
 nj3rENouotn302P1eMwBRPu0HwZf1ZA=
X-Proofpoint-ORIG-GUID: BI_DPgcIzsIKPZDPCrrddtigjUbbj1Tg
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b340c3e cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=p0WdMEafAAAA:8 a=ML881srlRBnSO4Xy7r0A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: BI_DPgcIzsIKPZDPCrrddtigjUbbj1Tg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfXz3A6h0ToiuTz
 Vkxoj1wPuNmNFKG36Ve8epLT61Q5krPM24XyBhhn3P4ZGv2N6pNGk/OgyrLIROqvAVyfKTdcvrv
 5XjXXsrpf0vnKeFeRQjAaHlc6KM0S0i/UqW18jcSuGrHCgojrAO5wmBQd4SaS2aDgw/i1FM5lFD
 +a3KErdpulwnKuoYvs4J3v2mFKitlKbRFFFhkF4OTL3uuuJI/U8lWb7pfWwG9Z7tWsnhwlMkY8d
 3vTFLMWK7iui+YVpo7ZY+Y9BrOTU2JJufgjLLkVTZpEKtPBTu29T7VEEl3VhfpGMt4yJrKv8Pl5
 nJWpEECRhHsVkkEZy9/gOJK5KLfx831kOfNgWSRyclQeNGYg2li7Rkg3IxAw9Mu2UeiT57tj6Rh
 Yh65Tz4KACgYx6Tsx7PF5To2gv7f+Fle+Kgz6Qs01e5j4fiK8P67HPWRk3pO36sdCJAdM0aiZ5C
 4GApgrUW4uORjgAT9jg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290078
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 1:29 PM, BilalAli10x wrote:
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

The patch LGTM but, for this particular change, I think a TCG unit test
would be nice to have.  I see the gitlab bug already has a .S testcase.
I believe it's worth porting that .S into a TCG riscv64/system test.


Thanks,
Daniel

> This touches the same lines as WX Chen's "target/riscv: Fix memory
> ordering for Ztso and Zalasr" v2. The changes are independent; I can
> rebase on top of that series if it goes in first.
> 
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


