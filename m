Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF28606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 13:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IQX9MmKT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NMDx94fQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc0f4-00069w-MO; Fri, 11 Dec 2026 08:27:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0ey-000698-W2
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 08:27:41 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0ew-0007Tu-Og
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 08:27:40 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pqSa904772
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:27:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7yRKTyY1ADOFMVxrkSaT5w62lbRRSE+auz1DVwPiaMM=; b=IQX9MmKTPc7pY83l
 jlK7kUp51zFfSw1JPHc/JZF8e8baNmXr068SZUdjnTobxqa1TA1MxRec4KKZ8okU
 zYQ/a6AklJ/prVGVWrhx0swfLsGx6Th5TNcI8XITVds9JdF/5mw9V+DMXoFzEuSL
 q4R5BsBDE3ab0VcUPxiXEOWwy9u36XdSzPW2J1ChgOm/F5OZwJVIhfnCRd51Zo0t
 zd7BLxiYJRP9HuUB2VNynu30qPix+7doRcr8Q+T6UPy3h0CImdqtGx4Jru2ObrV+
 6WaoD04sRpRq7tBXPnXcCrk0ajgk2ZNKmPioNH0plte/5L9umjCpQmFyvFJ5oTOM
 laPMqQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaj52-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:27:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so201166085a.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 05:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796995656; x=1797600456; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7yRKTyY1ADOFMVxrkSaT5w62lbRRSE+auz1DVwPiaMM=;
 b=NMDx94fQcvSS3QOijxg+An7i0w2z2Izr38ARDsQ5l8TE6ZqcFR42RjjyHQkoxNK8DE
 asOUwcRtsx02qYOMvs1q/7DdMZYI9GBHqo/5kNwPdHofXYACJkJ/mKPtaKY705j/Y2qO
 XlH/a5trwTvKNsiRHlpA/A+KgKUYHkHx2WNmuPS65GVon+6Do0gSMAJzH/oaXOzEj2ST
 JKUaelmwbHS3w/GfwbvDvVTCYsJrS1sbQ0PFPYj5r6vWtMmJOsNiutiNyLPhrfchvUbC
 7Rjr73/4zGYjTaGaAZqqEE+gjr6CgBl8qlxfJYqBSlcsi7Bd+8cy+1rpGzjhfwD204Ut
 zxrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995656; x=1797600456;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7yRKTyY1ADOFMVxrkSaT5w62lbRRSE+auz1DVwPiaMM=;
 b=2Oezc/lfRkX1X9dUX9YPlVNFOyCMM6FevaOMbNMsctTSXDumgIwOz/CtuCaag0ulPV
 uy8kWVf5ns8FBKEHF5L5+utYjwvt2nxQsM0/Okt8mfds6A2YHv7Em6cFh8fJc/u/yqCU
 LWisHWpdXc5vcjrN4nvBtl8uVPv8P4mtcWrEdD3QBCeL/nZz9PwlzyQxZQgr5n5anZ7u
 8Zt3YtrgA7QMuk+bUGaLScswlb1xWR75ZARyHQthtMmRa98rlgqN8EVlC++Noh64ZKGB
 7giL3yfk5lY9fSDp1Tk157mpDSnglcTqC5fmeET9ctxr/644NBENAdoTYc2vTJUiJwdR
 8wmA==
X-Gm-Message-State: APuU4Z8B7aBMy2cN4Q/uCOxJSMKV5Zizj3Kxv8KPwk9jyquOMH4iCJIG
 3mXwRXAbt3apDbqAx2AcHyxAV2UJ00mK9O5ZdkpTCA81wEm4ED9BD3F9P8NphIr6LPxZp2ARs7G
 1xUpAqts4GaCwP5b1cmmArxvr61DIpfP8x2YkTaMmxr+3DiKKECxOSoo7+w==
X-Gm-Gg: AZFdTZcOyv2LiAuk2DUlwjz9Zn80jlKdELuptsjfCRz6hUMIETQ9PfwWJw0Y+ZdP2s6
 c0XJxlB0mGvd5W8aiudwjDE0+I3vFqfGBez4aQqWGfdyxs6OECQTlMDi99VDu7w4jMObs8BOTQr
 OXJdF+EHlCj+ehYrx03Y7uqO/HlNJAgm7FnucZdaYvDpf+p0k6RGUK3OzPrmFZIX3UgOPelO6z4
 0lHQGduVv7CphvQmsqQSsme+Iy7VhkEaqYtXdEIWgOEpaz7mmRjC7TKSXspmgmUrEgKUslhPBpG
 2K1oxIuOwmHuh9omVyFxjnwpZKNzZGaeFlImO0nQx3xU1bBZqF7VO+X0mhTbKZ52ewfWKUTGVgg
 gaibiFcxQpQd7G+JA2VpwsGp+yyvqTKREk+t34q12eOgOr02VoTfVGsYD96HzXhtfA+6fK774nR
 VDuby2ctrttw==
X-Received: by 2002:a05:620a:4009:b0:93f:6c67:152d with SMTP id
 af79cd13be357-94ae6dd922fmr399768585a.38.1796995656275; 
 Fri, 11 Dec 2026 05:27:36 -0800 (PST)
X-Received: by 2002:a05:620a:4009:b0:93f:6c67:152d with SMTP id
 af79cd13be357-94ae6dd922fmr399762385a.38.1796995655594; 
 Fri, 11 Dec 2026 05:27:35 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f2e3csm237379485a.38.2026.12.11.05.27.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:27:35 -0800 (PST)
Message-ID: <036879dd-92d6-4410-817f-3ece72850eeb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:27:32 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fix RVF-only GDB FPR writes
To: Zephyr Li <fritchleybohrer@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261202093455.241264-1-fritchleybohrer@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202093455.241264-1-fritchleybohrer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX1cqDBx2rIiDJ
 xWzsknqa0fxGn5oRk7JmU/zfRsfE3FfgndaZeB+MS/677b4M0ar6thqn0zRiWJpXaB9Qh5/BZJE
 D/jDgdqBa5ZMPytwxfnAjVPfl+megy0=
X-Proofpoint-GUID: IrEc8DSI5VaQVqYeRR8DhpMJe2eA9NaJ
X-Proofpoint-ORIG-GUID: IrEc8DSI5VaQVqYeRR8DhpMJe2eA9NaJ
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bfa48 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WWe3HN8v-xbs8q0Pu_QA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXynZ9mBroGn4y
 ZjzslPiWEBOtiTPy+/1NXNeLLaX2BNipqtykgcDcfapTCYa23Xhgn/2ZWi/947hzQYoZQ5EObe6
 jN+CrOVrjiT7cIPNJjXooqwP4XSpCbhyAizcT3cW1dQYLVBif7i3eDAeGypDt6etprVE2Y3l5uU
 BToi4VsZdvqz7ZjJpT1gEHJgJqcWXZwopvAZLM8c5AfQuvrftrCDlZ338OtOQCm+HUE/YxoJwGE
 LsTJICEgxC0pTsNzzSFPUVoa0gjzegVHXQ0YpAd/XGle035mT0rgCvtFEN1M1T5SGDSKM0RXAL5
 BeVbuY5UaX/tiffm8TKXKZM/rPROLrpVCdwBMrB+F8wlpqN8qm6n+zrJOzfcLB7VWokW1D3VdUH
 6Gac+lYrN/FWFc1UAh1Dfpd7kTlpGCNUFjlMk37ehTfoIVLc1TaJb3aEkZTuBtoY798Yo5L0E06
 g0tne9jrHwgjufrt3NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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



On 12/2/2026 6:34 AM, Zephyr Li wrote:
> The RVF-only GDB register feature advertises 32-bit FPRs, but the
> write callback loads and reports eight bytes for every FPR.
> 
> Register accessors alongside their matching XML feature so their width
> also stays consistent if a guest changes misa after registration. Load
> and report four bytes for the 32-bit feature, and NaN-box the value in
> the internal FPR. Keep the full eight-byte write for the 64-bit feature.
> 
> Fixes: 5371f5cd7170 ("RISC-V: Add hooks to use the gdb xml files.")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4427
> Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/gdbstub.c | 40 +++++++++++++++++++++++++++++-----------
>   1 file changed, 29 insertions(+), 11 deletions(-)
> 
> diff --git a/target/riscv/gdbstub.c b/target/riscv/gdbstub.c
> index 50e834e367..3138bf474a 100644
> --- a/target/riscv/gdbstub.c
> +++ b/target/riscv/gdbstub.c
> @@ -109,29 +109,47 @@ int riscv_cpu_gdb_write_register(CPUState *cs, uint8_t *mem_buf, int n)
>       return regsize;
>   }
>   
> -static int riscv_gdb_get_fpu(CPUState *cs, GByteArray *buf, int n)
> +static int riscv_gdb_get_fpu32(CPUState *cs, GByteArray *buf, int n)
>   {
>       RISCVCPU *cpu = RISCV_CPU(cs);
>       CPURISCVState *env = &cpu->env;
>   
>       if (n < 32) {
> -        if (env->misa_ext & RVD) {
> -            return gdb_get_reg64(buf, env->fpr[n]);
> -        }
> -        if (env->misa_ext & RVF) {
> -            return gdb_get_reg32(buf, env->fpr[n]);
> -        }
> +        return gdb_get_reg32(buf, env->fpr[n]);
> +    }
> +    return 0;
> +}
> +
> +static int riscv_gdb_set_fpu32(CPUState *cs, uint8_t *mem_buf, int n)
> +{
> +    RISCVCPU *cpu = RISCV_CPU(cs);
> +    CPURISCVState *env = &cpu->env;
> +
> +    if (n < 32) {
> +        env->fpr[n] = nanbox_s(env, ldn(env, mem_buf, 4));
> +        return sizeof(uint32_t);
> +    }
> +    return 0;
> +}
> +
> +static int riscv_gdb_get_fpu64(CPUState *cs, GByteArray *buf, int n)
> +{
> +    RISCVCPU *cpu = RISCV_CPU(cs);
> +    CPURISCVState *env = &cpu->env;
> +
> +    if (n < 32) {
> +        return gdb_get_reg64(buf, env->fpr[n]);
>       }
>       return 0;
>   }
>   
> -static int riscv_gdb_set_fpu(CPUState *cs, uint8_t *mem_buf, int n)
> +static int riscv_gdb_set_fpu64(CPUState *cs, uint8_t *mem_buf, int n)
>   {
>       RISCVCPU *cpu = RISCV_CPU(cs);
>       CPURISCVState *env = &cpu->env;
>   
>       if (n < 32) {
> -        env->fpr[n] = ldn(env, mem_buf, 8); /* always 64-bit */
> +        env->fpr[n] = ldn(env, mem_buf, 8);
>           return sizeof(uint64_t);
>       }
>       return 0;
> @@ -348,10 +366,10 @@ void riscv_cpu_register_gdb_regs_for_features(CPUState *cs)
>       RISCVCPU *cpu = RISCV_CPU(cs);
>       CPURISCVState *env = &cpu->env;
>       if (env->misa_ext & RVD) {
> -        gdb_register_coprocessor(cs, riscv_gdb_get_fpu, riscv_gdb_set_fpu,
> +        gdb_register_coprocessor(cs, riscv_gdb_get_fpu64, riscv_gdb_set_fpu64,
>                                    gdb_find_static_feature("riscv-64bit-fpu.xml"));
>       } else if (env->misa_ext & RVF) {
> -        gdb_register_coprocessor(cs, riscv_gdb_get_fpu, riscv_gdb_set_fpu,
> +        gdb_register_coprocessor(cs, riscv_gdb_get_fpu32, riscv_gdb_set_fpu32,
>                                    gdb_find_static_feature("riscv-32bit-fpu.xml"));
>       }
>       if (cpu->cfg.ext_zve32x) {


