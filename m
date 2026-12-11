Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C855606A33F
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W0+oviiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOnaDNsf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc17w-0007ED-GM; Fri, 11 Dec 2026 08:57:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17r-0006vM-4K
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 08:57:31 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17o-000808-T5
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 08:57:30 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pHVI1474265
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YXCR0/FyMybGa9Sw5HVwUDHoUOyDqBrr7dt07CCvSDI=; b=W0+oviiQlMTsIoFm
 2GEKxXRDPiQotgNQD3cVGwr0k85KDaEsvyvw3tVtQ1waDTShGPowPBmzD06uQLJs
 G8wEA37ES2Vm0v1SrLCKZ5tBs1dxNCXVRtYutpTS6X0wyK+M9pIoH/6ji2jM4lRq
 FqDfpB0Pm0PuDOIIEelbR9AaXJMued96rWnTTu2D1KbiAYxZwwipEw84QjSR18i1
 1+MN2KG1F69Qrt+mjZS7z+qx1sZDPZAwIXHQ7QR/9D8KJNzuJO1CemqyISIxAqO5
 muxDYOpCplrSZ4tEvKJbpSjIEoKO8EPTmqtVa0LJ4dOY8VS5cKR4Fl48SG8OOXU4
 Cp7Z9g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1geh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:57:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f5844e383so135741585a.1
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 05:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997446; x=1797602246; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YXCR0/FyMybGa9Sw5HVwUDHoUOyDqBrr7dt07CCvSDI=;
 b=QOnaDNsfm4tZRUiEytLQ4To1dNyq51UqX1uvtX0US1SFmQr6+o3v/nC+76GimjZOhv
 5I/xJNhgf2x2aXBEvMkYTJgi/jZnJPSO6mSIrywwolm3wJhrl6PFsglMiNzRcxKbH/3m
 joZBw6eC382EhezwBotVr7pk8cHybc/91KEZio2xPI789uvkm5OCt3PxEB8nSRH2M6Eb
 VhP6ksQ5T9gJief8cdM36J9zu81efFSlKMo7TqNAyikFmSorOI3HaKd/TstAmwX9dsBk
 8yAeaNsqBGLUsH3ZAy8+Sl4WJM59+P1dKb4GoB1CKIcTTYw2rZdJLAKFEMIn2h2srS3E
 1mMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997446; x=1797602246;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YXCR0/FyMybGa9Sw5HVwUDHoUOyDqBrr7dt07CCvSDI=;
 b=XyOWO5Bks2OSSumrvP88swhmZh4e40JLmZpuc80OaGPwuncIHJUmj9v5V1xNeMAzNq
 aKFIJiEMsSXFVO8/11RZawiQ9NRTM9iFAS0zHyaG5MdMiWeAtZ7XgDcNN51Tx73rM3e/
 I15gP+QbejxT3yvHXidu1wVMfTLeaG9JmKNPrg9jrAwdKaIfORgUp8OKWOuIyLRUQ2Yx
 6c5k6zvK/OeuFcZLt+BTfDC6f9XW0d5EGe0tjrqUvzT+2J2LzxSxutNq+zCcHHjHcEFH
 YS0ZD6PyJ8OLLu4hI+xhNsQg4ciF8vna4Vl2+6dmjVf3nvpBDxmjU7I4bX69YN0sCNwK
 8HYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIBoARdUr1GJRQIxYaRjKyXo8et576FyWs/RWdQ87vsPBKxqc/tBBECCbQGdi6zuoQJUz5j+rJ9Qlq@nongnu.org
X-Gm-Message-State: APuU4Z//SR6QW4/N/qw4K2bJeDSM0LZMnaaM0KX8+ggcyU3YGUFFNXwn
 COGPWEqN/u1PP3AoYoJzRe3Gm4ZWz+6t7Ws86uiJ8AtOf0ICKZE4WPly2w5shws++icXDJtNRmh
 WA+wPTXd/biYlTLJxnmrQ8lbnpDlTs9NtE6sJkYgYZkWAK3Q/hz87sel9Qg==
X-Gm-Gg: AZFdTZeqcNPGPpp+DzoZUmfKTOZ82YHS7icTkfgVzEFEvHHhXL51DEfNEeG2uc2vK9z
 YukBFgmgdnuxwbN9GwXM1ROEQpcV58S8YtE1+9IWVYJkPZnIBO5WbfdlKBKJtpjox2jUp9NFWhP
 3KYiefjmozgNz8n73g2H+Koq/MriRVYYq/xfr9+LZ0JcXeOxPUiK1AghRvXAH9taTGAex9c2E/B
 3/6PZiavVropagEaE8ncPmotpvtDX8PTMMYdQStN4xpdRbMrcieCMsq8EGLUUnSHUhvc5Fd8x+D
 v3ionwt+2ba9lv6qx/SOsOS074RMYxsJfSG6Ee/3XabqW3fFUvLYO6VY7j2XzmMhbq8DxBECYcw
 aP0KrfeicvqZRbocHBWLW/wcRfPvo6aV9HULkHTqTf5OO+lk6BGQPLy4PWI/FFZ2rO5zF9nIU93
 XM8sKwM00hxg==
X-Received: by 2002:a05:620a:4143:b0:949:bbc8:4965 with SMTP id
 af79cd13be357-94ae6dc07fdmr380514485a.60.1796997446120; 
 Fri, 11 Dec 2026 05:57:26 -0800 (PST)
X-Received: by 2002:a05:620a:4143:b0:949:bbc8:4965 with SMTP id
 af79cd13be357-94ae6dc07fdmr380511485a.60.1796997445640; 
 Fri, 11 Dec 2026 05:57:25 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c01bf4sm242163885a.22.2026.12.11.05.57.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:57:24 -0800 (PST)
Message-ID: <ae2ccae5-f6ef-4932-98c1-ed714d285d76@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:57:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] target/riscv: Use GVEC for vmacc.vv and vnmsac.vv
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
 <20261203-optim-rvv_gvec-v1-3-062bda6c3495@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203-optim-rvv_gvec-v1-3-062bda6c3495@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX0PdzkpQf3qiA
 iD6DHZkfdju69C83Ga/k2nG5XgSltZGqGA3RIj136PDIWns6AKPU/RsnLdw2i3y09a8ECY/YmV4
 t0qtEeK1KXRBkeXl7nubo705pvo0XPo=
X-Proofpoint-ORIG-GUID: jtJTEs50uLhe2D_wdfW8FpxeczB8RoUW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX3MIc279luOTi
 TzSpFmupl2VwVnTmfreFwAWmrR9Pp42F7KssLAmotf+HDlbMnvCqtlV7E/q1coQhPa46P1PG3y1
 uh+HZWuiqco0p950mUaTgIMyKS6s4KDhmsFez9jeXTIM3F0AtZ+Z1x7VVODKTEO+93/ZoDHjGzL
 5xLmeJu3s7wFgUs6OTMK+BiTeifNY6ZTel43H+5aExnstYhmV2Vq4E0sWAB5gAxYoG3yx0LAOby
 0W0tc0/HYn0Ii3Q+znPQOHZ50O+XPQXqhHuyUJxACcRylj1JmlnBiINeGsZI6y3Xed+mTtWH7ZF
 KN83to1ojMZmS8JPaNaVVMJ1FzLUWbcO56XxwUP9mYnWMlaz8jeU8tc4aBpRRVUlUBnI009T6l6
 gJjd9OwGc2GvWx3PvOOaSJnHERsQ24B8JKj/dxo5IYUlSEg4dPqu2rlPti+KKgLBBW5bvZ0r5Kf
 BLdN8fkPviU5Gr6y1lA==
X-Proofpoint-GUID: jtJTEs50uLhe2D_wdfW8FpxeczB8RoUW
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0147 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=COV4iCLI_SFh_xoTTDEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 2:59 AM, WX Chen wrote:
> Add GVEC inline expansion and helpers for vmacc.vv and vnmsac.vv.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/helper.h                       |   8 ++
>   target/riscv/tcg/insn_trans/trans_rvv.c.inc | 115 +++++++++++++++++++++++++++-
>   target/riscv/tcg/vector_helper.c            |  10 +++
>   3 files changed, 131 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/helper.h b/target/riscv/helper.h
> index dea63603842ba7d2847ac47f6887634bdd90619f..83849618854520d60b16fe00b8b2b465e6aee814 100644
> --- a/target/riscv/helper.h
> +++ b/target/riscv/helper.h
> @@ -597,10 +597,18 @@ DEF_HELPER_6(vmacc_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>   DEF_HELPER_6(vnmsac_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsac_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsac_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsac_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>   DEF_HELPER_6(vmadd_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 5a4906b83d6d700e9f5f4f1cd6644705e5f6a081..afddccb8907665a01a98fd9b6e290d0cf0fc9f08 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -2125,13 +2125,124 @@ GEN_OPIVX_WIDEN_TRANS(vwmulu_vx, opivx_widen_check)
>   GEN_OPIVX_WIDEN_TRANS(vwmulsu_vx, opivx_widen_check)
>   
>   /* Vector Single-Width Integer Multiply-Add Instructions */
> -GEN_OPIVV_TRANS(vmacc_vv, opivv_check)
> -GEN_OPIVV_TRANS(vnmsac_vv, opivv_check)
>   GEN_OPIVX_TRANS(vmacc_vx, opivx_check)
>   GEN_OPIVX_TRANS(vnmsac_vx, opivx_check)
>   GEN_OPIVX_TRANS(vmadd_vx, opivx_check)
>   GEN_OPIVX_TRANS(vnmsub_vx, opivx_check)
>   
> +static void gen_vmacc_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
> +{
> +    tcg_gen_mul_vec(vece, a, a, b);
> +    tcg_gen_add_vec(vece, d, d, a);
> +}
> +
> +static void gen_vmacc_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
> +{
> +    tcg_gen_mul_i32(a, a, b);
> +    tcg_gen_add_i32(d, d, a);
> +}
> +
> +static void gen_vmacc_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
> +{
> +    tcg_gen_mul_i64(a, a, b);
> +    tcg_gen_add_i64(d, d, a);
> +}
> +
> +static void gen_vnmsac_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
> +{
> +    tcg_gen_mul_vec(vece, a, a, b);
> +    tcg_gen_sub_vec(vece, d, d, a);
> +}
> +
> +static void gen_vnmsac_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
> +{
> +    tcg_gen_mul_i32(a, a, b);
> +    tcg_gen_sub_i32(d, d, a);
> +}
> +
> +static void gen_vnmsac_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
> +{
> +    tcg_gen_mul_i64(a, a, b);
> +    tcg_gen_sub_i64(d, d, a);
> +}
> +
> +static void tcg_gen_gvec_vmacc_vv(unsigned vece, uint32_t dofs,
> +                                  uint32_t aofs, uint32_t bofs,
> +                                  uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const TCGOpcode vecop_list[] = {
> +        INDEX_op_mul_vec, INDEX_op_add_vec, 0
> +    };
> +    static const GVecGen3 vmacc_op[4] = {
> +        { .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc8,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_8 },
> +        { .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc16,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_16 },
> +        { .fni4 = gen_vmacc_i32,
> +          .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc32,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_32 },
> +        { .fni8 = gen_vmacc_i64,
> +          .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc64,
> +          .load_dest = true,
> +          .prefer_i64 = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_64 },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vmacc_op[vece]);
> +}
> +
> +static void tcg_gen_gvec_vnmsac_vv(unsigned vece, uint32_t dofs,
> +                                   uint32_t aofs, uint32_t bofs,
> +                                   uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const TCGOpcode vecop_list[] = {
> +        INDEX_op_mul_vec, INDEX_op_sub_vec, 0
> +    };
> +    static const GVecGen3 vnmsac_op[4] = {
> +        { .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac8,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_8 },
> +        { .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac16,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_16 },
> +        { .fni4 = gen_vnmsac_i32,
> +          .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac32,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_32 },
> +        { .fni8 = gen_vnmsac_i64,
> +          .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac64,
> +          .load_dest = true,
> +          .prefer_i64 = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_64 },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vnmsac_op[vece]);
> +}
> +
> +GEN_OPIVV_GVEC_TRANS(vmacc_vv, vmacc_vv)
> +GEN_OPIVV_GVEC_TRANS(vnmsac_vv, vnmsac_vv)
> +
>   static void gen_vmadd_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
>   {
>       tcg_gen_mul_vec(vece, b, b, d);
> diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> index bfef44a70534bca8a8087bf4fbcea721198b79b0..8897b63c5044cb48822d8bf342cadca09acf4134 100644
> --- a/target/riscv/tcg/vector_helper.c
> +++ b/target/riscv/tcg/vector_helper.c
> @@ -2062,6 +2062,16 @@ GEN_VEXT_VV(vnmsub_vv_h, 2)
>   GEN_VEXT_VV(vnmsub_vv_w, 4)
>   GEN_VEXT_VV(vnmsub_vv_d, 8)
>   
> +GEN_VEC_OPIVV3(vec_vmacc8, uint8_t, uint32_t, DO_MACC)
> +GEN_VEC_OPIVV3(vec_vmacc16, uint16_t, uint32_t, DO_MACC)
> +GEN_VEC_OPIVV3(vec_vmacc32, uint32_t, uint32_t, DO_MACC)
> +GEN_VEC_OPIVV3(vec_vmacc64, uint64_t, uint64_t, DO_MACC)
> +
> +GEN_VEC_OPIVV3(vec_vnmsac8, uint8_t, uint32_t, DO_NMSAC)
> +GEN_VEC_OPIVV3(vec_vnmsac16, uint16_t, uint32_t, DO_NMSAC)
> +GEN_VEC_OPIVV3(vec_vnmsac32, uint32_t, uint32_t, DO_NMSAC)
> +GEN_VEC_OPIVV3(vec_vnmsac64, uint64_t, uint64_t, DO_NMSAC)
> +
>   GEN_VEC_OPIVV3(vec_vmadd8, uint8_t, uint32_t, DO_MADD)
>   GEN_VEC_OPIVV3(vec_vmadd16, uint16_t, uint32_t, DO_MADD)
>   GEN_VEC_OPIVV3(vec_vmadd32, uint32_t, uint32_t, DO_MADD)
> 


