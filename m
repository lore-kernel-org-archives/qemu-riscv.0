Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD33606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 15:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcSgIfzp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VxPkt8La
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xff8m-0008Nl-Lm; Mon, 21 Dec 2026 10:17:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xff8h-0008ND-5e
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 10:17:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xff8d-0003RA-NQ
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 10:17:26 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVDIF3464533
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 15:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EuyPEsHLdiHS6C/n1QRzgRXMwdhW59vEy9/l5fG9+LA=; b=ZcSgIfzpsqE2M6zC
 Xkc/hhsxFlT7hcI2DL9DnocSZTDXcn4FARBaApre//FydTS2Lydc5ZpXvRcJXXc/
 PXPfyCzgWgfFcJu7ZFuWsObYZwtHHja1wixyp5YrD+SGCcwyeIbRnU+OAciCMZea
 bVrKcO1tI0rT6+ZKTggXppFMxrOZS1MJZ9lIo69GFMILU9mXpjVHX73yDZhRb//E
 LqbzJECea3VNCEWHoOrovI7cR7B0DGC+4H3xsmdmNAwEx+wY2v+JaKxUa84NfV5h
 tQ/+RxYT5Ax+59+tuS9Pd9v2xcW2ld36UoXTtL1Q2hZgzxThf3OlYtjPKGvasnZN
 OE7qkQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wygs5p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 15:17:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-953c4593936so245773185a.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 07:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797866240; x=1798471040; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EuyPEsHLdiHS6C/n1QRzgRXMwdhW59vEy9/l5fG9+LA=;
 b=VxPkt8LaSMcgpygYkRojBURXy83eAAr+Xbcawmy763mSH+bFIc2bCyl9cltJ8Z2J1O
 otbX9JREiPsbsN78FZLhW/0f/UjWVSWuRYM+olEpWwneU/OffAIU1igCZd1zrFxoMcJv
 fR6xg3GWcShb1vzIXYHwRQhwrlj3ktdcjsKAjgXoy8xDmzAtAStElviQrhGSo64JFw+8
 8ul5ZiOqotbz2+Ir/qxw8DHNKdAmvq+VJzye99Gs2osKA96RzZzrtb1G8puVbopwXZvn
 oLhcubbFMWo8slZWuR+sykWKknufemQnzCNyJAWXHsf8388xYzK63mevuHOHTaRSkn0n
 expw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797866240; x=1798471040;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EuyPEsHLdiHS6C/n1QRzgRXMwdhW59vEy9/l5fG9+LA=;
 b=w+lciRSrlFlw+ZvPKTGqW0T4axIeM86XipB3CeM2RETpKFP/4ULdbpqQvlygwqfKN4
 eaORI+xVavu6ElSO+DAdy298pIjFK98nGrEQbAWHYSCwGXqZLbThdUwhox6syxRNc26h
 +XATSlLqSbngLmtr2XoweQwIKWto7m6jW6iMxt2sutSdJheYLY1zB1e5HKdXrkpKtsfs
 prrmzylsOqBXIKNceLSRsyl0EFjWdvbFKwEZUjroLd8SfPFXJcldSB+w27YlzRMyW1W7
 SupTttJSsba8Y25SHZrsd6eNC2B5HyyhI3e8qOEyUL6jRgQuj/XT4a6yQtfFtSC3SMoj
 WXpg==
X-Gm-Message-State: AB4q+uG2rqg/nFU35YJKL6hxNUl+uvfJO7oZSRXNwWBwLYumPCORzRY1
 vML2fyaoox+EiFrG0+rEX3gwwpvxQ088Kxa3L1nqpe+OMF4fX9A9x0xHcLrx9uQDiojGNbZ8249
 Wp2o0U8MqCVk+6vpBdBa7ecyJWjJyjsGUQgsc3sE0304cL+WpctB4hQ69WQ==
X-Gm-Gg: AZFdTZfbyJZXnUU4/fXRUhrLppQX8eGQAIkhwC9e+b4LLGIkXXb4XnJ4uLSu16c4Noi
 Fd1YjZKpfH1RPaUhZOEf+1NrKagsz78xTQF6eIbud4PfYdniusTpqAk04FJQbYvtGFLvkdhblOk
 h8BNHiPeoEeacMI9DvvyLiS4cxvi7unYBp5c7vxaTYKLOVKhy+EotEWteETWrM4A+SDZjq1MU51
 BGpXHVVQ/eSx/52AmTEL6toHB/JiNWF/2n+2vsA3jDOWV+hXiX1h/UmXQybaIeFI0AQsZOyZH2I
 z9B/6XyIZ7f6ENHZmOSd1OlH4eLp2rDXn0YAKoeRkO+ag3bK2BKqfmoia+Pnadqqyra3lj621JM
 9+XqkaOkxNdX5GPDkt/J0yte84raGOIUdcags/BPKi1mhrnlswnK6VCj2ESO4FyH2GWZC9ODdrO
 Lu/ChH4OEQflViUiicDQ==
X-Received: by 2002:a05:620a:2985:b0:953:c1bb:e07d with SMTP id
 af79cd13be357-953c1bbe157mr790386085a.44.1797866239922; 
 Mon, 21 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:620a:2985:b0:953:c1bb:e07d with SMTP id
 af79cd13be357-953c1bbe157mr790380485a.44.1797866239430; 
 Mon, 21 Dec 2026 07:17:19 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc350e64sm576757785a.5.2026.12.21.07.17.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 07:17:18 -0800 (PST)
Message-ID: <2e077989-6e13-45fe-86f5-23b0a9ae76a8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:17:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv: riscv-iommu-sys: make wired interrupt count
 configurable
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261219033333.37350-1-w1355457260@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219033333.37350-1-w1355457260@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX/KxK/dJy+G3F
 fprH47Oao95pt9oNcNQia6VlfqKUDnT7Q81ChOaVIvc95KmgeRS0ptRAZRUnJlxXu2PPQ+HQ/Tv
 cRmIDZmeFF0/KSh5XX9kqupSLCBP0Pc=
X-Proofpoint-GUID: 2EVPgEgnzGbrxPY8uU8xH-ic3vpTX_ep
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b294300 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=t9496tuAAAAA:8 a=pGLkceISAAAA:8 a=8jcJlqvAGAALLwbZmKsA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX/ArOuERmhnF7
 EnzXndjqbs77tXp0QWrVrOvmPesLk5fnQYqTrQwfxq8mGdxgV6pf/zQssFpvd13lxd/8AFgbiuL
 klx1rUg3eCjs1x8AxEE1PiI8YQZq4rZVXV+fva02NI6iqRiOK48CSEIu31g0GQVfjbUp4vd7Kb8
 HSQLA1/+L6Lotm3SQ0ExswQgmM+blDVgUotmldGxTjQdRmOoP6nQZmSdt2VNx9f5GmusacP37Gk
 3wChnrZaqI6IUA7y+Fe5YQ4AU37dEppHUhIXDDgstObv6CiFzlqzNg9rYFqmYlazgnDlR1EOd20
 GjwOwggc8VGLpVZtphFkxy/tSVreSofmpP0KflA2nQFgE2vtUFPNdFuKRfXLkn1fIvIWCD4sqUN
 lUlsKYWduLh9tEN1YZAgjelO18rdexXPJcHe4Z4J52V03r+YYD0vcrAueWgXxMwhlE/xbjs1+Ai
 BAZ3AmgSyBoxbv4OBbg==
X-Proofpoint-ORIG-GUID: 2EVPgEgnzGbrxPY8uU8xH-ic3vpTX_ep
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037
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



On 12/19/2026 12:33 AM, Zixin Wang wrote:
> The RISC-V IOMMU system platform device always exposes four wired
> interrupts (RISCV_IOMMU_INTR_COUNT) and advertises four available
> vectors through ICVEC (0x3333).  A platform IOMMU with a different
> number of wired interrupts cannot be modelled with the wrapper: the
> SpacemiT K3 T100 IOMMU, for example, has a single wired interrupt, so a
> fixed count of four would claim unused APLIC sources and report four
> available vectors to software.
> 
> Add an "irq-count" property, defaulting to RISCV_IOMMU_INTR_COUNT so
> existing users (virt, server_platform_ref) are unchanged.  Validate the
> value, derive the ICVEC available-vector mask from it (0x1111 *
> (irq-count - 1), which is the previous 0x3333 for four interrupts) and
> create/connect only the requested number of wired IRQs.  Propagate
> qdev_realize() failure instead of continuing with a partially realized
> IOMMU.

IMO you should just make icvec_avail_vectors a parameter as well, defaulting
to 0x3333, since there's no guarantee that callers want the same amount of
vectors for each interrupt cause too.  I think it's cleaner than assuming
that hardcoding a "icvec = 0x1111 * (irq_count - 1)" relation in the logic.


Thanks,
DAniel


> 
> Link: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>
> ---
>   hw/riscv/riscv-iommu-sys.c | 21 +++++++++++++++------
>   1 file changed, 15 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/riscv/riscv-iommu-sys.c b/hw/riscv/riscv-iommu-sys.c
> index 258c171efd..13162e1b4f 100644
> --- a/hw/riscv/riscv-iommu-sys.c
> +++ b/hw/riscv/riscv-iommu-sys.c
> @@ -31,8 +31,6 @@
>   
>   #include "riscv-iommu.h"
>   
> -#define RISCV_IOMMU_SYSDEV_ICVEC_VECTORS 0x3333
> -
>   #define RISCV_IOMMU_PCI_MSIX_VECTORS 5
>   
>   /* RISC-V IOMMU System Platform Device Emulation */
> @@ -41,6 +39,7 @@ struct RISCVIOMMUStateSys {
>       SysBusDevice     parent;
>       uint64_t         addr;
>       uint32_t         base_irq;
> +    uint32_t         irq_count;
>       DeviceState      *irqchip;
>       RISCVIOMMUState  iommu;
>   
> @@ -182,7 +181,16 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
>       PCIBus *pci_bus;
>       qemu_irq irq;
>   
> -    qdev_realize(DEVICE(&s->iommu), NULL, errp);
> +    if (s->irq_count < 1 || s->irq_count > RISCV_IOMMU_INTR_COUNT) {
> +        error_setg(errp, "irq-count must be between 1 and %u",
> +                   RISCV_IOMMU_INTR_COUNT);
> +        return;
> +    }
> +
> +    s->iommu.icvec_avail_vectors = UINT64_C(0x1111) * (s->irq_count - 1);
> +    if (!qdev_realize(DEVICE(&s->iommu), NULL, errp)) {
> +        return;
> +    }
>       sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iommu.regs_mr);
>       if (s->addr) {
>           sysbus_mmio_map(SYS_BUS_DEVICE(s), 0, s->addr);
> @@ -195,8 +203,8 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
>   
>       s->iommu.notify = riscv_iommu_sysdev_notify;
>   
> -    /* 4 IRQs are defined starting from s->base_irq */
> -    for (int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
> +    /* Wired IRQs are defined starting from s->base_irq */
> +    for (unsigned int i = 0; i < s->irq_count; i++) {
>           sysbus_init_irq(sysdev, &s->irqs[i]);
>           irq = qdev_get_gpio_in(s->irqchip, s->base_irq + i);
>           sysbus_connect_irq(sysdev, i, irq);
> @@ -213,7 +221,6 @@ static void riscv_iommu_sys_init(Object *obj)
>       object_initialize_child(obj, "iommu", iommu, TYPE_RISCV_IOMMU);
>       qdev_alias_all_properties(DEVICE(iommu), obj);
>   
> -    iommu->icvec_avail_vectors = RISCV_IOMMU_SYSDEV_ICVEC_VECTORS;
>       riscv_iommu_set_cap_igs(iommu, RISCV_IOMMU_CAP_IGS_BOTH);
>   }
>   
> @@ -245,6 +252,8 @@ DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
>   static const Property riscv_iommu_sys_properties[] = {
>       DEFINE_PROP_UINT64("addr", RISCVIOMMUStateSys, addr, 0),
>       DEFINE_PROP_UINT32("base-irq", RISCVIOMMUStateSys, base_irq, 0),
> +    DEFINE_PROP_UINT32("irq-count", RISCVIOMMUStateSys, irq_count,
> +                       RISCV_IOMMU_INTR_COUNT),
>       DEFINE_PROP_LINK("irqchip", RISCVIOMMUStateSys, irqchip,
>                        TYPE_DEVICE, DeviceState *),
>   };


