Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6DF606A325
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GV5/xRUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTsjsv0Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY85K-0001Ri-JI; Mon, 30 Nov 2026 15:34:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85I-0001P6-5I
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:34:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85F-0005Uf-JH
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:34:47 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQBRX4082924
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=; b=GV5/xRUhN49VDGlf
 rrYDBYPq7tDIU+K3Vxmig6sfjiEAeQzT5TpCCn2Pf9YuGmJCi4J8JXuPN7amlmn8
 jscneM9bO1zwiLEFBo95ThHeJT0Vo5j6/jJYTRDgANwhNIvV3wLS+E7LDGDLfWGZ
 ns1i7F7HPIb4cUfbV1RynMiToEFoB3pLp76lhQ3NVhlbh6zVkjpoXDKMnbfHye9b
 IYKggW5dgtFrmRg1gfaZZZaSUK0RuEnJiRKPpLbur2wvatxiSd9Ag/Enp4qkLGep
 WJvsc+dTltOWeXIqC5mzre3MwYPDQrDp/pUUcPUY4i1NnXVa40L2o+vPH8GwWOGR
 Z1//xQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda3gh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:34:44 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso10805243eec.0
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 12:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070884; x=1796675684; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=;
 b=QTsjsv0YxtR/qPsJRt55brlMX72vK18wXSiLNxtgwLC0zBZIbp87Ht/6mCXWD5d0vY
 UtlOGLHk4VR6uRV2navwefnP8Dzre2Is2gnRe62KkMqMc7x45oQgC61+vqq9odx+NmrI
 kbaaxnJzIly35/LzQPv/LGVU3m7xw/6yocRARfI51ID402+JJKZ4Sn2KxGtub2wkgsdG
 SmkQyGy9rgtM4qwTgs5EGnFGcOM+M53kteUHNqW15nwT5Dc50VjPybnz3km2tSAjWLc2
 Uby+Ct/7UPMXUOiJVA6qKixTM9u9CDiSCfVpvVftnXHaJdHagiZF2hJdPYUfc9Zf4Jii
 OEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070884; x=1796675684;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=;
 b=Yl1Mk1sSFwbbcIyG227lPDEr5KHBdabyX0EMhzQlvscdJvpieBrNthKrZn3h/riDoA
 LADgFOo/Tunj399ILuc2LBF05gdnOj1nr/HWQrz86G8KqvKLCu0h+Pz1ttIl1HDbJg7E
 rohP/doLKYDTRqzfK84S2skfEC92PxHbgYgtrGIlPTcGpjJ0bdVf/3GaanygxEKsWfwj
 wybqO3XjsOkSc+M6aUny9ww+n0wHy/Rb58YS6D+kO2g/85s2Hs+lnPUltU8ejpVuo/vM
 lhWN+G1apzVdZg8KxJXsdVp0+J35jVTawKyco8KDUF88Lw0mIRxv9XFAKg2vS+a9fSCo
 r0AA==
X-Forwarded-Encrypted: i=1;
 AL+hErEacY/9qJEkaYvFHu6RVT8ajpxiLmhA3vqFta/v2sDc0W1QkRmt3++JsClDxSsg2ljAfooUeS4x7bDC@nongnu.org
X-Gm-Message-State: APuU4Z929yNXbQcypWm4JOJby0MZd1Ue+R215B96iMPx++ydSncH9+3+
 EffgHz4wPpjVlLIKGL9MmvCiRObZ+5hTXOKFdsRFaCPqKCO7zQKIgB8+HvDEXnrP+LhG1gJJ+Mu
 ENIIufsCcu5Xc3HiHxC5JG+b5aB/vc+0pTodt2ssfksbTu3JT4zQcwQ3qpQ==
X-Gm-Gg: AZFdTZfqaToaj/UTA3kMyW2Jt4ymEFUW2FRCIzZGeiTyK751EesqPHZfBgNUWXf0Sqa
 HHp/a/KICQHmxOIixFNtzVRF/pQBYOFzSjATtqT7wWyI/AOMjSA+pWm0KueE0wwMtO86AsAOerT
 Lpnw7+ccObFWUqCczo7gImVgsBXXU0oXZuXPpxK2o1iE2h6axKocxHJZRmPsN6QcnmKkU7MgQBH
 oY89N5F1mbEKv3LAxVi4UJQkcW3g1/dkN11mhI9z9nW0HoLnPn2cL/MH7BbsSrvxd5aZ5t51reZ
 CDPw9QDPhVxqm9mWJOyp/n9LSly3lxJeGGoJdqqtqsZJ22Giceogv5VkLQuMuQbp7KQuHeQQ7fF
 TQJjg4yuzhRNwtUeDsd329X64gVFpiiAv92zZZg3sEtzfYWJz5a0pr4fdmF/ILb0Fig69Xx/MX+
 05R4fC553L2N9WzSkfWSWjwciKneI5duDN+/MCu8SIu0I=
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id
 5a478bee46e88-386b9500827mr23352159eec.38.1796070883466; 
 Mon, 30 Nov 2026 12:34:43 -0800 (PST)
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id
 5a478bee46e88-386b9500827mr23352115eec.38.1796070882883; 
 Mon, 30 Nov 2026 12:34:42 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm17648588eec.22.2026.11.30.12.34.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:42 -0800 (PST)
Message-ID: <589294c6-35cc-4256-865b-d8427da10f17@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] tests/tcg: extend the float_madds test case
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-4-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-4-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX7pteG/oLGYc2
 L+xh46cDzPotPnlfQJQ5x8fgJQ4fsQVDR/RXGf+ycTiDEfPwyk3n1tqDxbxL28q66gNxZjSVRew
 3XBUtSwdnNlix4qzNWqDKv6PeXRXtFA=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0ddde4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=eXqsEr1UxoJRcNUaSaAA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfXx0wMLCKC1fEw
 4jzlAeWAC0WQZCwk/YxPERCMt2ky5a7RKPEC4pd8hzy0c/WY/UuKKyB+Z69uPanuhnDMhFp3y1L
 qYEh7VAbl2DvS0kZ66pSw2cE4PRBlr3ZAXBK0A4BoBYPMeeklHTmqN5JtD8ZHuAAWW6Dd2RwJ33
 mpeGUg1JVEAo3NLNE2wymufMBQ98ep2HIj/SzIYiVS6p37h4dVZKkAhfciycvJ4wk87ZGkiRgll
 wxATQTGdMKBfNfZBhNckMSmv6V0UzqJM6xaetbLOy/4HTMfsolP9FBe9+U6RBy50besEVo73Po1
 5BqF9sPnnT6iUy4qnTzbnY7AMI6ZNZPzEScXnwuUXWik0UO+dJTOMhHPQjhW7pc6WkpPZtOw5oU
 qUHUSHtD01fN0N8PZmfFjED3M//vlZQoEqniTJoCS4HwhO3+b9/U4wSGLp1MgEUYQe8emFAPIsw
 kLRSw3gFWlBAFBgoFvQ==
X-Proofpoint-GUID: KRCJPtxJjw6R_GXgpTJsVR49NPQZdoee
X-Proofpoint-ORIG-GUID: KRCJPtxJjw6R_GXgpTJsVR49NPQZdoee
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300081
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

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We have a bug report about a failing case when using a broken
> mingw-w64 and in the upstream bug there where some additional test
> cases added. Import them into our *-user test so we can verify the fix
> later.
> 
> I've regenerated the references with the new TCG helper script but I
> have verified they are correct for arm, aarch64, ppc64 and s390x.
> 
> BugLink: https://sourceforge.net/p/mingw-w64/bugs/848/
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  tests/tcg/multiarch/float_madds.c     | 13 ++++++
>  tests/tcg/aarch64/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/alpha/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/arm/float_madds.ref         | 64 +++++++++++++++++++++++++++
>  tests/tcg/hexagon/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/hppa/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/i386/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/loongarch64/float_madds.ref | 64 +++++++++++++++++++++++++++
>  tests/tcg/m68k/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/mips/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/ppc64le/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/s390x/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/sh4/float_madds.ref         | 32 ++++++++++++++
>  tests/tcg/x86_64/float_madds.ref      | 64 +++++++++++++++++++++++++++
>  14 files changed, 813 insertions(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

