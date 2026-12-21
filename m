Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E47606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gXgp+y1n;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JypyDdQS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfdTz-0003nA-37; Mon, 21 Dec 2026 08:31:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdTp-0003l1-TA
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 08:31:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdTn-0004nX-Me
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 08:31:09 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVC3C4068182
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 13:31:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d1gvhAXPIz5nhxpq6RYxFRceRSvsEpCRdFbDNqE5rKk=; b=gXgp+y1nCWSQ7LAY
 LJZ/Hh3Ythl86BpsDI9jI3kd8K2EmrwCEUTmXuijc80cbNM7tDchvS+kNFe1yMln
 geVjNMsIVIg4+N6PbFOzhSTf3YqbzBGG7R2/xJ9lcVi7IfUrYL5rGodrdfH7iJPv
 0esqqk5/QiYo6CezjWc+C3XteoNHVaQ6WZvBgnVEZqihM9O1pxeQvUg8QkQ22xTY
 t0lABpJ/SnewLXnm0DdnmP+F9xyj8ZyiPMwgHKOAzdrRwyNGYqvdqnq3AqSQvg8b
 S2su5CfZ5zmJbEv2adrzPXeXMV7tpuEZR4QYPgSdjm1EtTbvcMnE/W4++Dp4nxU0
 uB271A==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sfgy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 13:31:03 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9248492aa75so21641626d6.2
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 05:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797859862; x=1798464662; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d1gvhAXPIz5nhxpq6RYxFRceRSvsEpCRdFbDNqE5rKk=;
 b=JypyDdQSvvwosAzoM+qStU8v89J2fEx9Leu0RUfE/oh3LyJo+uqFDa+5pfSqKDL9WK
 mxsKqODSc+70OuFrPtIeLarh2oy6XGT2L1C4mFWWJeLJDlLfCnpVxP1nD2cOa92wOat8
 vuHhghuyzvX+QGefn1YtUYyxm/QEjWDIk+VES5N5KVoOIP8WPXtfS/1DGgKhPimCUIlz
 sl9CZlBzLBJK0r+Kr17X/qudtGQCptfmQh1FlEwAtl4MlDxdrio7+rmUNKqNIWsUPQqt
 k7xD7/cUSAPd6tW3ttzX1diHX1tFIsHU6UfRHsZ+deF2Smrd9vcFiLfMEsa8I5C7g3M3
 ZKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797859862; x=1798464662;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d1gvhAXPIz5nhxpq6RYxFRceRSvsEpCRdFbDNqE5rKk=;
 b=iYnJVPIxWt7cIN4HpjWMILLy1Fr7CbdviWDOHsiCD3HXeM8tzlpv4FDcaqcGkV1MXF
 Qt1yQR18PZ14+1m+tYfd6SDilrBrckHE8+7E6XrSic+5BNhJ+5QrM9gMMrn29ymHt0P9
 Nx2LE5WA4zRgJA1q9QuW0T+SCZoUmG7NaWEDKbqU5XfMvlH0Y89AwyJFGuKZhxoAAS+q
 A9R0Yersxiu21M+7/F0Eivs5z63wD8WA3XQ5M+FLNXCyvPYCt9jsU1WRLv8sMFn0F6fP
 FtJ6U+XGzyCxMjlPxSTmfUUBzJGxsNmsHxdJc6yXf/flaYXkUqilo7NFh9zZyQIC8NqL
 9hMA==
X-Gm-Message-State: AB4q+uGHNI0CrG4y5XBnyPjcx2j1fn7fkx2RoC/s4djsTS1zngyHUJd8
 UvnuCjbYpx+IzmFYBLWWTCScgq/YsTXGmqD5rJPNlKvYKvUwAzJTiJksX3jRZf5pzOaM2NGLGJh
 9tZPwqdnB04pOOZjMThHxph1oE1lWhw11p+usYqpZ+L5WaU3FEsF9QgdmyA==
X-Gm-Gg: AZFdTZcEAf6kVdEqrfZ3zyb9Q0/XWb2Iedq3AQakh/xKb8DmDv3ZuTtYbwrb0AvFzNt
 9sPSWZayi6DXyCh6r25PsZv+PcVUD/BU9nRObvPyUvUcA32XOzlZL5BbxLrDCDf1ytK8ffU/zMv
 3Qkd0f+fnKxB1CpTbGjIbk7OM+hkFpcFWk7rQhlirmEo3z5qiOyehQ6qA+2zN4apToBSVzxtz6p
 KIys22gDpsMeFGj4SGhYdg2v6BjcjYqYeyFInubGxbLQKdpDFH8f7UYs/sndg1UMPySpLZsBoZ/
 wj0evLngn0qhHY74Hu9TbUVWN40fsnrgEQZ7xZSDsmdLvFYxJ3PjBKrn1PYUvD4ynjMu7KOHJ0g
 RgdLVNk3kfNfz7yZLLsXju53GesEb9/dSn+ywPTYZjMnJHhzQU8JkgMQytNXyDHxHV2LfBIwG2K
 4X4Iz68dRxEL0fUC2owg==
X-Received: by 2002:a05:622a:a581:b0:536:6047:5223 with SMTP id
 d75a77b69052e-5606a715552mr113422741cf.49.1797859862204; 
 Mon, 21 Dec 2026 05:31:02 -0800 (PST)
X-Received: by 2002:a05:622a:a581:b0:536:6047:5223 with SMTP id
 d75a77b69052e-5606a715552mr113421761cf.49.1797859861499; 
 Mon, 21 Dec 2026 05:31:01 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5607c73cae7sm32857091cf.20.2026.12.21.05.30.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:31:00 -0800 (PST)
Message-ID: <d02055ae-73f4-4644-a984-8f0136e69f58@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:57 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 1/4] docs/system/riscv: Document the SpacemiT
 MusePi Pro board
To: Chunyao Li <2799485837@qq.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXw2CfZjbS0wbL
 eW6RDD8YK9TYMpbY1fAdBsaxSK7VpNHuamVlDOmpUw3v8yfUDjA8JjffTYGyx8ut2R0swEgpdmy
 eVDg2RSzUKasU2tCmTfYtZorjPV8B1Y=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b292a17 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=hwM_GrIuAAAA:20 a=bDN84i_9AAAA:8 a=dZbOZ2KzAAAA:8 a=PS1KP5_OGGjPByz_234A:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22 a=J2PsDwZO0S0EpbpLmD-j:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: FvQtVrxrBVcfyZMw4cVyZSPqrRvG1VZY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyittp5b4yKA/
 g31n1Ahv88lvSeAfmLtSU92EMr14SsnrWp7LYQY6xvBI0HtSQquX8DR4Orf3+WgTqou3wfoFSVq
 g0lZ6VwaVU53cR7p2RQ4Spd+Dmc7YZmBsTmXvoDFq65BGCBxESW/lhflsgsTBmd9xldXUQ+NipF
 cW8c6fEBRWoPdbp6oWD9g2ttnbxlBkdyLeqzKkJO3q6J2KSK61Cm3XthF3y/bgXbTbLhP5w76N8
 P2fzzgeSRNT4tFbx8uCVlFx9Sh6Tkc5s8JX9wbJCUYfOV78u43ODmtMRNYST/X3iIi+kVRjehWi
 twCvhYYZ4B6waV4sKR81WmHqe/Xgvxev/Y3KLi8ZUSUZuyTw58Pj9m/BBUQQguYM4UyaU5k2BZ5
 ntv83cy7oZDCSaLY7Wag2e8Pg3aGG5xuZKiqHT5Bo6DSd4fxM+xA3ToiCWgrcZ7+hAt/SJUizZC
 sRs2S44I6REbb8flylw==
X-Proofpoint-GUID: FvQtVrxrBVcfyZMw4cVyZSPqrRvG1VZY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:15 AM, Chunyao Li wrote:
> Describe the supported hardware, memory layout and limitations
> of the MusePi Pro machine. Explain how to boot Linux using
> OpenSBI and an external device tree.
> 
> Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Chunyao Li <2799485837@qq.com>
> ---

LGTM but I suggest moving this patch to be applied after the machine is added,
e.g. patch 4/4.  Otherwise we're adding a documentation for a board that, at this
point, does not exist.


Thanks,
Daniel

>   docs/system/riscv/spacemit-k1.rst | 84 +++++++++++++++++++++++++++++++
>   docs/system/target-riscv.rst      |  1 +
>   2 files changed, 85 insertions(+)
>   create mode 100644 docs/system/riscv/spacemit-k1.rst
> 
> diff --git a/docs/system/riscv/spacemit-k1.rst b/docs/system/riscv/spacemit-k1.rst
> new file mode 100644
> index 0000000..59ce9a6
> --- /dev/null
> +++ b/docs/system/riscv/spacemit-k1.rst
> @@ -0,0 +1,84 @@
> +.. SPDX-License-Identifier: GPL-2.0-or-later
> +
> +SpacemiT MusePi Pro board (``musepi-pro``)
> +==========================================
> +
> +The ``musepi-pro`` machine models the Linux-visible subset of the SpacemiT K1
> +SoC used on the MusePi Pro board.  It provides eight generic RV64 harts in two
> +clusters of four.  It does not model the X60-specific ISA extensions or the
> +board's complete peripheral set.
> +
> +Supported devices
> +-----------------
> +
> +The current model provides:
> +
> +* Eight generic RV64 harts in a fixed 1-socket, 2-cluster, 4-core topology;
> +* 8 GiB of RAM by default, or 16 GiB with ``-m 16G``; the first 2 GiB starts
> +  at ``0x0`` and the remaining RAM starts at ``0x100000000``;
> +* 256 KiB of on-chip SRAM at ``0xc0800000`` for the reset vector;
> +* A SiFive-compatible PLIC at ``0xe0000000`` with 159 interrupt sources;
> +* An ACLINT software interrupt and machine timer block at ``0xe4000000`` with
> +  a 24 MHz timebase; and
> +* The 32-bit-access 8250-compatible UART0 at ``0xd4017000`` on interrupt 42.
> +
> +The model expects a QEMU-specific MusePi Pro device tree describing the
> +modeled devices.  QEMU validates the CPU, PLIC, CLINT and UART descriptions,
> +updates the CPU ISA properties to match its CPU model, and sets the memory
> +node to match the selected RAM size.  UART0 is described as ``ns16550a``
> +with a 1.8432 MHz clock, matching the QEMU UART baud base.
> +
> +Boot options
> +------------
> +
> +Firmware and Linux boot require an external QEMU-specific MusePi Pro DTB.
> +The DTB must describe the eight K1 harts and the PLIC, CLINT, and UART0 at the
> +addresses listed above.  The default RAM size and eight-hart topology should
> +be used; the only supported RAM override is ``-m 16G``.
> +
> +.. code-block:: bash
> +
> +   $ qemu-system-riscv64 \
> +       -machine musepi-pro \
> +       -bios /path/to/opensbi-fw.bin \
> +       -kernel /path/to/Image \
> +       -initrd /path/to/initramfs.cpio \
> +       -dtb /path/to/k1-musepi-pro-qemu.dtb \
> +       -append "console=ttyS0,115200 earlycon=uart8250,mmio32,0xd4017000,115200" \
> +       -nographic
> +
> +When using OpenSBI ``fw_dynamic.bin``, provide a next-stage image with
> +``-kernel``.  Without one, the next-stage entry address is zero, inside the
> +M-mode firmware region, and OpenSBI rejects the handoff.
> +
> +The model starts firmware at the low RAM bank and places the reset vector in
> +SRAM.  The current `OpenSBI generic defconfig
> +<https://github.com/riscv-software-src/opensbi/blob/master/platform/generic/configs/defconfig>`_
> +enables both the K1 and K3 platform overrides.  The K1 override matches the
> +DTB's ``spacemit,k1`` compatible and accesses K1-specific CSRs, CCI registers,
> +and cluster boot-vector registers.  The `SpacemiT HSM driver
> +<https://github.com/riscv-software-src/opensbi/blob/master/lib/utils/hsm/fdt_hsm_spacemit.c>`_
> +also accesses private CPU wake and idle registers.  This machine does not
> +implement those interfaces.
> +
> +For this QEMU model, build generic OpenSBI with
> +``PLATFORM_SPACEMIT_K1``, ``PLATFORM_SPACEMIT_K3``, and
> +``FDT_HSM_SPACEMIT`` disabled.  This leaves OpenSBI's generic hart-start path
> +to use IPIs for harts already running in firmware.  This path has booted
> +Linux 7.3.7 with eight harts and a serial console on ``musepi-pro``.
> +
> +An alternative tested firmware is built from the SpacemiT OpenSBI K1 branch
> +at commit ``fe3b1fbb9a216d23a70988ee516ee60771417a7e`` using a generic
> +configuration.  That source also needs QEMU-specific guards around private
> +CSR and cache operations in common code; disabling the platform options
> +alone is insufficient.  The guarded firmware is intended for this QEMU
> +model and has booted Linux with eight harts and an interactive serial shell.
> +
> +Limitations
> +-----------
> +
> +This is an early model intended for platform and firmware development.  It
> +does not model the K1 boot ROM, DDR training, private CPU extensions, cluster
> +wake-up registers, K1 clock and reset controllers, or peripherals beyond
> +PLIC, CLINT/ACLINT, UART0, RAM, and SRAM.  The generic OpenSBI configuration
> +described above is required for this boot path.
> diff --git a/docs/system/target-riscv.rst b/docs/system/target-riscv.rst
> index cc0ef4b..4bd4e66 100644
> --- a/docs/system/target-riscv.rst
> +++ b/docs/system/target-riscv.rst
> @@ -74,6 +74,7 @@ undocumented; you can get a complete list by running
>      riscv/riscv-server-ref
>      riscv/shakti-c
>      riscv/sifive_u
> +   riscv/spacemit-k1
>      riscv/tt_atlantis
>      riscv/virt
>      riscv/xiangshan-kunminghu


