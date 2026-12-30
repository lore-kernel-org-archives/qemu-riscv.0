Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9149606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D9McsCIX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWQjaQpx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xirg9-00016l-2P; Wed, 30 Dec 2026 06:17:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfp-0000yk-AH
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:16:56 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfn-0000as-8A
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:16:53 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9loCg2722210
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hFROP/wib2/2dz8oHm3F/yKgqNQmCVO5pJ9gStfYCMQ=; b=D9McsCIXVSDEumP1
 m0yeSdu3KkIK4IJ81Yw7W7WsdFC27n4UOHVWsQFxPEPMM+WXJXuMW+/ge18KocNQ
 gInlld9A8AtTR5TLa2BoeQT+YgD6BDiEM3qZftO8k+Pkto7v+eb5GN1rA3+9fFNy
 y7T8iShkRp7W02YPPqa6F5drOIvxWnkM8cCL9ex5XQ3KhyPTYR7KNNlbcplDPpj0
 K067hFfs4mygFEJwfiv6NxsB1Ke5Zjyu291WP5NgaQFpYvzn7npLfHZWcHmj9q0O
 BuGmsTCGmjUg7xdAMcwtTLqvNG1Un7EHLLv51s1JmElPfwfw7hLD+LZIME6BBbsp
 SfE5NQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89k68w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:16:50 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-56087debbc7so91640511cf.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 03:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629410; x=1799234210; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hFROP/wib2/2dz8oHm3F/yKgqNQmCVO5pJ9gStfYCMQ=;
 b=UWQjaQpx5x3sNCmUjpSgxzKYwTFTJezElOu2oHeD2WIDxE8ucurxIICYVB+wg+a8W0
 kWBYL30pZ61MsepYRj3hV3Pu0xOAg4XH2Tg1HQhPP9yMI7pWHJongqTKL5utHqEZ64F/
 xEC+0kNkWaQWHK8mCyX1l9Xm4JnSofd07W8NZv3Iy/mys1NVuIJ12WW3hH16s0+64SmO
 Ext/TBS2Lb3z3cY2dG9PlQ/JZHjIzrqzuAiCjjBdH2V/lyjBwZkOKMA8WTsqFqlzDB3y
 uQxrLCdIvfX0RZgZVVJlTgneha6AZp+Phho6CCBNnfx8XimbzgSd5loHCC8vEbMsH8Cy
 mtSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629410; x=1799234210;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hFROP/wib2/2dz8oHm3F/yKgqNQmCVO5pJ9gStfYCMQ=;
 b=Hzrgq5VNte9Y1mo4L4OIB6H2TslH5lhxlyZg6Ac3NLxvTDbjqA/cuy18+WOge4xRlN
 Mhenuhu8NLRIIGrR5uwDOPTD0JhOX0tKAHGaFL+JAEoHd13dfg4rbFjpMvUpU7fCIFjU
 pLz2MPvLeG17JhYy+wyhir05MF9g+7DzCf7XbcUByAw3M0GCwEe710E2AcqGUHzXSXBW
 xbUKEx/TBt7rGHyIcjcH7u+YdH3gcYmZTJT0oDcqhnBPyQiuOzjy3cr1bQiN7AhovZ8R
 4HwoITo4X06i0EhniSw1yV3KSsVpphLMxkJYrLuEQME3zNPbUepg5HHqB3g8qVa6EgMc
 /KIA==
X-Gm-Message-State: AB4q+uGzAIECXN2AwT3x1rO1j+HoJ4sZahBE8O/CqbG0Z7AqwynE8N40
 d8bXnazViIXzkvnYIHsBIvvQyxCwKGZ3PjfIvAggwAXZG80S/59gGSjaaRfeDH88X75s4nv6eUu
 ysyeR56/J04YR30HVmStQg2ke9nAiPb+6eupPaR9WMllOOSH9umoOt7BBZQ==
X-Gm-Gg: AZFdTZe1hG3JbCEWW6QoSgljd1tgzbbE6y0h9HQlgdmxeqMwEuuWx5OHVfSYuI+oafE
 8PckUDImyTqAFirALm9JgE2xvXJ3MSE3VTb2B7sAJf/8CMjP9OSLVhUl1DtenELX1h4pJZgK/tZ
 I1NPFxj+EApV9jrKspNIW/MIXMTEDf9oTds38tur+0E7nx9nmnDHz3zEQD1hEenh010GWHbZfux
 g3GSJMGtoJoU8CLkwtEMZz49zT2WiwIIL/ihthr3zGMPLwd5dwnX95XYrTbBes+N//zXwE/Ok9+
 0Dll2JrV+xZbI0FReBfRqPxJdDRVjEL/hN35TzanJMnHnJbghHW+Z3nByF87gyBrsS16N5HIP3y
 rzqiZ2Hloybh1RenAVrJFUSfOrV0sR/T6DFGraImzN+s4GN23NmjS9NsSzbqxqKCyM07wLFwIot
 hIgKtq59GIwwjZ/VHrtNkh
X-Received: by 2002:a05:622a:8889:b0:560:7e79:4c4b with SMTP id
 d75a77b69052e-5608cb0ab26mr406974931cf.39.1798629409745; 
 Wed, 30 Dec 2026 03:16:49 -0800 (PST)
X-Received: by 2002:a05:622a:8889:b0:560:7e79:4c4b with SMTP id
 d75a77b69052e-5608cb0ab26mr406974631cf.39.1798629409358; 
 Wed, 30 Dec 2026 03:16:49 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm271026291cf.24.2026.12.30.03.16.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:16:48 -0800 (PST)
Message-ID: <45b95c66-b4e2-439a-8c7f-09e7abad2699@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:16:45 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: hard-wire trigger mode bits of absent
 modes to 0
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179861986110.854804.12118161545675352802@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179861986110.854804.12118161545675352802@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX5XaCx32/ASuM
 ygrj3Ujw5OqhyC1eSdECeRjelO9vVi7CZ+m7fpKNLLN8gfo4m33yNUe6WwCtWNdA/u1H7dBZN5i
 K3ibwrfvheb05hPLpCNytm+qHL/+CsgKAJ1/chLNZcEewQpiTOKjKSseEcUPTGtYNEo0vJU+mD9
 XnL8MjTRmChpR+H/230n270J05WbuL32DIydJKlY1POs4ta7TD780uYkwhl9B2WXwJVZBC3Cykw
 NyxjJ6OMCvBh/GnbTE98y9antzGZF7+OkayXNG2Bts/ee4gUJ380wZjjzwtqj2qBE5JTzdx1q/L
 J6m60FsoHmEN+JrBi/az3BWVzu3UiSdTqQ/hchlHPWPasl3HMt85Mjot34OjwyeC7XkgDOkgvQc
 y6+42IEu5Sl0tswdaAmSf5Y4MFpjgNr4cqGt7dznWhb3J2BuwT1tHeVyzlhW/IAW0sj6mryHQF3
 FOqvd/tSljn3TeerNHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX0A4+I1IWHStB
 66p086qIBZrpsWqvKfXGJ9wwS55SYQ+0mG/bZ2wnYEigMXLl7JmEk9aqH+2k8mnQ6WwGCNA23hJ
 1R52FQL3xjiPajQfuNBvtl5aGMSYJas=
X-Proofpoint-GUID: eS1vPqOIrwvIBvuSUCSkCGVxK5HOWeCd
X-Proofpoint-ORIG-GUID: eS1vPqOIrwvIBvuSUCSkCGVxK5HOWeCd
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34e822 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Mv_e8tKHBfUWWHlRuuYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300042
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



On 12/30/2026 5:37 AM, BilalAli10x wrote:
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
> v2: move the clearing into one helper, clear_absent_mode_bits(), as
>      suggested by Daniel. It is called at the end of the three validate
>      functions instead of from tdata1_validate(), because tdata1_validate()
>      returns only the type field (the mode bits are added by the callers
>      later), and the bit positions differ between mcontrol, mcontrol6 and
>      icount, so each caller passes its own masks.

Makes sense.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> 
>   target/riscv/tcg/debug.c | 30 +++++++++++++++++++++++++++---
>   1 file changed, 27 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
> index 988bc815..10e3939e 100644
> --- a/target/riscv/tcg/debug.c
> +++ b/target/riscv/tcg/debug.c
> @@ -186,6 +186,28 @@ void tselect_csr_write(CPURISCVState *env, target_ulong val)
>       }
>   }
>   
> +/*
> + * The mode bits of modes the hart does not have are hard-wired to 0.
> + * Their positions differ between mcontrol, mcontrol6 and icount, so
> + * the caller passes its own masks.
> + */
> +static target_ulong clear_absent_mode_bits(CPURISCVState *env,
> +                                           target_ulong val,
> +                                           target_ulong vs_vu,
> +                                           target_ulong s, target_ulong u)
> +{
> +    if (!riscv_has_ext(env, RVH)) {
> +        val &= ~vs_vu;
> +    }
> +    if (!riscv_has_ext(env, RVS)) {
> +        val &= ~s;
> +    }
> +    if (!riscv_has_ext(env, RVU)) {
> +        val &= ~u;
> +    }
> +    return val;
> +}
> +
>   static target_ulong tdata1_validate(CPURISCVState *env, target_ulong val,
>                                       trigger_type_t t)
>   {
> @@ -510,7 +532,7 @@ static target_ulong type2_mcontrol_validate(CPURISCVState *env,
>       val |= (ctrl & (TYPE2_U | TYPE2_S | TYPE2_M |
>                       TYPE2_LOAD | TYPE2_STORE | TYPE2_EXEC));
>   
> -    return val;
> +    return clear_absent_mode_bits(env, val, 0, TYPE2_S, TYPE2_U);
>   }
>   
>   static void type2_breakpoint_insert(CPURISCVState *env, target_ulong index)
> @@ -655,7 +677,8 @@ static target_ulong type6_mcontrol6_validate(CPURISCVState *env,
>       val |= (ctrl & (TYPE6_VU | TYPE6_VS | TYPE6_U | TYPE6_S | TYPE6_M |
>                       TYPE6_LOAD | TYPE6_STORE | TYPE6_EXEC));
>   
> -    return val;
> +    return clear_absent_mode_bits(env, val, TYPE6_VU | TYPE6_VS,
> +                                  TYPE6_S, TYPE6_U);
>   }
>   
>   static void type6_breakpoint_insert(CPURISCVState *env, target_ulong index)
> @@ -901,7 +924,8 @@ static target_ulong itrigger_validate(CPURISCVState *env,
>       val |= ctrl & (ITRIGGER_VU | ITRIGGER_VS | ITRIGGER_U | ITRIGGER_S |
>                      ITRIGGER_M | ITRIGGER_COUNT);
>   
> -    return val;
> +    return clear_absent_mode_bits(env, val, ITRIGGER_VU | ITRIGGER_VS,
> +                                  ITRIGGER_S, ITRIGGER_U);
>   }
>   
>   static void itrigger_reg_write(CPURISCVState *env, target_ulong index,


