Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0147606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBRxRdF/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZzPs4L/n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeWWk-0000GD-2F; Fri, 18 Dec 2026 06:53:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWWd-0000Bs-G7
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:53:28 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWWb-0002sL-W3
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:53:27 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfoC02454340
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ip5GmqLbAv/9KT10YkdNRrZxXDEPhNIFb5lXTOP4nDs=; b=PBRxRdF/ivuBBqTv
 +IPyj07IeZ2bMeVekqx7ohXSISsW4JiDecGgaiZmo6+5HBX8C1s98OfoVILIiTBX
 pN3KypovbZkLDdXUwrzrpCtXce8LktHYW9Pk8g5S4peiZMFLWizGGaD4NVmQ6/3F
 XaHlP0604S0nc9q7mmFTCz11AqzbhAspbSfqS8WC053N6JPG5VdkBxFnhtw4Tifb
 JLOlm+Ge7rMmGJsI1/f/ATYhPihKysdGNmVFM3ANgJdfhB6r1QYxsf0ZtNfZAlpj
 ZVvGNCHk4y4lFtOGYttFXq0IrQgSfJqfUcDFNtXjF7NbVZydK2f0sN2nxh27GecL
 s82R4g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1bde-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:53:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55e66b88b31so32943991cf.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 03:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594804; x=1798199604; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ip5GmqLbAv/9KT10YkdNRrZxXDEPhNIFb5lXTOP4nDs=;
 b=ZzPs4L/n7Y4RgkVH0cN+sBqfAHK/ChR0y08NprmBaZhlXXuG/EFhxMrqgZKVKS0Dj0
 uE3N3DJboRs9CPQgUqBtQEVxMilSVwv/nZsUVBkjNQeqhHuqSp8ZhlfQz33ZHZEZDeN0
 SvyOr/Jea2hwKXe3+/t3vX4Ejt8PEEVb0lek4snKOA9IoCcyaREyvH5VeZbG1h4ANTIr
 Er7TqmFlBgTeS8733z83FMFi/VM0gdonFL4xk/xqmeYXzIEth3KmMmzRmIUUMcvrg2sU
 f2QdcqUA+M5Bw/AZ5JcrpIJXvVs9UqYdCWKox5GuHUlb1iMikHU70B1gkULJLqzJ5Sva
 hG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594804; x=1798199604;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ip5GmqLbAv/9KT10YkdNRrZxXDEPhNIFb5lXTOP4nDs=;
 b=AYP7zeJLxOAWnQ8cxhzDAbFf4jv3aeR5MnlmiqwBYgOEKqtyJfCHCFJGAH1jsmcyvt
 uGa/3gaJegJ1oDA3XD+ktOAWXdN8lfPZRR+l7lO70i3QNW8FMA0IIKBMtRpJtrRbw02w
 D0pX8FK9j3AvFtK09Oo4TlUHtmVNq1fsf+CSja4kLdZQWwksrl0Na+Vl8mBN0qFYzyr8
 DmxguKnsX2yOrzFuFDPYVYjjDWrD56pjgboUn2qSKFekJjqo1QEB5OlTh18byrXjKs60
 t3puh2Gcje/+ZdmWWNXOEd8IRI/bHnvgzeiinXe34/cJk08VxPGoqP2ElCSofBkIwXZ5
 rz0A==
X-Forwarded-Encrypted: i=1;
 AL+hErG3uujzKYVo7cmp3GroeVTIpSKA6sURYyWx8XR75okFykKCPF/uMkMlvanc7szIoq/kQvcU3UY+83YH@nongnu.org
X-Gm-Message-State: AB4q+uHG21eubV85lSo5tMluUnhgFj+EJRStrHLSn8Io4s/IgCOKaftJ
 kl/WSzhF1dJjJok5x04PeiDtInPkBFTvboOm4CdaE9sdv0t1sSS+Gu9yPCAXbyFjKazrMebduiq
 Ml83uPP6ZvsspE7DyEAuTfHkzH7NRdygq1qWc76hjNNlfAlkhLh1pL12Z2w==
X-Gm-Gg: AZFdTZdcMhheaHmvktS9MXqY0iu27orU+PAwcutBfteaRwABRsLGQvFiVYXbz3GzKxP
 pdlotaekl10zQ57Dh4IHFgiuihBS+0EYIgEjYXDPuU/YehYr9fEHP98IRoNAi1HltANsbtVcTMh
 jbCk10MdCFm2QxU71bcPS8dtsjwWraWibdYliw0bHJMvAG907pEHd9H2DolFF/lJIenZoUBsAEL
 NgiEmHAFeZKXu0XouHtABfPSjJTLzSFXcaESC2pUO7F/DxGJhrEUZdebC33bOEsjKlNnzr2CfFA
 Ett9lDqFfAp2dr7AbOe6+b/ASqkQTnNbuLbxh9yy79yjs1LGxYeBHIAmDTpO4FuiRIdMbsaBquO
 TQMAgJvbvNw/du6uSuYONbAXSWTwJXIAfuYGS8s5ua5d0QK5qPuUeICIA3hqej9r39EZ05cHGtr
 L91ON7Rmo5lBNkoHXt03Tjw2mQYw7676T+w/AryXbtzI2OFLs5Dss=
X-Received: by 2002:a05:6214:212e:b0:924:30cc:fc46 with SMTP id
 6a1803df08f44-924535e3e9bmr93841696d6.45.1797594803772; 
 Fri, 18 Dec 2026 03:53:23 -0800 (PST)
X-Received: by 2002:a05:6214:212e:b0:924:30cc:fc46 with SMTP id
 6a1803df08f44-924535e3e9bmr93841426d6.45.1797594803223; 
 Fri, 18 Dec 2026 03:53:23 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924355bdb88sm66951976d6.6.2026.12.18.03.53.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:53:22 -0800 (PST)
Message-ID: <5c065e3b-fbac-4c73-8934-41c32f35255f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:53:18 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv/virt: Do not disable system IOMMU for sysbus
 devices
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-stable@nongnu.org
References: <20261215212732.70369-1-philmd@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215212732.70369-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: di0IEI3YpZHrMLKwvGAHyq68hn0gfKMr
X-Proofpoint-ORIG-GUID: di0IEI3YpZHrMLKwvGAHyq68hn0gfKMr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+fL/bu844Ccz
 16sR0KnpmiCij+T5dLvNMVl7R26t47GLuER6/xwSFHyFXUUvbZ26KvQAgzdp2IQHw4HFpxyNHMu
 pLEULiA8pXhYOOpKD2IU8ls3jg1ly/oDFusLd2HCEaSZYEcwRWWdZmkNjebCoLhY/lc8VAOrSIy
 O646Xio0mSByMbyNZRKSb70d39/Y5762+mXg+gm2s9WdLnag/A2/zfcAqyLKYVCKjKL4BaqMH/p
 9ok0OtXbJRiH3537IEzhGNK+HPKQLG6Rzs364Ugz8B+k5UaktyrAw/nb5WDXDfEuOUhWCcjUigA
 0iG36BRoiw8wKvdLO2XJV/JBqLIjcHoDNLxUhiDE6v57ZhCmXBKlIFHC0OxATsFHsM/VcpmyGKd
 OnejVMsUcx4tfhYacRjpmLSImbW7LtfPD4EXDrK/iQFvpSpPDSeYCT01dfoC3oxGms7AGxQEgqV
 LtqKZaS+8kwwGdRuWWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1lbFKzwwZp7/
 mXRU7rabvDze3OQQYo8AyLKVzQ04h+GBGwwtp50rZk70hrGcdM7a3MQm2swGJBp4pV0tc3H4Pqc
 pvmYKcBfFau+v74ILt1XtD1jmdwsqkk=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251eb4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=UPSG5HDfJiHo3pS8aCkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047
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



On 12/15/2026 6:27 PM, Philippe Mathieu-Daudé wrote:
> Adding any device from the dynamic sysbus allow list (ramfb,
> tpm-tis-device, uefi-vars-sysbus) turns iommu-sys off. This is
> a side effect of the list, not intended: none of them uses the
> system IOMMU. Only virtio-iommu-pci and riscv-iommu-pci conflict
> with it. The sysbus devices are still handled by the machine and
> linked to the platform bus.
> 
> The IOMMU is created at machine init, but the property is
> flipped when the device is plugged, before the FDT is finalized.
> The guest is then left with an IOMMU absent from the devicetree.
> 
> Reproducer:
> 
>    $ qemu-system-riscv64 -display none \
>          -M virt,iommu-sys=on,dumpdtb=a.dtb
>    $ dtc -I dtb -O dts a.dtb > a.dts
>    $ qemu-system-riscv64 -display none -device ramfb \
>          -M virt,iommu-sys=on,dumpdtb=b.dtb
>    $ dtc -I dtb -O dts b.dtb > b.dts
>    $ diff -u a.dts b.dts
> 
> Relevant part of the output (context and the random rng-seed
> line omitted):
> 
>    --- a.dts
>    +++ b.dts
>    -        iommu@3010000 {
>    -            msi-parent = <0x01>;
>    -            interrupts = <0x24 0x01 0x25 0x01 0x26 0x01 0x27 0x01>;
>    -            interrupt-parent = <0x03>;
>    -            reg = <0x00 0x3010000 0x00 0x1000>;
>    -            phandle = <0x8000>;
>    -            #iommu-cells = <0x01>;
>    -            compatible = "riscv,iommu";
>    -        };
>    -            iommu-map = <0x00 0x8000 0x00 0x10000>;
> 
> The iommu node and the PCI host bridge iommu-map are gone :/
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 2c12de146071 ("hw/riscv/virt: Add IOMMU as platform device if the option is set")
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/virt.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
> index dceb3ff55e17..c70671d8f967 100644
> --- a/hw/riscv/virt.c
> +++ b/hw/riscv/virt.c
> @@ -1100,13 +1100,17 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
>       MachineClass *mc = MACHINE_GET_CLASS(machine);
>       RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
>   
> -    if (device_is_dynamic_sysbus(mc, dev) ||
> -        object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
> +    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
>           object_dynamic_cast(OBJECT(dev), TYPE_RISCV_IOMMU_PCI)) {
>           s->iommu_sys = ON_OFF_AUTO_OFF;
>           return HOTPLUG_HANDLER(machine);
>       }
>   
> +    /* The sysbus devices do not conflict with the system IOMMU. */
> +    if (device_is_dynamic_sysbus(mc, dev)) {
> +        return HOTPLUG_HANDLER(machine);
> +    }
> +
>       return NULL;
>   }
>   


