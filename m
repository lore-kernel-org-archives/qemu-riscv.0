Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D841B606A31C
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 10:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CmpzCFvz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F1vydntu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xXz0o-0001Ku-B4; Mon, 30 Nov 2026 05:53:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xXz0m-0001Jc-0l
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 05:53:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xXz0k-0002B2-4h
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 05:53:31 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9UxB22283525
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 10:53:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zdLBJNQRz5WLMqMtPpfc3CMH/GYy22bOqZMqCXe+G2c=; b=CmpzCFvzPwBtekmD
 M97SspVlrIxtQpi079n21trff2rJyLtQtb8VTv0WyS6CxkCtIIbYzTX+4Y+XCFz7
 XjYJoq5pAiv+af13iClSIRbp198n7L6EoUR6DQR9/jpKs8q89V6ku2EeG7NJ7JpC
 oladATlKMRuADfPWWrn+di7ROIureTJM02Av1wGLiFVTfSkWlh16k1bk123WgTtb
 KTa1NrHsOmfQRfd0FN+lxm950APkLqSmKcGMfzihSJTpX92HgTiggqPirBj+lrwN
 jN9nqfEZvN9AVn07Mr5GMrropSh8NnfcpzkyeI56E0ofHh+F5fi/3vlSdhnDzsxt
 xfg0fA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrkka-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 10:53:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-537548d4bc0so235699851cf.2
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 02:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796036006; x=1796640806; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zdLBJNQRz5WLMqMtPpfc3CMH/GYy22bOqZMqCXe+G2c=;
 b=F1vydntuCXO9t2WUIG7haiqQ4/n1A4uhrwkB1ZbwVq6ELkLzBQ2VpSR9gEtYhEVGn9
 K4zyu89IlUgcAefJCdyldelBqTZ1luJylABH9lZp0wJ4uf/XfeaLfJAaCCybSXXaJsti
 dhSR/cNFia+RNDFk3v+laEELP40VoWzxyjjqa2MiBqJXstxcEVn8Hk8HX+Elc4RCimi3
 6hRc9ByAx/1OD396iT7RYo5H4EKDVDwT2L+Tfo+sFXSiepT5b5p2aiOg8T7fNKxaeSEE
 N873TXHWqLmyOpjXgbUa54EwxdlMa7RDCDs00U+ubHA6a8KpyVivexL1b4qmTfOX7kKa
 lCKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036006; x=1796640806;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zdLBJNQRz5WLMqMtPpfc3CMH/GYy22bOqZMqCXe+G2c=;
 b=HvYrXUcUNUw9GnZzIQC5qGqK8m03XS6iVnAwJUKNZN+VpEhqez8wzF1ymPHAwAYYHI
 eVy3BNIYp7DJ9NjdVu8iJtObe8b6Wn4qJe+PemTF3zzmSi9rcK5p2/iv+YC89vMrl+tE
 Fwp5Ie/uKny7B4yBTQDgZe4+pb81/2ran9c4QxITBzpjQuDZxsRKNLzsFkB1tHgPxJWn
 /t3Om62gxZPbUZ/CqRzY+XnKnpAO1iM6BhKIKDeXiAaqr4gD5ghWRRF3paiNdEKgbwhw
 RoVu/jSIOf+AmQ8u3cRUuQz2/aWbJaqLqqU7BrfYSziCMkdU6GesR0wq+qsjAcPW9Fsf
 mMNw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5tDOYYbfSE9yH/ExsLtNhazVXvC22jKAUvM455IStlLVU4TS1blprlIOi0AX6dZUKfeKFHjn/DrdS@nongnu.org
X-Gm-Message-State: APuU4Z9GGvf6fK7esRk0Ah7gOFdb5An3lfrM2EtO/pU7vG3T3bGp5+44
 ySb7nKijiteHGbCdnLujYGU0OxUMKJDGFsWQ5SWA6jf1WE3Hf+ARTvshfEPp3Nkp+hb5+loBRM8
 pYbICGHUbgqC0wx2wLaRbztD7bc0WnguoKkCi32BToJpqmLZoebA97MvElQ==
X-Gm-Gg: AZFdTZew8KQr0XzYnbg9Qdfx1kpBDYXyEUjxpojLo0yU/WDZkcCMddE3OkPvA8Uwjdn
 PFQlTqF3T+KhpzVpIwhIBQvi6F9Ejzgch1yuf7qk8QrF8wLYOOW0dlthgu2p/hcbw9bx65ACT1p
 ujSJbsfHDV8MkYAfxOFFU1fq7/sxz09mBKAGlWVsruluwEpThnZwzdUTO/9+0KT5+obgyhJtSNk
 gkcQDj2mym07Z6yZ9aQIBItGNxkfRBc383nzjopVjgfAyS9w9WKa1Mbr4SlxpgHYV8SOqNJoBKk
 8cehWiUH4jhPTl8YVGFG3SdY+WRmEBPlHGF8uAJQkrcO8Xmj6371Z2bhZx0X6EXR7gWqUV8uxpK
 2EpMezqnKxBSBWzrtso9j8cfQljLvhoHrmPb0CzXCgAVR1PNPXrF9gm2NHcCmuM0oeX17x/pD4n
 WofN41i/0HsQ==
X-Received: by 2002:ac8:5d8a:0:b0:55d:591b:ed78 with SMTP id
 d75a77b69052e-55d76aa704emr607813311cf.55.1796036005993; 
 Mon, 30 Nov 2026 02:53:25 -0800 (PST)
X-Received: by 2002:ac8:5d8a:0:b0:55d:591b:ed78 with SMTP id
 d75a77b69052e-55d76aa704emr607813061cf.55.1796036005503; 
 Mon, 30 Nov 2026 02:53:25 -0800 (PST)
Received: from [192.168.68.105] ([187.101.184.216])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7882e32dsm282431611cf.13.2026.11.30.02.53.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 02:53:25 -0800 (PST)
Message-ID: <2a28315d-2a39-4e52-9993-852ce3a13ae8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:53:21 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: Fix mnepc alignment for Smrnmi
To: Samarth Sarda <samarthsarda@utexas.edu>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
References: <20261128191946.5054-1-samarthsarda@utexas.edu>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261128191946.5054-1-samarthsarda@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d55a7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=oV8YuB1CG/W4MzZqpn4HVQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=DNZ4LJqvwjYC7R0tHR0A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: kLb_8Oo7jHOeM1_3n3F0N6cr7-M5GbSa
X-Proofpoint-ORIG-GUID: kLb_8Oo7jHOeM1_3n3F0N6cr7-M5GbSa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX+GhVjHTC5aTs
 bvw2vDQyFB2OQmsW7o3m0ce6jJWC6ilYt9ocE7S72eImmMNIstOvSNaFK6S0wHoEAeZrUJGJ3pt
 8NrT9qeJoHjn8cEMFgJfoXO74l5MKuo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfXw7KJpdvrSXOZ
 75tWJGeWmTaGC9sP6OhioBOZksRTJ93q2fZ8KbRqk/CCUoL4hDUIvDhUHMSviweJWLVFKgdWjBH
 vDWEnsR1WfJnw4tT0sNpIZ8QZ7ty2QuSSaoHPS/dQZlxHsI78sdjS/9nLX58zLH3NHwo1a/abOV
 bqrhDRpa3OWOLC+2EKQg5X7wo9pH64W9tsxoNgo4VNRdFMZAuw+P8YfI1iXvmm/yw0ORBVjdou9
 dyMiPBlSddNEbu/Um51CpKlavrHvFWfe5DkgjctEALfVngztQKCmGpH+5OAfc1srQtvbXMmD53V
 k/Xf7Ut2kv4GX5KDijhvKTKm7QcJSxIlCyt9SsoUSYfnMfRDxf0yC4vbNmoFno5d5XmDxOfumGM
 cjI4yXPyE5gIZGFR4huBq3bWh38NProbHU7xGvZq56Cg8IgSVdek75nFu7BFwceTZ/Kh22oP2D3
 t4Lf34yDM18p7UmuC3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300043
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/2026 4:19 PM, Samarth Sarda wrote:
> When the RISC-V C extension is enabled, instructions may only need
> to be 16-bit aligned. Some RISC-V implementations allow software to
> dynamically enable/disable the extension through misa.C. That means
> IALIGN can change while the CPU is running. When switching between
> IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
> when IALIGN=32. However, bit 1 must appear as zero when read under
> IALIGN=32. The same masking applies to the implicit read performed
> by MNRET.
> 
> Bit 1 of mnepc is being cleared permanently when IALIGN=32.
> 
> Our fix preserves bit 1 of mnepc if IALIGN is switchable
> regardless of the current IALIGN value.
> 
> Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   Changes since v1: Added a Resolves tag in the commit message in
>   place of our incomplete Reported-by tag line
> 
>   target/riscv/tcg/csr.c       | 11 +++++++++--
>   target/riscv/tcg/op_helper.c |  2 +-
>   2 files changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..bd395a129d 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5752,14 +5752,21 @@ static RISCVException write_mnscratch(CPURISCVState *env, int csrno,
>   static RISCVException read_mnepc(CPURISCVState *env, int csrno,
>                                    target_ulong *val)
>   {
> -    *val = env->mnepc;
> +    *val = env->mnepc & get_xepc_mask(env);
>       return RISCV_EXCP_NONE;
>   }
>   
>   static RISCVException write_mnepc(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
> -    env->mnepc = val;
> +    target_ulong mask = get_xepc_mask(env);
> +
> +    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
> +    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
> +        mask = ~(target_ulong)1;
> +    }
> +
> +    env->mnepc = val & mask;
>       return RISCV_EXCP_NONE;
>   }
>   
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index f9c79fe6b9..001241cea1 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -543,7 +543,7 @@ void HELPER(sdext_ebreak)(CPURISCVState *env, target_ulong pc)
>   
>   target_ulong HELPER(mnret)(CPURISCVState *env)
>   {
> -    target_ulong retpc = env->mnepc;
> +    target_ulong retpc = env->mnepc & get_xepc_mask(env);
>       privilege_mode_t prev_priv = get_field(env->mnstatus, MNSTATUS_MNPP);
>       bool prev_virt;
>       uintptr_t ra = GETPC();


