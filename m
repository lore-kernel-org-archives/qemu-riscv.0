Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D935606A334
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 07:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWpJJ0am;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ojo0sZE1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdMzE-0000Bv-U8; Tue, 15 Dec 2026 02:30:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMzC-0000Av-Rz
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 02:30:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMzB-0005iq-2z
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 02:30:10 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3G5qb2170187
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 07:30:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DDmqN/qwssqq/EH5xxks+7VtPj5nXJLFaG2BeshDmjo=; b=OWpJJ0amVIYHPNaV
 /dAyt8btBLX5Fp5QuR0uFbCH2eMOw9kCVo+G9Fqr/x550hFm8Dl56AFQ/CqWxe6C
 ByHhD1m0vP+AxoBZVPFm2MiM1pKlwm1lfBASYXQRc1/w/Pvlhce0EBr2vyIo/Z0V
 kJt0BzZmdbW4wIHUeaAQoQaF+vB5v/roXkuJZ4gOAPCTwyyZ54ATUAifgM1nJo73
 dkqzQ97U+jMFYhUoEMw6/ELgAKivwT+hrEe2QV/Kn8bjz2pWtvfZwep8l/YJkvvE
 XNVXH7yBzyfZKl0n4gqBJOJxooio5E5g7Ax+4YANbCL0z21+UZMUd2Hlv2g1o7sy
 fVOzpA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja90qf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 07:30:07 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55db3f05536so6705141cf.3
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 23:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797319806; x=1797924606; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DDmqN/qwssqq/EH5xxks+7VtPj5nXJLFaG2BeshDmjo=;
 b=Ojo0sZE1syDQVNM7Dc1eLx5NPVByZygrZyx0EgUpFmofXq/xM8sIkcmwhtqQ1GSVUd
 cSg8lmWbQ4iAwdrNoWKxhyd1pqk1lY2u9+pQ2oiYzCJECxR33zNnloOoaR0Y5vE6cVN6
 yIFOmvGqlrwXRfgp2+J73LF9khEE4Kd8I7/fTdXu3NEqubZLnitzz37yRdWLr3MBQyOp
 ElK81oNKZcv/lLDYLv2YVUOAP6BlRdcWDA1/RfpctyB+ftqxD/cyPaijG+0saX8nvbdR
 J5PqUAfzqYEY5/pekw+mMArj3gnFEHMAu5WBQQv1ajzFsZ8XaORSCoPeCzeqpACVD4nv
 SMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319806; x=1797924606;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DDmqN/qwssqq/EH5xxks+7VtPj5nXJLFaG2BeshDmjo=;
 b=e66G2uuDbj9lHXkFt4tAE0ACwDXrbMX73lSx64MzMwZMmL5rhn3fjGi4hs8p2UX7m/
 xEw3YS4D5OLhJ4Mm6OsQuKQWeh54rnTv/km9FbJHTeUuMYNxnYXdiOYizKabu2CuiVVH
 Q6efKBK/2AesX+LOapwQ9em87qdY6O9FUlMuH+G/ckKqYceNcJTDapmkvepw7TuDCTii
 zzewH5gXKmywCxOZOTmgwrQeAT6DG0D6QgaWcv//wltwgGd8ufmMIR+boRFOMNDjpQD1
 7W9uud8LvrPyTQEbJ8yLkqfPs27ug+GYVigOiqYWaxhn18lCB6QaYGKbgeVaZsu/e86K
 AdHg==
X-Forwarded-Encrypted: i=1;
 AL+hErG/N0gk3itkRPXtC4ocatahbizv+xQU9LHHllcDXN/IcSd69xMl8iJRm16h6P5QrhDrTT0c1qszz8mY@nongnu.org
X-Gm-Message-State: APuU4Z9pEiOPwKad+iPFX7KW4KEvFC2upm9YZ7km144AAfagnELoFtyc
 lkgiARAqv71jb7gtMEuybG2ktmGk6zav4S7NknZbyotuLT9uK7qtV2TdoQ4pIzcVrvmOvcP0iiZ
 nDrJxuMlnVwQAeB3TzEBP4yE/qiUL3g9+oHaP+5uf3H+VcuocIrP8rVg9NA==
X-Gm-Gg: AZFdTZcg1AMVblOafdvPm82wxYW1asqazsssnU/1fBzVpH2PPrQTmF3PvXNMyZ7+6Ld
 1qK9+Z1A0rlyl91gXjCHqJwlsgQVCD3QKZBSZ1Ct3J86QbK4FbdQVYaZZbjVK1gUtOExupYMhth
 M+KJyO8hbkHmwyK5KsM/BnnsecE8S+okrAOAm1pD/SnxNrKGI9YhrTSnSVxT1vzzmiHbsinlzna
 N7wI6K4Sr4GTHU1jRYqBuexz8D29ZgbywVxEJAnUJCSL1KAXmIWgCpO7+vvvQ63MZYo9j3cywlU
 lxpZPV3+HLvZppHwpC5BxzGFhGwCGCR+NqG0so1aF+1J0yfTdAUA/51jl8RTJ0R8NRcV7++9kGU
 Q0erPE+KVdYt1GXKMYr+hQxC3JgrAL7GAGsAd+cacJzKsk3UyXmlwNtQ7jPRIJtf4g4QMCt3tEK
 WWRZe59yZ4NPz4JdJF2A==
X-Received: by 2002:a05:622a:1a8a:b0:560:26b2:8719 with SMTP id
 d75a77b69052e-5602fdebcc1mr25084071cf.45.1797319805922; 
 Mon, 14 Dec 2026 23:30:05 -0800 (PST)
X-Received: by 2002:a05:622a:1a8a:b0:560:26b2:8719 with SMTP id
 d75a77b69052e-5602fdebcc1mr25083601cf.45.1797319805443; 
 Mon, 14 Dec 2026 23:30:05 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbabsm1747355f8f.1.2026.12.14.23.30.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:30:04 -0800 (PST)
Message-ID: <8c3711cc-a371-464b-995c-2c48debdae79@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 08:30:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/9] hw/ufs: Add Spacemit K3 UFS controller
Content-Language: en-US
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis
 <alistair@alistair23.me>, Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net,
 tgamblin@baylibre.com, w1355457260@gmail.com
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfXzNMmX9OM35Jp
 Wi4FQBoadOviJxZ5/KY3/YIUlRIYSwLVYXxRYKxotckevoegxhGpmv78TMDFxnuNqkP4ARFSXHm
 4Sys1qh3iWVpoutX/Iow/Xj7P3Dks1M=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20ec7f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=t9496tuAAAAA:8 a=EvEGZjWVi8k_Ce4dSvQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-ORIG-GUID: stp1hkjdQHbvdRysnnyeG8ly2tZvszCz
X-Proofpoint-GUID: stp1hkjdQHbvdRysnnyeG8ly2tZvszCz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfXyVonNcP9J7OG
 i3DG/v7g1ruaLD+C7JUA7KYtJi7qzxLoh+ePHSDLpJhrK2VsZtSuzxlTvT10FuOwE7xJyFm1GZR
 bSXdBuihSrFiXL+GmUGPgXoFQDKpGlRr38vpnaLX6uy9j7gH1BJNZsHYGMptj9M3HBWlYm2Q8bY
 fFjfRmaGK8hsqA+bWuOw6M59DsAfpW6ZF/+X99kP0oCJ7PWDO/MroQUJIP89+6llgjA6HdC6w92
 BUs+XUikGlmgBy3ofa6fDakpzxmcEB0sr76bP7QKNedkCBNUgIEU1k3SFNuxgyll6VqLwXtQPpO
 /nxA5TprfaSevtiicIbl0aTyZMU5ViEmJorRQj+r/lAvdFVH6hHmCuVOPwvjjj98UR8NXSm9g9o
 D/Mdxud/eE97VFFKOPsKMliA4SeheYFdOYykolO6WzWneiXqlnQjW3knmbYPO24TIQp3T0jaxp1
 JwOjBLOYa9GH0K+dl5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150029
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

On 29/11/26 18:09, Anirudh Srinivasan wrote:
> Implement a UFS controller for Spacemit K3 that is built on top of the
> existing sysbus-ufs controller. The K3 has a standard UFS controller
> with a vendor region with PHY registers overlayed at 0x1b00 within the
> sysbus-ufs device's standard register region.
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>   MAINTAINERS              |   1 +
>   hw/ufs/meson.build       |   1 +
>   hw/ufs/spacemit_k3_ufs.c | 109 +++++++++++++++++++++++++++++++++++++++++++++++
>   hw/ufs/spacemit_k3_ufs.h |  27 ++++++++++++
>   hw/ufs/trace-events      |   4 ++
>   5 files changed, 142 insertions(+)


> diff --git a/hw/ufs/meson.build b/hw/ufs/meson.build
> index a84627b96a..a8ba27fe16 100644
> --- a/hw/ufs/meson.build
> +++ b/hw/ufs/meson.build
> @@ -1,3 +1,4 @@
>   system_ss.add(when: 'CONFIG_UFS', if_true: files('ufs.c', 'lu.c'))
>   system_ss.add(when: 'CONFIG_UFS_PCI', if_true: files('ufs-pci.c'))
>   system_ss.add(when: 'CONFIG_UFS_SYSBUS', if_true: files('ufs-sysbus.c'))
> +system_ss.add(when: 'CONFIG_SPACEMIT', if_true: files('spacemit_k3_ufs.c'))

CONFIG_SPACEMIT only appears in last patch in hw/riscv/Kconfig,
so dead code meanwhile. Update hw/riscv/Kconfig here?

