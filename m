Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513D4606A31F
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 14:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aiXCuyTc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6bJpHv8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiXtN-0003xl-MY; Tue, 29 Dec 2026 09:09:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiXtL-0003xF-Tc
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 09:09:31 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiXtI-0001fb-M2
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 09:09:31 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTBkbZ51549998
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 14:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PrgRRZiaw8WMNIsHpDXqXUQjuczUji8HDezOVLiSzmQ=; b=aiXCuyTc8h1HGju+
 ctUxOnOCg3c6+KgyPbMyG5tPhgY76zEf0WaCwzvEMkZOXxyedq4ZbeFtkGm5A3zh
 +TwwLU//6tgosE19KVZrrCgHDnWzQOIttAgl+Lll43dGcWN4r3ylZ6+WF65pS+NV
 +m5wralzNzEWY5kKcnf45fzfZxu35SvSxCfpnQEvqvL47JTrF+Ndxj7yre3XxtMB
 i1/kA+neLmlvJbZWJnQ8SVBKD+iQXWDDI5sdRTRT3O1+EVqe1KJijdL6o+tCoWAZ
 BTuklJjGoTzASQhl9iijYH0f0W27yDa//giRSpdjPtHRwwDoYE4uS/2eHwsmbXyE
 x7Bm0g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttyu2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 14:09:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55f803d850aso4721871cf.2
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 06:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798553366; x=1799158166; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PrgRRZiaw8WMNIsHpDXqXUQjuczUji8HDezOVLiSzmQ=;
 b=P6bJpHv8kzN+AF20ELqZS5Tu5MxFZRtdVyRar+6sc0a0W9RCtiLk5dWn//JX/JQC+0
 CRLT/jETKhhYLZGCAf3kPTdAQpbGg1ahbI+zDkqaYuywCPe1lRgDHC8DlnWbxTPpoxjj
 c953Y+ToKqOPdny3rOj5MAP00VgsR7YUjkID2iMh0SmjdSez7ffYXJkjxFDWUgK993N8
 RkN1VsSTTMC5tmZuNxQup8zadTd8WwLTaWm1mDy4NyXAzK75BBuD1bAoDwgBapyZi63e
 8GjHuvRHWLe9HR3HTzNI45sb9XjlTFeqb89yZU7CUmG5QN8qmgyx2Mk9TiFSEWlepeC0
 Qe0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798553366; x=1799158166;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PrgRRZiaw8WMNIsHpDXqXUQjuczUji8HDezOVLiSzmQ=;
 b=EliEkzPLg7V8lOdBYLz7aHzGty1IpsocBP6Yb10eVIY9O23w24P9rYHlFuS+kXImC3
 jiXouPraxLIr1TITB9q5rsQzTZAEGpCp4YY++BkuU91hnZhVmSCOZBgmC8YNS4nYCBor
 VWjwXMgzl9wLuVe/hRzf13ueVZ4i8e8w2qgBJadOeXvOYLNbDe3gPMQ2DvuxXaLlG0Wz
 5VdaDu57aAy6NO/ZM51XfNoF1IaP61KWxXIEiFeTl0et2MOyO+cB/+XDjASOUtvqN/TP
 ZxK+1PAfKBBAIimoFFIacg4jvAJnaKPtLzhuCkn1NxvXRmGZEiyBzVfOpE9CYg1YWufK
 cnIQ==
X-Gm-Message-State: AB4q+uFoxhFuw1HFWouAxPCH2phAoiH2qp5CrkAuEiPRVyUvw8a3S3zl
 g4Rtm+99eFTYvUoU6GsIK8xHoT1Zu1KPV/giSB/hKahd7IuDz8o66QrQxgi3gjvZM7aLx733tbp
 cKJ+Badyyilh7eJp+4mgpHJXGD+UQAtgpQXR9SCJdO5amZBcJ/jdto4GXSg==
X-Gm-Gg: AZFdTZcQiC6LwQ+BX+sXj35O7WiSehxEGKVxPlqwIYfSd4rUPIK6FgO8Mk72oqwwmy+
 uPzyPlDBdVWtixqVotr4amcJoTrRxABEsuXy8Akpa+oY3EAXthnU4FDrAbKOBZiDQXGNQIt7yb5
 N01MD96fbVu0BdcpAfZi9d7zh419tFHKf/Rcemcnf2r0POev1zTIzyqHVZjuQgzCaMcv8EHkSqi
 qlAMlBthoybWBS0mmmNFlPb43qfe6YHOA2f6VIktG37z/NImhC6JqTMjEfaDcXcyy7j14qkW7gi
 KGay0l5T9B9lAKm0wTAzlR88rIrBzckm/YCX0FLtcRjdBlJSVyKkhIkTlN550+YAIMBi+j78vRC
 pLQEqEDY4nkKE8trtRdZNyyFUHYdk6SIGCa7iEWcbSBp9ZEsu68fxTYGRxVz+WvOnkO+lDCtR53
 52FisNLXewoqIeJ7PsSC0o
X-Received: by 2002:a05:622a:593:b0:560:8988:e9ca with SMTP id
 d75a77b69052e-5608f45ffbemr371821241cf.22.1798553365629; 
 Tue, 29 Dec 2026 06:09:25 -0800 (PST)
X-Received: by 2002:a05:622a:593:b0:560:8988:e9ca with SMTP id
 d75a77b69052e-5608f45ffbemr371818121cf.22.1798553364914; 
 Tue, 29 Dec 2026 06:09:24 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a4cfcdbsm252396011cf.2.2026.12.29.06.09.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 06:09:24 -0800 (PST)
Message-ID: <c704ab28-131c-4403-ba09-d3ce692d258f@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 11:09:21 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: hard-wire trigger mode bits of absent modes
 to 0
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179847118064.1199257.8007244259005610455@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179847118064.1199257.8007244259005610455@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1NiBTYWx0ZWRfX2USitxhd/9VX
 3ec92FkVAOGSxsOPZr3xkFR57WcurB4mocELoG/K5FGkTZTYR3x0+/kyjC5Bf4pnrwX0R8sBOJY
 rZ8wBMb2ydPOKnH/9Frg6KhQSRcRDLE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1NiBTYWx0ZWRfX1t8JOk7iiDmK
 IQElDc0OEti4bpg/1jNWf92Jj+ZxnSk+LrPRbPJVaLIf0W6E+CLE/ZFZ3PNXoZAkQ71697iIwnw
 x46hoQ8HjuflxftXxtSgOnE8Pz7no73cGOPuAy/MerJz8jClWChqdoOb5VPoKj9euw1Eyeybel/
 kHeimjpPZS/bQgnW+1wSJ9Y15zqK3fhUPsJg9tjjyiD9nM+Vi7q5p0Pz+u9Ygxx/Jyg898e7SoB
 5DbpvboGglF4H+GJesS26KCnI/8oBPJaRsiMdkI5Hs7+dx5dGDbm6r7ub18bvWhDGRHBfkb3jHD
 CjlfJkvGSTwyurU6S7wLwzCVHlT+o0N7lejNGMISAUzMszZR/eoUDkHW3gqoYtD5i1uDKJ6FK8j
 W+Z+PP8nWgXEaoYJVscsMBpOoMx9XUqxrlzEnrGsEmOi/y1J8alU+ufmuOtAxoFKlWPDCUrVPBo
 7tr8q8nhWgrxbxHIcoQ==
X-Proofpoint-ORIG-GUID: MV7fZBq0I60pSk8Juk2YwUHUprkC7gHl
X-Proofpoint-GUID: MV7fZBq0I60pSk8Juk2YwUHUprkC7gHl
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33bf17 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=T-u30xo0Ou-wSRzF3cIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290056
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


On 12/28/2026 12:19 PM, BilalAli10x wrote:
> The debug spec says the vs and vu bits of mcontrol6 and icount are
> hard-wired to 0 if the hart does not support virtualization mode, and
> the s and u bits of mcontrol, mcontrol6 and icount are hard-wired to 0
> if the hart does not support S-mode or U-mode.
> 
> QEMU keeps these bits as written. On a hart without H, writing
> vs|vu|m|s|u|execute to mcontrol6 reads back with vs and vu set, and
> on an M-only hart s and u are also set.
> 
> Clear the bits for modes the hart does not have.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5284
> Fixes: 95799e36c15a ("target/riscv: Add initial support for the Sdtrig extension")
> Fixes: c472c142a755 ("target/riscv: debug: Add initial support of type 6 trigger")
> Fixes: 2c9d747121aa ("target/riscv: Add itrigger support when icount is not enabled")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---
>   target/riscv/tcg/debug.c | 30 ++++++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
> 
> diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
> index 988bc815..a398d4e3 100644
> --- a/target/riscv/tcg/debug.c
> +++ b/target/riscv/tcg/debug.c
> @@ -510,6 +510,14 @@ static target_ulong type2_mcontrol_validate(CPURISCVState *env,
>       val |= (ctrl & (TYPE2_U | TYPE2_S | TYPE2_M |
>                       TYPE2_LOAD | TYPE2_STORE | TYPE2_EXEC));
>   
> +    /* s and u are hard-wired to 0 if the hart has no S-mode or U-mode */
> +    if (!riscv_has_ext(env, RVS)) {
> +        val &= ~TYPE2_S;
> +    }
> +    if (!riscv_has_ext(env, RVU)) {
> +        val &= ~TYPE2_U;
> +    }
> +
>       return val;
>   }
>   
> @@ -655,6 +663,17 @@ static target_ulong type6_mcontrol6_validate(CPURISCVState *env,
>       val |= (ctrl & (TYPE6_VU | TYPE6_VS | TYPE6_U | TYPE6_S | TYPE6_M |
>                       TYPE6_LOAD | TYPE6_STORE | TYPE6_EXEC));
>   
> +    /* mode bits of modes the hart does not have are hard-wired to 0 */
> +    if (!riscv_has_ext(env, RVH)) {
> +        val &= ~(TYPE6_VU | TYPE6_VS);
> +    }
> +    if (!riscv_has_ext(env, RVS)) {
> +        val &= ~TYPE6_S;
> +    }
> +    if (!riscv_has_ext(env, RVU)) {
> +        val &= ~TYPE6_U;
> +    }
> +
>       return val;
>   }
>   
> @@ -901,6 +920,17 @@ static target_ulong itrigger_validate(CPURISCVState *env,
>       val |= ctrl & (ITRIGGER_VU | ITRIGGER_VS | ITRIGGER_U | ITRIGGER_S |
>                      ITRIGGER_M | ITRIGGER_COUNT);
>   
> +    /* mode bits of modes the hart does not have are hard-wired to 0 */
> +    if (!riscv_has_ext(env, RVH)) {
> +        val &= ~(ITRIGGER_VU | ITRIGGER_VS);
> +    }
> +    if (!riscv_has_ext(env, RVS)) {
> +        val &= ~ITRIGGER_S;
> +    }
> +    if (!riscv_has_ext(env, RVU)) {
> +        val &= ~ITRIGGER_U;
> +    }
> +

The logic is OK but it's repetitive: you're clearing the same bits using the same
constraints in 3 different functions.

If we take a closer look we can see that 'val' is being retrieved, in all the
functions changed in this patch, by tdata1_validate():

--------
     /* validate the generic part first */
     val = tdata1_validate(env, ctrl, TRIGGER_TYPE_AD_MATCH);
--------


My suggestion is to move this logic to tdata1_validate(), right before returning
'tdata1':


     /* mode bits of modes the hart does not have are hard-wired to 0 */
     if (!riscv_has_ext(env, RVH)) {
         tdata1 &= ~(ITRIGGER_VU | ITRIGGER_VS);
     }
     if (!riscv_has_ext(env, RVS)) {
         tdata1 &= ~ITRIGGER_S;
     }
     if (!riscv_has_ext(env, RVU)) {
         tdata1 &= ~ITRIGGER_U;
     }

     return tdata1;

And we centralize the bit clearing logic in a single place for all the callers.  This
works because tdata1_validate() is called only by the 3 functions you're patching, so
this change doesn't have side effects .... at least by my own code inspection.  Please
be sure to test this suggestion using the bug report test case.


Thanks,
Daniel



>       return val;
>   }
>   


