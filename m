Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C45606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZLgxGw1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VM4NUJkv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAwz-0008MZ-FC; Thu, 03 Dec 2026 12:50:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwu-0008Ib-Mn
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:50:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwq-0007zx-NG
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:50:26 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmKgI165223
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:50:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FjwC7lyyVwRy+Nt2vX3yArE8CddQXa1ecfcYAV1hbLQ=; b=oZLgxGw1G9RKLQNX
 cMLrZfwo4Iq6bFH76x62xv0TzQmMtWcdBHFfW9UPgP5leMM6vbiU9U51x3z0cCTx
 3qPa3OeVur8IjC8MZD9gpIrhcAFk7rKLyMBYZ7H3RwY/JAxk9Chf42L6PhuMkIKk
 WujxFAqEYFPDhyNk9+8HOA4Ke5QOvDBIeWCjpTKCHqPdzVhcTmvA7DOdZBIVpVHt
 yL+W+FagjIydQ74UKbeHnZl3+JI7VVBUXjtd7Bj1WX+U8peO4xeh+XneBrovOUaD
 IrZO02xkRrM/ZiHBu3TSswCMpiAM4gcO8P3M7usJHmUOvmKejLkB+kpyujWItIIi
 NjLdhQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9anuu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:50:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38355b03cb8so3796eec.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796320222; x=1796925022; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FjwC7lyyVwRy+Nt2vX3yArE8CddQXa1ecfcYAV1hbLQ=;
 b=VM4NUJkvxXRBBneMrpqvoeljUsu09NM7VC7VgZeMIYnTHxudYUKZ2XTyWXfVXJQiHz
 pwT7rCWfAdKzxd3v0cYdU4rXB1faJ7UA9M+Q93w7QTspQnFB/s/QSqCCBpoZZ4Xwdy9O
 eEbPKTPl1IGiHTNRN9JRaoHAhfkMFwpVCWQMtNv4RJi/kGuXXlm+nPDUWjeWWHXiX3Yv
 iy3yzb3Z2F07kSaq3OuiNF22a5re98YOhm9BJY7ZShaEe5bALbxLmmn//yPhU6HXClwA
 DXD9Wij/azB6jZT9ioDocBqsQy0ezBp73vZDNHAPJ8EontftUKLmWy0Duinvb1CsADZ2
 WPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320222; x=1796925022;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FjwC7lyyVwRy+Nt2vX3yArE8CddQXa1ecfcYAV1hbLQ=;
 b=xGJFBdBywK50rONyKlZPbuE+mQsg1uBzLoKfTOJOACyTwyShJgbFDzNOX4XhIYkJBy
 lEqQVpRAyuyf/JHuGZv0Borykxyavk49Q9bETAs+ev9oRFnlxQQk2+Wx8qzwtceCEo+H
 yDFs4n3oweKIzvOhMSQgCG/vyII4PGTSJxuy0sq3JicNF2ooDzUegTy0FwueX+hlRzkM
 gXBvUOidJBoO+JXoMuqCabFe99I/GrlVENoBZiMSHIzPOQ58XurItyO/WEp9AGUTBW5w
 Wt90/L851pccwkcamQsNk+UUW/5Dd3tDIpMT89WPEcaFDkyGk3tNYW04XpAI84l/bl8v
 sHOw==
X-Forwarded-Encrypted: i=1;
 AL+hErEvOi5nUiMi3S4ETjX3mOwCAwrVet2wOFr16iQrH9HpVf17Inihhupr6KWqQj3kuoughdp2EBhJeMDB@nongnu.org
X-Gm-Message-State: APuU4Z/3Qr9HaBWIRo2vLTKTgcCwk1ZQKXlPGUVnWEihcmQYt6cqS6bq
 481vyb8BBXY2ngeDw311j75BH9+r+JN/P09TquER9MyIYDw3Xlng2DJXfZ7q8JqqOvBzcQJoLzv
 DuTaHr8N2wNWtYFLF006HZWm1DsJWuTwHtwVFsEApQ0i9x+3Rts05VWijQg==
X-Gm-Gg: AZFdTZeuxzNC7AkJkEnwCP4g/dhZDBwULsn1UacYDm+t1J3UaX+mln+RQywilfpVScy
 WBaSNySUBLsYeV8pKqRewwxqJvKJEgURW/tr5vra7lmNNt//hqR2b6KdNVbF9cgF9JInNoGrIZK
 hzaXj06Mv66luDcJdzPCtOBl6nDUKJDYINPZM+oan/X5Q5X6GD9Z+g8bMHF3uuKxiQnK8O+dIl6
 ev3cDKpMYVoGofk/RJKr8ApJJSfIG9n02Mhuvnh5L+LnVWCgfeRm+ej7rf6FguNnDLRIFo3UgHR
 GdvMYK2/2nbqZIoSCbowLqRfC9ja9uY/RWpn936z8xpmJnelfxHTBe3zPLcLdXCC1HJJ5JgY7/D
 mX2VTw6rDnr6KiTMkbcuIGlEpqbGlfVZJtHscQrYSlEd7xTVmsUrXpzck7xx3BvfUL781UwygJI
 V6Jlx0zX8=
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id
 5a478bee46e88-38570c36e7cmr39240951eec.37.1796320221620; 
 Thu, 03 Dec 2026 09:50:21 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id
 5a478bee46e88-38570c36e7cmr39240930eec.37.1796320220986; 
 Thu, 03 Dec 2026 09:50:20 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3874af8e2b5sm3801471eec.7.2026.12.03.09.50.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:50:20 -0800 (PST)
Message-ID: <a93a0136-8658-4e5d-8bd8-4cac145aba37@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:50:16 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add RVTSO memory ordering for vector
 memory accesses
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Tao Tang <tangtao1634@phytium.com.cn>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11abde cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=zeZ2HJ45neQYnpvkYioA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: VbK1HGHWSpTN5nwcSJTSF_PzXNB0mEm-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX7mA+qh/EqFc4
 iLJDANK/tYafLaLGXMy/zbky5LKE0zmWUuCKh2gILDw82pzSEXwmxWYqe9nB/RyttMQKsqLhQzI
 glLB+qmiSMHpfjSwv+fya93C4GdfgDuOYAN84mnRtfRNcG1xXmUc3d0LKKt966lY4E3eG94cBdn
 uGnsepA2pjZZjIB5j92ZeyIPdDwzaBUgHrObqJT9hKSdkvaPfLYp3kzbOEGQAeVAj6ZVcOQhomj
 AlbssbSSDS3WhE29LaNxzorLZhI18vZkFposMQQ5lYK5000Rw2xQFpwSiaTEDOkiB6l2zLhoP+E
 pna8qPcLd0SoxngxwOez5jz9fDknwgBjiwzO3CNcBW8IWSrgsB7riMeHFrpkB5SV+qvtQfkzR8o
 rV52iAVfz6Fr+AeyFkKGarsy8GF8VS2F0NHhzywYhHb+ryRVz0OTXVSC0FhI5CwDAD068vejLjK
 Wsa6H1IPodGU5/amUcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX0Efo5xhj6HSz
 q/UCdecv797V+UVAbQiexf6QV2Bl84h0W0kg5hntEi1ph07VsxBKzCxidy/WZn52qpAG93DmsM6
 S7Abb1G4DV/023ffBT2RLUp82fIJn5Q=
X-Proofpoint-GUID: VbK1HGHWSpTN5nwcSJTSF_PzXNB0mEm-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030070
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/2026 5:11 AM, WX Chen wrote:
> The RISC-V Ztso extension provides default memory ordering of:
>      R -> R,  R -> W,  W -> W,  without W -> R,
> but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
> currently lack the ordering listed above. This may not satisfy the guest
> requirements on hosts with weak memory ordering.
> This patch adds the above ordering in these functions.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes in v2:
> - Handle ldst_index_trans, ldff_trans, ldst_whole_trans.
> - Add references to the Ztso comment in ldst_us_trans.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261121-fix-rvtso-vector-stride-v1-1-1c451042b0b5@gmail.com
> ---
>   target/riscv/tcg/insn_trans/trans_rvv.c.inc | 56 +++++++++++++++++++++++++----
>   1 file changed, 50 insertions(+), 6 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..0949884b426b7d0995c76d11c1fde9445a9dcac9 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -880,7 +880,7 @@ typedef void gen_helper_ldst_stride(TCGv_ptr, TCGv_ptr, TCGv,
>   
>   static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
>                                 uint32_t data, gen_helper_ldst_stride *fn,
> -                              DisasContext *s)
> +                              DisasContext *s, bool is_store)
>   {
>       TCGv_ptr dest, mask;
>       TCGv base, stride;
> @@ -896,10 +896,22 @@ static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
>       tcg_gen_addi_ptr(dest, tcg_env, vreg_ofs(s, vd));
>       tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>       mark_vs_dirty(s);
>   
>       fn(dest, mask, base, stride, tcg_env, desc);
>   
> +    if (!is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>       return true;
>   }
> @@ -924,7 +936,7 @@ static bool ld_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>       data = FIELD_DP32(data, VDATA, NF, a->nf);
>       data = FIELD_DP32(data, VDATA, VTA, s->vta);
>       data = FIELD_DP32(data, VDATA, VMA, s->vma);
> -    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
>   }
>   
>   static bool ld_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -958,7 +970,7 @@ static bool st_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>           return false;
>       }
>   
> -    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
>   }
>   
>   static bool st_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -981,7 +993,7 @@ typedef void gen_helper_ldst_index(TCGv_ptr, TCGv_ptr, TCGv,
>   
>   static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
>                                uint32_t data, gen_helper_ldst_index *fn,
> -                             DisasContext *s)
> +                             DisasContext *s, bool is_store)
>   {
>       TCGv_ptr dest, mask, index;
>       TCGv base;
> @@ -998,10 +1010,22 @@ static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
>       tcg_gen_addi_ptr(index, tcg_env, vreg_ofs(s, vs2));
>       tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>       mark_vs_dirty(s);
>   
>       fn(dest, mask, base, index, tcg_env, desc);
>   
> +    if (!is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>       return true;
>   }
> @@ -1045,7 +1069,7 @@ static bool ld_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>       data = FIELD_DP32(data, VDATA, NF, a->nf);
>       data = FIELD_DP32(data, VDATA, VTA, s->vta);
>       data = FIELD_DP32(data, VDATA, VMA, s->vma);
> -    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
>   }
>   
>   static bool ld_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -1098,7 +1122,7 @@ static bool st_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>       data = FIELD_DP32(data, VDATA, VM, a->vm);
>       data = FIELD_DP32(data, VDATA, LMUL, emul);
>       data = FIELD_DP32(data, VDATA, NF, a->nf);
> -    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
>   }
>   
>   static bool st_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -1135,6 +1159,14 @@ static bool ldff_trans(uint32_t vd, uint32_t rs1, uint32_t data,
>   
>       fn(dest, mask, base, tcg_env, desc);
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>   
>       /* vector unit-stride fault-only-first load may modify vl CSR */
> @@ -1193,6 +1225,14 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
>        */
>       bool use_helper_fn = !s->vstart_eq_zero;
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (!is_load && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>       if (!use_helper_fn) {
>           uint32_t size = s->cfg_ptr->vlenb * nf;
>           TCGv_i64 t8 = tcg_temp_new_i64();
> @@ -1244,6 +1284,10 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
>           fn(dest, base, tcg_env, desc);
>       }
>   
> +    if (is_load && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>       return true;
>   }
> 
> ---
> base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
> change-id: 20261121-fix-rvtso-vector-stride-39fd6f035f17
> 
> Best regards,


