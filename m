Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF66F606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 19:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErD2WkeD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+1cH0hn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgRxR-0001dO-OQ; Wed, 23 Dec 2026 14:25:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRxM-0001Wf-MA
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 14:25:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRxJ-0005nV-Jc
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 14:25:00 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNJLq5O2356318
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 19:24:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 aPBgFp2zRxrbFt7+nl5utFsAdhejS78FRMMiCtIWeNA=; b=ErD2WkeDD4xq3Cb6
 oKh7EGh39fxfK/fBAiXAosEfuyONHmKWMrXUQ+dKWM8bXtkX0HzWoMc+opevidhA
 qXlVwiR+z/MsCxyexZSeNL3+cNgOwnCFAyxfwiIqorqwVGA4qI47NWl6k1B8VO8v
 iC5FIJZQsBHdLDflQI7il26cb0S60k0SGqjfJnjeHDtNd5y7WtwxxC+FzrBBjz2o
 FgII9AXsAsB/aHRRq/qSOWEHrISpdCTv1LVDnQ0OmCGsNH9pasg4wlvAv+AeL+7b
 Sqpq5GsNq43QAvJanRbMhWnfbY8xVH1FqU+LRF6t3XQcLdSWTwuHKIuUqNcE8jHL
 cMVByA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcehy7b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 19:24:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-95452706a02so34446885a.2
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 11:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798053894; x=1798658694; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aPBgFp2zRxrbFt7+nl5utFsAdhejS78FRMMiCtIWeNA=;
 b=E+1cH0hnwNrK39POlozxGGzKexiNUX9xM1+JfpmCHLDyLxGqdWWzWuC4mlhgmsvdz6
 3QsNCzpzYZIpbLUwXp9NE/NISG72cHXAIsZOkvjLVQcPZ95csggc32z6RF7MjH0rpMVt
 Mph11BS488mr7zbfOazbwW48qCMj7e8hYxQMC0XAPb/yXLh1oQnKJaKyT3bIgdS9o4nJ
 5bemhoAoCJucHY/qHmX0rnAhidtcmIMmUkiBnWHZ9rYSSXE1TBEhXyoLpPdJpztslyrg
 xKpxMsLyMote7uT9HKEn7Ax/5zBVaKlsfcuV4ppBFTPqBPTLBtOQCbDtstciAtG7kRGo
 ruVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798053894; x=1798658694;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aPBgFp2zRxrbFt7+nl5utFsAdhejS78FRMMiCtIWeNA=;
 b=pQLNQfTV9cZHPvuHFa/tZXMh6fsHURfCazjODrdJZ+sO8aVM4CCh30srwQMNhYETLP
 /0ZHBSDbIfQF5YBT6l9qqjgPZWjgpI3YTiBDyxnvOxklg08t1JdD72nPkRpHXCBmpW6n
 HIshRAa3n9HTX+MkmQgRdgmpYbYX784swSD7EPgRofWksKynUzouCofD75Tx1Gi9Tlga
 l04hC0Cp+49wcX0lF5pwGjdmfqY6cX9ZxjAzd6bWgY+rflXq1uPTY93rltVFtcYo03t2
 YrPeHzvfL7Rh04fn45bgC26c0RgVooCTz3zGXoJJkIbhESkc8xavA99OloAZjeZA/LiD
 egwg==
X-Gm-Message-State: AB4q+uEMt7+3ZgdnA+Mv20TLf2P5J6Olk/2RCevYCnR8fzzjUELZ1iJG
 pjs3VrPuIdhxQsYWIPkvn637EHiNWgD/yZLvHAhBo6p5uqKgF6a9UrW3j6ncE8HbHG5LHuIXmNL
 6CQhin/I3vSw/9GuvV/1t8vBJJ/0kruyEdgm6Vy49nodZZ9B14nNVes2Nwg==
X-Gm-Gg: AZFdTZdSELiqv05Bw1HPXn/WrRActMTA0uY0cgT+OaKztnO4KFm+8kPSHPEsmZaTRJX
 QQV1WkOAbWoGFvk5atKVn4B/jmOFro5Bwv92WqL+RHsymGupFi3bq7icjfoirpAy6zCqhJDAewW
 gQ8eVXF/TQgKb+tXlbfnfLg5E7hsP5sHSmVVdegOzO198pJV17PzIFovCqI8K+P6Dxcy+zfZRK9
 xHkxykFlE2gcxQyNDpjmmejT3hWcf6QJSay0IxdBAG9dDjTCeYtLVE2JLo13c68o81iUMH96pzm
 j0TqXHdD0s22gFFTqibb1ltPN0UNDDZdeuX00WP/chP1xesj+LnWfOzzARFOqoWxCfyiSthO7Ql
 AkXXAWgMfXqFsPlvJwWKJKXPcZ+P+ypHQAM0U5F4C0YxoczzKPuEM5SOcRXsMg18LdeJCFH56Gd
 vaxnVUp/NpW4G3rVv7Yya6
X-Received: by 2002:a05:620a:40cf:b0:94e:160d:f4f with SMTP id
 af79cd13be357-9562c5d0eabmr1206045585a.31.1798053894187; 
 Wed, 23 Dec 2026 11:24:54 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:94e:160d:f4f with SMTP id
 af79cd13be357-9562c5d0eabmr1206040285a.31.1798053893562; 
 Wed, 23 Dec 2026 11:24:53 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdaesm1118134485a.1.2026.12.23.11.24.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 11:24:53 -0800 (PST)
Message-ID: <db89bb60-8ce2-42cb-b3a8-d65b414f06b1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:24:50 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 06/10] riscv: add RPMI HSM service
To: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261113075906.715870-1-subrahmanya.lingappa@oss.qualcomm.com>
 <20261113075906.715870-7-subrahmanya.lingappa@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261113075906.715870-7-subrahmanya.lingappa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c2007 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jgeTgkBWBOs6A0Robj0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: -zeJWzZXayt5a8RZI7q-QqZ5u-saVj4m
X-Proofpoint-GUID: -zeJWzZXayt5a8RZI7q-QqZ5u-saVj4m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX9X/37dxPWlA3
 bqGOYG7uHUXzFSNHI1TY7kYIwm+dT3/2DGDVYqWSqbVBySfisFaHglLJi3Wtu2SrCcNO62Vj5ZY
 pAOfcru1k0jex7yw/ksAkhxjd8hFiTU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX1kw0dp3289Xw
 oEaVLLIY3brUKU38IykQ8Zv+wsijnoU8WtXJl8ro19A3W15qoE5+vg9QLb8NYlb183NRBWiZ/Wa
 tf1l4gbGWXIUB9yp+6Q8YTAb94FWZKaavFBwnbG317bdLvQo3jK4qQi+MI1bKz8a3X+PEaCAgy7
 XsqPJVFyLaJR1Bj9nGRi869+IP3S/Bu7P9t+atVlRJ3YgzQONco3UtlzeiewXJu1zeLS0Gtkp4O
 bJNYfWQSJlT4drMyryDzTddzBr47aQTGXM2KlvV3hy8Mj5Z/xd16Ol8xvXXo/9aoRvGg066a2BA
 23+V4SHKtVpQu/lCP4d/ZYOabWhv0+kkapwBWRN7Dv9HqXQ8bNzoCjaMu7xTXIsUIRULMlOOR5p
 4xzEbqUWEUGsb5QyNgSLGuHu8+9jMO3M9dwcp8El+zCRRj861qb3aYM14sgKQDi3iSiUUGdOPbZ
 FXnMpTjab7VH+B4xBeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230075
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/13/2026 4:59 AM, Subrahmanya Lingappa wrote:
> Add the RPMI Hart State Management service group for RISC-V virt.
> 
> The service exposes configured hart IDs to librpmi and keeps stable
> per-hart state in the RPMI device. A persistent observer on each target CPU
> makes actual WFI entry authoritative for stop and suspend completion, while
> CPU work handles starts and requests received after a hart has already
> entered WFI.
> 
> Keep RPMI-stopped harts off despite pending interrupts, timer events,
> kicks, or generic resume attempts. HART_START is the normal path that
> restores the hart power state and execution address.
> 
> Serialize librpmi state publication under the BQL, drain target-CPU work
> during teardown, and reconstruct the external librpmi HSM object during
> machine reset so pending operations return to the STARTED baseline.
> 
> Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/misc/meson.build           |   1 +
>   hw/misc/riscv_rpmi.c          |   5 +
>   hw/misc/riscv_rpmi_hsm.c      | 344 ++++++++++++++++++++++++++++++++++++++++++
>   hw/misc/riscv_rpmi_internal.h |   5 +-
>   hw/riscv/virt.c               |   5 +
>   include/hw/misc/riscv_rpmi.h  |   5 +
>   target/riscv/cpu-qom.h        |  16 ++
>   target/riscv/cpu.c            |  61 ++++++++
>   target/riscv/cpu.h            |   7 +
>   target/riscv/tcg/op_helper.c  |   4 +
>   target/riscv/tcg/tcg-cpu.c    |   1 +
>   11 files changed, 453 insertions(+), 1 deletion(-)
>   create mode 100644 hw/misc/riscv_rpmi_hsm.c
> 
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index a091d393a3..6d93cd4ab0 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -186,4 +186,5 @@ system_ss.add(when: 'CONFIG_QCOM_QDSP6SS_CLK', if_true: files('qcom-qdsp6ss-clk.
>   system_ss.add(when: 'CONFIG_RISCV_RPMI', if_true: [files(
>     'riscv_rpmi.c',
>     'riscv_rpmi_sysreset.c',
> +  'riscv_rpmi_hsm.c',
>   ), librpmi], if_false: files('riscv_rpmi-stub.c'))
> diff --git a/hw/misc/riscv_rpmi.c b/hw/misc/riscv_rpmi.c
> index 2c6e694ff0..327753190f 100644
> --- a/hw/misc/riscv_rpmi.c
> +++ b/hw/misc/riscv_rpmi.c
> @@ -212,6 +212,10 @@ static const RiscvRpmiServiceOps riscv_rpmi_service_ops[] = {
>           .service_group = RPMI_SRVGRP_SYSTEM_RESET,
>           .add = riscv_rpmi_sysreset_add,
>           .remove = riscv_rpmi_sysreset_remove,
> +    }, {
> +        .service_group = RPMI_SRVGRP_HSM,
> +        .add = riscv_rpmi_hsm_add,
> +        .remove = riscv_rpmi_hsm_remove,
>       },
>   };
>   
> @@ -261,6 +265,7 @@ static void riscv_rpmi_reset_hold(Object *obj, ResetType type)
>           memset(memory_region_get_ram_ptr(&s->shmem), 0, s->shmem_size);
>           memory_region_set_dirty(&s->shmem, 0, s->shmem_size);
>       }
> +    riscv_rpmi_hsm_reset(s, &error_abort);
>   }
>   
>   static void riscv_rpmi_cleanup(RiscvRpmiState *s)
> diff --git a/hw/misc/riscv_rpmi_hsm.c b/hw/misc/riscv_rpmi_hsm.c
> new file mode 100644
> index 0000000000..42a4f3b096
> --- /dev/null
> +++ b/hw/misc/riscv_rpmi_hsm.c
> @@ -0,0 +1,344 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * RISC-V RPMI HSM service.
> + *
> + * Copyright (c) 2026 Qualcomm Technologies, Inc.
> + * Author:
> + *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> + */
> +
> +#include "qemu/osdep.h"
> +#include "riscv_rpmi_internal.h"
> +#include "hw/core/cpu.h"
> +#include "qemu/main-loop.h"
> +#include "system/cpus.h"
> +#include "target/riscv/cpu-qom.h"
> +#include "librpmi_env.h"
> +
> +static const struct rpmi_hsm_suspend_type riscv_rpmi_hsm_suspend_types[] = {
> +    { .type = 0 },
> +};
> +
> +struct RiscvRpmiHsmHart {
> +    RiscvRpmiState *rpmi;
> +    CPUState *cpu;
> +    enum rpmi_hart_hw_state state;
> +    enum rpmi_hart_hw_state wfi_state;
> +    uint64_t start_addr;
> +};
> +
> +/*
> + * RPMI requests and queued CPU work hold BQL. Natural WFI transitions use an
> + * atomic armed-state check and take BQL only when a transition is pending.
> + */
> +static RiscvRpmiHsmHart *riscv_rpmi_hsm_hart(RiscvRpmiState *s,
> +                                              uint32_t hart_index)
> +{
> +    if (!s->hsm_harts || hart_index >= s->hart_count ||
> +        !s->hsm_harts[hart_index].cpu) {
> +        return NULL;
> +    }
> +
> +    return &s->hsm_harts[hart_index];
> +}
> +static void riscv_rpmi_hsm_wfi(CPUState *cpu, bool entering, void *opaque)
> +{
> +    RiscvRpmiHsmHart *hart = opaque;
> +    enum rpmi_hart_hw_state wfi_state;
> +    bool need_bql = !bql_locked();
> +    bool changed = false;
> +
> +    wfi_state = qatomic_read(&hart->wfi_state);
> +    if (wfi_state == RPMI_HART_HW_STATE_MAX) {
> +        return;
> +    }
> +    if (need_bql) {
> +        bql_lock();
> +    }
> +
> +    wfi_state = qatomic_read(&hart->wfi_state);
> +    if (entering && wfi_state == RPMI_HART_HW_STATE_STOPPED) {
> +        qatomic_set(&hart->wfi_state, RPMI_HART_HW_STATE_MAX);
> +        riscv_cpu_set_powered_off(cpu, true);
> +        hart->state = RPMI_HART_HW_STATE_STOPPED;
> +        changed = true;
> +    } else if (wfi_state == RPMI_HART_HW_STATE_SUSPENDED) {
> +        hart->state = entering ? RPMI_HART_HW_STATE_SUSPENDED :
> +                                 RPMI_HART_HW_STATE_STARTED;
> +        if (!entering) {
> +            qatomic_set(&hart->wfi_state, RPMI_HART_HW_STATE_MAX);
> +        }
> +        changed = true;
> +    }
> +
> +    if (changed) {
> +        rpmi_hsm_process_state_changes(hart->rpmi->hsm);
> +    }
> +    if (need_bql) {
> +        bql_unlock();
> +    }
> +}
> +
> +static void riscv_rpmi_hsm_set_observer(CPUState *cpu, run_on_cpu_data data)
> +{
> +    riscv_cpu_set_wfi_observer(cpu, riscv_rpmi_hsm_wfi, data.host_ptr);
> +}
> +
> +static void riscv_rpmi_hsm_clear_observer(CPUState *cpu, run_on_cpu_data data)
> +{
> +    riscv_cpu_set_wfi_observer(cpu, NULL, NULL);
> +    riscv_cpu_set_powered_off(cpu, false);
> +    cpu->halted = false;
> +    cpu_resume(cpu);
> +}
> +
> +static void riscv_rpmi_hsm_start_cpu(CPUState *cpu, run_on_cpu_data data)
> +{
> +    RiscvRpmiHsmHart *hart = data.host_ptr;
> +
> +    g_assert(bql_locked());
> +    riscv_cpu_handle_wfi_resume(cpu);
> +    cpu_set_pc(cpu, hart->start_addr);
> +    riscv_cpu_set_powered_off(cpu, false);
> +    cpu->halted = false;
> +    cpu_resume(cpu);
> +    hart->state = RPMI_HART_HW_STATE_STARTED;
> +    rpmi_hsm_process_state_changes(hart->rpmi->hsm);
> +}
> +
> +static void riscv_rpmi_hsm_replay_wfi(CPUState *cpu, run_on_cpu_data data)
> +{
> +    riscv_cpu_replay_wfi_observer(cpu);
> +}
> +
> +static enum rpmi_error riscv_rpmi_hsm_start_prepare(
> +    void *priv, rpmi_uint32_t hart_index, rpmi_uint64_t start_addr)
> +{
> +    RiscvRpmiHsmHart *hart = riscv_rpmi_hsm_hart(priv, hart_index);
> +
> +    g_assert(bql_locked());
> +    if (!hart) {
> +        return RPMI_ERR_INVALID_PARAM;
> +    }
> +
> +    hart->start_addr = start_addr;
> +    async_run_on_cpu(hart->cpu, riscv_rpmi_hsm_start_cpu,
> +                     RUN_ON_CPU_HOST_PTR(hart));
> +    return RPMI_SUCCESS;
> +}
> +
> +/* librpmi requires finalize hooks even when QEMU has no second phase. */
> +static void riscv_rpmi_hsm_start_finalize(void *priv,
> +                                          rpmi_uint32_t hart_index,
> +                                          rpmi_uint64_t start_addr)
> +{
> +}
> +
> +static enum rpmi_error riscv_rpmi_hsm_arm_wfi(
> +    RiscvRpmiState *s, uint32_t hart_index, enum rpmi_hart_hw_state state)
> +{
> +    RiscvRpmiHsmHart *hart = riscv_rpmi_hsm_hart(s, hart_index);
> +
> +    g_assert(bql_locked());
> +    if (!hart) {
> +        return RPMI_ERR_INVALID_PARAM;
> +    }
> +
> +    qatomic_set(&hart->wfi_state, state);
> +    async_run_on_cpu(hart->cpu, riscv_rpmi_hsm_replay_wfi,
> +                     RUN_ON_CPU_NULL);
> +    return RPMI_SUCCESS;
> +}
> +
> +static enum rpmi_error riscv_rpmi_hsm_stop_prepare(void *priv,
> +                                                    rpmi_uint32_t hart_index)
> +{
> +    return riscv_rpmi_hsm_arm_wfi(priv, hart_index,
> +                                  RPMI_HART_HW_STATE_STOPPED);
> +}
> +
> +static void riscv_rpmi_hsm_stop_finalize(void *priv,
> +                                         rpmi_uint32_t hart_index)
> +{
> +}
> +
> +static enum rpmi_error riscv_rpmi_hsm_suspend_prepare(
> +    void *priv, rpmi_uint32_t hart_index,
> +    const struct rpmi_hsm_suspend_type *suspend_type,
> +    rpmi_uint64_t resume_addr)
> +{
> +    if (!suspend_type) {
> +        return RPMI_ERR_INVALID_PARAM;
> +    }
> +
> +    return riscv_rpmi_hsm_arm_wfi(priv, hart_index,
> +                                  RPMI_HART_HW_STATE_SUSPENDED);
> +}
> +
> +static void riscv_rpmi_hsm_suspend_finalize(
> +    void *priv, rpmi_uint32_t hart_index,
> +    const struct rpmi_hsm_suspend_type *suspend_type,
> +    rpmi_uint64_t resume_addr)
> +{
> +}
> +
> +static enum rpmi_hart_hw_state riscv_rpmi_hsm_get_hw_state(
> +    void *priv, rpmi_uint32_t hart_index)
> +{
> +    RiscvRpmiHsmHart *hart = riscv_rpmi_hsm_hart(priv, hart_index);
> +
> +    g_assert(bql_locked());
> +    return hart ? hart->state : RPMI_HART_HW_STATE_STOPPED;
> +}
> +
> +static const struct rpmi_hsm_platform_ops riscv_rpmi_hsm_ops = {
> +    .hart_get_hw_state = riscv_rpmi_hsm_get_hw_state,
> +    .hart_start_prepare = riscv_rpmi_hsm_start_prepare,
> +    .hart_start_finalize = riscv_rpmi_hsm_start_finalize,
> +    .hart_stop_prepare = riscv_rpmi_hsm_stop_prepare,
> +    .hart_stop_finalize = riscv_rpmi_hsm_stop_finalize,
> +    .hart_suspend_prepare = riscv_rpmi_hsm_suspend_prepare,
> +    .hart_suspend_finalize = riscv_rpmi_hsm_suspend_finalize,
> +};
> +
> +static bool riscv_rpmi_hsm_create_external(
> +    RiscvRpmiState *s, struct rpmi_service_group **group, Error **errp)
> +{
> +    s->hsm = rpmi_hsm_create(s->hart_count, s->hart_ids,
> +                             ARRAY_SIZE(riscv_rpmi_hsm_suspend_types),
> +                             riscv_rpmi_hsm_suspend_types,
> +                             &riscv_rpmi_hsm_ops, s);
> +    if (!s->hsm) {
> +        error_setg(errp, "failed to create RPMI HSM context");
> +        return false;
> +    }
> +
> +    *group = rpmi_service_group_hsm_create(s->hsm);
> +    if (!*group) {
> +        rpmi_hsm_destroy(s->hsm);
> +        s->hsm = NULL;
> +        error_setg(errp, "failed to create RPMI HSM service group");
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static void riscv_rpmi_hsm_destroy_external(RiscvRpmiState *s)
> +{
> +    if (s->hsm_group) {
> +        rpmi_env_free_lock(s->hsm_group->lock);
> +        s->hsm_group->lock = NULL;
> +        rpmi_service_group_hsm_destroy(s->hsm_group);
> +        s->hsm_group = NULL;
> +    }
> +    if (s->hsm) {
> +        rpmi_hsm_destroy(s->hsm);
> +        s->hsm = NULL;
> +    }
> +}
> +
> +static void riscv_rpmi_hsm_reset_cpu(CPUState *cpu, run_on_cpu_data data)
> +{
> +    riscv_cpu_handle_wfi_resume(cpu);
> +    riscv_cpu_set_powered_off(cpu, false);
> +    cpu->halted = false;
> +}
> +
> +bool riscv_rpmi_hsm_add(RiscvRpmiState *s, Error **errp)
> +{
> +    struct rpmi_service_group *group;
> +
> +    if (s->hsm_group) {
> +        error_setg(errp, "duplicate RPMI HSM service descriptor");
> +        return false;
> +    }
> +    if (!s->hart_count || !s->hart_ids) {
> +        error_setg(errp, "RPMI HSM service requires hart IDs");
> +        return false;
> +    }
> +
> +    s->hsm_harts = g_new0(RiscvRpmiHsmHart, s->hart_count);
> +    for (uint32_t i = 0; i < s->hart_count; i++) {
> +        RiscvRpmiHsmHart *hart = &s->hsm_harts[i];
> +
> +        hart->rpmi = s;
> +        hart->cpu = cpu_by_arch_id(s->hart_ids[i]);
> +        hart->state = RPMI_HART_HW_STATE_STARTED;
> +        qatomic_set(&hart->wfi_state, RPMI_HART_HW_STATE_MAX);
> +    }
> +
> +    if (!riscv_rpmi_hsm_create_external(s, &group, errp)) {
> +        g_clear_pointer(&s->hsm_harts, g_free);
> +        return false;
> +    }
> +    if (!riscv_rpmi_context_add_group(s, group, "HSM", errp)) {
> +        s->hsm_group = group;
> +        riscv_rpmi_hsm_destroy_external(s);
> +        g_clear_pointer(&s->hsm_harts, g_free);
> +        return false;
> +    }
> +
> +    s->hsm_group = group;
> +    for (uint32_t i = 0; i < s->hart_count; i++) {
> +        RiscvRpmiHsmHart *hart = &s->hsm_harts[i];
> +
> +        if (hart->cpu) {
> +            run_on_cpu(hart->cpu, riscv_rpmi_hsm_set_observer,
> +                       RUN_ON_CPU_HOST_PTR(hart));
> +        }
> +    }
> +    return true;
> +}
> +
> +void riscv_rpmi_hsm_remove(RiscvRpmiState *s)
> +{
> +    if (!s->hsm_harts) {
> +        return;
> +    }
> +
> +    for (uint32_t i = 0; i < s->hart_count; i++) {
> +        CPUState *cpu = s->hsm_harts[i].cpu;
> +
> +        if (cpu) {
> +            run_on_cpu(cpu, riscv_rpmi_hsm_clear_observer, RUN_ON_CPU_NULL);
> +        }
> +    }
> +    riscv_rpmi_context_remove_group(s, s->hsm_group);
> +    riscv_rpmi_hsm_destroy_external(s);
> +    g_clear_pointer(&s->hsm_harts, g_free);
> +}
> +
> +bool riscv_rpmi_hsm_reset(RiscvRpmiState *s, Error **errp)
> +{
> +    struct rpmi_service_group *group = NULL;
> +
> +    if (!s->hsm_harts) {
> +        return true;
> +    }
> +
> +    for (uint32_t i = 0; i < s->hart_count; i++) {
> +        RiscvRpmiHsmHart *hart = &s->hsm_harts[i];
> +
> +        if (hart->cpu) {
> +            run_on_cpu(hart->cpu, riscv_rpmi_hsm_reset_cpu,
> +                       RUN_ON_CPU_NULL);
> +        }
> +        hart->state = RPMI_HART_HW_STATE_STARTED;
> +        qatomic_set(&hart->wfi_state, RPMI_HART_HW_STATE_MAX);
> +    }
> +
> +    riscv_rpmi_context_remove_group(s, s->hsm_group);
> +    riscv_rpmi_hsm_destroy_external(s);
> +    if (!riscv_rpmi_hsm_create_external(s, &group, errp)) {
> +        return false;
> +    }
> +    if (!riscv_rpmi_context_add_group(s, group, "HSM", errp)) {
> +        s->hsm_group = group;
> +        riscv_rpmi_hsm_destroy_external(s);
> +        return false;
> +    }
> +    s->hsm_group = group;
> +    return true;
> +}
> diff --git a/hw/misc/riscv_rpmi_internal.h b/hw/misc/riscv_rpmi_internal.h
> index e5880aebe2..e56dba5b1a 100644
> --- a/hw/misc/riscv_rpmi_internal.h
> +++ b/hw/misc/riscv_rpmi_internal.h
> @@ -27,8 +27,11 @@ bool riscv_rpmi_context_add_group(RiscvRpmiState *s,
>                                     Error **errp);
>   void riscv_rpmi_context_remove_group(RiscvRpmiState *s,
>                                        struct rpmi_service_group *group);
> -
>   bool riscv_rpmi_sysreset_add(RiscvRpmiState *s, Error **errp);
>   void riscv_rpmi_sysreset_remove(RiscvRpmiState *s);
>   
> +bool riscv_rpmi_hsm_add(RiscvRpmiState *s, Error **errp);
> +void riscv_rpmi_hsm_remove(RiscvRpmiState *s);
> +bool riscv_rpmi_hsm_reset(RiscvRpmiState *s, Error **errp);
> +
>   #endif
> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
> index 1e313e078e..32aa13325e 100644
> --- a/hw/riscv/virt.c
> +++ b/hw/riscv/virt.c
> @@ -485,6 +485,11 @@ static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
>           .compatible = "riscv,rpmi-system-reset",
>           .service_group = RPMI_SRVGRP_SYSTEM_RESET,
>       },
> +    {
> +        .node_name = "hsm",
> +        .compatible = "riscv,rpmi-hsm",
> +        .service_group = RPMI_SRVGRP_HSM,
> +    },
>   };
>   
>   static uint32_t virt_rpmi_service_count(void)
> diff --git a/include/hw/misc/riscv_rpmi.h b/include/hw/misc/riscv_rpmi.h
> index 1ab648359d..3a240941cd 100644
> --- a/include/hw/misc/riscv_rpmi.h
> +++ b/include/hw/misc/riscv_rpmi.h
> @@ -42,6 +42,8 @@ struct rpmi_context;
>   struct rpmi_service_group;
>   struct rpmi_shmem;
>   struct rpmi_transport;
> +struct rpmi_hsm;
> +typedef struct RiscvRpmiHsmHart RiscvRpmiHsmHart;
>   
>   typedef struct RiscvRpmiMachineOps {
>       void (*system_reset)(void);
> @@ -82,6 +84,9 @@ struct RiscvRpmiState {
>       char *platform_info;
>       const RiscvRpmiMachineOps *machine_ops;
>       struct rpmi_service_group *sysreset_group;
> +    struct rpmi_hsm *hsm;
> +    struct rpmi_service_group *hsm_group;
> +    RiscvRpmiHsmHart *hsm_harts;
>       uint32_t *hart_ids;
>       uint32_t hart_count;
>       const RiscvRpmiServiceConfig *services;
> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
> index 61234842e3..f6b6023835 100644
> --- a/target/riscv/cpu-qom.h
> +++ b/target/riscv/cpu-qom.h
> @@ -64,4 +64,20 @@
>   
>   OBJECT_DECLARE_CPU_TYPE(RISCVCPU, RISCVCPUClass, RISCV_CPU)
>   
> +#ifndef CONFIG_USER_ONLY
> +/*
> + * WFI observers persist across entries and exits. Access observers and WFI
> + * state only on the target CPU thread; use run_on_cpu() to register or remove
> + * an observer and drain earlier CPU work before freeing its opaque state.
> + */
> +void riscv_cpu_set_wfi_observer(
> +    CPUState *cpu,
> +    void (*observer)(CPUState *cpu, bool entering, void *opaque),
> +    void *opaque);
> +void riscv_cpu_handle_wfi(CPUState *cpu);
> +void riscv_cpu_handle_wfi_resume(CPUState *cpu);
> +void riscv_cpu_replay_wfi_observer(CPUState *cpu);
> +void riscv_cpu_set_powered_off(CPUState *cpu, bool powered_off);
> +#endif
> +
>   #endif /* RISCV_CPU_QOM_H */
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 5a0529fbda..e516a6b98f 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -58,6 +58,61 @@ const uint32_t misa_bits[] = {RVI, RVE, RVM, RVA, RVF, RVD, RVV,
>    */
>   #define RISCV_CPU_MARCHID 42
>   
> +#ifndef CONFIG_USER_ONLY
> +void riscv_cpu_set_wfi_observer(CPUState *cpu,
> +                                void (*observer)(CPUState *, bool, void *),
> +                                void *opaque)
> +{
> +    RISCVCPU *rcpu = RISCV_CPU(cpu);
> +
> +    g_assert(qemu_cpu_is_self(cpu));
> +    rcpu->wfi_observer = observer;
> +    rcpu->wfi_observer_opaque = opaque;
> +}
> +
> +void riscv_cpu_handle_wfi(CPUState *cpu)
> +{
> +    RISCVCPU *rcpu = RISCV_CPU(cpu);
> +
> +    g_assert(qemu_cpu_is_self(cpu));
> +    rcpu->wfi_active = true;
> +    if (rcpu->wfi_observer) {
> +        rcpu->wfi_observer(cpu, true, rcpu->wfi_observer_opaque);
> +    }
> +}
> +
> +void riscv_cpu_handle_wfi_resume(CPUState *cpu)
> +{
> +    RISCVCPU *rcpu = RISCV_CPU(cpu);
> +
> +    g_assert(qemu_cpu_is_self(cpu));
> +    if (!rcpu->wfi_active) {
> +        return;
> +    }
> +    rcpu->wfi_active = false;
> +    if (rcpu->wfi_observer) {
> +        rcpu->wfi_observer(cpu, false, rcpu->wfi_observer_opaque);
> +    }
> +}
> +
> +void riscv_cpu_replay_wfi_observer(CPUState *cpu)
> +{
> +    RISCVCPU *rcpu = RISCV_CPU(cpu);
> +
> +    g_assert(qemu_cpu_is_self(cpu));
> +    if (rcpu->wfi_active && rcpu->wfi_observer) {
> +        rcpu->wfi_observer(cpu, true, rcpu->wfi_observer_opaque);
> +    }
> +}
> +
> +void riscv_cpu_set_powered_off(CPUState *cpu, bool powered_off)
> +{
> +    RISCVCPU *rcpu = RISCV_CPU(cpu);
> +
> +    qatomic_set(&rcpu->powered_off, powered_off);
> +}
> +#endif
> +
>   /*
>    * From vector_helper.c
>    * Note that vector data is stored in host-endian 64-bit chunks,
> @@ -967,6 +1022,10 @@ static bool riscv_cpu_has_work(CPUState *cs)
>   {
>       RISCVCPU *cpu = RISCV_CPU(cs);
>       CPURISCVState *env = &cpu->env;
> +
> +    if (qatomic_read(&cpu->powered_off)) {
> +        return false;
> +    }
>       /*
>        * Definition of the WFI instruction requires it to ignore the privilege
>        * mode and delegation registers, but respect individual enables
> @@ -988,6 +1047,8 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
>           mcc->parent_phases.hold(obj, type);
>       }
>   #ifndef CONFIG_USER_ONLY
> +    riscv_cpu_set_powered_off(cs, false);
> +    cpu->wfi_active = false;
>       env->misa_mxl = mcc->def->misa_mxl_max;
>       env->priv = PRV_M;
>       env->mstatus &= ~(MSTATUS_MIE | MSTATUS_MPRV);
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index 49a1186bdb..ac79397858 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -577,6 +577,13 @@ struct ArchCPU {
>   
>       CPURISCVState env;
>   
> +#ifndef CONFIG_USER_ONLY
> +    void (*wfi_observer)(CPUState *, bool, void *);
> +    void *wfi_observer_opaque;
> +    bool wfi_active;
> +    bool powered_off;
> +#endif
> +
>       GDBFeature dyn_csr_feature;
>       GDBFeature dyn_vreg_feature;
>   
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index f9c79fe6b9..b0fb3c2cf8 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -644,6 +644,10 @@ void HELPER(wfi)(CPURISCVState *env)
>               return;
>           }
>           cs->halted = 1;
> +#ifndef CONFIG_USER_ONLY
> +        /* Publish WFI only after QEMU has entered the halted state. */
> +        riscv_cpu_handle_wfi(cs);
> +#endif
>           cs->exception_index = EXCP_HLT;
>           cpu_loop_exit(cs);
>       }
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 2a7796c382..2bd198c016 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -305,6 +305,7 @@ const TCGCPUOps riscv_tcg_ops = {
>       .tlb_fill = riscv_cpu_tlb_fill,
>       .pointer_wrap = riscv_pointer_wrap,
>       .cpu_exec_enter = riscv_cpu_exec_enter,
> +    .leaving_halt = riscv_cpu_handle_wfi_resume,
>       .cpu_exec_interrupt = riscv_cpu_exec_interrupt,
>       .cpu_exec_reset = cpu_reset,
>       .do_interrupt = riscv_cpu_do_interrupt,


