Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF31606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDzLU29F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLM5VCeE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgikP-0007N3-Vt; Thu, 24 Dec 2026 08:20:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgikO-0007MF-IH
 for qemu-riscv@nongnu.org; Thu, 24 Dec 2026 08:20:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgikM-0002pX-Fk
 for qemu-riscv@nongnu.org; Thu, 24 Dec 2026 08:20:44 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD3LWR1811316
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 13:20:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yh6J4GhfHRN73eOGhSejvlD2NlpERNN0LMp+/IAWfk4=; b=lDzLU29FGn2zeAcb
 GiU20nyH9BmS2QUJcDV/nbhUddQFq2Hi3CD3daRDVtk8XiugnZ6ItUAgw9eBcLXL
 4l4Ne0XyqivOMiUGbWH2GCXF6qkdGBXEpkJPtr99BhsNIrIekyyAFXQlPqr7qnzY
 NuSlX5kij8h7u2nPIDIR+7kISfilI1/m3m2Xw6elYwxroAmUKWrY89d3S0eeg/el
 Ml3J3NH+KGApFSm05kldY9YT7DsJQBMIRgEeDAF4JX2y3lyOAnI/JCzCgMDtMLwP
 pECPzPSJfU3SL+yo0D7ZTPLO7qC1ObnDiW+QjFlWPLCHRlaMOOzPKvupUJ5RVbZ4
 aTQWQw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2788ayh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 13:20:41 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9264e1e1959so34703406d6.0
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 05:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798118441; x=1798723241; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yh6J4GhfHRN73eOGhSejvlD2NlpERNN0LMp+/IAWfk4=;
 b=OLM5VCeEcfjghzh8KxdSDO13e/UML6XOdN+OirUOD3D8CKCsSv9EU2JfPR6DWtTIt1
 3bQDMFYTp2Bzguga2RyGFZ+aPK02Jj0PU1CWnkooCQ3rBh63GTCXbXbipALJF/7DrO5D
 CVd9aaNMisOrQDlQJNLaOYNsRmY6+SjG5+MhJj/UJ/WJsn4czyYWLc1wziphvwnTtoVN
 TQIppBqc/PGgvGar69ZqqjkjzNVj9ln9NvZU3CEyEgHqeqnY72E1x86luCv2+0CLBp/x
 wRgfVjeYm9m9wNEYiMRdS/Di0xRB56SoPlFqBEPk0VyW4K9GeWrlPN3AIcva2R++kbYJ
 ssUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798118441; x=1798723241;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yh6J4GhfHRN73eOGhSejvlD2NlpERNN0LMp+/IAWfk4=;
 b=ngd37Au6WDqW6epnY/wj9eKbQESm8pfQjLLnvaKMnhABvxPZOsevdNa/9SThBEQU3d
 0xRaWuyxl6/n/6SFCZ2718lL2Ru1uvJiafA0jUNqr+JIm8LgLIzEJcbRuykVKjC0k8PQ
 k6pjNVkyhupivHCiyoqhGyLNogsvzJJTWLVITAxoOZgjyDhDu5aZ77mBoZ6HmTJNMfj4
 Kbk8nUpsBamSIs36oEFxGirQQA2JPRzvUTfdUin4Q5XxDF2RgM6OtRtGHUsE0RGmDLym
 yjqyIqUEn9WOvr56qV+KvEppEOIOKH1p+kSYuZBHdCbFfJ9QXnFGf3r1wQr9RgWwZYmP
 3Ong==
X-Gm-Message-State: AB4q+uE3+xiZhJg5y3FUeDFOV41gfCe7URqRkwp8iguSTMMiATZ28oBp
 LZ7tc9iIx8TuzvJdM/kcVkZfet692ur9tW8p9pXOmulak2c5brEoUJdkjkw6Yoe1vFgJ1pirQGF
 Ty48X2rJlCCH+CDr5a+SdKKWgJwsu3lvH9xL1Y5f5GXUWtudgNBOraAWWvw==
X-Gm-Gg: AZFdTZdyGz71kf+T90jCldCr0AJfWbahcJohejcybkjJIntFU25VSQbpqT6p65L7ajS
 0jIbmjcgi8VsKKUcTevNhTSpcsGXEh0Ravn3VvG2LdmSeSRK3fpMuOGgDW6rItIpQmqNZcrlsnG
 F78C8WYjSLqUMCE9sRv5okwUfdlm/GG/fzb9VMbLQSxd4DI37EeaI5At5ZDRovSZdOqVPHQHC/L
 1Qs0FoknfAGjPiofcxgLzcgE9FxOH1EfFomhtViUDpVTtlFpWK1kIO51CzrcM9A8RyvZCrM353F
 woOnqo8wTRQb631cSnIgwybUWXW8SbXqtHWIW05JZTUT8IpylEiKPHyPrDTQtTt4a40JI+JIckS
 YRLhU2sxMie1tU6dc6+FVmKEzRSEAD3eT1zuEB1ElwGyHJujK1UbRbDbrVPuZFttihcSkTEq+Oh
 KiPq38lqdtRi2EqGUI1J4I
X-Received: by 2002:a05:6214:5685:b0:924:8640:9063 with SMTP id
 6a1803df08f44-9249fcc13f6mr152140836d6.41.1798118440511; 
 Thu, 24 Dec 2026 05:20:40 -0800 (PST)
X-Received: by 2002:a05:6214:5685:b0:924:8640:9063 with SMTP id
 6a1803df08f44-9249fcc13f6mr152140516d6.41.1798118440056; 
 Thu, 24 Dec 2026 05:20:40 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92484c67a98sm111219686d6.43.2026.12.24.05.20.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 05:20:39 -0800 (PST)
Message-ID: <0ee99cff-cea2-4cf5-a4cf-f5e8939a583d@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 10:20:36 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] hw/riscv/virt: Enable virtio-mem-pci on RV64
To: Qingwei Hu <qingwei.hu@bytedance.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, david@kernel.org, mst@redhat.com,
 pbonzini@redhat.com
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
 <7af0209193d03376cc4180c65d9cdf4aa9077e86.1798018851.git.qingwei.hu@bytedance.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7af0209193d03376cc4180c65d9cdf4aa9077e86.1798018851.git.qingwei.hu@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX5usNNKwq/bZZ
 R5S/k58TNhc5651+akb3ZjO1qDlQy84o8GjAH4xgvd2G8qzTUhIIaay9Q4NaF0VZkJNl+6Xo1bp
 HFMNe52pjTWEjBF5AkAA4kfQmgpJweXqcEKdp0pMKpLxJJUgT7eHeY/AOVd25DKfhop/DQ96ubg
 ZO9kHFPpeqL8Vowog8Sz+qlFpDkruZSk2hNMjHoIW+ye8AvQF+qJiamrJa8wc314Osz0Xx3LSh5
 SxfkDfyRDE0BPGykV0XdaFm3kjmHKmy+Sg5/GayF6VR+39Z7XzZCn9QcXu6TphTOSJQFg9gjIeA
 UjdCy8y5gFH1Ej2mcrVeceo2/Gzxt3j3d0gmIMimcEaaMSYGdWHd5klH+nRlvX6xqT44dqD/iWG
 jv5IRNbCXOQkte4smRUuKUpTKBygZ6hS1RWWCmHqeQokOXtFj1eAIUaZZkGbkGvQCvVyA3OyHFd
 syQQvto8X89SHBC/kew==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2d1c29 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=968KyxNXAAAA:8 a=3fS99CV0oLiacxRXTioA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX/PFgw72FvYns
 Yge4/pvYjKV8rAFB10HMi7JE8eGIjz8/tkx1bELh2TSCZsnBGQyBoRVHfa0O/kbTBhSwtDHl/ii
 t3hWilCazbZB6LxWXFggiWleuvCufrg=
X-Proofpoint-ORIG-GUID: sVzNHpLdPVrpu8VgLcov6OYmCJFGUxrq
X-Proofpoint-GUID: sVzNHpLdPVrpu8VgLcov6OYmCJFGUxrq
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/2026 7:04 AM, Qingwei Hu wrote:
> Enable virtio-mem on the RV64 virt machine using the device memory
> region and virtio-md callbacks already in place for virtio-pmem.

I was expecting changes in the callbacks too.  But seems like the
existing code in the callbacks suffices for virtio-mem.  I am able
to add a virtio-mem and, using an Ubuntu with kernel 7.0+, I can
see the extra mem being added.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>




> 
> Allow two extra 128 MiB sections in the usable region on RV64 so
> guests can add a whole, aligned memory block even when the requested
> size is smaller than one block.
> 
> AI-used-for: code
> Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
> ---
>   hw/riscv/Kconfig       | 1 +
>   hw/virtio/virtio-mem.c | 1 +
>   2 files changed, 2 insertions(+)
> 
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index 74136c45a7..c4ba7a8855 100644
> --- a/hw/riscv/Kconfig
> +++ b/hw/riscv/Kconfig
> @@ -70,6 +70,7 @@ config RISCV_VIRT
>       select SMBIOS
>       select VIRTIO_MMIO
>       select VIRTIO_PMEM_SUPPORTED if RISCV64
> +    select VIRTIO_MEM_SUPPORTED if RISCV64
>       select FW_CFG_DMA
>       select PLATFORM_BUS
>       select ACPI
> diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
> index b8780982ff..4f1ca9f6b1 100644
> --- a/hw/virtio/virtio-mem.c
> +++ b/hw/virtio/virtio-mem.c
> @@ -185,6 +185,7 @@ static uint64_t virtio_mem_usable_extent_size(void)
>       case SYS_EMU_TARGET_I386:
>       case SYS_EMU_TARGET_X86_64:
>       case SYS_EMU_TARGET_S390X:
> +    case SYS_EMU_TARGET_RISCV64:
>           return 2 * 128 * MiB;
>       case SYS_EMU_TARGET_AARCH64:
>       case SYS_EMU_TARGET_ARM:


