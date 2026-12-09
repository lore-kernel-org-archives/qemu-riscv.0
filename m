Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDF5606A336
	for <qemu-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 14:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlBISZ2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKzHfQIj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbIcD-00065u-Mr; Wed, 09 Dec 2026 09:25:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbIc6-00065H-PS
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 09:25:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbIc4-0002bV-65
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 09:25:46 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASG6d1863736
 for <qemu-riscv@nongnu.org>; Wed, 9 Dec 2026 14:25:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 M7GGgOF4KoME8Lm7rTfhAOD2LavZ7tHhN9GVeofOisc=; b=UlBISZ2DPOtM5lcE
 oIdL1Y8qdUDGwFI5WR1AXf7UGYkNa9lzXv5B5yh7rcRi0HoTta8VEw4FpK8Cj621
 xy+F/1kv6WUvTCrA+M+tTboGwZSTMLijXbBmceQqqq7m04UZz2afEv8m9DtOw1DL
 QCk2PrrJBSPwE/RC92LidZKK0+Ve6UFto9UfFyLqMCzAWqeEdYvhMC1Kyaob7feR
 fd/s4G4YmcRZxSVLEWPhDgyZYNhsPak9SmiShBV/psxm5E48+PM9JVyc844SfBOK
 b2gOXgDgnmHikB9cCu6Jv98Cs4uKg8737fC6I4X+rpIM3qG8XzJkusR0RXmYx3o2
 qsTMKA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererby2d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 14:25:41 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so1764384b3a.1
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 06:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796826341; x=1797431141; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M7GGgOF4KoME8Lm7rTfhAOD2LavZ7tHhN9GVeofOisc=;
 b=MKzHfQIjYVf/eNGQxf98V3FGEUygEOQTo/YR+FT3qTzvy5O489AbnYKSYy1sSZbGMB
 XTcJVCpOHV0RufOAMbJle8hXsFfiswhgbPEPbF1VSvxrU7CHtBTxLkUuhpTbD1HWhYYT
 W6AzUE9pfOjHs1KtIUT2G6xwBZIFTHTfu1aXEKUArU3fBeHCRllSAnS9Eb5Wj38yr1q8
 1Q6sc+fdCWpYqSVP8s+xdysfM94hSnGZe1CinTLB8OMfjDwo0kFHifZIpfG8ngN5jZ7+
 2jxCXnsR76RcaDfLUEgdevGUaG20es7wcasoM6XTtryuzz50pWFO80qzWzawo8k4o+yb
 /ARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796826341; x=1797431141;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M7GGgOF4KoME8Lm7rTfhAOD2LavZ7tHhN9GVeofOisc=;
 b=HX3FvOgnaP9Qjj382zo3yORQQldQlUoxTkmx8KZmr0m7Br/j/U7c+DDy1raJnY814b
 k2t+NlfiXVELjTPVpAF/9tbJ5DrsuKUH3mBN6I05C9bZQDWk0GuYbwFeLw63Ec77Pp0g
 71seSTSHidMyE5J4mfIBi1XjpPXDggwan3Cij9nrsTWrgiq/iwO11FqgHQ/OC+bJIVnU
 gfVHo2+aBuMgiSOP2nJwqJLciv7MzJqFw66QRJCKfdqpwjX/7SHpE6xqc6qZqmPgJgJg
 fFE4b6v+tG00rTs4U9XrJjqJjz6bxc1KmO7RWaHO44Y3uj3zrG/u0YR2hzKnCGnssHc+
 QYgg==
X-Gm-Message-State: AB4q+uENYNodKoFbL5xiPRyzfxUNXMhiICckXbiVS9+nCuJCCihwD8wr
 Z9gn831N3lgc9jH73+JlOfPwzvx/P7/VCOhF7/mNXQOnvnaCnCLdwOAnMUdzL7abD5whmuvLKqx
 zDf458QXotHr8BrpPhNKaRiPx4PSDlZ5rLHWh7vmR6BUMuhH96vasJfB5gg==
X-Gm-Gg: AZFdTZcvjZA79qR9jqeEDtZbpR8uxH2mRNUBiwKzZCge2j9j49eWseN62N4gQIe28cy
 Cs4rlQisxmDM4bvBkGNig1wspuaZQ+m2W1pQiq9tjZAnHRNq76T3A8JPmSEl9xRGANOhP2gUiH8
 cBg88laSJgPCQWqYO00EVcSPi2u5A23KiYS4Qf1EqG9p6nejCN+5Gi2qofQwmEJVf+l6n6//+kg
 ntza9yAgcFzz2YtaN7BjcRaBSrbFdsbe5oaemcno4vLMzO8fA3cVVo6zjQNv4VpdWJjTPc9US0U
 pxlyqq0y1WjBHCp1oGG9CCktz818AO6PNK+rRRW9LEk7/ZXTZUSyiPCmiOf925tzbxaJwUIVKqR
 4M+0muKEohukORkdiuT2Idw7VDnJPFNCmnvZsV7RWZ/GzuZeQOh5JMLBCHyjp7nSrmZIKxM30rx
 dSooIdpv+x
X-Received: by 2002:a05:6a00:9086:b0:8e3:b0d:5808 with SMTP id
 d2e1a72fcca58-8e4fb5c0d75mr3368845b3a.4.1796826340955; 
 Wed, 09 Dec 2026 06:25:40 -0800 (PST)
X-Received: by 2002:a05:6a00:9086:b0:8e3:b0d:5808 with SMTP id
 d2e1a72fcca58-8e4fb5c0d75mr3368790b3a.4.1796826340302; 
 Wed, 09 Dec 2026 06:25:40 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc86859esm1821828b3a.48.2026.12.09.06.25.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:25:39 -0800 (PST)
Message-ID: <773b6b1e-5175-479b-beb2-a5cd6677e3d5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:25:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/5] target/riscv: require read permission for HLVX
 accesses
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, christoph.muellner@vrull.eu
References: <20261014162930.251-1-wangyang25@otcaix.iscas.ac.cn>
 <20261014162930.251-4-wangyang25@otcaix.iscas.ac.cn>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261014162930.251-4-wangyang25@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX5H1vl71OB4U5
 bhOJFOjEjt8yT5+8WsBEcvPbv7iO7rjeLlAH4MHooRcMCNi3P/dfyZ5rOnVkIZ5sCcLzokPNyg9
 mpnEfyG5Rf5ldckNVfgYOAPSVgODeQDDLOFoyOJcsrXZbMS9DkDwjyd3iFSHB2QFWUToENJOyzG
 dEa10HurLuLkqoJYYTj3g48LmdIBBvtqpxpN6f3GqozRzYkiedwnW/9N/ZBaVgiVXtXUJayf3XG
 f0NH9xKx0lHTRbFWjrjxjG8WMscojDRYOvlD8FUdEVd1CS3N8DKbBHMgIkaVKfJ0aEjINMUwsYz
 oE8Edx4mJ0rl6VVw+bFjYBeKh6daEd8q9n5AiSWRYTHQCiL4FdE7Rt/0/pNolgI/90HGhfyIaIm
 BMrRwoUAyOn1DPoSD9zSEJvLFtXv2dOfpk4K65MQNiXsTBVh1Koz4adVby5GCR1VcFBFwKDc4Mr
 RCflqWjK/nOOgIMfTAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX6OWhGCzVTRi/
 YQ5qwQog70wyHuvzqkTEO0IgIV7eu/KDMkliIHNWZJbRUXp3A2HYsCm0IB1GF8HZWGuc2ij0F5J
 W4GuqD4dGzhzM6+n4im5H+rb/1Pnq/I=
X-Proofpoint-ORIG-GUID: AYpd979s0NnWYWkhLKl10VlYT_2QCzD7
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1964e5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=UUCCqBSPgqXJescDracA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: AYpd979s0NnWYWkhLKl10VlYT_2QCzD7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054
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

Hi,

On 10/14/2026 1:29 PM, wangyang wrote:
> HLVX address translation uses execute permission, but the final PMP
> check on the supervisor physical address must also require read
> permission. Carry the HLVX operation through the MMU index and include
> PMP_READ in the final check so execute-only pages fault.
> 
> Tested: RV32 system-mode RWX, HLV, and HLVX.WU PMP test cases.
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4414

I was bug hunting in Gitlab and I am happy to say that this patch also fixes:

https://gitlab.com/qemu-project/qemu/-/work_items/4595

So please add a second "Resolves:" tag with 4595 too.  We have a two
for one fix here.  Nice job!


Thanks,
Daniel

> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
>   target/riscv/internals.h      |  6 ++++++
>   target/riscv/tcg/cpu_helper.c | 24 ++++++++++++++++--------
>   target/riscv/tcg/op_helper.c  | 11 +++++------
>   3 files changed, 27 insertions(+), 14 deletions(-)
> 
> diff --git a/target/riscv/internals.h b/target/riscv/internals.h
> index 5d84e4de96..832c6406bc 100644
> --- a/target/riscv/internals.h
> +++ b/target/riscv/internals.h
> @@ -42,6 +42,7 @@
>   #define MMUIdx_M            3
>   #define MMU_2STAGE_BIT      (1 << 2)
>   #define MMU_IDX_SS_WRITE    (1 << 3)
> +#define MMU_IDX_HLVX        (1 << 4)
>   
>   static inline privilege_mode_t mmuidx_priv(int mmu_idx)
>   {
> @@ -62,6 +63,11 @@ static inline bool mmuidx_2stage(int mmu_idx)
>       return mmu_idx & MMU_2STAGE_BIT;
>   }
>   
> +static inline bool mmuidx_hlvx(int mmu_idx)
> +{
> +    return mmu_idx & MMU_IDX_HLVX;
> +}
> +
>   /*
>    * Return the endianness for the current privilege
>    * level, based on the MSTATUS MBE/SBE/UBE bits.
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 07d9222652..ad41de9d06 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -905,6 +905,7 @@ void riscv_cpu_set_mode(CPURISCVState *env, privilege_mode_t newpriv,
>    */
>   static int get_physical_address_pmp(CPURISCVState *env, int *prot, hwaddr addr,
>                                       int size, MMUAccessType access_type,
> +                                    pmp_priv_t extra_privs,
>                                       privilege_mode_t mode)
>   {
>       pmp_priv_t pmp_priv;
> @@ -915,7 +916,8 @@ static int get_physical_address_pmp(CPURISCVState *env, int *prot, hwaddr addr,
>           return TRANSLATE_SUCCESS;
>       }
>   
> -    pmp_has_privs = pmp_hart_has_privs(env, addr, size, 1 << access_type,
> +    pmp_has_privs = pmp_hart_has_privs(env, addr, size,
> +                                       (1 << access_type) | extra_privs,
>                                          &pmp_priv, mode);
>       if (!pmp_has_privs) {
>           *prot = 0;
> @@ -1177,7 +1179,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>           int pmp_prot;
>           int pmp_ret = get_physical_address_pmp(env, &pmp_prot, pte_addr,
>                                                  sxlen_bytes,
> -                                               MMU_DATA_LOAD, PRV_S);
> +                                               MMU_DATA_LOAD, 0, PRV_S);
>           if (pmp_ret != TRANSLATE_SUCCESS) {
>               return TRANSLATE_PMP_FAIL;
>           }
> @@ -1425,7 +1427,8 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>           }
>   
>           pmp_ret = get_physical_address_pmp(env, &pmp_prot, pte_addr,
> -                                           sxlen_bytes, MMU_DATA_STORE, PRV_S);
> +                                           sxlen_bytes, MMU_DATA_STORE, 0,
> +                                           PRV_S);
>           if (pmp_ret != TRANSLATE_SUCCESS) {
>               return TRANSLATE_PMP_FAIL;
>           }
> @@ -1711,7 +1714,9 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>               if (ret == TRANSLATE_SUCCESS) {
>                   ret = get_physical_address_pmp(env, &prot_pmp, pa,
> -                                               size, access_type, mode);
> +                                               size, access_type,
> +                                               mmuidx_hlvx(mmu_idx) ?
> +                                               PMP_READ : 0, mode);
>                   tlb_size = pmp_get_tlb_size(env, pa);
>   
>                   qemu_log_mask(CPU_LOG_MMU,
> @@ -1746,7 +1751,9 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>           if (ret == TRANSLATE_SUCCESS) {
>               ret = get_physical_address_pmp(env, &prot_pmp, pa,
> -                                           size, access_type, mode);
> +                                           size, access_type,
> +                                           mmuidx_hlvx(mmu_idx) ?
> +                                           PMP_READ : 0, mode);
>               tlb_size = pmp_get_tlb_size(env, pa);
>   
>               qemu_log_mask(CPU_LOG_MMU,
> @@ -1786,9 +1793,10 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           cpu_check_watchpoint(cs, address, size, MEMTXATTRS_UNSPECIFIED,
>                                wp_access, retaddr);
>   
> -        raise_mmu_exception(env, address, access_type, pmp_pma_violation,
> -                            first_stage_error, two_stage_lookup,
> -                            two_stage_indirect_error);
> +        raise_mmu_exception(env, address,
> +                            mmuidx_hlvx(mmu_idx) ? MMU_DATA_LOAD : access_type,
> +                            pmp_pma_violation, first_stage_error,
> +                            two_stage_lookup, two_stage_indirect_error);
>           cpu_loop_exit_restore(cs, retaddr);
>       }
>   
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index 3e94005d2b..060d97ee9c 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -650,7 +650,7 @@ static int check_access_hlsv(CPURISCVState *env, bool x, uintptr_t ra)
>       if (!x && mode == PRV_S && get_field(env->vsstatus, MSTATUS_SUM)) {
>           mode = MMUIdx_S_SUM;
>       }
> -    return mode | MMU_2STAGE_BIT;
> +    return mode | MMU_2STAGE_BIT | (x ? MMU_IDX_HLVX : 0);
>   }
>   
>   target_ulong helper_hyp_hlv_bu(CPURISCVState *env, target_ulong addr)
> @@ -726,11 +726,10 @@ void helper_hyp_hsv_d(CPURISCVState *env, target_ulong addr, target_ulong val)
>   }
>   
>   /*
> - * TODO: These implementations are not quite correct.  They perform the
> - * access using execute permission just fine, but the final PMP check
> - * is supposed to have read permission as well.  Without replicating
> - * a fair fraction of cputlb.c, fixing this requires adding new mmu_idx
> - * which would imply that exact check in tlb_fill.
> + * HLVX accesses are translated with execute permission (first stage),
> + * but the final PMP check on the supervisor physical address must
> + * require read permission as well.  The MMU_IDX_HLVX mmu_idx bit set
> + * by check_access_hlsv() makes riscv_cpu_tlb_fill() enforce this.
>    */
>   target_ulong helper_hyp_hlvx_hu(CPURISCVState *env, target_ulong addr)
>   {


