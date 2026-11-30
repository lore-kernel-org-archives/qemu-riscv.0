Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC11A606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jugemzWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2lQZxCf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY85O-0001Wm-Uw; Mon, 30 Nov 2026 15:34:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85N-0001Tt-23
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:34:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85L-0005Vx-ID
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:34:52 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQI2r3745007
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:34:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=; b=jugemzWZygG/mavu
 QQ9eLjlLQQH/OiJONbga0l2kRq0p5WKByO40yy3f/Fw9iYZDvTWkerfwnrCGhS9K
 BWR3Lq4dcIru0ktxSXlOKinfPwjPnphXQfcQBePrqYiNMTPOMam6lNIg/wMj/m8J
 liGLLBDjHwBR3I7b1x1na+ytZ8tGr5x6ZziB4vRJD7wkKI9IZvxt1eqRS/Md4FAK
 fnk+6Fl67uYbi6NpSM58rqkY5FayPByUpug0IUl05NdkzSpORGIVCCJA/sBvmCAN
 jBhOgoF4ib2mEgIpCMdp7Kq3POXico3stYxJAjwVVdHveVrF95YWVrR+Ogucr7vz
 oUvd9A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndtxmt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:34:50 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a65fca25so10494146eec.0
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 12:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070890; x=1796675690; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=;
 b=H2lQZxCfsrr/h7yhDe1uHgepDMBOo0+EYc3Takw63qwTpRo9uCySNsdWAbLnPpDpTQ
 dLuJK8bLuBoLwCSCHvwmlJKgkmecFxE+ftTyJ9w6C0QddhzYpRBh9OAV0LD/6jGPdNfQ
 v3PlJjSQHYQ+p2vTFhS1emS9uKUyFKm1Jz13/JCAU0Alf5+wFKZ0AmqN5PZf+dgO2hFd
 O7AbvlQHDARWnBtRhppmy4r49t6dmJHItS+Emlo6h7cLlZYDTj7IY7X3X9Xax0mnhM3w
 S/o9SfQo4z8j4h5E1vpg/eWasoR+DdVm6NnpwUSgHHe+X6VOSyRbRrlFRsFJAA9tu1cV
 6NpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070890; x=1796675690;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=;
 b=bf2nqQnlQ7N3TIZDr3qCerl+2qbS9zimR1oL3zvz1sACAwW/nbDG5Lftv4ke9ewBvi
 oquBVUAICtctY40g3P813YNNa/wj95ymNHEiN8rD4TaBhcVh/EA+56HpElhXXEYqQnMb
 PVPuVFde/PwSvvsHe7Z8xonAwwJTSY/nlWeRlQag+IZm0F/v10EfDZm5RLNHJi4G8V33
 pEtRhaxPLEl0XFOGBcvBJv2irKyWheZo88YZDo4KfnpDAR6wn45JbRP+QEAb1DWTNBB/
 WQPOreXluvWR9pSTaS1mhGLYgrmQHihXoxy9avcLBF1dYaWDMRk9hQrp5lLpw1vXqv8O
 FNUg==
X-Forwarded-Encrypted: i=1;
 AL+hErHoK0ZM8g6rH0qcbUqPjeu4DJm38At6BkFiiYd8dqjOJHI1YFxuWwDB1FIiwiQTNL3U39QDUcr2rW21@nongnu.org
X-Gm-Message-State: APuU4Z8Vp8e6ww71wg33UiPl3039QPakb/95w+15G8Dhf+gsMAZhMRI1
 Suug2ORbG5bCfZG9KY+Tf/clDGAfTELSvV/26Gk14QWKtdksdTLUro7lN7MF6/OTp6QXavt7mOM
 wjEQKNaZ5fS7J7KeoJkWxPHXUIDRbcyBw4kW8cVzdzidC4Gk/ZmXDIYvtrQ==
X-Gm-Gg: AZFdTZeIJ0x3+Na8H/PcfOCgqt6yNOOBmTXWtUpSEWlhOZkke+uIRKj1BwAM/llP4He
 qlzxEg8QSeDsF4Feg951MSppyOcb0xv6+IVZLnOE5Lwyo5dBwWGZQRxnUHge6Ee4ia2tClBKAr3
 0LS8fbPxvJ8pdNiRxvsrpXKGUfAQaZi1p+i5oNLQxBfg+XcrLXeUZ93Sf6UwPgddxUc3Hp48W53
 K4ixJAi9FitCLUjPeS6loHf2iPU/dQADmyOFYJgH70yqxHbcdvaAf27akmihg9fkQ8tmnm76IrG
 1JYvVHLDGtX2/1eyTTDBqjnkMr6/p0LXaJtzT2Qy1g4FXwnBzYXPCPGqtSl730OgXgwQn+5GlCA
 yyUYvP7ccntTlCtFDQw+HsNJBRgl+eeWXzXTK1/Z8Fm51bJQal2Cjqkb8muPVB55cQ0OmjUi9s8
 lBWJQ4PiM+tCpSBriYyMh3SJJiLthcTs1tCsgVNgwWGfU=
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id
 5a478bee46e88-3856fd57eb1mr34778817eec.22.1796070889499; 
 Mon, 30 Nov 2026 12:34:49 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id
 5a478bee46e88-3856fd57eb1mr34778749eec.22.1796070888791; 
 Mon, 30 Nov 2026 12:34:48 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm17648588eec.22.2026.11.30.12.34.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:48 -0800 (PST)
Message-ID: <ff2a1a4e-2cfc-4552-94bc-6659d3ed0a2f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] meson: expose MESON_SOURCE_ROOT to scripts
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
 <20261130201623.159433-2-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-2-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dddea cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=cI6YmQam_xyZuYowR48A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: y0RwQ7nuskMmdbOOPbpCmwY5MrzilBvA
X-Proofpoint-ORIG-GUID: y0RwQ7nuskMmdbOOPbpCmwY5MrzilBvA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX7sKCIbzQ4e3d
 rHJJqh0xhKC0Y6+qmc33O42PIpL0OY0lvN2l+ujFRgSjFt5fS8jnDwRBI2dSMLZNwE3VhsvDXlu
 hcfUgEdwd+a0nJTZY9t5tlJLS4Eosfg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX/rMcL+4OR/hS
 FZ7pnn14CJqbdnZCeCCDbEGRVLYGvviauF3JOgcvJqfV8uPFm76kczMBJhN81PRWRQMWtK1IWas
 suEDSSinudBjTbPdiI5GQkYK55YFVZxmlAefDmZd2S4ykRjcf/M14HKL38Vy8m9SRHmpe0OF9l9
 zkULaWqFl8EyvM+LWUYNgijbwdOdrWCt8DQvsRKz+wAKXoCPYvv9K/tzzajCEh3UBkwD1XZuYvj
 +JdJwgM7OxlPEsvQtAruU5uS4RJ+oCFz95VJk0AD0nfU+YsNFh3GVQHZdkbf1OqFtxsmgDdysdC
 tWhwaiGqu5d3yDj9Ik/S4qaB5cwgJhJCKbziJ8hSMb9fkrEQsAk1TPFiYBR8V0/Ju7kSYToS10R
 Qbi0+XW6AF650iL10tEXPcPts56CyqIlGfDtGmRR+U7s2tRjf+5I0wIf5VbilK81DMk8qJoHhXo
 5dS5tGHnbb0XRLvCT9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300081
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
> If we are mandating using the ./run wrapper when calling scripts we
> should also expose the source root to save scripts having to jump
> hoops to find it.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  meson.build | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

