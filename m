Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0FD606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 09:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zo7QEzBu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hH1RxiV6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdllw-0002Fs-UJ; Wed, 16 Dec 2026 04:58:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xdllu-0002F8-K5
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 04:58:06 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xdlls-0006Q6-17
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 04:58:06 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8BsUo939545
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 09:58:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=; b=Zo
 7QEzBuFf1TXfsAjR2NF+gsRJj4r4e3lKpq/nRBmonhmtH3t/OIwldTRmsSdHpHtD
 E6a5G3uXqnAAY/QHOusSkLk1gfOdbPYOJnqFGL9d4YMXiXthqEOuoPcgZQLfHaOd
 DTvccDf22vlyZNOuOK4HfVXTpxtz7EYoZSLV2opzA44JmXkeCXh63AUD99XN3Tt0
 joL59ZMDSRLW33yq9zbecU2f4SJxRL23nSgGzaXfQNOSKgrUBdYyWS3AOahWbj3x
 OmZmF8w08VXmeB/bpMr8qGCTzZxkqqh9TVB6Zus8zXqklDwIyCPrkYOGVI11pMNT
 aEjDwgpTRkoJ4fkZfN7Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5b179-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 09:58:00 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b4bb8bf464so27428707b3.2
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 01:58:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415080; cv=none;
 d=google.com; s=arc-20260327;
 b=IJxuPl3MopdIGOdJH4XmTqjeM5/z/8Jd3ohtg88B44gD6IXHu0JkpqnBAnew4MyYEQ
 eM2CO9v60t7LLFB7gCSZmZp1EkmkTIxGNsw1tDNx2SSOebvrVpK7E5PjggJEP54aq9m3
 6S6ItE+WGXpa8Cd8qhsT8OeDLDdPY4VhkaqCTk82XGskMNDGKK8PnClJNAQVaRTlUbyy
 f57KmTrWv217sUkyB3N0imizVi4o8IIZTNvahYcbBITJ62FC4jWvv1USrFke3kYih5mU
 GK57axYIn9toNBW8AFKAWPGKPzH5oBQzwb8MlAqXOcAniz2JIY8xNulRodVBnb+LYThF
 f5oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=;
 fh=KQG40XVLGN0jszzkBwrVApWXaYVcYT74NBS9yaCU0xg=;
 b=sEVnyvKCeCeXMRU7FBT+XSMjCOJprXdaEnlLcxLo4+wudMQZ/mKeEY/Vo7tioJKD87
 kNZ+uAKh9cNhtQp/YzgDBGwjJ9SkbVnO8KBnmEvIKBGBSr9AlqIDv2B1+Ex1I1Rb98Kf
 GzXcxHjPqfOE0OuNpxFnELspj5aaHyuBGHvYD9ocYuwFVRo1A0reESQ3Ct43Bnqfgnlc
 Z1O1Jfj84JEMYTPaXdlj2oZdLQxXpupYDCAJEPoRxBUdH+yJBG9x8X39q3tj3n+Dw6tl
 j7JQRMBFqfz9Jhmkc+hyCV8cYqIK1YKpWSUWo4p/eBt8v31SjpBxPeWQ+TGtLnJat1pd
 BGZQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797415080; x=1798019880; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=;
 b=hH1RxiV6XZtf7xSubRjWfWiqFISHijUhOeDVn3JDgKqq5GqNnqBMVSYtpO4FCkgfQj
 4+4kvwvR2l3KfVTGEA7Bo6TlA5M8B7c0am2a0qYsf+iumfersvL42bhbbv4fzJ2cP4mZ
 /OxTXYZGMf3pWcXb84/mssew96J+59q0Gw6UeEbvQ9mEDRSsCZQ8lledDYyS3hVUUjwA
 kPaDN6vzzokZJW+PsbI7ldtEookRlmDLQHZJCc65JEi5KEqZ+s5WwfnRbldq2WzSW3va
 mstLuGEH4W5VS0BQfg2E2Je9LyuVHAnLP3uD8LUDPrsJrpBOHaiMQhZzShKOA3usBWUo
 4zNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415080; x=1798019880;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=;
 b=slDuvGqELtaX1zekj5+UGkX3udZqI53YtEWs55DlHxTy8R/DAvu2fXfSEh2cMgGMSA
 k66qP8Dfz3Kj7kQDjfjvwNOhMfwul7FBj5tuO5g6sZPEgb2cf6onvMGuB/DwebXd1WxO
 54OrKKjUZcrd3bvgv1VaCcz9Jn0/1gucEFEfoni0oeNtWK7vo8QlZoorZXszKB7pmuMT
 BeEbIHIzgRYGsOF8L5pfkxRUDlLfLgzGbp+QZxDkEg3PImL+crPF/lEV7qAtdUAQq7GX
 Aluawn2M8RsD8NHSrDPcs2/3AckR9z7FTupecs0PMJSEbRLrA7NELxGQ1HPQr+C/jbSM
 TS5A==
X-Forwarded-Encrypted: i=1;
 AL+hErEYVqnvfBdoDWSSvT4wn40tZafxKHqJj1+QJzBz5kZLEJfZA+qmBqm5claKdeJFHTTkA7JnwY0AYxPw@nongnu.org
X-Gm-Message-State: AB4q+uEO+wbmCszYSWY4hk90QApN2Z0fqzqSSUkYsUJGJwoy1szWsy5y
 +siAQXybci/WNCWbnbmiDXHj37xv8VWp4QvmpK5UWl9ikHC1Q/fEMmM37b7k/2Cj/LlqrzO9hG/
 I0c6Vihv4XrCqRTQ8JnhSdYEJ4GnC2A1ymeiO4dkk/+F8ctOZREySxIltRLx4uXuUQDtCXbSdhe
 wQFl2F8RoM1zNJRmvHxQIuEgRXYeAhRslF
X-Gm-Gg: AZFdTZdH21GeOODvA75Y8Nbd6rRo9Y5/AuXA5WnucbZPorv6c3hmIKkEngUhC+2i/+d
 rXPwu9uKfFszHWsqZ4FLRVmu3zVGWqlHHL3X9C7zjW8efwPskOdH9i/6ZdC9IlsE5bWWvxTR2BT
 hq9yuqLTPLprVhYFHFzaRVvjBT3RtVK6SC5ryZJeMk4OFCwDXeMefpAGYVaI5CK0vunigv
X-Received: by 2002:a05:690e:1381:b0:67b:e544:7adf with SMTP id
 956f58d0204a3-680a5ac7582mr545152d50.104.1797415079537; 
 Wed, 16 Dec 2026 01:57:59 -0800 (PST)
X-Received: by 2002:a05:690e:1381:b0:67b:e544:7adf with SMTP id
 956f58d0204a3-680a5ac7582mr545144d50.104.1797415079123; Wed, 16 Dec 2026
 01:57:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <ayF7IsFWYTN160cW@thelio>
In-Reply-To: <ayF7IsFWYTN160cW@thelio>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:47 +0530
X-Gm-Features: Aa3M54q81m5tH9AhWqdHSUnXSuiJ90_ySyARlL26JWt0YAgpq6iYjJI1zzgfkn0
Message-ID: <CAB19ukFtQXv+L=p3Xt8oieRFLLFezr7orJ+e51ydCm87_8M+AQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] RISC-V: ACPI: Add PPTT support
To: Drew Fustini <fustini@kernel.org>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXx4N2fpxM1IAB
 hV0TFGn3TQf9GeNyhycEHCvX5plcInBKhuj/67pJfJ8NRBa+gF8CLEX/wYVAtPEbR+cvpZ2GFv7
 greNOdgD1Hoe0/gWY11fuouiVwU/zHA=
X-Proofpoint-GUID: SjQBkfzdWKJT0cJuZm0rYr6Dz2qEEbbB
X-Proofpoint-ORIG-GUID: SjQBkfzdWKJT0cJuZm0rYr6Dz2qEEbbB
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2260a8 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=mDV3o1hIAAAA:8 a=69wJf7TsAAAA:8 a=VwQbUJbxAAAA:8
 a=mybl56d2XRPmCinhTUYA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX1WzEr8s4ITfa
 wKYWFEIQG4lb5a7zPiDQ0P6Q3sI2rkIwVQOR0zfBn3efQO2RPGG6JJCa2lp+9V5KjHFEf8+I3K7
 fNtfv0yPp2Alx7qOdyY7MRthjFNEXhPtbNpiwahtBmFDjbE2/1Rpsw5T6s446pJ5k/d0z2oWxhJ
 DtbiO2oqY8tKe1dC/EHWvA/ejpJiQ6AYo6QGCc1BD5+ASf/wGAQ1R2Rao7fwOJR5ao28DmHpR0s
 OxJuwdhrOyFyvEzgm+rKPKC0tdzgGbxfdJTuIci4afp2chYONPXcRxj0mvwbLDdRQ11iGaeYpwL
 Kc48l8NpX3Js9cRpW5CV0ShJirEZg8yT2ncfxoGIyrguhSJ0EtBk+YdC3h3pJ6Rd0OF5EPNcjh+
 7j50cDNWbqmj8OzAlzEYCzpCFnToRy6s21wFH8f8eL91bSJIkP8LE1pySXU6kumY62fetYfSDzB
 fNTiNxW1O/ReXsPkqGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunil.laxminarasimha@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
Reply-To: sunilvl@oss.qualcomm.com
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:08=E2=80=AFPM Drew Fustini <fustini@kernel.org> =
wrote:
>
> On Thu, Dec 03, 2026 at 11:03:51PM +0530, Sunil V L wrote:
> > Hi all,
> >
> > This series adds ACPI Processor Properties Topology Table (PPTT) suppor=
t
> > to the RISC-V virt machine. PPTT allows the guest to discover the
> > processor and cache topology exposed by the machine, which can help wit=
h
> > scheduling and cache-management decisions.
> >
> > RISC-V does not provide an architectural mechanism to discover cache
> > topology through CPU registers. Therefore, the cache information needs
> > to be provided by the CPU model or platform.
> >
> > Following review feedback, the default cache definitions are moved into
> > the CPU model rather than being hardcoded in the virt machine. This
> > allows the virt machine to use the cache information provided by the
> > selected CPU model and enables vendor-specific CPU models to define
> > their own cache configurations in the future.
> >
> > The series also updates the bios-tables-test data for PPTT.
> >
> > This work builds on the earlier discussion and implementation:
> > https://lists.gnu.org/archive/html/qemu-riscv/2024-01/msg00928.html
> >
> > I have retained Sia Jee Heng's contribution and included his
> > Signed-off-by tag in the relevant patch.
> >
> > Changes since v2:
> >       1) Added cache descriptor fields to the RISC-V CPU definition.
> >       2) Removed hardcoding of cache values for generic cpu.
> >       3) Updated the virt machine to get the cache details from the CPU=
 model.
> >       4) Added documentation patch for virt machine as per Alistair's f=
eedback.
> >       5) Updated RB tags.
>
> Thanks for sending v3.
>
> I tried v3 on riscv-to-apply.next and I don't see any caches in the PPTT
> with rv64 or max because neither sets cache_desc. My RQSC series needs
> the caches to be in the PPTT.
>
> Is the plan for a vendor cpu to add them in a follow-up?
>
Hi Drew,

Yes, I have removed the hardcoded cache values based on Alistair's
feedback. As a result, the PPTT generated for a generic RISC-V CPU
will not contain cache information.

For testing, you will need to make changes similar to those in this
QEMU patch (https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg010=
99.html).

A vendor-specific CPU with actual cache information should define its
cache details in the CPU definition structure.

Thanks,
Sunil

