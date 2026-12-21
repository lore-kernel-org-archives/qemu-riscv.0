Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA40606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 14:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkSoiKbx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffM/x9gb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfeWl-0002LP-Sy; Mon, 21 Dec 2026 09:38:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfeW6-0002GX-S3
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 09:37:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfeW0-0003Lp-4P
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 09:37:30 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVIBs3295742
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 14:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AD1Yo2S2c26TRLyk8kNKj28DdcnfE2yAK2ddZqLNwzU=; b=lkSoiKbxi1Fai6cp
 5M2kYv3270fJnNdy076sK6PHoGxtRWhp0tQ8P+xM6/nH+OQQoqqmZEbZWL8WavuY
 ox1nlfcdOr1gkcbsAqH4O/oSh5afs0gR+HD7JktgymzTmirwrTRKWMhLvx0UF+9/
 k3SyEqEv8zkXgJVjFg9ac2rumF8Ktk8jWc+VXiiPKb6v5ot+ufPBmvgIMBV2mYA4
 BxuaaG7Ot9vPFSi5QAJryJ1KfVNrtP8WwGazKgx1aos6ic7nvA9U2y47ohbijVAU
 D1L9Smw+5FV1xBz1ksYjpt2IbaZNaIzeV1/XL0Sm6Id6itbB4jtVHbr6hklJsxwH
 PRrVyw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qskm0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 14:37:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55f803d850aso30076261cf.2
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 06:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797863845; x=1798468645; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AD1Yo2S2c26TRLyk8kNKj28DdcnfE2yAK2ddZqLNwzU=;
 b=ffM/x9gbfXH4qMX6/dvsu2xV8VqarmngVupWo1Dp+4v9px8PFDgKc/cuTIAVFI2i3Y
 98kv8zb6LpYipMTR0k2lla2VAWk0omHI5PsrfgXJkuveE+DtP+KhDwerHW4GXNIPB5xV
 T8n3krfMLIyY3cfV/LJI6Mb+XeOrRNKawF2SQyg3duwulMbuDvacFULMxPxXHURusmH4
 Ree21ZKgfJbIvT46bJLwfE2hAPep8IXBWZZF5OXuelYV7+UsQ6SgBLSh1XDsNfh3E/0p
 smLdM7xebpeyEd+L4xKpdjoG01E1amioeUO3tvt5w+aS5Azzh6eCpRaek8brJp2RD3Fl
 hrbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797863845; x=1798468645;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AD1Yo2S2c26TRLyk8kNKj28DdcnfE2yAK2ddZqLNwzU=;
 b=tx5Ln5av2vj+cvkdBzwiYW3f6X2mpn7W+x7Aji6+vE1H9N30qXsp/bJ1c28JZk4gpl
 5b8a1ITiLY8KPR/Lh+aBYscfvZuz92iZmct7bKZGaJyS40VRMwnY4+HkkaKfNeIm/gP1
 xdCoZexl8IxVZ+l0gEfNncD5oS5U5zj26BU7i4UUuysihv8yZpMvfEA/BwIYyADcKf2E
 ehX5QaQTnmxiHBUi1mYySfUWZA2AyjuBq+zGa1VH3OQm8eyW56j1ViAScaKGHhp4dgSL
 sQPaZfYNrDnxqVsSYpSgpyMQIHngYNnRdQK6nHJzsxwWmXdVCo24j4OT7BGPoa8qDx6Y
 PPeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGPQBW+UVdL0YcZrziG08LZJf6PMWCHCQJ515/Ukz68LmMuxHIr+YJKsuWCiOVrRULl7r8WWLEa3Tzu@nongnu.org
X-Gm-Message-State: AB4q+uF65fVCt6ENlMwjVcvaSpt85NfGeVqITQHPbBXw4aJ7lJRzRKNX
 PlpqI66Wb8GUEknuETcLboNJHGQKVLrz5ZkG1IbkmznxAqEBb/dyhwu3YH5mZzf2oIhL71FnZAE
 w7mcNUHT38gLZZorSzPgW0004MIj72PXX23aSOXl9+p/GuRawBiEokJDyPA==
X-Gm-Gg: AZFdTZdWJ9zOH6U0lysqPKAyYamLI/x8h8P1IHC74C+afgaLoqlCvIX5R5xS2zhFYn6
 TJ1C61ZQNyZRLQF4O7oe+eUwAQ6mJZjompVi0r0GqMKDLUPEfMG3GgqrepiSrol3wy5s66caRgX
 HvWx/TcrjeTUNcKbV6CgZ8mZGY3WpkexKqkoFZncgr7W5yW6HmURHgD7Na9QP22U0ePeMOFNHRE
 YFwSqebU0KzaNIdEX4Ess1MAiFySBWNbENFpEnRxYfuoGouPw9PzAZEN08e2QXV/6fScc99lmpB
 fpRJJNYHaC/rEftbMIkauCMVDmhm9tWr/6yssFjSL3kufZjQFh/+TxuHbc631y3sssCwLYhL+qN
 JL/0+AQw/jsysUztzNuKRq+LY/tsGBrzadLRJx06cPfKyPSLpo+DuTZ4jspSW/ZHfqyui6rw3aA
 EVPSBTq5H7Q4yQQVYYBw==
X-Received: by 2002:ac8:5f8d:0:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-5606c44a1e3mr112772131cf.24.1797863845507; 
 Mon, 21 Dec 2026 06:37:25 -0800 (PST)
X-Received: by 2002:ac8:5f8d:0:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-5606c44a1e3mr112771621cf.24.1797863844993; 
 Mon, 21 Dec 2026 06:37:24 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a42bb6csm65021071cf.0.2026.12.21.06.37.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:37:24 -0800 (PST)
Message-ID: <9304aec9-c4e1-45b9-b882-12bc918f3429@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:37:21 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] target/riscv: Keep tdata CSRs available for
 disabled slots
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
 <20261218152150.3912737-2-himanshu.chauhan@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218152150.3912737-2-himanshu.chauhan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JunsWhyhEXnKo7_hT4Egw9YikDj6nTwz
X-Proofpoint-ORIG-GUID: JunsWhyhEXnKo7_hT4Egw9YikDj6nTwz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX0PbsYJBw3gX1
 f/rQeQZ1C40UBC7EICHpzSm6pGuQs3SKITH4DrAILDnmTV7HqDh1gie1DCdRVr3hsidkmNhIFyp
 3rRoidgIwfdO9Bg9SgcCo7vO/XocpT8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX9LX3pt2XdWOR
 GXbsxWUTPtlnr3x8vTEq0XcZOPohGzpglT2ogsZBjoVXygDjCw0a/2nLFxHMNdW3oIfy1WIWsDz
 5NRvskXfzQuad6oxvcy28V3IpYbOda+W6oUzBYEcc+ePmOaWytH3dBjBUpqBHGWDXsvgIsTYgsQ
 3GhNsw1ulxINNCSqI50tMFFMohToa9F1dl7lT87eGk7gKeb1kXiYxLxH1Ezmy2Wic8dAgG4j+Y4
 b+XmASYUrkBI+kMgpyieqmDrUrZYoMktAc0PO+tRN9+fC43E6oPY1gfZzxWgEd5xixKm2tF1dxg
 DsaYfiJdpCq/yazhqHYzM3y3z/2tPnLtV+3QL1N58fPm1Yc86bI5N21SATrDj7WAC8cqCTmz5/3
 eqI4x58DoWwzEifzxaHmeZWMndQO3phSs/5Wwk44tZshdbtPnHvrBqjaCM3yyF/d/+5nUSFW0kO
 IOKMVZk1PUf4avdWPQw==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b2939a6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Pk_qp4Yd0QN3FsfdVUAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 12:21 PM, Himanshu Chauhan wrote:
> The tdata CSRs belong to an implemented trigger slot, not only to the
> trigger type currently selected in tdata1. Writing zero to tdata1 disables
> the trigger by selecting type zero, but it does not remove the slot.
> 
> Keep tdata access tied to the selected slot being present and let type-zero
> slots accept those writes while clearing any active breakpoint state.
> 
> Fixes: 95799e36c15a ("target/riscv: Add initial support for the Sdtrig extension")
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/debug.c | 50 ++++++++++++++++++++++++++--------------
>   1 file changed, 33 insertions(+), 17 deletions(-)
> 
> diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
> index 988bc815d7..07e69bc49b 100644
> --- a/target/riscv/tcg/debug.c
> +++ b/target/riscv/tcg/debug.c
> @@ -53,20 +53,6 @@
>    *     1 |    2 |         tdata1, tdata2 | Address / Data Match
>    */
>   
> -/* tdata availability of a trigger */
> -typedef bool tdata_avail[TDATA_NUM];
> -
> -static tdata_avail tdata_mapping[TRIGGER_TYPE_NUM] = {
> -    [TRIGGER_TYPE_NO_EXIST] = { false, false, false },
> -    [TRIGGER_TYPE_AD_MATCH] = { true, true, true },
> -    [TRIGGER_TYPE_INST_CNT] = { true, false, true },
> -    [TRIGGER_TYPE_INT] = { true, true, true },
> -    [TRIGGER_TYPE_EXCP] = { true, true, true },
> -    [TRIGGER_TYPE_AD_MATCH6] = { true, true, true },
> -    [TRIGGER_TYPE_EXT_SRC] = { true, false, false },
> -    [TRIGGER_TYPE_UNAVAIL] = { true, true, true }
> -};
> -
>   /* only breakpoint size 1/2/4/8 supported */
>   static int access_size[SIZE_NUM] = {
>       [SIZE_ANY] = 0,
> @@ -165,13 +151,17 @@ static inline target_ulong build_tdata1(CPURISCVState *env,
>   
>   bool tdata_available(CPURISCVState *env, int tdata_index)
>   {
> -    int trigger_type = get_trigger_type(env, env->trigger_cur);
> -
>       if (unlikely(tdata_index >= TDATA_NUM)) {
>           return false;
>       }
>   
> -    return tdata_mapping[trigger_type][tdata_index];
> +    /*
> +     * tdata CSRs belong to the trigger slot, not to the currently selected
> +     * trigger type.  A type-zero trigger is disabled, but the slot still
> +     * exists, so software must still be able to write tdata2/tdata3 before
> +     * selecting a supported trigger type.
> +     */
> +    return env->trigger_cur < env->num_triggers;
>   }
>   
>   target_ulong tselect_csr_read(CPURISCVState *env)
> @@ -729,6 +719,30 @@ static void type6_reg_write(CPURISCVState *env, target_ulong index,
>       }
>   }
>   
> +static void no_trigger_reg_write(CPURISCVState *env, target_ulong index,
> +                                 int tdata_index, target_ulong val)
> +{
> +    /*
> +     * OpenSBI programs DBTR slots by first writing type zero to tdata1, then
> +     * writing tdata2/tdata3, and finally writing the desired trigger type.
> +     */
> +    switch (tdata_index) {
> +    case TDATA1:
> +        type2_breakpoint_remove(env, index);
> +        env->tdata1[index] = 0;
> +        env->itrigger_enabled = riscv_itrigger_enabled(env);
> +        break;
> +    case TDATA2:
> +        env->tdata2[index] = val;
> +        break;
> +    case TDATA3:
> +        env->tdata3[index] = textra_validate(env, val);
> +        break;
> +    default:
> +        g_assert_not_reached();
> +    }
> +}
> +
>   /* icount trigger type */
>   static inline int
>   itrigger_get_count(CPURISCVState *env, int index)
> @@ -995,6 +1009,8 @@ void tdata_csr_write(CPURISCVState *env, int tdata_index, target_ulong val)
>                         trigger_type);
>           break;
>       case TRIGGER_TYPE_NO_EXIST:
> +        no_trigger_reg_write(env, env->trigger_cur, tdata_index, val);
> +        break;
>       case TRIGGER_TYPE_UNAVAIL:
>           qemu_log_mask(LOG_GUEST_ERROR, "trigger type: %d does not exit\n",
>                         trigger_type);


