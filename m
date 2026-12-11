Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA52606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 17:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BDpCJPkU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=auMDE/xz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc4bc-0007Bd-Sa; Fri, 11 Dec 2026 12:40:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4b1-0006gB-Hg
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:40:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4aw-00077w-Sy
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:39:49 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGunc11222007
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 g/5l5gsgv//AcnzOn2P1HWhxjCch/WfqJ0SXN4Oed+k=; b=BDpCJPkU1Nx+agF/
 vNEWwi764w5qpBFqlhBL+ioDLg2+OTOGzgbtGEGa1MacnlJVIFHU/CmE29yYwl6R
 u9J1skGWrKN/4Bp1loT/PirNSrPIzejeL75InRWAzUPxtLJ/At/f1zWWKRixVdKd
 rJsRJJ2phneQ0WsC4/jomxRhhqywfYhv9jgtdQ7+ng7+1zW9btqMW1bhUce19RXW
 CPU61jngrxwZKIhu8ZVQdNOaw1mqd/6JyTSEWaIYFnlnF7pksD+T7Y0Hc8K3MGG6
 +3SnriRebE0R9R8j/P/ZF11MeuF2oJBZyDoE9jFV4f+KIkTNb001d3Y0s1Rg+5sP
 ZRwfTg==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8jhy4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:39:45 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-8632a144987so1256928a34.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 09:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010784; x=1797615584; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g/5l5gsgv//AcnzOn2P1HWhxjCch/WfqJ0SXN4Oed+k=;
 b=auMDE/xz/Axgn3wgpr64kKVfxgoBvUe3LZCD0ZxpykrzQCWdoRKNG27LHmN/+FamOK
 vtkCIyLM7x626TCHYeqEYcgp6r5NEqmlaBmOULjrQWy4iak30/X8aPUB3x5zbzPafdNW
 vJi26YVQ6TR23NlXfH5nW76rL4bpRA/3K/xU+60DyUMXQn38ZOVFXf1O50vvj/wvEL/e
 r7eknkV3MiUzi0OExe03kc+x+Fo+FRxFiR2Wr8PBzuR5U9CsYr96wEWObdnoR2PAEUpn
 V8Se9hTRpsxTQLFLpotGp5vdgSQPgd0lxt48VjaMsZzKS/TjC9S3tHdTUbgK1Wzgfsg1
 3l5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010784; x=1797615584;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g/5l5gsgv//AcnzOn2P1HWhxjCch/WfqJ0SXN4Oed+k=;
 b=iuQetRaLm+jPV28vPZzrrg3hFy3A0c919fKmZPYSXgg2LNsyiPgrRvDdvim2XkVA3T
 avULAYh+TPyS+AXL7m2nKsB+0xDFTrJe5GCdhsYrVALQrdO9NLeI4uzUKwz5f5PE1DXE
 3mMPppwL6TSEfXIdzo8w8uEjoTHK6HsYGX1ZG9qs3lQtv9OtQKUhj0HhUM7Lg5lmO9uQ
 WQCTGHMqAAanI6hJ+fUtAbQKin+X19nIgg4ZSHHyeSM0lFjbhZB70HO5Zt/0bsRyltrt
 an6oZJIUeQNsTY0Ozq41Sps8OkZ4iZYHLDp19bqict4vHxm3UBFVcyzoO40xpfNxTGBZ
 447A==
X-Forwarded-Encrypted: i=1;
 AL+hErEW+Wm1xolyp/dICtRLw5I3wG2JBf6Gbi4oyfSmbbc5FwSmQAnfXBG8Q7tEhF+OdNbQOisxmd02nGKh@nongnu.org
X-Gm-Message-State: APuU4Z+0uejqtUcdXp7i92H4tgffFkhlzn3CBm0jEt8AYbGMHyLzjNYV
 elvYJjq245wXYZ87uTVNo+F8dAbUz3J46U6rbCH7yIeM4BtL5humuOmtySRursEqnjYhIRhGbms
 AEnALRmX1bDdSRY3kbKeuXUgvZymLzNe/cXTJZkO/7iERZ/qCjKVWxD8V4A==
X-Gm-Gg: AZFdTZdVDvdJHpBzcZB+mtX5/xSsjNm4TiVKQHq3K9u/M9zSO4shw+yhOK3H/6x8NWC
 LVHhKkMwRPlMCFfz5qxqsoabZdfPj9ZJZOmHDYQfp5tpUGVsFnLmNlMtr6xO/3xlUstsjdWPQdK
 e5mx7VPGH3B+JtGKg3YoLbx04mPO8PtrQ9ZtHtmeEAZn2MFMPmZDObd/kki2URSIknWuPJX6Isl
 QlmvdiY+aAgVRH4roGJcZ99QEDCViJJlfcqqgZqBxmZjaY9IP/LCVctTHiSMFgH46kdGB3+3Ggm
 3U+VOEgEBCM6SVDlZpW9+vWTHbb58gFz8iWA4ws1VjUtEZSjyQeg88DpVwScloeGVYvPY+gVnTI
 N36lidJhJC4EuRvasOe1sPqN4wCaqTgSSmfG8eICT3OF3qcMGNzoffKGw25lR0OO8JjxKMR/MHv
 js2/f9avrViw==
X-Received: by 2002:a05:6830:448d:b0:862:a48e:24d3 with SMTP id
 46e09a7af769-8645bf68ecemr4051531a34.18.1797010784440; 
 Fri, 11 Dec 2026 09:39:44 -0800 (PST)
X-Received: by 2002:a05:6830:448d:b0:862:a48e:24d3 with SMTP id
 46e09a7af769-8645bf68ecemr4051502a34.18.1797010783916; 
 Fri, 11 Dec 2026 09:39:43 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460cd3daesm1971236a34.7.2026.12.11.09.39.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:39:43 -0800 (PST)
Message-ID: <1a6ba540-6cc3-4b1a-9261-d67ee517b9e5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:39:38 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/4] target/riscv: fix riscv_cpu_do_interrupt sanitize
 error for x-rv128
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261203192759.470258-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261203192759.470258-3-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203192759.470258-3-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/+uA8mY3iNtr
 Cs1HA0mPPqFcA1hU3hWMV6mCObA01Bh3GPaJJIt5cjA2qgO8l4fLn4laBcTwcEhyKPQVMeuP/Hi
 hhXL8BrAfcUtN+pn3SkRPKFqL2pieEBlUwZHvi+sVaDNRgP4yR1BbKoqhTcVjuO5stYbkL6MF54
 y+UMGyxedLepQyvzJGuPPuZsfBRjzdLkw5xoppi0Z6ZxWx8RiOBHagWQiIbqP2zE1yt2AdIJQII
 eYeK13xCR56C9AV7r2b9XqbLMMNYJQ8xwCIrmAMbGuxurONh4pYzUM/dgshQ7oAlOv6dAf5JNyq
 +SOVFFy5g4p6CyLmwd3eaRDAsFZN2U2RLxpDBuHjWZ2VSSFpkQy0+ebm9gsf0z7iTYHio8F5uOU
 BkULeeQHlNh+ePKjEGiOSntM+mNQLm+BV8BYAPMeHv1ixuO3gDDdUTeHWFi0SHpBL5J+htJ24d+
 7Su1eBrAWvIiBh4b1cQ==
X-Proofpoint-ORIG-GUID: 0nDZC8R-UPf3IMsfDOzwtrAEOvwRG5WX
X-Proofpoint-GUID: 0nDZC8R-UPf3IMsfDOzwtrAEOvwRG5WX
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c3561 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=AqbxmnJSrACBTC7xJ3EA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX8xDPjvUe4kJ1
 GapGd3yjDrhm7lXkiPrEvqxdMJN7SM0fty8Ra+i8yLva3q1EUbBTsvBc8j0n03xxJjN5lb/HYZd
 NmrENT/F0XTZAgDkPUbfk6qxSCFWiOA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070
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



On 12/3/2026 4:27 PM, frederic.petrot@univ-grenoble-alpes.fr wrote:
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

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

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
> index 58e98e975c..71e6a4fc80 100644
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
> +            env->scause_int = (uint64_t)async << 63;
> +        }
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
> +            env->mcause_int = (uint64_t)async << 63;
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


