Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782F2606A31D
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 20:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mP0MxCQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kOXDDn2e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc6tR-0007u4-M3; Fri, 11 Dec 2026 15:07:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tQ-0007sb-32
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:07:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tN-0007rC-Qs
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:06:59 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuOO51221015
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:06:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mFEc2HjJpQMuaypgmwFQJV/X8MDpW0RozTKvqjyIgFk=; b=mP0MxCQJJt0ou0Yx
 YkUcq2TdiNvqpFLa1pWyVAjO8xIzevLPvJCGCKdnc8Jgh0xWsw1ae0xbfpwEnX78
 bGcPdnFA3UpWUH3adeYnvG65tIXyhOjrOR5a2Qgy8QjAoiyJVWLSxAFii9McNbbn
 FA+BqO3yFSnKxQZXldafFPzN9uy6HA2voy3ESluo9yeyvLwfsuJZEuGXHPIF6G9M
 DvvFeqo5FVYsMqLa/KVBns6AJkh68AJDe1mSGwkiU61QqvjQPWTJq0ytA0xW74P8
 pPUErlAW8Ub3THBfBe/rIVxueRuzYA932H+39tJB3DN/qmDb3vJN9FEtYNRnZuQl
 LPsJtA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8k2u8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:06:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5364f562140so19061991cf.0
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 12:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797019614; x=1797624414; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mFEc2HjJpQMuaypgmwFQJV/X8MDpW0RozTKvqjyIgFk=;
 b=kOXDDn2ePU7obh6b5fjdCoVtIh+2D5jedVWshnUypQqvaqEvCTuZrAqXFLJa90mCIL
 TVXDCSLA+jr2Tr1TAGydikN+GIlI1y/qbHLEMxs25c383Z5YBtxRqvEqWimdqs/AaRoM
 oXiX9a9nfrbuQAj2AfGVZsqBNOEuJHMi6XaK1keUZq1c7ye6uFcmoMs4S509f6p+pgax
 R6gxemAwQVu1djrdnraqLpj20b3ieDOr5BGM27Y6USj0kpDHJeyK4dO6R7PZCI1BsFo5
 o2g0zXBSk7qgQqMo4S/b5SFOgMEh/byjc7abhVse4ts9d6dNKs0GUDCqe/T5XAVPJ4lZ
 ynsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797019614; x=1797624414;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mFEc2HjJpQMuaypgmwFQJV/X8MDpW0RozTKvqjyIgFk=;
 b=o+W0Xi4xYLlu+NSvHe40Xo87ZOplV5DMJtQV9EyF10WEgcl501427RCesUS/orFD7x
 AUgH8HNFwrvlhiGkoJHxzfyBgoAJKk4DqMb7z2EDhEeIzuvkM3D4Oh69vr1lSXrAKLBy
 Z5ElBmdmVQn5DljZcre187Dp1oRJD8mgChbKzkeabJBSL9RjdbOwUBy2hdlukm47TpfR
 VQXLH8Bp0WgC5RFQE5RzeTuqkh1Jrys2ZwenRx6y1y2nYBd+8ZKnRrXxuWCGpgrS1TSE
 AzayXCk/ZXyNanqUa0pGGIYMHwL1Y1HBVn4f/+fP2iYQP3jFHie0L8OWyUZ02Y2UAKNa
 yZrg==
X-Forwarded-Encrypted: i=1;
 AL+hErGkrxalwo8F5oFIvy7WI7zNx+JF4TTmDCmTuby81Y/7bExvdaL1fqzUlCEB6rIRCcjK3H87+wdm3JqQ@nongnu.org
X-Gm-Message-State: APuU4Z99CDzNeiXgMDr5sxkgMMR00do+V9zNXXdP7VPVpF3i3okU50ep
 qQtF9TetatAQcTEeD0c0O2wul+4EgvJ7pzmTMbM9vkoIXhcf2ykRxl3g5C2vRSLc2h9U4gjJKGv
 nKzcaU8o2Fl6zs9BPGXymJScqWTV0Ru9qstifieTcE2zT4sGWPYsTKGL3yg==
X-Gm-Gg: AZFdTZf1Opfd/5Ol5ndUL/ylKTvQxE2UNaB1usPD/6A6IdPNBtU53dpkMhCQFxOqXv5
 VHaAQfQma9IcKry/kwf8CV/lEXxD6UOYv5nJkZJxSaEBWzL92BCxzUW0ATaNhvZbZ7DALhT2VXx
 2Zp8AxmoxBEo7A7RJMLnW0+GBLqfH6EZd5cjaRi4CclF1ejBg+v5KiuZe79Tt0ryDzLEtTLEV6Q
 mhZQ6e1niYyrTckrnjIbE0Nqd4nfl7aP3YnT4YAto4PD8Wp2tQaYt4utio8qhgj4BJ9BwrZg1LR
 qZTkgWHx1nyGDzDQE//DQ3Nsq60LnEsa5g49pXrxGgor5NRq5eh/EcOFdYflsMqdeCIToOWJVZZ
 RyWXvZbZF53oNqEx2h+qB8bERuVuGKVAKmlwPx9v1e5fEp3+slWGyHYAjtZSqBv+TXtgjpn4F5+
 NeHGCHc2kF3A==
X-Received: by 2002:ac8:5f49:0:b0:55e:67c4:6992 with SMTP id
 d75a77b69052e-55ea6d3218amr3721041cf.37.1797019614221; 
 Fri, 11 Dec 2026 12:06:54 -0800 (PST)
X-Received: by 2002:ac8:5f49:0:b0:55e:67c4:6992 with SMTP id
 d75a77b69052e-55ea6d3218amr3720751cf.37.1797019613839; 
 Fri, 11 Dec 2026 12:06:53 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a761db9sm24191611cf.11.2026.12.11.12.06.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:06:53 -0800 (PST)
Message-ID: <7c6aeb42-c2a7-488b-a692-44a7917a4d9a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:06:49 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/6] target/riscv/cpu: Add cache descriptors to CPU
 definitions
To: Sunil V L <sunilvl@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, "Michael S . Tsirkin"
 <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-4-sunilvl@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203173358.992632-4-sunilvl@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX3up/u+dHiMHV
 R+0AR5kAteVTJ3IOAJxCUoGPfjrt6xVGa+Ad7/41nxsW/eCDOT8L2h++ucOqlFiKSz5K5uu+MUo
 E7MxlJbKMZg9R/hZ3UuI6R09Sg2esKDSdzDRrO2zbtV5a3hjkCOY7ZFA4Fa600pEnLnqEi204vt
 PxCeE6NIglDTNJqRVME0YfO00LVByrVNj5TE6lrVvzRlcxEybyEbAWhiCV/au1UyDnkkscsdIcq
 /Rupsqi/hbp7yTRXyWBqtsx3ThJs9gbWQ+YRb1apdasOd8MeJSAJZcK8emFuL6Io4CyA0bCqM7v
 0NHTlOiQ9sP6TUEjP4RKPDFdhTW8FuFVEiaF+QiTq5MOWS8ZbzFiMzDX2Xi0QLuf43/b1a1wyEU
 UWBytOClhkBccT0Lb9NmJUjM3asOhYdYqAD0l7m/4EixM490B1lfQ7GDVNyGn+t82LMMXKee2d8
 Wr3wQDpO00s5yFid0JA==
X-Proofpoint-ORIG-GUID: dHUfnl6_9QRq6zy9VPOzTh72BTu-vybi
X-Proofpoint-GUID: dHUfnl6_9QRq6zy9VPOzTh72BTu-vybi
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c57df cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=lL6ToRIOTXNLqBKaGRQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX+c8im0xwu7rb
 fQFX9PymSQ4noT0FHuGGr8ae/E9/gWLinjycnlL+OPdvESwgDHZla6s5/r3+3RvjHvuoEMpJYWB
 /guRhH4HCH2truB97sxKQ/IASDp5utg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110079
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



On 12/3/2026 2:33 PM, Sunil V L wrote:
> Allow each RISC-V CPU type to describe its cache hierarchy and
> geometry.
> 
> The virt machine or any other machine types can this information when
> building the ACPI PPTT.
> 
> Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu.c | 5 +++++
>   target/riscv/cpu.h | 2 ++
>   2 files changed, 7 insertions(+)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 3b64fab0d760..176eeba67206 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -3291,6 +3291,11 @@ static void riscv_cpu_class_base_init(ObjectClass *c, const void *data)
>           }
>           mcc->def->misa_ext |= def->misa_ext;
>   
> +        if (def->cache_desc) {
> +            mcc->def->cache_desc = def->cache_desc;
> +            mcc->def->num_cache_desc = def->num_cache_desc;
> +        }
> +
>           riscv_cpu_cfg_merge(&mcc->def->cfg, &def->cfg);
>   
>   #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY)
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index d0e2a6584d90..7a9e738ccfa2 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -616,6 +616,8 @@ typedef struct RISCVCPUDef {
>   #endif
>       /* This is just a setter for env->num_triggers.  */
>       uint32_t num_triggers;
> +    const CPUCoreCaches *cache_desc;
> +    unsigned int num_cache_desc;
>   } RISCVCPUDef;
>   
>   /**


