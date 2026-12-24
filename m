Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927F6606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSzwpkSt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rsc2TF0W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgihK-00068g-Fv; Thu, 24 Dec 2026 08:17:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgih4-00065c-4l
 for qemu-riscv@nongnu.org; Thu, 24 Dec 2026 08:17:19 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgih2-00024I-3t
 for qemu-riscv@nongnu.org; Thu, 24 Dec 2026 08:17:17 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD4Ctu1812836
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 13:17:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fs8qCaxwewJjN8j1vtHTG06MpEobwHSzMji0ZmQWDM0=; b=XSzwpkStL2d5KwSd
 37e3W2FN2XrvKn9yNOaYzEo9I4Lba8pCARAzSd3X4KfNcZM+GxPGGLMtVEr9NFki
 BlUg1Q8/iB36B2Qk+HSuUsiCQK1d4tPU66APYA4LH5dMRH6u8j2Ym+xkKaWd3gab
 x5Wq2aGEakU8AxNdkzMgcM24edQaOQr3/TwJdB2WFqAmu4Dzbf53Aqebc7FePiWr
 07n5qqQubZCCdfqR7dVkLaNsM5jQJRZZ+Odn/J4V/UwIzi79aQSstbeio4+uuleZ
 Pbs/n3L1ZzhZZ/pgWzlvjQAt7FNKaRGSC444U0GMM/wH60OtSKrXRzWL3G5awDiP
 8fyjuQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2788ap5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 13:17:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-95266775625so539812985a.2
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 05:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798118234; x=1798723034; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fs8qCaxwewJjN8j1vtHTG06MpEobwHSzMji0ZmQWDM0=;
 b=Rsc2TF0W0Cw8aRXJ1EJuemJVBDzpB86zIJa+umMZsVEKvNh+gydhRHSevOeEe57AyK
 m4Z3rkNnxhnpbm4wwYulh6Tbp472nFkFZ7lg7/njvG93F/zW3ESP45tH/vfd+qKoVNVu
 3HHkXNMrAFfAaxMLn9T/NM0eYGg9CDrNX2yfMYPVuIAhkDTp1bA2hubYyVR3C8talz+H
 4JGpjAV0P3icOpKP5smC3hO7mxYPPUXVIMspC3oPDdGsd2+uSeBpnBL60FF1lwVHtqfV
 kogSoO1NF9tFJqrG3LpjBjm9Y+wyWRE4cM/K7akVnYCX1Dy8BUisUZpeiqbnRwje0E1C
 QVfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798118234; x=1798723034;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fs8qCaxwewJjN8j1vtHTG06MpEobwHSzMji0ZmQWDM0=;
 b=1mKQ/2dPUVHaMlGIgPnK+bKYkW23zEXk7SQL+0F4NDBJTMimTdQRD7Lv2PV6nJxd76
 XAhDw2xbUMijVYHDipw1L86oDhR3urZ7Q94tfqZTivo23L3eGZ+puBqWnIDRt04rOY8r
 lRRNsbvZ2PH8fw18gtSesCXXiXaAmEuneoRA5ocY9V+1aBajdoegktZ8opAh0N8nblzf
 4/Cm6ZfrT9F3Oqp9tTjmww02ErdoHWYb9/WJJ9SvfkWzfKU/K0B4qoJ7LmAgiBSO/zHL
 TRIlZZJ4jj1KysmW79HnllwBId3pN9cuDwEV/Hp8v1p748ofbJKUUlNsEdhTwmWwVRN5
 sfSQ==
X-Gm-Message-State: AB4q+uFQr1WIbllZl37ZH7F3nyuR7NT6SKIoEl+N6XOkSdRhy9xzunFT
 5dD/7yqnCngC1AwXMDLNX/5Dc+NQnwpC0xRGmPbArSaHqo57gBXPsOLz1jskeKillwNpTC+NlKd
 Dd3brxMTwJp9qSW4zFgog6GK8jrKlStjRGyjBqVtA4oDWt/bmL1Fc7jZW6A==
X-Gm-Gg: AZFdTZeHf2J/AE0l5OPsJBNekUdnfzGtVOBtxZLt9OLAatsl2JtyyUFe6AiKUCEPcPZ
 XpETMu9Yi60dvOu2JKYKjxpXChOr9RFPBz2h+EUPz/eYp4GdITNZChgBu0QmWXYUxnq9ZhXDaUn
 Gjvkl4FJCUvnVGIzBthrG8dhapT/SNozLwqXWC671HtsBtaKbKJzMnAwLSxekLA1skwWaGAWpli
 j4nyes/k2kNUCQzqIbiOFX5SJWPTew+ooCsNGE1GRhJ/UlsiorQ6n/Gt+FRk7N0mTCy4ojBc/31
 BdX6YQheJtdbT9sOtVPq2Rp9dQGKPMyY1s56we352zmac2FLJSKOimBNpVOa7exBM5s93sXCfCy
 zUYOqj141TXXqPB2X7W1RmSdqWNG8sbIEUiS79lxnz/adNVqgBGEaVpNuRqyWD6ZyD2/K2eMGHl
 yQtiwgEXcs2Kdhxewwfvz9
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id
 af79cd13be357-9562c002d8bmr1667777085a.56.1798118234057; 
 Thu, 24 Dec 2026 05:17:14 -0800 (PST)
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id
 af79cd13be357-9562c002d8bmr1667771285a.56.1798118233538; 
 Thu, 24 Dec 2026 05:17:13 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9264c9049a1sm60518926d6.31.2026.12.24.05.17.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 05:17:12 -0800 (PST)
Message-ID: <514190c1-415d-436e-b268-76d38d3928a1@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 10:17:09 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] hw/riscv/virt: Enable virtio-pmem-pci on RV64
To: Qingwei Hu <qingwei.hu@bytedance.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, david@kernel.org, mst@redhat.com,
 pbonzini@redhat.com
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
 <f0f796c2c9e9a03c6c2cb20617e5ac4b4f545bf2.1798018851.git.qingwei.hu@bytedance.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <f0f796c2c9e9a03c6c2cb20617e5ac4b4f545bf2.1798018851.git.qingwei.hu@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX/evuGU88tcv0
 W77GRYuWq4lS8IHnz6NNcx7zZG9vQS3rzJuNh8E+/DfHSdDjo74z5f1rZBYl68Ai7yFEeVGKD7A
 155bgtzREMMPXTXiday5G7Ny5bueaOboBkhMIwC5q5ZQD+yaM4wxyMlOZEPXDP/LyJ+2orZMktA
 DjbFb1vUyzMA3X6BUcW61ozFeRrTXYNUmD1mDG18ehsL50FP6HK2XJY327owgeCWp1PXAlV3ZJe
 +9z85THOC0gnzZeEIxjWDWTAVvmRbw22E275SGi9W4EUnHq4MGPYFmuCxsvbYxA5414J/ebURN6
 ZE5fZJvYTj3brN35UDbNadYeecULDyZot1iDLsIEaRy0ok6yFuzXLYHG+uGp6UhXrcnAn96R/PR
 CsLbQjfqNthKmmE9AidbdmxgbtnECZdzCwOOOcaBlf7KGR1a5/3LugkPVMxJ1a1OSoCzWnYn1RM
 sFAHUaKJWmqZCBf4gxA==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2d1b5a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=968KyxNXAAAA:8 a=EUspDBNiAAAA:8 a=C9muyJbkZkJa3TMf_NEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX2wg7dpNCrnTC
 2n/oizC+UUjJQcFGhcOYMcUot/tC4iR2Dv21b+7pwflXO49Updj2GOdoXz3gT34DTaf7U4JBZhX
 AUx8b4M6ubej4JG/ZvUfza9ITEcZV0g=
X-Proofpoint-ORIG-GUID: S_vsaSWvtsCaEU23KnBjxgxZye5xkEua
X-Proofpoint-GUID: S_vsaSWvtsCaEU23KnBjxgxZye5xkEua
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240051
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



On 12/23/2026 7:04 AM, Qingwei Hu wrote:
> Enable virtio-pmem on the RV64 virt machine and route virtio PCI
> memory devices through the common virtio-md callbacks.
> 
> Let the memory device and PCI layers check the device memory window
> and bus hotplug support. This allows hotplug behind a PCIe root port
> while virtio-pmem continues to reject unplug requests.
> Report unsupported device types in both the unplug request and the
> unplug callbacks.
> 
> AI-used-for: code
> Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/Kconfig |  1 +
>   hw/riscv/virt.c  | 45 +++++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 46 insertions(+)
> 
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index 8046745f79..74136c45a7 100644
> --- a/hw/riscv/Kconfig
> +++ b/hw/riscv/Kconfig
> @@ -69,6 +69,7 @@ config RISCV_VIRT
>       select SIFIVE_TEST
>       select SMBIOS
>       select VIRTIO_MMIO
> +    select VIRTIO_PMEM_SUPPORTED if RISCV64
>       select FW_CFG_DMA
>       select PLATFORM_BUS
>       select ACPI
> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
> index 4a61e1be5b..981d99c7b2 100644
> --- a/hw/riscv/virt.c
> +++ b/hw/riscv/virt.c
> @@ -62,6 +62,7 @@
>   #include "hw/acpi/aml-build.h"
>   #include "qapi/qapi-type-infos-common.h"
>   #include "hw/virtio/virtio-iommu.h"
> +#include "hw/virtio/virtio-md-pci.h"
>   #include "hw/uefi/var-service-api.h"
>   
>   #include "aia.h"
> @@ -1147,6 +1148,10 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
>       MachineClass *mc = MACHINE_GET_CLASS(machine);
>       RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
>   
> +    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
> +        return HOTPLUG_HANDLER(machine);
> +    }
> +
>       if (device_is_dynamic_sysbus(mc, dev) ||
>           object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
>           object_dynamic_cast(OBJECT(dev), TYPE_RISCV_IOMMU_PCI)) {
> @@ -1157,11 +1162,48 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
>       return NULL;
>   }
>   
> +static void virt_machine_device_pre_plug_cb(const HotplugHandler *hotplug_dev,
> +                                            DeviceState *dev, Error **errp)
> +{
> +    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
> +        virtio_md_pci_pre_plug(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev), errp);
> +    }
> +}
> +
> +static void
> +virt_machine_device_unplug_request_cb(const HotplugHandler *hotplug_dev,
> +                                      DeviceState *dev, Error **errp)
> +{
> +    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
> +        virtio_md_pci_unplug_request(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev),
> +                                     errp);
> +    } else {
> +        error_setg(errp, "RISC-V virt does not support unplugging %s",
> +                   object_get_typename(OBJECT(dev)));
> +    }
> +}
> +
> +static void virt_machine_device_unplug_cb(const HotplugHandler *hotplug_dev,
> +                                          DeviceState *dev, Error **errp)
> +{
> +    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
> +        virtio_md_pci_unplug(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev), errp);
> +    } else {
> +        error_setg(errp, "RISC-V virt does not support unplugging %s",
> +                   object_get_typename(OBJECT(dev)));
> +    }
> +}
> +
>   static void virt_machine_device_plug_cb(const HotplugHandler *hotplug_dev,
>                                           DeviceState *dev, Error **errp)
>   {
>       RISCVVirtState *s = RISCV_VIRT_MACHINE(hotplug_dev);
>   
> +    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
> +        virtio_md_pci_plug(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev), errp);
> +        return;
> +    }
> +
>       if (s->platform_bus_dev) {
>           MachineClass *mc = MACHINE_GET_CLASS(s);
>   
> @@ -1203,6 +1245,9 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
>       assert(!mc->get_hotplug_handler);
>       mc->get_hotplug_handler = virt_machine_get_hotplug_handler;
>   
> +    hc->pre_plug = virt_machine_device_pre_plug_cb;
> +    hc->unplug_request = virt_machine_device_unplug_request_cb;
> +    hc->unplug = virt_machine_device_unplug_cb;
>       hc->plug = virt_machine_device_plug_cb;
>   
>       machine_class_allow_dynamic_sysbus_dev(mc, TYPE_RAMFB_DEVICE);


