Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D91E606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 04:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCI7tukQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8RtJKAk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZhCM-0001M7-1Y; Fri, 04 Dec 2026 23:16:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZhCF-0001LB-9r
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 23:16:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZhCD-0007dE-Lj
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 23:16:26 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B51V9803682568
 for <qemu-riscv@nongnu.org>; Sat, 5 Dec 2026 04:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=; b=GC
 I7tukQksKX+XHZIl3k9lx7uEitkliOLQPmA1sPTagOBy421QnPKIlvvUHd6UPT6S
 Oxdgd0e5GuiwuDpuibekFsAyNXytP1jh60ugwn2laB8Xj46M+uB5kZnTQk4acIi9
 50JwMiAsnSW45D88Afem+T6AkZSKzY5f34qX29RqJwCjLARENGg9IZmpMiKL+ez3
 UYB0aGOYIbB580SJuEO7Xcy8FbUuPFpDwnJUBkaTkTAj5gMA5CBhIG6QF569c9aX
 AqXCyCkRxIpHvcsPfFO5NqiwrVNTk6qTvCetoDUeZQHxuhd2I8LRSWOACfGHlxlN
 BAAh0fnjd3JItUfYgSVQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3tts5by-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Sat, 05 Dec 2026 04:16:22 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-6768601940bso4460995d50.1
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 20:16:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796444181; cv=none;
 d=google.com; s=arc-20260327;
 b=rl4noIoWgcLQq9//zVGwP7lbZxuXt+GmSUYYdzwbN/dzTo5tXq7/W9JLiOw1pp/Xm7
 Rgs44Y2MYGOysag0St2VZLYMtGfIoRRhP35GJ3F+2l7MZWVUCGlONWiCG4X4MEDl3iIY
 KrDXUSZl70bFR56Z/s1vEShCRGdVC1OhbsdP5SPq8WtEcuJuTR5cKCsPcEjOxDccA3Yn
 0sSvXvE7LU7SCvHUcBAUxXmGAVfiUPQOu1mGU9KnJnrq15wZQs6rn4R5/OFY2uRtxwsR
 bvsa8bgQpxkN5ZqfySsxILO0qm1Ref+oHeBrcswY5Yy+vcsfddRSalM7PTRdlkU1Cbwy
 WZ6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=;
 fh=GOYXUi5mesFMA2hkhzDVLhBpLtVRAapq9xk9mKu8LBw=;
 b=GcZoHcyMdT6pJrUBTWM9l30j4FfT2y/3/998kF3pbt32Xksv82eZgRxhBtBz8mGUZM
 q7kALS44qxvScy+/PCx1LRsws1l27006ZRT6sNP2fDGKEkR8HoaN63jFyZkgIt453QId
 M0CDlnBIt7nZjoKnaIwprF4ZDffgrc6tw24+3QnObys0iOhXysHa2XowIRDtVRh/pw/Y
 x03LFDnwbMXv/dPqI0/tlPGaZgY5KUwsrihh134wbAj0zkyBe86K9o6+IMis0ykH3ecv
 BerrOOcniTfhhb15d6HSZqmTXQD4kyxLnEJLZ5x3L+Q/KJwpAhsDo7SmriB1WlNVBqx8
 +JtA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796444181; x=1797048981; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=;
 b=S8RtJKAkeLDSD9wFq0Xn4XeVruM1wkRSl+pJWIn4jZ1rkDCBrxDxyIrpEiRr0r1lv8
 XgGm4QPC/RZI7eXcSfR8JTHXU/7UfDVdsIUVpHajaOWO0nEmN5Ye0en9wV0dgtl3E4yg
 j4GFikXq/W/xEIktyDthOuf8yLxcSVb8gut4ZQTVIamdl4IMEMmpn0V1WNcQp6sgjTrs
 9Cc4vbxYNgMI3HbB6V4yHp6wSilsUv7YgwzIXddF+wJdZ4IyHKr4yQ7TXqQo0smxWaRs
 XHpdUyR2uQTIq+kPllBJuN38/fU+mURCyBRz8ChigKAbADhF+qKdaXGXtTSr+z1CRfD7
 6dHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796444181; x=1797048981;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=;
 b=BVmV13b1k2xwrujsuj2LrtBaLzpMI4QdfY100Bz+ikTcCRJcKPTl/3LtP+N9Cq0/yd
 msQ7YifCTQohKvzhzrf1itKAkNqxtNib1QAFdwvNQChGc/RoD5wR6LaIIN1ZNSZOdGJC
 2av30UWSxpVicIenAKqbYOLGyfA5/9snGmTQwC3Xsv8zrUliGY0DyqRgJ2mF4kkZj0jJ
 89tgBHewdHqQTn2o7+WbChVPxEq2o3yp1CYqdCdZHMcAyXoU+Pfrrmq4m43L/RZ9IqAS
 7KXAQ8exKMBGYMPQ3H/q4Kdoh27NR2q7dW9sVDExU8kgKFGT0ZFYAwAFbjlCJS0fqnqJ
 4v4w==
X-Forwarded-Encrypted: i=1;
 AL+hErE9etLkZYjz1pgMqS9J3c78SgFlAJshoHfC8P8nubqyHWkKPI5q+vwJPU+SIfanYe8RKDeW9mFhQ27V@nongnu.org
X-Gm-Message-State: AB4q+uE7YnlxHNf4ecTlgxNeI4CUwh7NDlIv4PI7QEfkD0zXtD/H0Td4
 9p7pTzwaso6VBJxV9RpTAbl9FGw1avJ5UiEet4pzn11nK5FOuPBLVJIw7q83XNcDTTNjoq34OSK
 k/gFZC4wmbWjnuJei0vM750u6DhclIk8a5b06l9oR6Eum03an+ZIkzlFQXRqC1DD6EZ2Bo8JU7x
 Ug8/OchemEgomiOwks4UsD3/8aKfX6mDal
X-Gm-Gg: AZFdTZeD3fYPNyJouIVg/fpRp6lh+JAUnln9kcZt5HnO5FUMQ9+FuWqtnLopKNnSAhP
 4hcgGMI3INuLvn2gFw0qOxPcl4LhtGvSUh2sZ2MyssyF7v7FgebVYDb2ll0E5j80i6+8ySyf2tD
 FV31/a702vdpsl9gwDE2whc6lvrjcBin5uv9HgdkNELqajQrg/cpLaOr57Piw=
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr3695041d50.14.1796444180725; 
 Fri, 04 Dec 2026 20:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr3695031d50.14.1796444180325; Fri, 04 Dec 2026
 20:16:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-2-sunilvl@oss.qualcomm.com>
 <9286b052-0ec4-407b-ae79-4c7420fb4730@oss.qualcomm.com>
In-Reply-To: <9286b052-0ec4-407b-ae79-4c7420fb4730@oss.qualcomm.com>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 09:46:09 +0530
X-Gm-Features: Aa3M54o0vpHhwwiXYpwvm8-FDqjm09vLu72eqctjiejiweY_3vXG_RjhIaq2pdU
Message-ID: <CAB19ukEDq5k1CiPYo5hxZWUAeD-BT+T_RXtseD3HpwhezCFOQA@mail.gmail.com>
Subject: Re: [PATCH] target/riscv/cpu: Add default cache for generic cpu
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: -arMquAazLhEA-Gli72XltPP7ivI3W6v
X-Proofpoint-GUID: -arMquAazLhEA-Gli72XltPP7ivI3W6v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxNiBTYWx0ZWRfXySXet9vb+R/i
 ywPgceIJeUEgMhnARQG36OXkWo9DfRuAdws6I0XR0WWwQsqbRyVWMnawgYfURbL1Msllj0Y7qRw
 fiZEvHNwqRVP6ntgOMApekjVCBjASaI=
X-Authority-Analysis: v=2.4 cv=DsXDa2/+ c=1 sm=1 tr=0 ts=6b139016 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=_-0a2uxetrC54iV71dMA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxNiBTYWx0ZWRfXxrP7YD/BDm3r
 Hfma0JtS5uDeNPl80kkoDrGDO4k6gJ7MWuf5QTRCNr0aC+CRhYsf5nmj1VH4m0vDK3vdlQYHDeE
 63TRcfjQRfFged6RhjqxjHjInzBc2HLMG4YjsCvjZ7F/Va9AHrVcNrtuXbETqWN68TPpqzn+3Nb
 lwO4IZeHQG5ng4KF0qosuYu7pPUqj3soEKWyx6yxcv+Kb3nGpRqD6QxqeohRsl0YMEPsn5kvb0i
 Y86p+6Uj8GHg/8tg4W4D7WRpvDn5K8lbEtDLHXK8iKgsHsM6q84GqN/chxMNRqun3GZRgjHLyRm
 H+T/qgyejJU+OoJF235BM1RAoVONI7GAb6T+pz0ZXfdinzx32vmcxXgv6pPDsKdU64ySKA91zwe
 gEcHn3GspkyYs/3ndaJ2pDPrSMXmSGPrViVD98MwdI90wXIZqNJm7JnNDm5PUMbtByzMqDcbcy7
 feiPBIWjxjnYznxEcpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 priorityscore=1501 clxscore=1015
 bulkscore=0 adultscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050016
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunil.laxminarasimha@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 1:39=E2=80=AFAM Daniel Henrique Barboza
<daniel.barboza@oss.qualcomm.com> wrote:
>
>
>
> On 12/3/2026 2:33 PM, Sunil V L wrote:
> > Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
>
> Patch LGTM but can you please add more info in the commit msg, in particu=
lar
> what's the intended purpose of adding a default cache?  This cache struct=
ure
> added here is an abstraction intended to facilitate the ACPI PPTT work.  =
We're
> not going to add an actual TCG instruction cache.
>
Sorry, please ignore this patch. It was a test commit that I
accidentally included while sending the actual series -
(https://lists.nongnu.org/archive/html/qemu-riscv/2026-12/msg00169.html)

Thanks,
Sunil

