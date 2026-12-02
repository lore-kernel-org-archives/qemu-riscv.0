Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0548606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 21:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3RevdFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RiPP0k8o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYrz8-0007Eb-Gu; Wed, 02 Dec 2026 16:35:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYryy-0007DP-NF
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:35:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYryx-0006CQ-1u
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:35:20 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGuJ41854464
 for <qemu-riscv@nongnu.org>; Wed, 2 Dec 2026 21:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sMA8FDUQmp/uQo5w9p/r782lX8XytnolxiMd2ynIRCo=; b=Q3RevdFKUDrMrmzk
 OLL+1rypsZRZkKqPZrpIkuCt5JIDzkHbPya114cWk3ocnwvOyt1YpixZtm1LmBpa
 q3vb5yfAIwThQsWmSIR96cAsgbKhIzCeHsLQ3BfF4wC3hkdff1pCnJ5pKXc9kJVK
 Nn67n5I5IY3DfMGFjNPX7QDEd+0xhkKvE/ypUrxwkIwy2egrL7/ZDJc5nnj1fMZ9
 7KvzLpGImDyC1863+sH2EGedHepylxwhntBLlTutzO1CZdxX6Qgx0zZTU307UyP4
 J69hBHFmLvdHDs4KpuY9t6jJZ2+p/m7oYVr0ivSRKE2Y5JEZ1TvMHGjoOKQcKXjb
 RJUVrQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjtg68-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:35:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3854627c1c8so17584829eec.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 13:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247317; x=1796852117; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sMA8FDUQmp/uQo5w9p/r782lX8XytnolxiMd2ynIRCo=;
 b=RiPP0k8ogEYswQ29gsH/XLKJa72IpEo0Y+/ZmVGavtc3kK9qCJhMbIMDW9uX3kVuKK
 Ch3SpoB+yj5PJkUWTPxuyDK6DXwEiGZ4g23+faXyDfkE2VYHU7bkCALxNAZ+ZXSzN6z4
 p/qcP/uVpei+h+NRHe4sVsYW9spFKRzu5Cgqu1qk3P0ltZstTrxk+7/S+3yFXyw+HHmR
 AvZk6qsX5xmCnDD+RueaAkcwnfWkNpUg+uHL4C8gXvseXjdzx8NccyUQngDKjoL0I+DA
 68cxODppScytpq0bA3oAqQ+p0XlTBxAldYKlqyrsjbAYlNzLFnPyO93invlj1PYWXNtb
 dDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247317; x=1796852117;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sMA8FDUQmp/uQo5w9p/r782lX8XytnolxiMd2ynIRCo=;
 b=gTAWmbXzYnFQ1RqaMAhv8fXCgQfXECKfLNZZZvILwPPiZOgMyISw85u2Inr0hqIh7+
 IiA2wNxq2YwUp+R42jr46QeuwC0hRyvoiVDQYqvYe2N6Rh/RQQChHW44dk4oKcZ+afBG
 cyKiI5m3X5UMvTpZwu2/0fZSosuQzSaFxGmsxk7mnS4OVLsKsvdVkd7sQH2/z7aZxW1y
 kp8RCWqFNkFjVFy1v0HgZ0V/Byur8YPkb6VmLTTsaXUXX9FiNJsiqlqR2go+p9mNrL2M
 szcdCP4alx84lNloUS1C7UedgfNHjSFQGdOqw2/Cx1eOUD31OclTP8LKmnINypHUD/Wx
 gsxw==
X-Forwarded-Encrypted: i=1;
 AL+hErHynVZWpxszM7kFLbGFkpwwBBBX7w2jFAk9T7iGYubSsJdjmUTsFhjQypIR38z1jxcw94raunT4dWA0@nongnu.org
X-Gm-Message-State: APuU4Z8koNmpUJBsCcpUaqRwjUe8yY6SQdDIEL7rROzRXdH4+0YiqWdR
 xgmHmk2TUke6FF0kmpfEzA4iDsAowbN018mufHR6jQ+H6htJswvzcbLCTU8jxxJPhX8Q3iyjjxz
 jOkx93fpi/q8ngUEV/Iyy6/+MxIsDPAh5qrIYhz/uTCfnJonloUCgaZTXEA==
X-Gm-Gg: AZFdTZfzs9fgu1AiISvwZSNpKMkdtOMhePST0cuBah9nkoBvQn69AgWFJMqOm3hhxdV
 02xAlYx16kVjiG3poZ/EOTl7m99PBoLXoiljW8QIoyUcrmNp36CUVmzcHqctzpbtiUdEtWa14xn
 /FA2kdW76/eLqZBaZaP+aQ3EMOEYN2ud8ttTdXXmyF6f5PB7YWdaHhC6VHxeQz6Q2jB//rUVwjH
 g/cXS8aA/3YIxVEPInMYuWiOdW6ktKREXIJmhlvGj6nsHZtpd46mCL21IeBLwAW0xKkThssNbpV
 jSpzGjxcMI1+dkx1G0MrQna32EnYeDedOqZRnDp2/RKNdt0boz63zM2jLgpch1HNKLbYhFj7MpS
 +vEImvwYO126mw8SutduO1wz5F7X5SPQYaYdYGqoUkppqdsB0buqjP3nTQ1l9RoaRt/TncSL4oQ
 yxWPa8zPefckNC+N/seE72FhomkGX6sBLhAwxlTNjH4w==
X-Received: by 2002:a05:7301:d81b:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-386b844ed9fmr27871272eec.9.1796247316584; 
 Wed, 02 Dec 2026 13:35:16 -0800 (PST)
X-Received: by 2002:a05:7301:d81b:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-386b844ed9fmr27871247eec.9.1796247316053; 
 Wed, 02 Dec 2026 13:35:16 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm139478989eec.5.2026.12.02.13.35.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:35:15 -0800 (PST)
Message-ID: <e3f14a00-40a8-48e0-acd0-d865cf4d5cfa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:35:14 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: add SiFive S7-AD CPU profile
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "fea.wang@sifive.com" <fea.wang@sifive.com>,
 "frank.chang@sifive.com" <frank.chang@sifive.com>,
 "quic_gzancane@quicinc.com" <quic_gzancane@quicinc.com>,
 "jay.chang@sifive.com" <jay.chang@sifive.com>,
 "gzancane@qti.qualcomm.com" <gzancane@qti.qualcomm.com>,
 "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "brian.cain@oss.qualcomm.com" <brian.cain@oss.qualcomm.com>,
 "mburton@qti.qualcomm.com" <mburton@qti.qualcomm.com>,
 "jim.shu@sifive.com" <jim.shu@sifive.com>,
 "max.chou@sifive.com" <max.chou@sifive.com>
References: <20261127174640.406897-1-pierrick.bouvier@oss.qualcomm.com>
 <011f230320ee1458615f3d6a6ab40de8ef3b9125.camel@wdc.com>
 <5169f168-5c4c-4390-b5e4-16dc1987689b@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <5169f168-5c4c-4390-b5e4-16dc1987689b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: rTvb2PlkWJs5HW25MPcnHveb-Zk5jQ8v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXxgAK76UIPj6u
 GdhNckEWB0DMj6tsAXnHhc48BU5oc1wugQ8b/bDTR1Gnuu0AtoP/D3+kNYDheNUKMV03uROcOzk
 PRI1i8oyqBSJztfT6JfTJUsE7MxSgAw=
X-Proofpoint-GUID: rTvb2PlkWJs5HW25MPcnHveb-Zk5jQ8v
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b108f15 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pFyQfRViAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8
 a=JF9118EUAAAA:8 a=DKfSK1zRuZvDVGoYXhwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX0s9M/O/SP9XA
 INHpciK+aX3TZAyj6VJ3rvtQKfWWgg2Uz10xmYPunaK7sIW5HnH9DbNoTa2lrlLoTHCW4+2Aa0c
 AQ3q+pK/pFaq/YNjq2mSAmO/+om0PNxAyDxV2jOhSe6qNz9Bya90Hmem7M3IbbEclWnTUh6F18q
 rOH2nX/qI2JPVgKxe6lk86vNQw+b2iymv69/6z/MHcrd0/vXJDP77NKZKAK7fdkRphs6CKpT1ok
 UQlbKmWdRJ9P+ig8NSW5gcJp81r5GLw2J+ne+CtMdo/BcAkE3NGT41BOTNPX68JxM/bEzdoaS/j
 Pk+IPZ7zIy3xbDkop8OEirGyeWSy8F+awtaTmASFgbCVSM/Ba8hy2rNhst7arWx/+FLpMdcEQwK
 ggl6mlLk4JQUTKVWRon4DjUp4kdIaFGR46uXM7n1WprgjbzPaWQMuJkQBv/E9mJpb9ZSic2Jqk6
 xXHgQr5uOsQ9o5sSNlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020085
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:44 AM, Daniel Henrique Barboza wrote:
> 
> 
> On 12/1/2026 1:54 AM, Alistair Francis wrote:
>> On Fri, 2026-11-27 at 10:46 -0700, Pierrick Bouvier wrote:
>>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>
>>> We are using this cpu internally at Qualcomm. After a conversation
>>> with
>>> SiFive folks, we publish this in case it might interest upstream.
>>>
>>
>> It looks like you are missing Gary's Signed-off-by
> 
> 
> And while we're at it might as well add a doc link in the commit msg
> too:
> 
> 
> https://www.sifive.com/cores/automotive-s7-ad
> 
> 
> Thanks,
> Daniel
> 
>>
>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>
>> Otherwise:
>>
>> Acked-by: Alistair Francis <alistair.francis@wdc.com>
>>
>> Alistair
>>
>>> ---
>>>   target/riscv/cpu-qom.h |  1 +
>>>   target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>>>   2 files changed, 25 insertions(+)
>>>

Thanks to both of you.

I updated the commit message and added Gary's SoB.
https://lore.kernel.org/qemu-devel/20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com/T/#u

Regards,
Pierrick

