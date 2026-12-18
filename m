Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435EB60A2613
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 11:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m9UIDEiW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9VsPjHu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeWZC-0002G3-80; Fri, 18 Dec 2026 06:56:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWYz-00026I-0Y
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:55:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWYt-0006xe-5u
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:55:50 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfrdN2075057
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:55:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U/jwSqVbVKzAJAuXcjG4XmiHvPzbWsavnv9GMfQrD5Q=; b=m9UIDEiWm+EIVOxS
 1wR3BILVusZWgMORpmkO1vOaJ+yK4o5OzQwc06o2gqlbKAUMMRotRVqVo2e+loPZ
 LDgve/Q6szznAVW5mrHF8+ggZKXd7jBcB4L+E+NrASuPSoZqLG1CpuqbTN+tRpUf
 Jjy7ATA880ma/6BXF6kpZm9w9dB+hMrKZ6n8CT3D+M62c+WMXFIVejMiGnM3hluC
 e9BCrn847eoeNyLV1Uv1o3Tm5Vkh+a5s4ProKx2Jovk4mMOtiPqkMTRCwzt9AlOL
 UIN2Q5JwlHCaDYxJFqvxQ9iX2D9ELTHvFXAlLTRAd3Tz2amru/RFuTG8zcaYybF2
 tcbskw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a66n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:55:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9496ff065bcso295083685a.3
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 03:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594943; x=1798199743; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U/jwSqVbVKzAJAuXcjG4XmiHvPzbWsavnv9GMfQrD5Q=;
 b=U9VsPjHuL+zTydq9u2ky3Q4HT9yhXuekTX4ncqf4CKKNSEQnxBG/2iWJC7pYs9gEkm
 JXaq6usKS+c12QkduP6C6DOE3o+Yi+/dLnJNe5Ta+5KXsC1emFRBW6IswwScd4AZwS9a
 iWbTjEn0pDe++EaarOV0M23wV5Uso8+20jf203dQt6V8ja553SYP3UlSd+Ru6TZtElMr
 xr//Er8q2tOHR+nt84CHdSXK2mm+tEohYJpxtefD5EF/ag76FMqCzm7Lgs1AwPD39NZQ
 ZdJ1E3LMvC3tbj9777YwJVDAT2R5PwOpnGm9tAmSnU+nTrAxmex7TadkC3ggiwfLSkCe
 fp+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594943; x=1798199743;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/jwSqVbVKzAJAuXcjG4XmiHvPzbWsavnv9GMfQrD5Q=;
 b=KyHvnfXM3DN0u5hkuAeDth8bCipJJrS2ETkn+MIcS17x7PSsahQEtNgO67I4ZjlCfp
 54DAVF7ZNCO+g9QX+Ztoe38qkl//SbvE/UX6V54W8fIB2dXiCgBWFv9ffqGowZXpPiFA
 2JfZ93Qjn5T+d55dAobKXP0DmQ1xdFeslIIUukKa0Bgc9QUvnh3WFxmhvJgLAs1n7Tq2
 2cU8shhXQuSJ7r8+pFPSlo/dasZqVJDEpjbtLTVBQXW1VO29czUY//GUR0bIsrRzPkMy
 Ex7+vdVVG0900J4eZ5AW+UK9cFU+CuQu6h4BDYqUmpO/UNZvtk5FQ4e6cjnAh6KTcxP5
 Yh+g==
X-Gm-Message-State: AB4q+uE52yMQQibnXjjktagAc1AuznWMTJ0oyLDZaoz4AqIRE0sDGDHr
 V6+mcVu6Ga95UPDo1ytXBGG48VieXwbXdbu2bLIJqd2Oe9hFSnnHgJp6I1EZlvTj+tOipZKpXId
 Moep5m25X9Hk50uKNYX/29Ksiaj/Qqc5XMz/5AoV8BOdOZFPgchroWscaBw==
X-Gm-Gg: AZFdTZf3sBPsT47+RbNmhXuSeEICKM/uZ/R/zNYYMocoAc3LVEoAoauNYXAYJcEMhPF
 ME10h2BglHEZcoMip+Bsncbo6poBQpbqLkWZ1J9NCkb9g6jhW/Eh8JFgxheC76PO+vCupZX2Evo
 dP5wdmM2ODjY5XQ1rrZvClNF+pPbyQgdVWBlAVny4Pz5c6FaudFcyDVAbr3R9vQs7HC56g3GPUO
 oy7ldHJwQAtmk1+oT9JY8eOOZi/whz4d9znFyUKtHEg+ZHO9hvmnRp8KDSKF59ozEKnid86kCnl
 bOrqE+4GKhqBep23+wmNPYN8ESONq2sV8GJ08qdLHMAgJ3o1jbRy2Gkus7dyDvPIMkg1gtMGQgz
 RjtCHgO3OLLG618ZNqx4YieRK+vCgQpeZsCCah1YMDXyeUoFufoIDqFtjtrbJtN/t4ZWGR9cn6u
 xZGpHJls8WOyUGJ8WxVFAWCh1nYHCOHy139QAMV3ykLyA8gV6yhVU=
X-Received: by 2002:a05:620a:2995:b0:94a:96e:82b with SMTP id
 af79cd13be357-9504e682f7emr374892485a.51.1797594943035; 
 Fri, 18 Dec 2026 03:55:43 -0800 (PST)
X-Received: by 2002:a05:620a:2995:b0:94a:96e:82b with SMTP id
 af79cd13be357-9504e682f7emr374889185a.51.1797594942463; 
 Fri, 18 Dec 2026 03:55:42 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm67820826d6.42.2026.12.18.03.55.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:55:41 -0800 (PST)
Message-ID: <22ff509c-74fe-4ab5-8ffd-9dbd53204f71@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:55:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
To: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-stable@nongnu.org, visitorckw@gmail.com,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
References: <20261216100855.34564-1-munkhuu0825@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216100855.34564-1-munkhuu0825@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6jjcZBbrGbf4
 mRJUBRY95ppY3tB/qdCChClE7MhS/y+TbBAd+QeFYh2ZIqu9MYUdsm0aNQFlPZ3EpmYtnXaCIcn
 TLd+faB3bD4K+wFEgpTOFdeugUyZ7CmdSJ7XsJKHIEgTFge5PQwNaoJljRBcibFEHkcrrTGgPud
 6qiS9w0OWONQ/ac2SIh9DSBgKhfhs3EYVuxikCl7fJHThtOtalxqnVew2/fv7KTmQ/VTwZIv5yY
 RPKVG0JXpbNOvlzr24ZtTmfEqi4+dJgfsb48nw4wzktMyqabkOKi+idC2bOw9yjChrJAnRDvpgV
 gwtgktsJJXpmWdQtWr5losIP11H/X//wYcjA7ZRV3shZ0nhDOdGT2FUMVdO7tjeSbWR/SWUrSt+
 B6R1unkqodsF9QHh/RzTis9unwCGVkj0VRvUsDNQ2m+bqYumRdhZ3KkAKSB+cR4avdNI/gBdMyQ
 1ex5odolSioIAdPLZQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX2fneM6CDY8WQ
 6YgAuL1TLZpd4O5/58iLqjdhyUcNg5O9PBBOtiUkajRakr2KG/5uf4I8GWQACnZMbfegOQ73xqo
 c71R8MP1LCVEltx0nieaVITBESllIYM=
X-Proofpoint-ORIG-GUID: vI8MppVXoGqA_xqBVopt6pV4gARiZVCC
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f40 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=9AdMxfjQAAAA:20 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=se7xGl0W4ZZOlFkIuI4A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: vI8MppVXoGqA_xqBVopt6pV4gARiZVCC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 7:08 AM, Munkhbaatar Enkhbaatar wrote:
> While looking into the implementation of Milk-V Duo I found that its
> timebase frequency 10MHz does not match the Linux timebase frequency
> 25MHz.
> 
> https://github.com/torvalds/linux/blob/master/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi
> 
> Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
> Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/cv1800b.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/riscv/cv1800b.c b/hw/riscv/cv1800b.c
> index 9386c40de8..7fd971966d 100644
> --- a/hw/riscv/cv1800b.c
> +++ b/hw/riscv/cv1800b.c
> @@ -19,6 +19,8 @@
>   #include "hw/sd/sdhci.h"
>   #include "hw/misc/unimp.h"
>   
> +#define CV1800B_ACLINT_TIMEBASE_FREQ 25000000
> +
>   const MemMapEntry cv1800b_memmap[] = {
>       [CV1800B_DEV_TOP_MISC]     = { 0x03000000,      0x1000 },
>       [CV1800B_DEV_PINMUX]       = { 0x03001000,      0x1000 },
> @@ -79,7 +81,7 @@ static void cv1800b_soc_realize(DeviceState *dev, Error **errp)
>                                  RISCV_ACLINT_DEFAULT_MTIMER_SIZE,
>                                  0, num_harts, RISCV_ACLINT_DEFAULT_MTIMECMP,
>                                  RISCV_ACLINT_DEFAULT_MTIME,
> -                               RISCV_ACLINT_DEFAULT_TIMEBASE_FREQ, true);
> +                               CV1800B_ACLINT_TIMEBASE_FREQ, true);
>   
>       plic_hart_config = riscv_plic_hart_config_string(num_harts);
>       s->plic = sifive_plic_create(


