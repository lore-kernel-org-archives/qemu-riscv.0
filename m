Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0B1606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GzY0XFpz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg7fjjqm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfdj8-0006S4-0r; Mon, 21 Dec 2026 08:47:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdiZ-0006QS-Vm
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 08:46:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdiW-0003i3-IN
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 08:46:22 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV6p92925644
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 13:46:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pqn04x2TLee6cLnjMYQivaivqcMSjaMsk4JFE3sOYz0=; b=GzY0XFpzqCT88qp6
 1HLlEuKSgmaeAZAUsnOoLfBGkkE2lRDpLhWVvsDd8JEZeoKvcChAzoonNCzrzlV/
 2BEHLF7hQDgde1PRnjcoMX7mlKztIk18xd2h6Tolso49bLwyjLBrZDZ1NomsSvSm
 PB+TUZ4c7o8+kgoDdoG+CbRHkKxKhObhlui4SY7IrfQ1FYTUUI0kQxr9utuAWz/M
 53UKcGQnVvjqhsj4BKMVCkuXWsjJSEFX5UtzSJ7GsFvMUoM3fOavNlEirw9eU5BG
 xRTpg4eUuvr/Ft3t9QdYHKWtZrC3pQPsxTcgERb+sakM47bu/KG9Ape5F0YYoIGt
 qZymOQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jscue-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 13:46:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94d50bd21f9so907074185a.1
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 05:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797860778; x=1798465578; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pqn04x2TLee6cLnjMYQivaivqcMSjaMsk4JFE3sOYz0=;
 b=gg7fjjqmoPM6vCW+BU3YUfGxkYo9YYhs9rE6EKeeq27RdjL0hHTsjVCTseOyqmYDTV
 KOq+03zQuDKNsbB9aAzjFDjYJA14juf0INME7k7yr1he3dIDW+0t7l0D92QQxisz1WQF
 LuDSwxYjh6bVI4HN4OFF4H1DdAvtzfxGO9ZfSBu4jmYuyGugjYBnR+wHu/kjw/ZqDH7R
 /oc9nWAqvkaV3vKDmeFVczObqj6Tp16dqa3NlpFSGb5vsKqXnnzoZ7Cvi15EqBf4Do8W
 2g1cWdV9c3T8QAmS7EuQfQnhPhQmOcwwQABHOR7rRqflAWMmxRO5XG1FDT5l949r+HP7
 1i8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860778; x=1798465578;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pqn04x2TLee6cLnjMYQivaivqcMSjaMsk4JFE3sOYz0=;
 b=zcxRdk/zBA61okEtJRUD1XE9zlKMB1gRPxVL5+TzggWiNf7DUv8KREWHzwYgkINiN0
 fHxdPqH/qQELShT/maW5t1UlLtmZJDJo2uMLtzsw+tseUnUP3XCG2xLbkS57ZLmJuFZ3
 0qFnrkCi6nIgLcm/0zSb6qBGLy2K2QV+sS7FIZ/Z7sn875gGMTVTu97/eJkr4jfn+ToF
 Xfshznu7EoHqUFLk7ue2xK45C4hkr8Q1B0BQ/1ftFMtE9aX4wzBLFjOUSwGBURZN+lEb
 f1NP+Am2HWJZLyH3Pnqt66xSy0l6ruCbLN6SVkFwg9dYLk41FORb8cHynYVQ9kHxlPDe
 oMbw==
X-Gm-Message-State: AB4q+uGhr69H6zXz3Cr5K813X5uyNop0k6SsLmS77uHC/UfbHWnY3jvA
 Z1DoxzG0PICJ9GuC5s2TXDBp7rcFk2GOJjabrp+YvjL7J+zDD9QzkL1Rw9tPs3IrZwAZvolXQjQ
 +ZrgUgJVtI28UfXAtIRCtu8Cy9sQ/2Kjd7zSW8DHnhotP/qfBRctKUJRTcw==
X-Gm-Gg: AZFdTZeaDiCae0mZc0kvUT/CT5CpggAzJteYQoQclwNRgLPIUq0CFWTsNuoAN0I0Kwk
 MJ1daG0oHWqF2i8Di1pPS88Cp6bczNhprkV8C1Out0HWPoGeR0uUCXLYbvasgeTM/deB4sV97ST
 s+fmc0y2ZpP/i38xqW/U5F8iSrQXPnGZUNKP12tswvMqLsnj4caZyTyJpN+KMS/qGOdYHxagMYu
 woGWoVQRc7LJ4MyS14aEAjGsXcaqPLyDoNt/LA95hRA2j/pTTBGiT8x47y8gWQbgqkU24vUGbJG
 uXDgHVmh/X8tSx6Sx+KwHNWOrJByexfO2F+dxQHLE2HCw3d3pwP37NbSbZm8puOrRtExWJFVt2s
 ZAtvJUDOgVIwFyhKWhjO8NLgsOvpyGuPYhvj3bnLo7gW6LmjAbxj8knYe/RFDkf7DuqAfbQtE5y
 67AXgnKjHOmbieGxvifg==
X-Received: by 2002:a05:620a:40c7:b0:94c:a27a:6000 with SMTP id
 af79cd13be357-951de278c68mr1328124285a.76.1797860777563; 
 Mon, 21 Dec 2026 05:46:17 -0800 (PST)
X-Received: by 2002:a05:620a:40c7:b0:94c:a27a:6000 with SMTP id
 af79cd13be357-951de278c68mr1328120685a.76.1797860777212; 
 Mon, 21 Dec 2026 05:46:17 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95262f128dasm488731985a.31.2026.12.21.05.46.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:46:16 -0800 (PST)
Message-ID: <151803f8-e30f-4122-87ea-2d6351a4d5bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:46:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 4/4] tests/functional: Test Linux boot on MusePi Pro
To: Chunyao Li <2799485837@qq.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_1874099060603AF81A9DB84D8651DB06520A@qq.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <tencent_1874099060603AF81A9DB84D8651DB06520A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ClETr1f-x0bDbzFbQ8Yc2LgemJQzV4tC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX/z/tIJ7+0yaK
 MPcyOwnr1LfXFA5DUaHr+oqEeVqoLQM8stAqMsqsOz5Xz8+I0UqXlIuyBq9usEn81F1QjoB/VPe
 krzZxoTe3peTCJ60VDosisdKSq7tlpE=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b292daa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OGPkCyniAAAA:20 a=bDN84i_9AAAA:8 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8
 a=G14NGjFGO7ISdSrQr3cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=J2PsDwZO0S0EpbpLmD-j:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: ClETr1f-x0bDbzFbQ8Yc2LgemJQzV4tC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX0c6egXr9wQQB
 wwZHrxGQ8oIKTqnV/wy4f7kymu8+6aLobPYYhT5DQvKwBIKZC4CVfg0KfecEM1i+InPc111pT4C
 X+EWc8YxNgVvOLt3vw86+mebnO5DJdtAKhJy+ieHJ1M4ZgMfc1bIAvbZ3/H63Z2ixM9kovGFDnz
 8p9f/zASNitTcsvjmkNEvUvAhEEwOwp8Bn1nrj8RpFJ4IG3rKuPHa8345qh48wxRFg0mTUWmlah
 YPt6NGwOWpY90pF0P6Uy3lN50aW/caoHD+yzeM2iHOdUrjKlXeROLzDuITgi2YRPnmWGP4Qlog8
 YZ3oiedCbLCj7DPyyiaI7ZQzwDgwWjSBbQf3oIEeV9is/IP53iQX3r+TDBgfxVlf4jsiRXphUW0
 mkdV8+HffDED0aMIONZBXvk1881UvSKC15+E/n+A+6Lta+rEuYcqeWYMAsE2xQNNzSommz4fdv0
 KuL4MkKAAwGr9ZdxQ8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032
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



On 12/18/2026 5:15 AM, Chunyao Li wrote:
> Boot Linux 7.3.7 using OpenSBI, an external device tree and
> an initramfs. Verify that all eight CPUs come online and that
> uname -a can be executed from the serial console shell.
> 
> Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Chunyao Li <2799485837@qq.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/functional/riscv64/meson.build         |  2 +
>   tests/functional/riscv64/test_spacemit_k1.py | 58 ++++++++++++++++++++
>   2 files changed, 60 insertions(+)
>   create mode 100644 tests/functional/riscv64/test_spacemit_k1.py
> 
> diff --git a/tests/functional/riscv64/meson.build b/tests/functional/riscv64/meson.build
> index 211ea9a..f62c225 100644
> --- a/tests/functional/riscv64/meson.build
> +++ b/tests/functional/riscv64/meson.build
> @@ -4,6 +4,7 @@ test_riscv64_timeouts = {
>     'boston' : 120,
>     'k230' : 120,
>     'server_ref' : 120,
> +  'spacemit_k1' : 180,
>     'tuxrun' : 120,
>   }
>   
> @@ -18,6 +19,7 @@ tests_riscv64_system_thorough = [
>     'k230',
>     'server_ref',
>     'sifive_u',
> +  'spacemit_k1',
>     'tt_atlantis',
>     'tuxrun',
>     'milkv_duo',
> diff --git a/tests/functional/riscv64/test_spacemit_k1.py b/tests/functional/riscv64/test_spacemit_k1.py
> new file mode 100644
> index 0000000..02f7bc7
> --- /dev/null
> +++ b/tests/functional/riscv64/test_spacemit_k1.py
> @@ -0,0 +1,58 @@
> +#!/usr/bin/env python3
> +#
> +# Functional test for the SpacemiT K1 MusePi Pro machine
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +"""Boot pinned SpacemiT QEMU firmware and Linux assets from a GitHub release."""
> +
> +from shutil import which
> +
> +from qemu_test import Asset, QemuSystemTest
> +from qemu_test import exec_command_and_wait_for_pattern
> +from qemu_test import wait_for_console_pattern
> +
> +
> +class SpacemitK1Test(QemuSystemTest):
> +    """Test the QEMU-configured vendor firmware and Linux boot path."""
> +
> +    ASSET_IMAGES = Asset(
> +        'https://github.com/processmission/qemu-machine-images/releases/'
> +        'download/v1.3.0/riscv64-musepi-pro-v1.3.0.tar.zst',
> +        '08e0aa5b3837370b328dfa44e32f4ad7f34eba9a5c18d311896de8c8f57a6348')
> +
> +    def test_linux_boot(self):
> +        if which('zstd') is None:
> +            self.skipTest('zstd not found in $PATH')
> +        archive = self.uncompress(self.ASSET_IMAGES)
> +        self.archive_extract(archive, format='tar')
> +        self.set_machine('musepi-pro')
> +        self.vm.add_args('-m', '8G',
> +                         '-bios', self.scratch_file('images/fw_dynamic.bin'),
> +                         '-kernel', self.scratch_file('images/Image'),
> +                         '-initrd', self.scratch_file('images/rootfs.cpio'),
> +                         '-dtb',
> +                         self.scratch_file('images/k1-musepi-pro-qemu.dtb'),
> +                         '-append',
> +                         'console=ttyS0,115200 '
> +                         'earlycon=uart8250,mmio32,0xd4017000,115200 '
> +                         'rdinit=/init',
> +                         '-no-reboot')
> +        self.vm.set_console()
> +        self.vm.launch()
> +
> +        panic = 'Kernel panic - not syncing'
> +        for pattern in ('OpenSBI v1.3',
> +                        'Machine model: SpacemiT MusePi Pro',
> +                        'SBI implementation ID=0x1',
> +                        'smp: Brought up 1 node, 8 CPUs',
> +                        'K1 MusePi Pro Linux interactive shell',
> +                        '~ #'):
> +            wait_for_console_pattern(self, pattern, panic)
> +
> +        exec_command_and_wait_for_pattern(self, 'uname -a',
> +                                         'Linux (none) 7.3.7', panic)
> +
> +
> +if __name__ == '__main__':
> +    QemuSystemTest.main()


