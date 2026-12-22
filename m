Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D852F606A688
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ME07NOkz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEtMu8PN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfyPy-0005ov-4U; Tue, 22 Dec 2026 06:52:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfyPp-0005np-Cu
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:52:26 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfyPn-0001Rh-5q
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:52:25 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9BBnO3022180
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 11:52:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DzjWU35+4WvDZb9Oyl/46klcuedFXxqa14xqoF0LJK0=; b=ME07NOkzrqKJCAmg
 6RxNgdQCkaFgFG7yWl9jirFTvpgHJHMsLL15D/8jwxFWzISkKytumDhDB7pM5WO5
 CBTneZx7XYEe4l6s/TPz2tE63tdxSua7Y8GKb9IOPN3HKKyCjx+CRQKE2i77mhoH
 7U2qd1HmKgb1vWxBs/QMnnQK+s0kO/qSA63ZssbzHvfeSYLT8Nqf1/ZJuBqMsRXH
 6tD+uxuSOzWqJfMb1IpTNilbJXIZ02oYyrh5wJMu/0jkSEXb8bDTYdNo4rf2CUvT
 q8HbtpabZBRPqOxv5xoH5qjGqMSdRaS3WCCfXB2uuRfJoK/EJfHQkawmarf/V/DU
 mb5yAQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj299hv2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 11:52:21 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9249daacd37so13224996d6.3
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797940341; x=1798545141; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DzjWU35+4WvDZb9Oyl/46klcuedFXxqa14xqoF0LJK0=;
 b=hEtMu8PNrFd5NazqSLMJeEDMSjE82OrhOwaJiYPVcFzQyVKRbuYMEB0DkzGxB9Hb/J
 92LsmaF6cbqAGc8pjiqQBf9lSzsX9rt7ciO99fQVQRhv/VAWJg1xa2i/GbdbjYvrHJTY
 PKyjUHHQLANSP9pBMrw7uG9mS8qq+sUCPsUzr9rVFPad1QPxMSzMvLyezz5+j7MLlasZ
 vo5sQXYX3r6HxqemP6Y44uXo7TotuOPpRjvx2hQi0TGTkUd4f3D41VOaPih9ablQHvua
 fqvoo8s2rR3f1npOz00Z2fA3nYKVgxFIjdGZpfKswcXO2HDj/QUwrHKWOaBtpXcBmEqu
 wc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797940341; x=1798545141;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DzjWU35+4WvDZb9Oyl/46klcuedFXxqa14xqoF0LJK0=;
 b=GHIp5FWCZGXyZGHtoyM8+Isi7aEJ1RHvwvdS2OS843Ys8ser69UmOK2RpKDEsaI92n
 lseaB+S9UVYoq2rKeNeFMrxfd94E/1YF7d8sfpsNvdA1AiuU1wq1LtjirFoBNkY1xwU3
 gAAarG3XGe9ckD+EGjyoqaVWgp5DAkDnc4avg4RHRTokiGWS3+K4K9J9XCkKPJ52nL5d
 akohA+BSH/zktwiDdXxEPqsfxYxEBkB0JzrqYCKqxT9CnUZ5BDF4Hw76FnM3eKqwA1p2
 2lOtB/SdJ4xJxLYbzj//aAa5LHNUADQk4yq0OFl37zC2ML3uGFmMPwZqYL6rwUhQAjAA
 bMew==
X-Forwarded-Encrypted: i=1;
 AL+hErHDlxjDvZaTyFZW1n+XIDFgjmgcSmCDQpIV1bz/pe+QbDIHFakcoMhzvFSe4Qcvt/FQwTTwR0H+k1tg@nongnu.org
X-Gm-Message-State: AB4q+uGBsx0siixv3I652LEwCvvEkZeBKY68HhZhCyEPL1QIZE/Tu9O4
 5/Mc12epDOF8ZJyHMlFTfCPnr+uJTpV5P67iotouv7SNbyCSSfjrxL2wq/SSlrPuGmFAnNm3TO6
 IuegC76p6m08iI1pw1OprJqJWvH/L/GleWh0KRfWLwnywRyn/zsEin+WQqw==
X-Gm-Gg: AZFdTZcnn7OJ6unNBIXMlWvBWbEetMI5C1p4JJSLzIbC2pGo5LmtKdj1YZ0+BGqiO/O
 UutBedp3cTTyXLNyHclo3HUbmzwDVcC+y3skBGBEWN2LuFEB/F5XwFQ7fIa+UEqbMihn7xGM3ux
 HcQVj2js0xoe4D3RZIXbs1LPGMfE+u64nA8CHF2bS5JA+M93pKCx5FbUdnJe4QBW0mNsV8QJ44r
 ad5Ba+WrR3cgqRzp/g4lEYLoQISYsd0u/gMSaJYHg6k6VTJbKyZPOtU+0CJ8iY1JXxONjxlHr50
 O0wGLKStSbwmwZgINCstuosnJAZpwK17BXJTFVNZyWTqgO9CKtoVd5kiiDTJDm8Ch8rrUKjjewL
 esBuqTSGEp22Hh35Z1WNqm2bsfN4mDhmdZU5txlMLE0tZt3rSwsAvMojPt5PDZZmk0Jkc1PPo1L
 cP9oQS7oGDbMjlGMVVDw==
X-Received: by 2002:a05:6214:ac4:b0:924:8508:be8e with SMTP id
 6a1803df08f44-9249fc8428dmr37114756d6.21.1797940340526; 
 Tue, 22 Dec 2026 03:52:20 -0800 (PST)
X-Received: by 2002:a05:6214:ac4:b0:924:8508:be8e with SMTP id
 6a1803df08f44-9249fc8428dmr37114336d6.21.1797940340020; 
 Tue, 22 Dec 2026 03:52:20 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef2206bsm78234316d6.22.2026.12.22.03.52.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 03:52:19 -0800 (PST)
Message-ID: <29cbcd63-e708-4919-af58-f6ce2df3fd7b@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 08:52:12 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Assignments to DeviceState @id considered suspicious
To: Markus Armbruster <armbru@pond.sub.org>, qemu-devel@nongnu.org
Cc: Patrick Leis <venture@google.com>, emmanuel.blot@free.fr,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>,
 Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Bernhard Beschow <shentey@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Farhan Ali <alifm@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>,
 Cornelia Huck <cohuck@redhat.com>, Halil Pasic <pasic@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org
References: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
 <87zetxwuar.fsf@pond.sub.org>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87zetxwuar.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfX+8WUutja8q8Y
 nnNsNpw1HZrOKzk4k+KpECcYt49P+8necuuBnn3w2HKxzYMw4UzZCFBKDP6SfNodxIH9pY8wiIL
 4DfNUiH93+jxAKc9tJXGxluAifopqnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfXxexiprci3o6N
 3W5Yr4ibkzveufe/qIcZqVb/r62wt8R2HhLXmNnX9SlN47xt/7U0e4nfhOLLzO7sglTW1Mf8Egm
 +uYGUi07qsLaX+ogdECEPf2isC7xTrDjiEmRFAe/QcUPkdHbPqnV1H0bdxrTWit8SC3n2AyJIJn
 ROOhPYmzQxjgDIoZSGrIfekZELAunyzJVlEW2NMhXgNGKyRrMjMfnoT7LaJOoN4yAHmQlggNWOY
 mbZ+2O2V6UoLgUElg5CtqMeyR8DI16Xwpi8suXOR3BqjLPFJyBn8drdZzyPqPiGN2TequoOJzzy
 Jx61UncX/io5CD+NFVuBevRk2AgNDNQ0xZ68LjVoaNYWG/wUqowyasyso2CkTINwVBBnpBsj/Ek
 WyfjUn5Xs+AHI1862V7s6ShlmCQn5K7ux+FkGY3cqZHFjbdoOyWE//QrfnD5r+AXndnVk0J2cJ2
 8tNcCW5T8f98lIVpLoA==
X-Proofpoint-ORIG-GUID: XLfLkwHprWGvyoRZ6b3odHpLaT-NTatI
X-Proofpoint-GUID: XLfLkwHprWGvyoRZ6b3odHpLaT-NTatI
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a6475 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=k5NdHsm921QHBBVJmJkA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220031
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/2026 6:15 AM, Markus Armbruster wrote:
> Oscar's patch removes an assignment to DeviceState member @id because it
> overwrites the user's ID, if any, and leaks it for good measure.

I suppose you're talking about:

"[PATCH] hw/i2c: pca954x: do not overwrite DeviceState::id in realize"


> 
> Silently overwriting the user's configuration is always wrong.  But even
> when there is no overwrite, there is still a name space issue: an ID set
> by the code can clash with one set by the user.  This makes any
> assignment to DeviceState ID highly suspicious.

IIUC we have at least two possible ways:


(1) set a default dev->id value during init time.  Either directly via dev->id,
maybe a new qdev_new() parameter, maybe an object_property_set_default() thing.
Users then will override it (or not) and, during this process, we can't leak stuff.
During realize() we'll re-read dev->id and use it, accepting that it can be
something the user set;

(2) never set dev->id during init, i.e. assume that users will most likely set it via
command line.  During realize() check if dev->id is already set before clobbering it.
This looks like is already being done in the spapr/s390x examples you mentioned below.


(2) is easier to implement but (1) seems like a better long term solution that is
more robust than having to remember to always check dev->id before setting it.


As for the potential duplicate id instances we have, I've noticed a few of them
myself throughout the years.  Would be nice if we could avoid that but I don't
know how much effort would take to purge all these existing duplicated instances.


Thanks,
Daniel

> 
> We have quite a few of these.
> 
> Here's the one in hw/pci-bridge/pci_expander_bridge.c:
> 
>      const char *dev_name = NULL;
>      [...]
>      if (dev->qdev.id && *dev->qdev.id) {
>          dev_name = dev->qdev.id;
>      }
> 
>      ds = qdev_new(type == CXL ? TYPE_PXB_CXL_HOST : TYPE_PXB_HOST);
>      if (type == PCIE) {
>          [...]
>      } else if (type == CXL) {
>          [...]
>      } else {
>          bus = pci_root_bus_new(ds, "pxb-internal", NULL, NULL, 0, TYPE_PXB_BUS);
>          bds = qdev_new("pci-bridge");
>          bds->id = g_strdup(dev_name);
>          qdev_prop_set_uint8(bds, PCI_BRIDGE_DEV_PROP_CHASSIS_NR, pxb->bus_nr);
>          qdev_prop_set_bit(bds, PCI_BRIDGE_DEV_PROP_SHPC, false);
> 
> No leak, because bds->id is still null: @bds is freshly initialzied, and
> @id is not settable with -global.
> 
> However, this results in two devices with the same ID!  info qtree shows
> them:
> 
>      $ qemu-system-x86_64 -nodefaults -display none -S -monitor stdio -device pxb,id=DUPLICATE_ID,bus_nr=1
>      QEMU 11.2.50 monitor - type 'help' for more information
>      (qemu) info qtree
>      bus: main-system-bus
>        type System
>        dev: pxb-host, id ""
>          x-config-reg-migration-enabled = true
>          bypass-iommu = false
>          bus: pxb-internal
>            type pxb-bus
> --->      dev: pci-bridge, id "DUPLICATE_ID"
>              chassis_nr = 1 (0x1)
>              [...]
>              busnr = 1 (0x1)
>              class PCI bridge, addr 01:00.0, pci id 1b36:0001 (sub 0000:0000)
>              bus: DUPLICATE_ID
>                type PCI
>        [...]
>        dev: i440FX-pcihost, id ""
>          pci-hole64-size = 2147483648 (2 GiB)
>          below-4g-mem-size = 134217728 (128 MiB)
>          above-4g-mem-size = 0 (0 B)
>          x-pci-hole64-fix = true
>          pci-type = "i440FX"
>          x-config-reg-migration-enabled = true
>          bypass-iommu = false
>          bus: pci.0
>            type PCI
> --->      dev: pxb, id "DUPLICATE_ID"
>              bus_nr = 1 (0x1)
>              [...]
>              busnr = 0 (0x0)
>              class Host bridge, addr 00:02.0, pci id 1b36:0009 (sub 1af4:1100)
>            [...]
>        [...]
> 
> There's also a qbus with this same ID, which I don't like, but that
> isn't wrong.
> 
> Here's the one in hw/arm/virt.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Again no leak, because dev->id is still null.
> 
> However, if the user picks the same ID somehow, we again get two devices
> with the same ID:
> 
>      $ qemu-system-aarch64 -nodefaults -display none -S -M virt -monitor stdio -device edu,id=platform-bus-device
>      QEMU 11.2.50 monitor - type 'help' for more information
>      (qemu) info qtree
>      bus: main-system-bus
>        type System
> --->  dev: platform-bus-device, id "platform-bus-device"
>          gpio-out "sysbus-irq" 64
>          num_irqs = 64 (0x40)
>          mmio_size = 33554432 (0x2000000)
>          mmio ffffffffffffffff/0000000002000000
>        [...]
>        dev: gpex-pcihost, id ""
>          [...]
>          bus: pcie.0
>            type PCIE
> --->      dev: edu, id "platform-bus-device"
>              addr = 01.0
>              [...]
>            [...]
>        [...]
> 
> Another one in hw/arm/npcm8xx.c:
> 
>      for (i = 0; i < ARRAY_SIZE(s->smbus); i++) {
>          object_initialize_child(obj, "smbus[*]", &s->smbus[i],
>                                  TYPE_NPCM7XX_SMBUS);
>          DEVICE(&s->smbus[i])->id = g_strdup_printf("smbus[%d]", i);
>      }
> 
> Likewise.
> 
> And another one in hw/loongarch/virt.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Likewise.
> 
> And another one in hw/pci-host/astro.c:
> 
>      dev = qdev_new(TYPE_ELROY_PCI_HOST_BRIDGE);
>      dev->id = g_strdup_printf("elroy%d", num);
> 
> Likewise.
> 
> And another one in hw/ppc/e500.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Likewise.
> 
> And another one in hw/riscv/device-common.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Likewise.
> 
> And another two in hw/sh4/sh7750.c:
> 
>      dev = qdev_new(TYPE_SH_SERIAL);
>      dev->id = g_strdup("sci");
>      [...]
>      dev = qdev_new(TYPE_SH_SERIAL);
>      dev->id = g_strdup("scif");
> 
> Likewise.
> 
> And another one in hw/ppc/spapr_vio.c:
> 
>      if (!dev->qdev.id) {
>          id = spapr_vio_get_dev_name(DEVICE(dev));
>          dev->qdev.id = id;
>      }
> 
> No leak, because of the guard.
> 
> And another one in hw/s390x/s390-pci-bus.c:
> 
>          if (!dev->id) {
>              /* In the case the PCI device does not define an id */
>              /* we generate one based on the PCI address         */
>              dev->id = g_strdup_printf("auto_%02x:%02x.%01x",
>                                        pci_dev_bus_num(pdev),
>                                        PCI_SLOT(pdev->devfn),
>                                        PCI_FUNC(pdev->devfn));
>          }
> 
> Likewise.
> 
> And another one in hw/riscv/riscv-iommu-pci.c:
> 
>      /* Set device id for trace / debug */
>      DEVICE(iommu)->id = g_strdup_printf("%02x:%02x.%01x",
>          pci_dev_bus_num(dev), PCI_SLOT(dev->devfn), PCI_FUNC(dev->devfn));
> 
> I think s->iommu.parent_obj.id is still null here, so no leak, only name
> space intrusion.
> 
> Thoughts?


