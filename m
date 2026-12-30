Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2856D606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 12:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RHxs0i2e;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYLYKAOV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xissM-0004Ex-OM; Wed, 30 Dec 2026 07:33:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xissK-0004Ed-Rv
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 07:33:52 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xissI-0004oS-B9
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 07:33:52 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9mL311753627
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 12:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wgE15b7BulHVClz1lNCZRabOow+YEWnF4ltzwnuBgOA=; b=RHxs0i2eQJMmRVhv
 UBxJNB2BpSVeiCgKN/4/B9tM3hzEWmzFYzW5Kq2da7xJuD1gUBsMVujKY1IgH1q+
 8p53T6uVZUDXLlaDkDXElBVSK7KCRy4rWcdFFroELydHgs/3/zsSCP29OWxyDdxD
 nJghhXb85tDAuprRvxadBNbs+gB6icHAM+fgAdPpphQyBSM35bK3vysh0UIQA+7t
 TQFj+gWPEthTJAhqxzuRBngW8mkJ73fBy+e6N8XW7th2bEfCXjjozh8+tm/5Iwa2
 RvQK/BG5Ro2wjRlJdbIz3jTcBNQqLqqrMDLxeV6P+XyA8nBWCddIoglZIrJFi7NW
 hZ5LGg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm2rps-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 12:33:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-560cae95d82so62682831cf.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 04:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798634028; x=1799238828; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wgE15b7BulHVClz1lNCZRabOow+YEWnF4ltzwnuBgOA=;
 b=VYLYKAOVrsxpkDl7r0wwa3E6+anCWMmNOdwnqAdMkoZcCl8s2lj9T3hCdvJH8JWSur
 mH+3tynNc6sZ/ehbO7zf/parGjGOW3tTRz9wS5a99ZMNkjtTFkIXOfxphVeGtpqpVWw0
 NCpa7I35/pqIIXvJg/mhNotroBeN19qGsg/65KUBFPmpun5u+N18z2Ac9DKIshW/Zae8
 fe1KWziYl3aFQEkRCAjhBHRilTqTYUj0s2G/vq+8VfUS8rzM37+2GQJxc/uYHmqJBXLv
 hrawDd5ikcLlKInkj1DuPwFMtLksHN/QsfBJDmmwLJ17ntVDO5cYnPLyhNQTtcY9J5vR
 9chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634028; x=1799238828;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wgE15b7BulHVClz1lNCZRabOow+YEWnF4ltzwnuBgOA=;
 b=LslYaJhp/730pxkYXh51kOVPRaP08LqbP2idgB8v/8rhFVvnIATsZEebicPpEP8PBJ
 4laneYLozz/u7TYzroxFuoObFU4ALL1tGHZCSpDj0jrUbcLzLTrVJIn9Kaq38Fp5IGpN
 Q/4n7lMxvmnn/WsMSxwFWOhCq7vsnS1ZLLMmaqaVruJqD9KQIoWWng3FbO2Xd2TM4nKQ
 1QZNQ7O6aubVUlLb3k1zwDJ77C33yi9JBzAF6tWZQ+zpb4OhcIk+uGqKtPkeQz8u+fEW
 J1iTl349qDeDusdaHN43yuKo9kHwiNZJjmQo1BD2urbJ0dnrma5f2lV8LcWtXNzxhRly
 GrHw==
X-Gm-Message-State: AB4q+uGwfJESx2DKaRbKFNfyUi9eq4F6cxh/tXDy63Yn714KkC44kyFX
 hTXcnYx7wHlzvOG8nNhmkSGe8wVLzK4wYI0/lKhvYd98ZXTRehd48iCel6O/BeuzDCFlsFxtpnt
 2Ez3ZiPolJWTLgsbKsOkr/aotbGmzgJnyE7RUTzkZqxCkJbdqbWmfUghPCw==
X-Gm-Gg: AZFdTZckpNcpsQbZOQSO+RyBCVOtK3g/xmoozB+waqMKQl+WyXVtMk+KLuvLrd+Q9XA
 vAAxy8HuO0M8NEQjV5hPLJoWrpHxMSHOW+2YfW6k4X5w2ddxoWt/iRT9M2VothxJ/3JjX4a1R1j
 oBraO1srlV+scUwSFvx1oqAZm8UPifjA7cH3R6Z+4DX/yCU0iE/iIPbb81qLS/4a/pWLsVvOAuJ
 aH3T1Bs9I7A6h7z3Z2H+Lp31l4OMaagyOGy59FTDEkSgisIH1GK4caNWlhD/UMNaaITZsqWCboV
 pc5GD6nyKFMzFKqL3Wmeo7rMxWIPBg1jYYVt7VaNFIM6pIUR71zPhOByGo0lf28eiACkV7PPKob
 aYwYqHhAzyuqlEezqSfZQSEV6nWMYmmxLYQZJFdBpzmeIWynth+PyvBzEZqZrE9ET0E3JvZEfMW
 CIa46lZoQxs4BoLeAk3XmW
X-Received: by 2002:ac8:5f91:0:b0:560:8249:7645 with SMTP id
 d75a77b69052e-5608f4b379cmr434641121cf.24.1798634027532; 
 Wed, 30 Dec 2026 04:33:47 -0800 (PST)
X-Received: by 2002:ac8:5f91:0:b0:560:8249:7645 with SMTP id
 d75a77b69052e-5608f4b379cmr434640831cf.24.1798634027004; 
 Wed, 30 Dec 2026 04:33:47 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef2f49fsm282227096d6.25.2026.12.30.04.33.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 04:33:46 -0800 (PST)
Message-ID: <3a117b7b-d115-4fc4-a85a-f63cfb2e7ac4@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 09:33:42 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] hw/riscv: Add support for the SpacemiT MusePi Pro
 board
To: Chunyao Li <2799485837@qq.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 chao.liu@processmission.com, asrinivasan@oss.tenstorrent.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>
References: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0NyBTYWx0ZWRfX/+cgXyTOVn3A
 PBM/xnR2iQn+Po62eruMM+8WjQDOEkSzDQpDlNoiAjHS6/JEvB2b+IvfFaeGpcpiIysFl20y4Ry
 RBfFb0PeJFGF4uV76O0vqpoLwOTbdzQ=
X-Proofpoint-ORIG-GUID: a9xkj53Um4dqbl51m-zQgdSYQOs8TuZt
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34fa2c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bUs-mwK_J5EyuKMoAIEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: a9xkj53Um4dqbl51m-zQgdSYQOs8TuZt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0NyBTYWx0ZWRfX3Ss33JDvESsu
 YRUXn6h4uhVmefbjK59BopmYO/IE+0T+nQ26f6O/bp0SW4+xyqSOr+qosSEQkhOe78I/WsCzzQ0
 C6ZBa1EPk0y1yLht+/gxBDPACtMGO9I8+onrAiM7NWGejQW5vUbkaZ9nag0HmB4fDLd+BHeQGzc
 flLO/5uDfKq5jl6AZnLHXRPZywigFfxDKJ6hWaD6Lgs2t9FEnIto5xKEn85p3sabrmwWsq8L5E5
 sgzEZ5aEFj+9uTlQf3ApCii7SGEIKfo0GAwjyqRUsaUH4NZg0vh9hql7ltsJbj3kPY/BNkrbKof
 Y2Ja5cWDQ8jT//k4xQUkKP+fVVoZawuU4OuU+91AOdvDnTRooe6DBTfljvFbYXL04RTJywSFdiT
 ZGf5LM1offZHOqILQB1/BdtC4jir5+epTzbG8h5Rg9xuIT9xvIQWnKS3FzvK8BIvuSH9fk8WJmn
 YHHqQ6PFyYD/s6vopvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300047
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series does not build on top of current master:


mu-riscv64-softmmu.a.p/hw_riscv_spacemit-k1-machine.c.o -c ../hw/riscv/spacemit-k1-machine.c
../hw/riscv/spacemit-k1-machine.c: In function ‘spacemit_k1_create_fdt’:
../hw/riscv/spacemit-k1-machine.c:81:5: error: too few arguments to function ‘riscv_create_fdt_uart’
    81 |     riscv_create_fdt_uart(fdt, uart, SPACEMIT_K1_UART0_IRQ,
       |     ^~~~~~~~~~~~~~~~~~~~~
In file included from ../hw/riscv/spacemit-k1-machine.c:11:
/local/mnt/workspace/qemu/include/hw/riscv/fdt-common.h:135:6: note: declared here
   135 | void riscv_create_fdt_uart(void *fdt, const MemMapEntry *uart_mem,
       |      ^~~~~~~~~~~~~~~~~~~~~
[2081/3277] Generating docs/QEMU manual with a custom command
ninja: build stopped: subcommand failed.


We had a RISC-V pull request that landed in 'master' last week and we had API
changes that this series is touching. Can you please rebase the patches and resend?


Thanks,
Daniel

On 12/23/2026 7:27 AM, Chunyao Li wrote:
> Hi all,
> 
> Thanks to Daniel, Anirudh and Chao Liu for reviewing v1 and
> providing valuable feedback. This second version of the series
> updates the MusePi Pro implementation based on your suggestions.
> 
> This series adds support for the MusePi Pro board based on the
> SpacemiT K1 SoC. It models eight generic RV64 harts arranged in
> two clusters of four, along with the memory layout, PLIC, ACLINT
> and UART0.
> 
> The machine can now boot Linux using the OpenSBI firmware bundled
> with QEMU, with all eight CPUs online.
> 
> The unmodified board DTB enables peripherals that are not yet
> modelled, including the clock controller, causing Linux to fail
> during boot. QEMU now generates a device tree for the emulated
> hardware while retaining support for an external DTB.
> 
> Since the machine uses generic RV64 CPUs and does not yet model
> X60-specific CSRs or power management registers, the generated
> device tree omits the "spacemit,k1" compatible string to avoid
> triggering OpenSBI's K1-specific initialization.
> 
> All harts enter firmware at reset, and generic OpenSBI uses IPIs
> to start secondary harts.
> 
> Changes in v2:
> - Split the implementation into the K1 SoC, a common K1 machine
>    class and the MusePi Pro board.
> - Fix qom-test and test-hmp failures.
> - Generate the device tree in QEMU.
> - Describe interrupts according to the actual PLIC configuration.
> - Support the OpenSBI firmware bundled with QEMU.
> - Use a TuxBoot kernel and a Yocto initramfs for the Linux boot
>    test.
> - Update the qtests.
> - Simplify the documentation and move it to the end of the series.
> 
> Testing:
> - Built riscv64-softmmu with --enable-werror after each patch.
> - Ran make check: 330 passed, 0 failed, 16 skipped.
> - All six MusePi Pro qtests passed.
> - Booted Linux 6.11.9 and 7.3.7 with OpenSBI v1.8.1 and v1.9
>    using both 8 GiB and 16 GiB of RAM. All eight CPUs came online
>    in each configuration, and uname -a was successfully executed
>    over the serial console.
> 
> I plan to continue adding support for K1 peripherals, starting
> with SDHCI and eMMC.
> 
> Thanks,
> Chunyao Li
> 
> Chunyao Li (5):
>    hw/riscv: Add the SpacemiT K1 SoC
>    hw/riscv: Add the SpacemiT MusePi Pro machine
>    tests/qtest: Add tests for the SpacemiT K1 machine
>    tests/functional: Test Linux boot on MusePi Pro
>    docs/system/riscv: Document the SpacemiT MusePi Pro board
> 
>   MAINTAINERS                                  |  13 ++
>   docs/system/riscv/spacemit-k1.rst            |  67 ++++++
>   docs/system/target-riscv.rst                 |   1 +
>   hw/riscv/Kconfig                             |  10 +
>   hw/riscv/meson.build                         |   2 +
>   hw/riscv/musepi.c                            |  49 ++++
>   hw/riscv/spacemit-k1-machine.c               | 292 ++++++++++++++++++++++++
>   hw/riscv/spacemit-k1.c                       | 121 ++++++++++
>   include/hw/riscv/spacemit-k1-machine.h       |  24 ++
>   include/hw/riscv/spacemit-k1.h               |  52 +++++
>   tests/functional/riscv64/meson.build         |   2 +
>   tests/functional/riscv64/test_spacemit_k1.py |  48 ++++
>   tests/qtest/meson.build                      |   3 +
>   tests/qtest/spacemit-k1-test.c               | 325 +++++++++++++++++++++++++++
>   14 files changed, 1009 insertions(+)
> 
> base-commit: 6138b8cfc6ac981daf750add0df09f933259186b
> 


