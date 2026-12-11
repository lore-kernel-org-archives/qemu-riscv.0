Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3222606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 12:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ISqyC+Kb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NhYKhq4M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc05T-0002K6-F8; Fri, 11 Dec 2026 07:50:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc05N-0002Il-P6
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 07:50:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc05I-0004yZ-Gg
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 07:50:51 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pCOV2380305
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 12:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zMwKCFPbd90pseuQqqAsES/XicEDGMGEF7d/UHZ0Zns=; b=ISqyC+Kbl2Ybb+e+
 WUsQy5Mwl1Y/xrVz81PKwNnyXs3EJebCJYEMBIlhm42PsF3yam7Ce/S05M1RcIm5
 42Zb+RXymSAtbfyJI/7pIdtOz/CfL51CDB52IvSYyFy/kHnaKM/duL4EMVXtPMsf
 fEYxw2AxrdGOtSnj1bBzHqKwwYsX1hIhcl9+Ga+q9bARowulsOOgLcm5as1rMK6E
 oJ0xNk6gkMRJZG2IUMP7AOSFbY7RZgp2zGSXB4n5kQhTQCy2T5I9c6AmxkTxt1sR
 U4So/g8fgPFwHDq/nBcrKRNV3+Beu2dANrvAn00dgqpte3dyx2fZHYykb4fBj9dH
 203jsg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbae0e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 12:50:44 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921246186bfso19341246d6.0
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 04:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796993444; x=1797598244; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zMwKCFPbd90pseuQqqAsES/XicEDGMGEF7d/UHZ0Zns=;
 b=NhYKhq4M6WbodrYVvEZn2ZcvqMeANJSXxRYBggp3soAGkvmkR9XsPh/6QqRuJSfWCn
 /FiJ/dwmbzi+5/ZowU/yJ05y1O/maE5Dp8d1ERqfv7U1lkbKVMgWaxhuJbjPt3BVDKNE
 aXzBRkp40tAh555/6H1akT7ao+k+dJz+1a4a1PTWgXjqujU0X8HJXz8tIGO8Af9t0vRv
 YYpYXv+qvcHeZYg8vAS7Nfut/Z4kmR13IlMxKPvhqMrjLzeJeZl7oJ++CLn6RhmZagYG
 8dXsQ2HF5b5ikOfV0OPK76Wv5nzYK4ERZGXEKlv5PSpirYfc0sOhLEvELilC+DeCdNr9
 Wxwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796993444; x=1797598244;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zMwKCFPbd90pseuQqqAsES/XicEDGMGEF7d/UHZ0Zns=;
 b=IeEVghrWMUOS4DKS+ROBlSP/7VmQWmpUpI2sgztubSstsHc2UiMky3/diMNTD1rnB3
 R1w2goL7mYBKyHrkOxtTpOo443nR5g7d/hoeiHJ1PnxZPHodiP3iTgxuRmHqk6SumqJh
 2WrmEDmR7WppT4NXk1KGXORa8wDjEspafiArFeVn0/gbpi9SVJDU7curpQ35C6Kvv3LD
 aVFSuFTQPGoTPExr/shx7jBcAWFKkvIC8gAzoKbkM8zYtKxj/P3yY3WuwqZJazFz3WF1
 27yErkDWNghJlC8XrzCw2Sp6/3bnnAycO1xvYKDQehQJatnAeV3lTUZ85BAKDHwQ9SsT
 /gzQ==
X-Gm-Message-State: AB4q+uFFry43qINZKIWvCfPK18J92pEopqyld6FHUcdi2lnNvspxNX+U
 IE+JNy/XBSHWbT7O3Q2o0ZKDLHDXN4Xni6CZ6PvelGzYdW0gdvnHBXHRI1JH3y0kWWEkMIzYHKL
 EP4Vw2RCql60RWOPRGjREqMPYq86pBjcLsfvJ5uzI0kdLPhNrpxRYEG5jVA==
X-Gm-Gg: AZFdTZc3ZB59CH8PzhtnAQsqyOGgNMOPewHKL77p6HOkJ1G9jrSGWfZI6LWuik4gVLy
 dhgAXnywL7a37N7Lz71yTyvT9FsFy2lJ8oEFIUPXtvjgYzHMunn1tqm7jFqopHNYd6KxWfBWBrP
 b1pFfhuoEmRhWOQxW9OQ4zHDUEL+3af+9ndTV1stLwU6QovTgSEZdUEmEYgipx387fcG3PcSaHE
 ryikRlDKgbRGsoLRZEwiWFS7L+Eav3fJadPjHQhfbZlRkUEKT1TuA8p1YdGKYpZ5F+I0QDxoDGR
 kIf6hfVQFEn1HYxHVxT3H2ym1ACGigoL1OTqsUztPFMbEZGL98rddjqA2ipgm1UalmWlu/k6Bn4
 nJ2WxBI54DH6su9TDksNhUbYBlvaqB1Ip/4UadBzBAfxOH3AgiaMp4a6afQeBa2nKAiRNWmelGl
 CYlCMaM42MjQ==
X-Received: by 2002:a05:6214:194a:b0:923:f0b3:e917 with SMTP id
 6a1803df08f44-923f0b3ea4fmr4967966d6.55.1796993444041; 
 Fri, 11 Dec 2026 04:50:44 -0800 (PST)
X-Received: by 2002:a05:6214:194a:b0:923:f0b3:e917 with SMTP id
 6a1803df08f44-923f0b3ea4fmr4967526d6.55.1796993443604; 
 Fri, 11 Dec 2026 04:50:43 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3ecc166sm20833226d6.28.2026.12.11.04.50.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 04:50:43 -0800 (PST)
Message-ID: <32f4856c-f922-44ac-9406-85adc84527ca@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:50:37 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] hw/riscv: add cache_level and node properties to
 CBQRI controllers
To: Drew Fustini <fustini@kernel.org>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>, Weiwei Li <liwei1518@gmail.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicolas Pitre <npitre@baylibre.com>,
 =?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>,
 Atish Patra <atish.patra@linux.dev>,
 =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
 yunhui cui <cuiyunhui@bytedance.com>,
 Chen Pei <cp0613@linux.alibaba.com>, guo.wenjia23@zte.com.cn,
 liu.qingtao2@zte.com.cn, Jinjie Ruan <ruanjinjie@huawei.com>,
 Jinjie Ruan <2118537295@qq.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Vasudevan Srinivasan <vasu@rivosinc.com>
References: <20261129-riscv-rqsc-v3-0-dc15db6e9915@kernel.org>
 <20261129-riscv-rqsc-v3-1-dc15db6e9915@kernel.org>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261129-riscv-rqsc-v3-1-dc15db6e9915@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXxXeUsciSaptQ
 Y/K3NEOY9eSLwDZn6YdDWLVx27JPsKX3a64dxyTenoOPrYRmmie6d7vLppMnj8SvROuZSXan1Rq
 OnKXGkm6FNHZDEk6JnRr4CTgnIM/IX4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX+02krRdOB+Z2
 8A9h+ZTHRQrltMAjck02eT19P/uJz/h/W61Hzb3y35u+YFh6KvQ28PMSbZ2oSzISyivEhaupAb0
 KX/IVmmzwKXAErmTgECpMW9PiR3hRu4HF6yKGGlWkrCP7AfK4Q9a+PFFBgpgRuNX29bb1uAUL06
 aQUdhKf75AKunpeWouP92pdCQIS3ZDuA6SlDBIQeq3REKPG8l4of3AJ37AvoJPdk9eWJYkA2W44
 bUTjmN8NKbfuB7vncKpTmXSvY9t4e/rUyC7qhc3uDcr4tPaQ299SJwqd3m4dMhWJjPGCPH0U8Yj
 anJfUbBLzDkse1ld3Z2xm7sv4TQdHE7pzOZNVjzlhWK7XkbnrzQk4Sz4Vv5gwb3BO/6OWDG9lwX
 IzZPuxdKglKco/uw2svdnbhWkpeeWfoY3G0hXOW2AJC2r2A317lwwTTBzi372Z3dtvEYRJar5SZ
 eraa+LaUxQGOilgefaQ==
X-Proofpoint-ORIG-GUID: cFkUCWO5QkQs4lZ1QMFShOmrTVkIWnup
X-Proofpoint-GUID: cFkUCWO5QkQs4lZ1QMFShOmrTVkIWnup
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf1a5 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zZYK2YTOubEwEHML3x8A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/2026 3:45 AM, Drew Fustini wrote:
> The ACPI RQSC table specifies which cache a capacity controller backs
> and which proximity domain a bandwidth controller serves.
> 
> Add a cache_level property to the capacity controller. It accepts 2 or
> 3 and defaults to 2. Add a node property to the bandwidth controller. It
> defaults to 0 and rejects a node the machine does not have.
> 
> Signed-off-by: Drew Fustini <fustini@kernel.org>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/cbqri_bandwidth.c | 13 +++++++++++++
>   hw/riscv/cbqri_capacity.c  | 41 +++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 54 insertions(+)
> 
> diff --git a/hw/riscv/cbqri_bandwidth.c b/hw/riscv/cbqri_bandwidth.c
> index bd8cf2b50e4c..6c33d1738d27 100644
> --- a/hw/riscv/cbqri_bandwidth.c
> +++ b/hw/riscv/cbqri_bandwidth.c
> @@ -17,7 +17,9 @@
>   #include "hw/core/sysbus.h"
>   #include "migration/vmstate.h"
>   #include "target/riscv/cpu.h"
> +#include "hw/core/boards.h"
>   #include "hw/riscv/cbqri.h"
> +#include "system/numa.h"
>   
>   /* Property defaults, shared with riscv_cbqri_bc_caps_init() */
>   #define BC_DEFAULT_MAX_MCIDS    256
> @@ -139,6 +141,7 @@ typedef struct RiscvCbqriBandwidthState {
>   
>       uint16_t nbwblks;
>       uint16_t mrbwb;
> +    uint32_t node;
>   
>       bool supports_at_code;
>   
> @@ -542,12 +545,21 @@ static const MemoryRegionOps riscv_cbqri_bc_ops = {
>   static void riscv_cbqri_bc_realize(DeviceState *dev, Error **errp)
>   {
>       RiscvCbqriBandwidthState *bc = RISCV_CBQRI_BC(dev);
> +    MachineState *ms = MACHINE(qdev_get_machine());
> +    unsigned int nb_nodes = ms->numa_state ? ms->numa_state->num_nodes : 0;
>   
>       if (!bc->mmio_base) {
>           error_setg(errp, "mmio_base property not set");
>           return;
>       }
>   
> +    /* Without -numa there is a single implicit node 0. */
> +    if (bc->node >= MAX(nb_nodes, 1)) {
> +        error_setg(errp, "node %u out of range, %u NUMA node(s)",
> +                   bc->node, MAX(nb_nodes, 1));
> +        return;
> +    }
> +
>       if (bc->nb_rcids == 0) {
>           error_setg(errp, "max_rcids must be at least 1");
>           return;
> @@ -638,6 +650,7 @@ static const Property riscv_cbqri_bc_properties[] = {
>                          BC_DEFAULT_NBWBLKS),
>       DEFINE_PROP_UINT16("mrbwb", RiscvCbqriBandwidthState, mrbwb,
>                          BC_DEFAULT_MRBWB),
> +    DEFINE_PROP_UINT32("node", RiscvCbqriBandwidthState, node, 0),
>   
>       DEFINE_PROP_BOOL("at_code", RiscvCbqriBandwidthState,
>                        supports_at_code, true),
> diff --git a/hw/riscv/cbqri_capacity.c b/hw/riscv/cbqri_capacity.c
> index 0c572aa8b02f..288f0b9e0d77 100644
> --- a/hw/riscv/cbqri_capacity.c
> +++ b/hw/riscv/cbqri_capacity.c
> @@ -10,11 +10,14 @@
>   
>   #include "qemu/osdep.h"
>   #include "qapi/error.h"
> +#include "qapi/qapi-builtin-type-infos.h"
> +#include "qapi/visitor.h"
>   #include "qemu/error-report.h"
>   #include "qemu/log.h"
>   #include "qemu/module.h"
>   #include "qemu/bitmap.h"
>   #include "hw/core/qdev-properties.h"
> +#include "hw/core/qdev-prop-internal.h"
>   #include "hw/core/sysbus.h"
>   #include "migration/vmstate.h"
>   #include "target/riscv/cpu.h"
> @@ -127,6 +130,7 @@ typedef struct RiscvCbqriCapacityState {
>       uint16_t nb_rcids;
>   
>       uint16_t ncblks;
> +    uint8_t cache_level;
>   
>       bool supports_at_code;
>   
> @@ -657,6 +661,41 @@ static void riscv_cbqri_cc_reset_hold(Object *obj, ResetType type)
>       }
>   }
>   
> +static void prop_cache_level_set(Object *obj, Visitor *v, const char *name,
> +                                 void *opaque, Error **errp)
> +{
> +    RiscvCbqriCapacityState *cc = RISCV_CBQRI_CC(obj);
> +    uint8_t value;
> +
> +    if (!visit_type_uint8(v, name, &value, errp)) {
> +        return;
> +    }
> +
> +    if (value != 2 && value != 3) {
> +        error_setg(errp, "cache_level must be 2 or 3");
> +        return;
> +    }
> +
> +    cc->cache_level = value;
> +}
> +
> +static void prop_cache_level_get(Object *obj, Visitor *v, const char *name,
> +                                 void *opaque, Error **errp)
> +{
> +    uint8_t value = RISCV_CBQRI_CC(obj)->cache_level;
> +
> +    visit_type_uint8(v, name, &value, errp);
> +}
> +
> +static const PropertyInfo prop_cache_level = {
> +    .type = "uint8",
> +    .qapi_type = &uint8_type_info,
> +    .description = "Level of the cache the controller backs, 2 or 3",
> +    .get = prop_cache_level_get,
> +    .set = prop_cache_level_set,
> +    .set_default_value = qdev_propinfo_set_default_value_uint,
> +};
> +
>   static const Property riscv_cbqri_cc_properties[] = {
>       DEFINE_PROP_UINT64("mmio_base", RiscvCbqriCapacityState, mmio_base, 0),
>   
> @@ -666,6 +705,8 @@ static const Property riscv_cbqri_cc_properties[] = {
>                          CC_DEFAULT_MAX_RCIDS),
>       DEFINE_PROP_UINT16("ncblks", RiscvCbqriCapacityState, ncblks,
>                          CC_DEFAULT_NCBLKS),
> +    DEFINE_PROP_UNSIGNED("cache_level", RiscvCbqriCapacityState,
> +                         cache_level, 2, prop_cache_level, uint8_t),
>   
>       DEFINE_PROP_BOOL("at_code", RiscvCbqriCapacityState,
>                        supports_at_code, true),
> 


