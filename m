Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0399606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 14:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZLiFdlg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdJFTRz5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZ7sk-00033u-1M; Thu, 03 Dec 2026 09:33:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZ7sL-00031y-Cc
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 09:33:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZ7sE-0006RF-Rk
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 09:33:29 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3EB7092214363
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 14:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=; b=oZ
 LiFdlgYECtcpln6Wzs99Vn1Vp1VnhUP3p9GqP4QTlFdh9NolajayUFXADnOr3JPZ
 41EOrceL1H+U0bOVUcI+WClH2PeXBkBgu7DjU5DDG52iCA22wNbnzLrDWiDKsHJe
 Q96IGJIvJXV+SgDdEmDP8MuHDtUW39mobSg6jsRAisMOuHmg2oH9w+gvAioDpW5D
 QMRgEi/g+PdldcoXwQdVxEEKbCiEHT+hcStvkhRxvkmH+Ry77r03/DAm68L8bgmh
 bZoNzteQyFENMvhFtefA7Ed+l+lgSJCfJP/X6O9A/oXL/ARDdNBvLsw+daQgKde8
 UQNMSaYJyYzTmrf6/UbQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dus20g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 14:33:17 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id
 956f58d0204a3-67ecf333318so1030716d50.2
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 06:33:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308397; cv=none;
 d=google.com; s=arc-20260327;
 b=pbCXw6OGxCb4OTeELYqVhnuR4Ks3F++ZtobZJWY4mZ7VCRnpkUvW/PFQtZ2iZ0jviI
 6hycAj3jbaxFhmE55bnH7gNldWzQu6S/hGhp/JVtxarKUxoJIkOPhttm+7SJ+wJxQkgc
 TiRnFFRx2umOLisF3ioLbBVlWhQCALK+kSMXYiLtbmT4SRA4iQIekGDzOEPCED6yFQKt
 pICuw9WDQqAJJ5oXmdoUqdaRybQKHACLGa5Av75+BObq/SsepOwbVDtCTK4IiTVocfoR
 RGLbURwvtv1/eh6S0a2sSL5lYzsg7xrbqsP3mP2ocx8yLsBE0W6Sa6QlG+1IQRqB2Sh8
 q7QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=;
 fh=kQpg/qX1d1n4M5HJE1p5z0CxFG4mmQ65kdCB9IImFtQ=;
 b=ibe0Ylbz7WBi5DitqW0YpwD6lDOm5KgHLZjKNW5MUmDzhBv5wO4PTi/C8JQvqN2hWX
 YEShUnOsbXQWk2uOzHe4obg9PCAjB4GbnAw/d9kl1RODY4o/dm81IfDHdpm7zbx+ZgCT
 bbvvGhNeK8Ml908OH7tVNMzFKVs5WWeORGFYMYVeTVcsj7MpYwuj5QayNWBITtn2t3Sn
 L92KvySPJYvdOeXHLS3Soz/W1Tp2viYZ3lkR+sprmVxLygIrfB8GZabSQdp07tLFIdjJ
 5DCCn86UK5PYhc+oLMa9lw2o5Mgw3WOO6w/dbmvCsKX/g/hkRszzDcxxpGdjTeqNwq91
 T9ug==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796308397; x=1796913197; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=;
 b=DdJFTRz5+Xi7Ydbny32nv3lt8uHP9uq0xTXQK5Es7AJ6bNzNKP+O1fGvgc2PduvHLe
 MKv1khkqCcSNZfjdq4G6oFZrlCyT8hjWH/zZUQd+9BmMktM8mV3YVLZsEhKsU4TTGoln
 rIO7VhgPQt2hEU4Eb7REYVEqV1tnLvHE/q0NG6P0Mx0Ovvuw3bpGudtkGiOPiPJduIg6
 PrH1sG8/B5dbgCNy3a1xrDUJZnpPgigmovjlXDRybrX+Q5Ta99q9twTQt0dbdtztamiz
 e/CndwGWNothSqQ46gOUGtZ3YUqXlpLVZr+8pExEJ8UdYRVU5H3sk3/JFRZn1jt5ofHh
 y4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796308397; x=1796913197;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=;
 b=tBaEXp96lxAx8KhOf8PgLFi36VRDascGROdHgKPrJ1AR/BzMMH0QEyOHPj6tS+g+ir
 2lKNbf1Jh8jr97Ou5g/zaSLpCbgEr5nlsbXiKj8OYtj88wOVFenGXltejRAyHp67/zpQ
 NJ+wp7oUnw3bQyjUiMzJR1gRn3pYU4zqQFtH2gc4g+bW4HM4Wt3meogVFvb7lyYph4vD
 EiVnit06BsiG0xiaMitDDDgizaWIIZZZrZRt/BRmoqj/ZohMZDxrOGHin1BTyyQreCdg
 RYBxoNA8UNEA7Tpb8PAuYBeH8zw9PRZqT1Lnaxg2WJsUL5ojVZ1i80EjeHwppuhSTpgX
 9iwg==
X-Forwarded-Encrypted: i=1;
 AL+hErG+RnhXxmlrsnpzKbkYXhp6mB8C6QoFcZP7uYKKtSay/zivoWOEz3XtvOMbjx5uX4LCnekMJ7CUz18h@nongnu.org
X-Gm-Message-State: APuU4Z8mp/MhgDA8k85b6cR4q2wWwBVen/sYqsaWw0Sos/a6n0v73GcA
 awCr16vjWfoXXPd+sgAgfqdvIHL2fv97Vg5SHH3FMmml4uaWGD8H5wL6w/3V3O3dFQmZmKBy1tX
 xPonHmhSYlcV/tCg7P7cyWb11U/07t9T+HtFi2vgfb870ZzqRqyxMyZWs5/52sLt1wzX4YCS+jJ
 lYQ25I1qhk4XvY5QaZ4LNdj20TFSr1cW57
X-Gm-Gg: AZFdTZeSKi12ANegJfs2LIcnadEA6lDk5UeaQMkeOo/GBUt6Nfd0T388oUO/+ZAVbti
 uwoSUxvZVgFh9VckipqcHrmruwgLdP+x2q0B5Hlk6GM52unW+3wTm9EJQ7176YgyVPOFeeZq8Ts
 MDkykFbkM/eFqWGNn0eNq3a5s7G3jGlxlH1GI++HTAGc25TFq+DiEvnwcUFg==
X-Received: by 2002:a05:690e:400c:b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-67e4603edcfmr11199006d50.74.1796308397435; 
 Thu, 03 Dec 2026 06:33:17 -0800 (PST)
X-Received: by 2002:a05:690e:400c:b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-67e4603edcfmr11198989d50.74.1796308396889; Thu, 03 Dec 2026
 06:33:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261015064957.4076464-1-sunilvl@oss.qualcomm.com>
 <20261015064957.4076464-3-sunilvl@oss.qualcomm.com> <awzyiiVpRvw92PJt@thelio>
In-Reply-To: <awzyiiVpRvw92PJt@thelio>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:03:05 +0530
X-Gm-Features: Aa3M54r8BRvwVqtXIT5-Irc1PwDca0WnByWnvlY8ObpW9EshDhYwDBfof_wW5Wc
Message-ID: <CAB19ukH98kVAzPWnVJTH=MT8TPXLGnfDDGPbem1-99QJR9jAWA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] hw/riscv/virt: Add ACPI PPTT table
To: Drew Fustini <fustini@kernel.org>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sia Jee Heng <jeeheng.sia@starfivetech.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: IsZo10Sv85Vqp4yCpkIFQobAOLtCbDbV
X-Proofpoint-ORIG-GUID: IsZo10Sv85Vqp4yCpkIFQobAOLtCbDbV
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b117dad cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bq6zwJu1AAAA:8
 a=QGs316aN6dwDMrRK9cwA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9AXxPzZXTC+D
 hONgjZbi25fsqO/iOSQZzplEQHAYxvPmpJ48dxoSTgXRaqA1eGPK6FmnvfwEeSA6FSPYpt3zFZT
 Rktc8dpysn33cP/469sJS4owlgw3znylBbLyF43rejY2Pu7OF8SnsvJjeBanDtf6aZqCh9OG2SN
 90QV7e+7/Qr+7xdQK0z+4nvkCzDhuTMFttMYZ+Pv9etVNMc6Enkm9OIOllcYcNHYB+xeNi+1x68
 PvKIgURmDSCWRN7r/r/B7Hq2gpqP5+QJqtQz2iyeCylXMYcoU+aOWToqMdmuKrvrwS1mCH9ec42
 jF7hbKgmvlbpelp/m9YB/JzOTH1gJqAseC3nPiMvCi8vZkY82WXhLYXR34R7M8XYcj/wppnnjtX
 ++g+ePQcJwnP2d0oArTA+bDbuT0ntsNZyZ5TmOatpgg4hx4kvrYZxAmvFhsExoBJyLb/LWGYw+z
 cd3ufui3TRTn6m3AP4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX0OXFtuRkAkCO
 PWzKTrMfvATc2kN6bv7LR0iE7j50AtqoamJi7uL6imaJMzjZlgTYewpBQv+7me6FT2i6VJ9lwBn
 zyZXox5OoVOG5H7cd0ifgrTvzSYOo3A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=sunil.laxminarasimha@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: sunilvl@oss.qualcomm.com
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:20=E2=80=AFAM Drew Fustini <fustini@kernel.org> w=
rote:
>
> On Thu, Oct 15, 2026 at 12:19:55PM +0530, Sunil V L wrote:
> > Generate the Processor Properties Topology Table (PPTT) for the RISC-V
> > virt machine.
> >
> > Describe the machine using separate L1 data and instruction caches plus
> > unified L2 and L3 caches, and enable the corresponding cache and cluste=
r
> > SMP properties.
> >
> > Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> > Signed-off-by: Sia Jee Heng <jeeheng.sia@starfivetech.com>
> > ---
> >  hw/riscv/virt-acpi-build.c |  7 ++++++
> >  hw/riscv/virt.c            | 51 ++++++++++++++++++++++++++++++++++++++
> >  include/hw/riscv/virt.h    |  4 +++
> >  3 files changed, 62 insertions(+)
> [..]
> > diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
> > index e516898f9ad9..1e498a4f5f6e 100644
> > --- a/include/hw/riscv/virt.h
> > +++ b/include/hw/riscv/virt.h
> > @@ -121,10 +121,14 @@ enum {
> >  #define VIRT_PLIC_SIZE(__num_context) \
> >      (VIRT_PLIC_CONTEXT_BASE + (__num_context) * VIRT_PLIC_CONTEXT_STRI=
DE)
> >
> > +#define CPU_MAX_CACHES 16
> > +
> >  bool virt_is_acpi_enabled(RISCVVirtState *s);
> >  bool virt_is_iommu_sys_enabled(RISCVVirtState *s);
> >  void virt_acpi_setup(RISCVVirtState *vms);
> >
> > +unsigned int virt_get_caches(CPUCoreCaches *caches);
> > +
> >  /*
> >   * The virt machine physical address space used by some of the devices
> >   * namely ACLINT, PLIC, APLIC, and IMSIC depend on number of Sockets,
>
> This hunk no longer applies on riscv-to-apply.next. Do you plan to post
> a v3? My RQSC series [1] depends on this series.
>
> Thanks,
> Drew
>
> [1] https://lore.kernel.org/qemu-devel/20261113-riscv-rqsc-v2-0-34d47fa41=
41e@kernel.org/

Hi Drew,

Based on Alistair's feedback, I'm considering moving the cache
definitions to the CPU model rather than hardcoding them in the virt
machine. This would allow vendor-specific CPUs to define their own
cache structures. I hope Alistair is fine when such a vendor cpu is
used with the virt machine.

For the generic CPU, cache details would need to be hardcoded
explicitly during testing, avoiding hardcoded values upstream.

I will send v3 with this change and you can provide the feedback.

Thanks,
Sunil

