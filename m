Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18145606A685
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 13:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T48d8yJq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Znayblt5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xitVi-0006fD-Kb; Wed, 30 Dec 2026 08:14:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xitVU-0006eT-Sq
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 08:14:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xitVS-0005Qy-B2
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 08:14:20 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUDBIXU1852378
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 13:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oOThRvcusv1qfU+s7UG7/XyqHmYx2XDn8QKAabZQGik=; b=T48d8yJqGKazqw0+
 IeKtJio4y4oYPHhANCcgAn99QvnqMmYm5gkrT3HNXs2DgEKz1qMqw6EploegZFLg
 b4aIA5ldmYlXxIBEAZjQN29V3hcrzIiQ8iPi6wnhomTBcjFYp09/iBKi6/fNuFEl
 H5n5QiczbzClxJNwTV7k6VV+Ac9v90FRmlAr9lthwyaXskh/h5zv59EL125bLvVL
 q5YP0piwrAYaE35Nw6fjAk+qdJZuGOJYHupIbdmGlglbO/y7kwBaQn3n0WE837lC
 gXW22qlCidIXo6FeV6lO/5v5V/TYMyZpLEOEnxgVUC+QBP2gVn0QWIjIQu1lS0A8
 +OEZ1g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuaysdrk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 13:14:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a38b4a70efso3780184241.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 05:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798636455; x=1799241255; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oOThRvcusv1qfU+s7UG7/XyqHmYx2XDn8QKAabZQGik=;
 b=Znayblt5Uo3Y/JcLELUq+9j57G6mXc0PMcWlS5+jWwuszuaYVziX/M9mDFF8qGlxJc
 6AOHcxAu2V4trx9y9M4VoS1ta86ZjlQHDHzb8mb0PjRrIcop5IK8kTfTKXrS+SwhsT4x
 5z6z4QBdx6jgtt0s9sATFwin24MGgvS8PYhWR5tY7kdYV4/TxL2G/YX7vqSRKCTTfPWG
 AC/nD4BHKD6NTGOSQ13RzK0BVNMoCSq/wvRnIdzlCIn65ywZfhOkODKVNDkNMqVamxyW
 oY+FZ2tAFhbApokRHxcZmbI3SImTQagi6tOqUTPf35JB9d+Or1KAxegXzQIeiaR4iSUI
 DE9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798636455; x=1799241255;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oOThRvcusv1qfU+s7UG7/XyqHmYx2XDn8QKAabZQGik=;
 b=QtwAB8KLpKXLyjnZSoQ10iKYIQz+I7fBx7eKC4/OtR6Jb0Ji0bIcWlYx87YNH9/9y3
 4JY4LgSU0OMwIJgxgkFENdQF8+IOhZVIuz2U0AkM6RPh0bsjp2zCDI3wFvAEWPMgiyLF
 EChMHYTjkJn/Jr4xd7qmvW0Ogkk5GYbMCi+AnRTmFbUGDhYr974UhEo2y4EYYfUKy/ns
 xXxQqxlYqSJaQ4kg+GGJYtVjiTM3h3xBaSWT4Y5JsZnlx00bxyZPC+gCiOC4lWXMEcvj
 maIT7KD/oIS/qYtUW+gTf+gSxx1MfXBSQsvs+emqX++A2Z4unHDaTD4aiauBt+y7Mw3D
 cenA==
X-Forwarded-Encrypted: i=1;
 AL+hErHTwP50XamZqU8jO2mII6fN+VMLu0XD/Pn6PY+Laf3blJexBXoeZAjRjB4bEqv0YqPDPhhaY7vqmwta@nongnu.org
X-Gm-Message-State: AB4q+uE4L5Q7k9AJ/IAxcs5wVDaLmKthwfTRsA6uSbOR2hMcgzSRCrFT
 x76GUbd/6UlBa78eLIKIoQ375QbpFX54pAG3Ya/ipHamFXc7QVWXg58ZvLh3m0R6dagtr+mjN7V
 m5haN3d3zGhtwRhMhMPQx9cDsOsoFMondh8muY/b4LuZ7PobvR4ZwVF70hqK1ATCNUg==
X-Gm-Gg: AZFdTZd/nN7HOakqYhtbXFNMV03le8AnCAwY0vSKSZoTPXo4DlTl8t9uR79rO1b6BZv
 33dsXMc4e41KezDR0iI13V5TvRe+8aTkfm9cFiIOaSh4xKKs3SmbXWzwHiXT2hYUXhsvHFUE6IY
 eMgXBRfEwIvYRgRUset9XZw2iYKTl4AMyRq7KjuET3kYTwXsjrU2pN/tYyVPUyne+vUc3fDicyG
 q3otzmbMlHjMLoJh4wSNdZKlhWXaVS+hi/YATtMBO+fp+XeKBuCwwEEwB3LjwL2e93ks/6HCBnk
 fVt3rgeni4Et2DFUjqdnkYW6qwSRKFXP/3do11u/N5bT72aKBqXgqSreXHv+UF3pVYYllCjavGa
 R6rRENORYwHmh5b6PlGUeiNwK8Nad+9JkmjbIDvGs5iJ8HbH1yocgAtWJrVUbn1VchGVGThPlPJ
 hB4+42rpPy1rAdGxDyZC1c
X-Received: by 2002:a05:6102:b0f:b0:7db:29e5:a6e5 with SMTP id
 ada2fe7eead31-7ddc0059c58mr8502218137.29.1798636454647; 
 Wed, 30 Dec 2026 05:14:14 -0800 (PST)
X-Received: by 2002:ac8:5a47:0:b0:560:77bb:ba04 with SMTP id
 d75a77b69052e-5608f3be7a9mr442258641cf.1.1798636133495; 
 Wed, 30 Dec 2026 05:08:53 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a4cfcdbsm275036211cf.2.2026.12.30.05.08.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 05:08:52 -0800 (PST)
Message-ID: <a94c47c3-20db-4e2d-b797-e62d16a58efe@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 10:08:48 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/9] Add Spacemit K3 Machine
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis
 <alistair@alistair23.me>, Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net,
 tgamblin@baylibre.com, w1355457260@gmail.com,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX53zIwzxaA+AL
 0MNuMEua72DwIWkfrQtCqLwqwrdfILJOGI2ZND+f9W2AMCoxe2TMiJSEojQWR9fx6bYZH3LqH1k
 zCxg6Y4/IAs+O0D8w51g+j+QwDFrvew=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3503a7 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=t9496tuAAAAA:8 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8
 a=cGUAfPa8aMqEcCvKtGIA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-GUID: nRbl-0G2ZZPWdOYl70qWN3naNRLeG0i8
X-Proofpoint-ORIG-GUID: nRbl-0G2ZZPWdOYl70qWN3naNRLeG0i8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX54ZCWcQBKCRZ
 u7moVArVmvLEejBtE6uWPManT2rWfKdJlb3fejOA9ZV9gtBu/oAhv1nd+OdeFRZfvhkXvh/e7Or
 Qv6D7gP6WV0J5C+roT6Rq3xLaqb/Pr3EMTpEyiJw2q7BhrUVYIDtt4i5bkOUmD+9QYsRNcWgUi8
 okmQxxEooqYtyCbxnbbgn9nTEMWtvQUfKGXz2voSZeGeaTid527Z3VYOIX6tLJqX9pxdoqSvtBu
 FE9V7nqxZh+Xhi4Q3Sy7UwvTxWuaPQUz3fzKQ7KF+Ne4DGrqCd9wqP6A3WiH6BKK/3JSPFz0O/6
 D3yGl2n0bVl0/RQ9zEna1EX3y37nUeZcJYRtHRt4A0Cohi7fGSeH9rxs2Xj/ZGYm4qz7Oop2RyB
 TAvWYNHSxqxdl7jHPGmoKj5s3dlFY5IZiPOdd2vTChNKNbENVJydZrvlGQwH0XmnBTQ56BfXEE6
 qxUowaDKlygMZyavYPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_03,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300050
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

Hi Anirudh,


The series doesn't apply in current 'master' after the recent RISC-V PR
was merged.  Can you please rebase and resend?

Also, if you could not omit the '--summary' when creating the patches I
appreciate.  We rely on the information about new files being added
(the "create mode ...." message after the diff) to make our lives easier
when dealing with conflicts.

E.g. in patch 1:

  MAINTAINERS                     |  6 +++
  target/riscv/cpu-qom.h          |  1 +
  target/riscv/cpu.c              | 92 +++++++++++++++++++++++++++++++++++++++++
  target/riscv/cpu_vendorid.h     |  4 ++
  target/riscv/tcg/csr.h          |  3 ++
  target/riscv/tcg/meson.build    |  1 +
  target/riscv/tcg/spacemit_csr.c | 83 +++++++++++++++++++++++++++++++++++++
  7 files changed, 190 insertions(+)


"target/riscv/tcg/spacemit_csr.c" is a new file but there's no preamble for it
in the diff header.  If 'git am' fails to apply the patch this new file will
happily sit in the 'untracked' files pile, making all other patches that happens
to change it fail right after unless, during conflict resolution, we manually
add it.  And that's easier to do with '--summary' enabled.


As an example, this patch adds a new test:


  tests/tcg/riscv64/system/meson.build    |  14 ++
  tests/tcg/riscv64/test-zalasr-zama16b.S | 259 ++++++++++++++++++++++++
  2 files changed, 273 insertions(+)
  create mode 100644 tests/tcg/riscv64/test-zalasr-zama16b.S


Note the "create mode ...".  If this patch fails to apply for some reason it's
trivial to know that there are new files that we need to manually 'git add'.


The '--summary' is a default setting in "git format-patch" so there might some
other option that is overriding it, e.g. --no-stat.


Thanks,
Daniel






On 12/21/2026 7:09 PM, Anirudh Srinivasan wrote:
> This series adds a spacemit-k3 machine to QEMU. The main intended usage
> of this machine is for firmware develeopment. This series models 8 X100
> harts, has SMP support, uart output, minimal implementation of syscons/
> clock controllers needed to boot, 4 types of boot media (SPI NOR, SD
> EMMC, UFS) and boot mode selection.
> 
> The machine allows the user to boot with the bootrom dumped from real
> spacemit k3 hardware. If the user doesn't supply this, QEMU emulates the
> bootrom and loads the next stage from boot media in the same manner in
> which the bootrom would.
> 
> SMP support was somewhat complicated to implement because the K3 doesn't
> have one clear way to do so. A single hart is released at reset, and the
> remaining can be woken up by M-mode IPIs or writes to a wakeup register.
> One of the syscons applies an overlay over the M-IMSIC to intercept IPIs
> while in reset and wake up the non-boot harts.
> 
> If there are better ways to implement the bootrom emultion/boot media
> loading and the SMP support patch, please let me know.
> 
> The model does not implement the 8 A100 harts, I2C, PCIe, networking.
> 
> UFS doesn't work properly in linux yet, and requires some fixes to
> QEMU's UFS implementation, which will be sent separately.
> 
> This series[1] is needed for the SPI controller to work in EDK2
> properly.
> 
> A sample boot log is here[2].
> 
> [1] https://lore.kernel.org/qemu-devel/20261123-m25p80_write_enable_fix-v2-0-0ac94f99e91f@oss.tenstorrent.com/
> [2] https://gist.github.com/asrinivasanTT/77e692e00d305051533c828fbb2d1ecc
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v3:
> - Added missing CPU extensions to x100 cpu definition
> - Updated SPDX copyright header for all files to have TT copyright
> - Renamed spacemit_k3_spi controller -> fsl_qspi controller. The linux/u-boot driver is called that
> - Fixed AHB reads in QSPI controller in linux/upstream u-boot (and implemented additional LUT15 needed for that)
> - Updated syscon model to return early on log unimp
> - Remove short lived contexts/moved variable declarations to top in spacemit_k3_machine_init()
> - Added read op for mimsic_overlay region to match imsic's implementation
> - Moved boot mode/boot dev register selection to machine code. syscon code only handles setting the register.
> - Rebase on master latest master (that has incorporated UFS fixes to enable num-lanes=2 in k3 UFS controller)
> - Set num-lanes=2 in UFS controller
> - Link to v2: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com
> 
> Changes in v2:
> - Fixed a bug where BOOT_DEV_FLAG_REG wasn't set properly, resulting in boot not working when bootrom wasn't supplied
> - Improved SPI controller to support interrupts for transfer completion
> - Add docs on how to boot linux and a linux boot test
> - Limit memory selection to 16G as boot fw defaults to that without an EEPROM to read DDR info from
> - Added sdtrig ext to cpu definition
> - Link to v1: https://lore.kernel.org/qemu-devel/20261126023501.460848-1-w1355457260@gmail.com
> 
> ---
> Anirudh Srinivasan (9):
>        target/riscv: Add Spacemit X100 CPU type
>        hw/ufs: Add Spacemit K3 UFS controller
>        hw/ssi: Add Freescale QSPI controller
>        hw/misc: Add a model for Spacemit K3 syscons
>        riscv: Add Spacemit K3 machine
>        hw/riscv/spacemit-k3: Load next stage from boot media if bootrom is not supplied
>        hw/riscv/spacemit-k3: SMP support for Spacemit K3 machine
>        docs: Document spacemit-k3 machine
>        tests/functional/riscv64: Add spacemit-k3 tests
> 
>   MAINTAINERS                                  |  15 +
>   docs/system/riscv/spacemit_k3.rst            | 283 ++++++++++
>   docs/system/target-riscv.rst                 |   1 +
>   hw/misc/meson.build                          |   1 +
>   hw/misc/spacemit_k3_syscon.c                 | 499 ++++++++++++++++
>   hw/misc/trace-events                         |  11 +
>   hw/riscv/Kconfig                             |  16 +
>   hw/riscv/meson.build                         |   1 +
>   hw/riscv/spacemit_k3.c                       | 817 +++++++++++++++++++++++++++
>   hw/ssi/Kconfig                               |   4 +
>   hw/ssi/fsl_qspi.c                            | 339 +++++++++++
>   hw/ssi/meson.build                           |   1 +
>   hw/ssi/trace-events                          |   5 +
>   hw/ufs/meson.build                           |   1 +
>   hw/ufs/spacemit_k3_ufs.c                     | 114 ++++
>   hw/ufs/spacemit_k3_ufs.h                     |  28 +
>   hw/ufs/trace-events                          |   4 +
>   include/hw/misc/spacemit_k3_syscon.h         |  86 +++
>   include/hw/riscv/spacemit_k3.h               | 121 ++++
>   include/hw/ssi/fsl_qspi.h                    |  56 ++
>   target/riscv/cpu-qom.h                       |   1 +
>   target/riscv/cpu.c                           |  92 +++
>   target/riscv/cpu_vendorid.h                  |   4 +
>   target/riscv/tcg/csr.h                       |   3 +
>   target/riscv/tcg/meson.build                 |   1 +
>   target/riscv/tcg/spacemit_csr.c              |  83 +++
>   tests/functional/riscv64/meson.build         |   1 +
>   tests/functional/riscv64/test_spacemit_k3.py | 140 +++++
>   28 files changed, 2728 insertions(+)
> ---
> base-commit: a9b089acb7d35d7966896e3ce227a8213b9c48d0
> change-id: 20261122-spacemit_k3-6f93beeb114a
> 
> Best regards,
> --
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> 


