Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC06606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 10:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En2xoocy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLNU2j1c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xh2G0-0005dl-As; Fri, 25 Dec 2026 05:10:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xh2Fo-0005cJ-AW
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 05:10:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xh2Fl-0003RH-ND
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 05:10:27 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP86EKo1514114
 for <qemu-riscv@nongnu.org>; Fri, 25 Dec 2026 10:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bJyuHEI8Fm4TZ51gAy9rlrdSecvxD+gDMeen7LsnLH0=; b=En2xoocyJjsHcyKI
 h8HE1cVlkbtDQDogzjCLj4bmxd0RTMMietvAqdsscX++DUnIuS20/ho2UH3AG2mZ
 6O+KfQncVhmqYXR4rc7ttrgBQN1Aw/fv+IZT4rS6742TDMmm/cSN4Q+AP3RrK7jT
 wDLXFqW0doeB5TKZHAJ9oNwcoKSDHNbyDFuElyLtOo9Gf2oTaUmgK2x0lSWKLQ+J
 iE1Bj1qhUmZLsfc74oIvYMVDoPbl/znHzAnfJBndXCa26IsiAwT2DVddolZBP2Rt
 AWpUXic3ogzc0O5b73PZxdx6SzE/vvCO8R+M3cITwkcLaZ6DcRp16siYBJHCw39s
 EY6Jrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v0gbh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 25 Dec 2026 10:10:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9525571f5ccso863283885a.3
 for <qemu-riscv@nongnu.org>; Fri, 25 Dec 2026 02:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798193411; x=1798798211; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bJyuHEI8Fm4TZ51gAy9rlrdSecvxD+gDMeen7LsnLH0=;
 b=JLNU2j1cxEaJy4n/sLQnXrtaZAlO6mR5cbtDDhC7zGvwm4xsB+49BpDjZXJm9S1sQQ
 rfX+SBV0OxL726xDRmuOvymBInTfyUBAKrAby9aaNc7qPzYC3SgdsxgMSIu3iaSQ/eVj
 y/ylcYxA6gR29u280PBAoUEC16TKSYXukHIjkq34iu+hRMUFBIeO9yHrJgzzW2Kjop4v
 X6yTUFHOiN27G5DBNmUGjDoPkJ38/Qt9NPx8oCuVXMEhtJgFcFDqTKf6rx/ojPSiU/sg
 1c/zoJR3Px6F2aPPzd6WnYwVRnVPOQb3NJ1P8uM7tfJtA+z+TS0Xf2wVnsppJTEGxaKd
 md1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798193411; x=1798798211;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bJyuHEI8Fm4TZ51gAy9rlrdSecvxD+gDMeen7LsnLH0=;
 b=SNblAZBnbQDukff4i06Bb+C/5ZBPPfRINi99YbUC4VX8Fgl3oEy3b5AqtugtHOADfr
 8TuZy73P2cVdgb7bIbEzCDP6bRbglqPkEfmhg9uOfuzMQ5H1vC1B7X/31gRCKwjMU8dP
 hBAbrb08oEDQnOa/6J0mnJ/KXp2EFUKjlNr2JLK92ZQ/O0VGKidAhm1sUntZCy6CGDCn
 Y1lxAPZjdF7zkSOsVT1JnFKJkf8R5Uy6XdN2rIY3FpLrU8jbNriORJ9WMUPaxG40CoA9
 2l33qc+YY/Mk1wyvaD3pR+13Tq2NfNHQz1yMKYfDq9g23tQN1Aq9MRWFJkw7bzjhlz+E
 jNJA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZz4CmZ71nq7mLGgl4HN6ViUGjwuw774Hvi72Etb/mjYGcteLPJ0ZfxMYVaL41+P5Lk5S3b10JzleC@nongnu.org
X-Gm-Message-State: AB4q+uFqkFDHhn9JsQYlT5mJbytSXWb7BL9XysxMeMEMcHhArf2Im6zX
 4PTtVv6Y7ZzvhApr3/uVklcFXvfMtlXE7FQbUlZWbo6gvr57tgQ6X/PODDw6iJRpiZg9100qhRT
 ZCSv3rN2PIk0wtel+tE4xKKreb7zhuHZg55XvNDQ7YSgVpjYJ4yMAlynoRA==
X-Gm-Gg: AZFdTZd86jw1PvmFynjs68e+Qtb6waywxVaxtu/5ScT8FRediw083lgs4K0Dsf3STjC
 AvPuDDPH+VEwvOT5BhPZyat3Im8zali+j4boyaET/K+CT/OFMiZ+q9IT5JVjnXUMt9g/W4kmIsu
 GOdIOdwxeUBqtId4txRaDYfJw6x5WrxBk5kAwXrD5uacwXJSSPJbNr1TrTP7TrlVmMst8QWWeXL
 l8ZyilfHzorgTfCxtIIrLCeRMDPIvuAGns/r7O+6+YzpWsaCJVN+zd2c1wCkdPM06WuIF8FljF8
 p6FyPqs42euysSFgRzTtXYwB0zJ9A9SiOoaz1QQmMR3IiYKZ88zT58IxTY2Qh8qC7oL5vUfOKxf
 3o/bG9x379rLeoBGqdsbVd8JK0kUfV1VX2ZLfxi1trcl9hMx1L8hED88q0SRT76ixk2xtsroT/8
 HfXX0pFcQ7m6YUExYOsLgG
X-Received: by 2002:a05:620a:c45:b0:952:a916:a06b with SMTP id
 af79cd13be357-9562ad9211bmr2286872585a.31.1798193410872; 
 Fri, 25 Dec 2026 02:10:10 -0800 (PST)
X-Received: by 2002:a05:620a:c45:b0:952:a916:a06b with SMTP id
 af79cd13be357-9562ad9211bmr2286868785a.31.1798193410350; 
 Fri, 25 Dec 2026 02:10:10 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdaesm1474909485a.1.2026.12.25.02.10.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 02:10:09 -0800 (PST)
Message-ID: <e464c4fe-912e-46cd-b795-d800418e46a2@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 07:10:05 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH 1/3] hw/riscv/virt: Add device memory region
 support
To: Qingwei Hu <qingwei.hu@bytedance.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com,
 alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
 <4a47d1acd65839f33b2ae4c7de58dd8479ecf89e.1798018851.git.qingwei.hu@bytedance.com>
 <d3054602-29a5-4958-93ec-8244bfc2da68@oss.qualcomm.com>
 <85F8A8D6-2C07-4D43-9DF2-C10E2B8BECA9@bytedance.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <85F8A8D6-2C07-4D43-9DF2-C10E2B8BECA9@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MCBTYWx0ZWRfX7G9S67v+mVbf
 ms03wqBPwRpio1fp5HMih5xRPeZYDNgmqEmMiwNmgyyMk3tW0R4ZeVBmr8VdQosqdLEbPuqkosO
 N1htIP8OsoWtwdf51CggADbjRBznaB0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MCBTYWx0ZWRfX27mClPcnJcHQ
 7+E/aU1DcZvUjqqxeHK103CItMLHVnnaPXVW6qUIkbiuUxozbjXxtXvNcRyDqV1wp4vPUNSVX1e
 zH+ufX0y3g0tokO7MQwMBS++Vd+Z0JDgE1RywurF2Evx++zer8dPawtVTicmD+UcwvaOcl6L2CO
 aoIzXdwdw965zfJarCb7eUShDcOPJHBNd3rDzFCU1vcaeUcc6qdPcfxfZ1+Vo6eiPcaJkwAUpBK
 mGnxHjQS2AkgGga2P0T/ggFKfjo8+yg8fC7G/QDyjLYR1XdYNMk4IkQqR7b6qm7KALr5sijX+/J
 ftp5lYxFFlZY57ttgQVfqABUvw41+UpwJ9ROyRS+nFCNX/364bDIqGZx2oE1M1jBVLdsb1tQq7G
 A1/1Hmw+JkgMiVffoZF9stYUGXvdmET543vIBYTSVjK1qWl8CFiVCXe9dhwtru2CuQyGebrosIn
 mDJhyIIUs6bvtqbJdgw==
X-Proofpoint-ORIG-GUID: cIY8yPcZJiQQhvz2A_tYxM8ryrm0IaZh
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e4103 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=968KyxNXAAAA:8 a=eW_-kFtoDh3lqxfkjCYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: cIY8yPcZJiQQhvz2A_tYxM8ryrm0IaZh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250040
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



On 12/25/2026 3:44 AM, Qingwei Hu wrote:
> Hi Daniel,
> 
>> On Dec 24, 2026, at 21:16, Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:
>>
>>
>>
>> On 12/23/2026 7:04 AM, Qingwei Hu wrote:
>>> Reserve space for memory devices above DRAM on RV64. Calculate the
>>> 1 GiB-aligned base and the size in virt_get_device_memory_range(),
>>> including 1 GiB of alignment space per slot as on PC.
>>> Have virt_init_device_memory() validate the RAM and device memory
>>> ranges and return the end of memory. Account for slot padding and
>>> base alignment when checking the limit. On RV64, reserve space for
>>> the high PCIe MMIO window within the 56-bit physical address space
>>> and align the window above the returned end address.
>>> AI-used-for: code
>>> Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
>>> ---
>>
>> LGTM overall.  A few nits:
>>
>>
>>>   hw/riscv/Kconfig |  1 +
>>>   hw/riscv/virt.c  | 60 ++++++++++++++++++++++++++++++++++++++++++++----
>>>   2 files changed, 57 insertions(+), 4 deletions(-)
>>> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
>>> index ccdd27d250..8046745f79 100644
>>> --- a/hw/riscv/Kconfig
>>> +++ b/hw/riscv/Kconfig
>>> @@ -56,6 +56,7 @@ config RISCV_VIRT
>>>       select DEVICE_TREE
>>>       select RISCV_NUMA
>>>       select GOLDFISH_RTC
>>> +    select MEM_DEVICE
>>>       select PCI
>>>       select PCI_EXPRESS_GENERIC_BRIDGE
>>>       select PFLASH_CFI01
>>> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
>>> index ca4d5bc05b..4a61e1be5b 100644
>>> --- a/hw/riscv/virt.c
>>> +++ b/hw/riscv/virt.c
>>> @@ -19,6 +19,7 @@
>>>    */
>>>     #include "qemu/osdep.h"
>>> +#include "qemu/bitops.h"
>>>   #include "qemu/units.h"
>>>   #include "qemu/error-report.h"
>>>   #include "qemu/guest-random.h"
>>> @@ -57,6 +58,7 @@
>>>   #include "hw/pci/pci.h"
>>>   #include "hw/pci-host/gpex.h"
>>>   #include "hw/display/ramfb.h"
>>> +#include "hw/acpi/acpi.h"
>>>   #include "hw/acpi/aml-build.h"
>>>   #include "qapi/qapi-type-infos-common.h"
>>>   #include "hw/virtio/virtio-iommu.h"
>>> @@ -715,6 +717,55 @@ static void virt_machine_done(Notifier *notifier, void *data)
>>>       }
>>>   }
>>>   +static void virt_get_device_memory_range(RISCVVirtState *s,
>>> +                                         hwaddr *devmem_base,
>>> +                                         ram_addr_t *devmem_size)
>>
>> I suggest changing the function to use a MachineState *ms instead of RISCVVIRTState,
>> while adding a new 'hwaddr ram_base' parameter to get the s->memmap[VIRT_DRAM].base
>> val.  It makes the code generic enough to be reused later by other machines.
> 
> I’ll make the change in v2.
> 
>>
>>
>>> +{
>>> +    MachineState *ms = MACHINE(s);
>>> +    ram_addr_t size;
>>> +    hwaddr addr;
>>> +
>>> +    size = ms->maxram_size - ms->ram_size;
>>> +    addr = ROUND_UP(s->memmap[VIRT_DRAM].base + ms->ram_size, GiB);
>>> +
>>> +    /* Allow for up to 1 GiB alignment per memory slot. */
>>> +    size += ms->ram_slots * GiB;
>>> +
>>> +    *devmem_base = addr;
>>> +    *devmem_size = size;
>>> +}
>>> +
>>> +static hwaddr virt_init_device_memory(RISCVVirtState *s, hwaddr mem_limit)
>>> +{
>>> +    MachineState *ms = MACHINE(s);
>>> +    const hwaddr ram_base = s->memmap[VIRT_DRAM].base;
>>> +    hwaddr devmem_base;
>>> +    ram_addr_t devmem_size;
>>> +
>>> +    if (MAX(ms->ram_size, ms->maxram_size) > mem_limit - ram_base) {
>>> +        error_report("maxmem leaves no room for high PCIe MMIO");
>>> +        exit(EXIT_FAILURE);
>>> +    }
>>> +    if (ms->maxram_size <= ms->ram_size) {
>>> +        return ram_base + ms->ram_size;
>>> +    }
>>
>>
>> I am not aware of any case where ms->maxram_size will be smaller than ms->ram_size.
>> Care to give an example?
> 
> Here's an example that maxram_size can be smaller than ram_size:
> 
> qemu-system-riscv64 \
>      -machine virt,memory-backend=ram0 \
>      -object memory-backend-ram,id=ram0,size=1G \
>      -m slots=1,maxmem=512M \
>      -S -bios none -nodefaults -display none -qmp stdio
> 
> In this case, machine_set_mem() sets maxram_size to 512 MiB. Later,
> qemu_resolve_machine_memdev() sets ram_size to 1 GiB, while maxram_size
> remains at 512 MiB.
> 
> This can also happen when the -m option is omitted entirely.

Interesting.  I wasn't aware of it.

> 
> I'd prefer to keep the current checks to account for this case and avoid
> an unsigned underflow in maxram_size - ram_size when calculating the device
> memory size.

> 
> Would you prefer to keep these defensive checks or fix the underlying issue
> in the generic memory initialization code?


Feel free to fix the generic mem code if you want.  I consider that to be
out of scope for this patch/series though.


For now let's keep the check as is.  If you could add a small comment with a short
version of what you just said, e.g. "maxram_size can be smaller than ms->ram_size
in cases where -m is omitted because machine_set_mem() set it to 512MiB and later
qemu_resolve_machine_memdev() set ram_size to 1Gb", that would be great.


Thanks,
Daniel

> 
>>
>>> +
>>> +    if (ms->ram_slots > ACPI_MAX_RAM_SLOTS) {
>>> +        error_report("Unsupported number of memory slots: %" PRIu64
>>> +                     " (maximum: %d)", ms->ram_slots, ACPI_MAX_RAM_SLOTS);
>>> +        exit(EXIT_FAILURE);
>>> +    }
>>> +
>>> +    virt_get_device_memory_range(s, &devmem_base, &devmem_size);
>>> +    if (devmem_size > mem_limit - devmem_base) {
>>> +        error_report("maxmem and slots leave no room for high PCIe MMIO");
>>> +        exit(EXIT_FAILURE);
>>> +    }
>>> +
>>> +    machine_memory_devices_init(ms, devmem_base, devmem_size);
>>> +    return devmem_base + devmem_size;
>>> +}
>>> +
>>>   static void virt_machine_init(MachineState *machine)
>>>   {
>>>       RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
>>> @@ -877,11 +928,12 @@ static void virt_machine_init(MachineState *machine)
>>>           virt_high_pcie_memmap.base = VIRT32_HIGH_PCIE_MMIO_BASE;
>>>           virt_high_pcie_memmap.size = VIRT32_HIGH_PCIE_MMIO_SIZE;
>>>       } else {
>>> +        const hwaddr mem_limit = BIT_ULL(56) - VIRT64_HIGH_PCIE_MMIO_SIZE;
>>
>> Instead of BIT_ULL(56) please add a macro with a meaningful name.
> 
> I’ll make the change in v2.
> 
>>
>>
>> Thanks,
>> Daniel
>>> +        hwaddr mem_end = virt_init_device_memory(s, mem_limit);
>>> +
>>>           virt_high_pcie_memmap.size = VIRT64_HIGH_PCIE_MMIO_SIZE;
>>> -        virt_high_pcie_memmap.base = s->memmap[VIRT_DRAM].base +
>>> -                                     machine->ram_size;
>>> -        virt_high_pcie_memmap.base =
>>> -            ROUND_UP(virt_high_pcie_memmap.base, virt_high_pcie_memmap.size);
>>> +        virt_high_pcie_memmap.base = ROUND_UP(mem_end,
>>> +                                              VIRT64_HIGH_PCIE_MMIO_SIZE);
>>>       }
>>>         /* register system main memory (actual RAM) */
> 
> Thanks,
> Qingwei
> 
> 
> 


