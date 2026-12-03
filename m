Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2184606A33F
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm4OJwM6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hCDrsLn5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZ9u4-0008Bt-4N; Thu, 03 Dec 2026 11:43:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZ9ty-0008BU-CO
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 11:43:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZ9tu-0000we-Ho
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 11:43:21 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmUAr953839
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 16:43:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KhoxWbKz+oArurW3Kx1hAVnjTYuKD0p74z9/oWyw0Xs=; b=cm4OJwM6l80YjC05
 bRqrj/NA/+X3Q+QyTTNN/VSs3MDIqJgYlxON1/TMQ+q1+fETYT4sy1iRM66dIcQ4
 krE5uWessG5zr0ku9SduZ9snV9Nny07U1Z3vKA/8+iY1Camb45U8TFvlDDnkFiTU
 oLMShcsUj5rJlsZGjbHEOIrRzwdMsyJBnM+nDJpS278q+L+LtQVNDyOVUuRMLefh
 OzpQga+hNq+BNrHWSgzIbuErAxj/gpLt+sH/AZk+tSL+KHBXquGGhhhu5A6ZSkRp
 sCAIsZxrMO+TnaMd4tTABj/sH5T49rWCFCIEFEAZnicIv5jha25JdmOgpk9jjZeb
 u1SSDg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnsp4k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 16:43:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f053f95aadso565115ad.2
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 08:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796316195; x=1796920995; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KhoxWbKz+oArurW3Kx1hAVnjTYuKD0p74z9/oWyw0Xs=;
 b=hCDrsLn5iwmHDs4eDPlahBjvhg+xNhThJleBlCVrX5+RY5k5CpUBhdrMsHUZTULLkF
 cPTt5kHlRGQiAzej3BEf2JfmYFGZnekLSBefgbN5VB+SAI6HmvwgXp7TdZZP/1YUVdFt
 naQg4KOzwr8JCmHFhEiN9QIK2dhHgO4lzG6t9wLqR6nFpRHLgIo354VIJkYaKFOv5Ov8
 ldfjoT+7QVC+YFSEDTeYpXrKAbnGNHiFHO+6+s59JRZnqHkpswcpczvKSBHZid4rI8Fv
 MCvUyYoCrSryxrt++x36681TGuLm2elyX6TPpYGXf4yr0DVORe7/HkremAeuOgTrsnEx
 BJcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796316195; x=1796920995;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KhoxWbKz+oArurW3Kx1hAVnjTYuKD0p74z9/oWyw0Xs=;
 b=xNGW9i2pzdnz3GF+xI5OXAwHugLoJLP8wI7iKqAcZjEVedQydEsPeleQFLM08P/ig4
 /3Ie3BaMvurbRU1BuE8lwwhqK7EcnNC6xLvm8f5jbCigM+RzwlfNbCpYCMIAwJdYHnip
 pulxvqIcMH0bL5RNRsmkeEIsmZlcKmsbftgz4jo9LQwtMvyDFG3Hj1p7bhsvIO/1c1hn
 w7rfMwVpl5GXi6jMWwdPlNX4XfpGZchBvxsrk7u3/FNRA2rMoG7RusifHZBVTnWS+at0
 D3C3TrkRIlC1q8/tN5kaTJYt47xwhH4OJLbo0Xj7URJIUYWYhLD1lBFdlAEcCX0gw47c
 NlJA==
X-Forwarded-Encrypted: i=1;
 AL+hErEqC76BAWX8IOLZaG5XH9w5jo246x15czo36QfopJYc2wkyyqc4MmrRkL/90Y3xrOjtl0GD+09yK4kF@nongnu.org
X-Gm-Message-State: APuU4Z9E8etmrh2lLWK2/vaLDiKRyzmwHaSIXiA4mKv2kRkhlCrgJdI+
 yUQg4TiJakq1PGWOBsjbi4gwFEQt9j3g6bOYZJv45QyoRL4vec953YsBQwgZP9mjCiNXEfIoL06
 dm3IH4wBxlp41Cs4LeXQ0R1ROCa+7AX4DcGzIwVmh7qWjALZMYHEtodYVLQ==
X-Gm-Gg: AZFdTZczy1xeo0txZiG7XMY8mnNLLm0rDj6O6c/rMaMgOJvW6CNwBAA4eYX5AZI8zPQ
 bgd6A+UbEQi9nTVXzbgr4Tq1mwNXgw690nGa8YPrrVAag/T8r9jWvH1jx/rlsbmOZ5K2g6xRsS7
 qvslIIrhGrJfC5zqaF3WwzFsSgPpimJG7ef025Mo/twnp2WVP4mjrHTDIojU33t1opUym1r6EUf
 lDmFu5z0HwI1TEdK1A/ZOIyz3y+yUzEUHwg8beC9h+F0/agv9D1BpiTKl3z+BfdnsjjYfF/XCMs
 RiC6Y5F86L4B52oJhYtWpL8JPl3IPNULTUeOoI86S0wvNh6rMVsZiefRqmpIWde5kwRQ25MFERP
 5+rvchokt26cSHeOjN7zP1Am8fSxdOJCGRe/qGo9TIWdOC7X7Oq6m9Z9/hA8H5SZUlF5zdLMH1Q
 ZZTtesBYI=
X-Received: by 2002:a17:902:e847:b0:2e9:6c15:6b2f with SMTP id
 d9443c01a7336-2f03f117cd7mr413048225ad.25.1796316194693; 
 Thu, 03 Dec 2026 08:43:14 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2e9:6c15:6b2f with SMTP id
 d9443c01a7336-2f03f117cd7mr413047835ad.25.1796316193900; 
 Thu, 03 Dec 2026 08:43:13 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0ea7aca93sm136375645ad.44.2026.12.03.08.43.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 08:43:13 -0800 (PST)
Message-ID: <1f0c75d3-f700-4577-9eef-85ed67b61c54@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:43:09 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/4] target/riscv: fix riscv_cpu_do_interrupt sanitize
 error for x-rv128
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261120122741.33727-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261120122741.33727-3-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261120122741.33727-3-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zhq78VwZ49RePkKQtnCHZyUoWN0i97KF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXzZWkDyhZcKo7
 1O3fFVb9VTdTYz0MR0NcZt4Ti3vjjPz8/v3pQn6Ny3s+Sef8Imzfi6btHA5dOi/Z7HgPkIbeuNC
 ypoNXkikBzYu9rXeVZYcCX9sqnA9ywo=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b119c23 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=ShWFgpHx8EnxEzzFA40A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX1ha/PWWUgKho
 b0pycZ/zjBvw3sCuLyDgQoQCg5z4j4vGmclSb5TQ3pwiAriRgrtilpWCq/lAWRW9afmiPoJzhUs
 Sr/yJ88onZJJZ2kVQ5MrwEViyyy1faWnBcmAuKCHkjhz5lSqJ25rLHrzDcdr7CSJDRqy921bEsh
 hISUk1bNbwBSo6218cdAudR9OPjd22lZIni+Ep6XeaXJwrgpNasjw6H0VSm/qh38Uano5ERmMVF
 zUGBpXFfg+/sOMpO0MhF/uH/kBByH/17f3xRhro1j9LPATq0Fa6KnODVZll4MbdT8lyF/IVA3xb
 kwLu2it0IDOnrzOJBZYH2FtoGwcLMOv9Uz/beStUw4J8cUV9HlXuMIFj5fAisrbtrhb4i1SN/qf
 jJJ3m/IuGf/3f5rEA9aCM8zlJ+r3wItRocRewsFawnbFni40w0IhJXoFB9Rc31S1wqyZvd0sZRN
 P7HqMVBXs3Rp1174hQQ==
X-Proofpoint-GUID: zhq78VwZ49RePkKQtnCHZyUoWN0i97KF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030066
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


On 11/20/2026 9:27 AM, frederic.petrot@univ-grenoble-alpes.fr wrote:
> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> 
> UndefinedBehaviorSanitizer reports an undefined behavior when setting
> the Interrupt flag (msb) in the [ms]cause registers due to an out of
> bounds shift.
> 
> To prevent this, we introduce fields to hold the interrupt flag in
> all "versions" of the cause register and build the expected
> values on the fly by oring it with the proper cause.
> Handling of vscause assumes it has the same xlen than cause.
> 
> Fixes: 58597bfeab45 ("target/riscv: Correct mcause/scause bit width for RV32 in RV64 QEMU")
> Reported-by: Peter Maydell <peter.maydell@linaro.org>
> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> ---
>   target/riscv/cpu.c            |  1 +
>   target/riscv/cpu.h            |  4 ++
>   target/riscv/tcg/cpu_helper.c | 20 +++++++--
>   target/riscv/tcg/csr.c        | 79 +++++++++++++++++++++++++++++++----
>   4 files changed, 93 insertions(+), 11 deletions(-)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce4..3e2f739c4e 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -1021,6 +1021,7 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
>       env->mstatus = set_field(env->mstatus, MSTATUS_SBE, cpu->cfg.big_endian);
>       env->mstatus = set_field(env->mstatus, MSTATUS_UBE, cpu->cfg.big_endian);
>       env->mcause = 0;
> +    env->mcause_int = 0;
>       env->miclaim = MIP_SGEIP;
>       env->pc = env->resetvec;
>       env->bins = 0;
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index 49a1186bdb..e7fe1102c3 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -354,10 +354,12 @@ struct CPUArchState {
>       uint64_t stvec;
>       uint64_t sepc;
>       uint64_t scause;
> +    uint64_t scause_int;
>   
>       uint64_t mtvec;
>       uint64_t mepc;
>       uint64_t mcause;
> +    uint64_t mcause_int;
>       uint64_t mtval;  /* since: priv-1.10.0 */
>   
>       uint64_t mctrctl;
> @@ -417,6 +419,7 @@ struct CPUArchState {
>       uint64_t vsscratch;
>       uint64_t vsepc;
>       uint64_t vscause;
> +    uint64_t vscause_int;
>       uint64_t vstval;
>       uint64_t vsatp;
>   
> @@ -431,6 +434,7 @@ struct CPUArchState {
>       uint64_t sscratch_hs;
>       uint64_t sepc_hs;
>       uint64_t scause_hs;
> +    uint64_t scause_int_hs;
>       uint64_t stval_hs;
>       uint64_t satp_hs;
>       uint64_t mstatus_hs;
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 58e98e975c..a3ba7e9c42 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -585,7 +585,9 @@ void riscv_cpu_swap_hypervisor_regs(CPURISCVState *env)
>           env->sepc = env->sepc_hs;
>   
>           env->vscause = env->scause;
> +        env->vscause_int = env->scause_int;
>           env->scause = env->scause_hs;
> +        env->scause_int = env->scause_int_hs;
>   
>           env->vstval = env->stval;
>           env->stval = env->stval_hs;
> @@ -608,7 +610,9 @@ void riscv_cpu_swap_hypervisor_regs(CPURISCVState *env)
>           env->sepc = env->vsepc;
>   
>           env->scause_hs = env->scause;
> +        env->scause_int_hs = env->scause_int;
>           env->scause = env->vscause;
> +        env->scause_int = env->vscause_int;
>   
>           env->stval_hs = env->stval;
>           env->stval = env->vstval;
> @@ -2375,7 +2379,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>           }
>           env->mstatus = s;
>           sxlen = 16 << riscv_cpu_sxl(env);
> -        env->scause = cause | ((target_ulong)async << (sxlen - 1));
> +        env->scause = cause;
> +        if (riscv_cpu_sxl(env) != MXL_RV128) {
> +            env->scause_int = (target_ulong)async << (sxlen - 1);
> +        } else {
> +            env->scause_int = (target_ulong)async << 63;
> +        }

This won't build for riscv32-softmmu:

../target/riscv/tcg/cpu_helper.c: In function ‘riscv_cpu_do_interrupt’:
../target/riscv/tcg/cpu_helper.c:2386:51: error: left shift count >= width of type [-Werror=shift-count-overflow]
  2386 |             env->scause_int = (target_ulong)async << 63;
       |                                                   ^~


include/exec/target_ulong.h defines the 'target_ulong' type as a type that varies
with the target bit len.  Building a riscv32 target will make target_ulong become
an uint32_t, and then we can't do a 63 lshift.

env->scause_int is an uint64_t type though. A potential fix here is to use an uint64_t cast
for 'async'.  Same thing for the env->mcause_int below.


Thanks,
Daniel



>           env->sepc = env->pc;
>           env->stval = tval;
>           env->htval = htval;
> @@ -2447,9 +2456,14 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>               s = set_field(s, MSTATUS_MDT, 1);
>           }
>           env->mstatus = s;
> -        env->mcause = cause | ((target_ulong)async << (mxlen - 1));
> +        env->mcause = cause;
> +        if (riscv_cpu_mxl(env) != MXL_RV128) {
> +            env->mcause_int = (target_ulong)async << (mxlen - 1);
> +        } else {
> +            env->mcause_int = (target_ulong)async << 63;
> +        }
>           if (smode_double_trap) {
> -            env->mtval2 = env->mcause;
> +            env->mtval2 = env->mcause_int | env->mcause;
>               env->mcause = RISCV_EXCP_DOUBLE_TRAP;
>           } else {
>               env->mtval2 = mtval2;
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index c3ef16cf1a..9549f5e6c5 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3234,14 +3234,37 @@ static RISCVException write_mepc(CPURISCVState *env, int csrno,
>   static RISCVException read_mcause(CPURISCVState *env, int csrno,
>                                     target_ulong *val)
>   {
> -    *val = env->mcause;
> +    *val = env->mcause_int | env->mcause;
>       return RISCV_EXCP_NONE;
>   }
>   
> +static uint64_t cause_int_mask(RISCVMXL xl)
> +{
> +    g_assert(xl != MXL_RV128);
> +    return 1ULL << ((16 << xl) - 1);
> +}
> +
>   static RISCVException write_mcause(CPURISCVState *env, int csrno,
>                                      target_ulong val, uintptr_t ra)
>   {
> -    env->mcause = val;
> +    env->mcause = val & (cause_int_mask(riscv_cpu_xlen(env)) - 1);
> +    env->mcause_int = val & cause_int_mask(riscv_cpu_xlen(env));
> +    return RISCV_EXCP_NONE;
> +}
> +
> +static RISCVException read_mcause_i128(CPURISCVState *env, int csrno,
> +                                       Int128 *val)
> +{
> +    *val = int128_make128(env->mcause, env->mcause_int);
> +
> +    return RISCV_EXCP_NONE;
> +}
> +
> +static RISCVException write_mcause_i128(CPURISCVState *env, int csrno,
> +                                        Int128 val)
> +{
> +    env->mcause = int128_getlo(val);
> +    env->mcause_int = int128_gethi(val);
>       return RISCV_EXCP_NONE;
>   }
>   
> @@ -4494,14 +4517,31 @@ static RISCVException write_sepc(CPURISCVState *env, int csrno,
>   static RISCVException read_scause(CPURISCVState *env, int csrno,
>                                     target_ulong *val)
>   {
> -    *val = env->scause;
> +    *val = env->scause_int | env->scause;
>       return RISCV_EXCP_NONE;
>   }
>   
>   static RISCVException write_scause(CPURISCVState *env, int csrno,
>                                      target_ulong val, uintptr_t ra)
>   {
> -    env->scause = val;
> +    env->scause = val & (cause_int_mask(riscv_cpu_sxl(env)) - 1);
> +    env->scause_int = val & cause_int_mask(riscv_cpu_sxl(env));
> +    return RISCV_EXCP_NONE;
> +}
> +
> +static RISCVException read_scause_i128(CPURISCVState *env, int csrno,
> +                                       Int128 *val)
> +{
> +    *val = int128_make128(env->scause, env->scause_int);
> +
> +    return RISCV_EXCP_NONE;
> +}
> +
> +static RISCVException write_scause_i128(CPURISCVState *env, int csrno,
> +                                        Int128 val)
> +{
> +    env->scause = int128_getlo(val);
> +    env->scause_int = int128_gethi(val);
>       return RISCV_EXCP_NONE;
>   }
>   
> @@ -5532,14 +5572,16 @@ static RISCVException write_vsepc(CPURISCVState *env, int csrno,
>   static RISCVException read_vscause(CPURISCVState *env, int csrno,
>                                      target_ulong *val)
>   {
> -    *val = env->vscause;
> +    *val = env->vscause_int | env->vscause;
>       return RISCV_EXCP_NONE;
>   }
>   
>   static RISCVException write_vscause(CPURISCVState *env, int csrno,
>                                       target_ulong val, uintptr_t ra)
>   {
> -    env->vscause = val;
> +    /* Assumes vxlen == sxlen */
> +    env->vscause = val & (cause_int_mask(riscv_cpu_sxl(env)) - 1);
> +    env->vscause_int = val & cause_int_mask(riscv_cpu_sxl(env));
>       return RISCV_EXCP_NONE;
>   }
>   
> @@ -5632,6 +5674,24 @@ static RISCVException write_pmpcfg(CPURISCVState *env, int csrno,
>       return RISCV_EXCP_NONE;
>   }
>   
> +static RISCVException read_pmpcfg_i128(CPURISCVState *env, int csrno,
> +                                       Int128 *val)
> +{
> +    uint32_t reg_index = csrno - CSR_PMPCFG0;
> +
> +    *val = pmpcfg_csr_read_i128(env, reg_index);
> +    return RISCV_EXCP_NONE;
> +}
> +
> +static RISCVException write_pmpcfg_i128(CPURISCVState *env, int csrno,
> +                                        Int128 val)
> +{
> +    uint32_t reg_index = csrno - CSR_PMPCFG0;
> +
> +    pmpcfg_csr_write_i128(env, reg_index, val);
> +    return RISCV_EXCP_NONE;
> +}
> +
>   static RISCVException read_pmpaddr(CPURISCVState *env, int csrno,
>                                      target_ulong *val)
>   {
> @@ -6227,7 +6287,8 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>       [CSR_MSCRATCH] = { "mscratch", any,  read_mscratch, write_mscratch,
>                          NULL, read_mscratch_i128, write_mscratch_i128   },
>       [CSR_MEPC]     = { "mepc",     any,  read_mepc,     write_mepc     },
> -    [CSR_MCAUSE]   = { "mcause",   any,  read_mcause,   write_mcause   },
> +    [CSR_MCAUSE]   = { "mcause",   any,  read_mcause,   write_mcause,
> +                        NULL, read_mcause_i128, write_mcause_i128      },
>       [CSR_MTVAL]    = { "mtval",    any,  read_mtval,    write_mtval    },
>       [CSR_MIP]      = { "mip",      any,  NULL,    NULL, rmw_mip        },
>   
> @@ -6362,7 +6423,9 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>       [CSR_SSCRATCH] = { "sscratch", smode, read_sscratch, write_sscratch,
>                          NULL, read_sscratch_i128, write_sscratch_i128    },
>       [CSR_SEPC]     = { "sepc",     smode, read_sepc,     write_sepc     },
> -    [CSR_SCAUSE]   = { "scause",   smode, read_scause,   write_scause   },
> +    [CSR_SCAUSE]   = { "scause",   smode, read_scause,   write_scause,
> +                       NULL, read_scause_i128, write_scause_i128        },
> +
>       [CSR_STVAL]    = { "stval",    smode, read_stval,    write_stval    },
>       [CSR_SIP]      = { "sip",      smode, NULL,    NULL, rmw_sip        },
>       [CSR_STIMECMP] = { "stimecmp", sstc, read_stimecmp, write_stimecmp,


