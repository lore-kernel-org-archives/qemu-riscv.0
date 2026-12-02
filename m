Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5419D606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 21:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz1iZWnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DveXKF8P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYrzo-0007P3-TK; Wed, 02 Dec 2026 16:36:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrzb-0007Ln-Mp
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:36:01 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrzY-0000wb-9G
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:35:58 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGuOI1854500
 for <qemu-riscv@nongnu.org>; Wed, 2 Dec 2026 21:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7ZKh7CfRp4Y/6EqicanHkUQF+KML7nH/Y+eZOjdPPSY=; b=Qz1iZWnp1Cafeuv3
 Cl8GPuvvM0q3LxscIsPuEXZfb/MZaAynruMyEBjBwB2sKGRqf4+0ZLnfID7jWe36
 mJEb8VZxN0HJWyMRcYOd6fjDYf6bEde5PZ5T+Vqp6wdInT07C8KN/GGsFr7hM5YC
 EJBMdlk3b77lrES+NR5W7jAs/NysJL9Y7zSBqfwnN7Wp9NYPI3CNYRjptoC6iOYG
 hasGlulIawEff0JtF8SDhRItEgWxrt9nSx3ksKwLuJqPYBNgMxJiKh2QRbcfDuaG
 A6a6VTO/uCJxBFafa8C9YbdIZsFNHXAuOX9opRPaqtipzuEChxEs4ZGvex9PUq7H
 almUEg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjtg86-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:35:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3854627c1c8so17585863eec.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 13:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247352; x=1796852152; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7ZKh7CfRp4Y/6EqicanHkUQF+KML7nH/Y+eZOjdPPSY=;
 b=DveXKF8Pd5/86Rch5S1pR7khxOZ8DLpjiea0kXX4OHO0s/qX0jq1dY+i99nSJh9Dsl
 lhSThlaB6Sxbs6Td4i5KxXyfkyHd6vcD94r1LFN3Z8iSmRx4PbnV+ZEoSc439zxh6Jq7
 kJToIfv3/ZJ4bFJ/eqkmwdveTM5MjNrMGtV0Ayo5j3X+Ozco/By/BqU4nrmSPD+cPnbB
 +j0pIy4lK3bcs/CZDq61Ynz7P87C/3w8iycHM+9NKleGof3fNx1CKD3J53g1JIyx3Fv9
 RkUYIArPUFnfANW41Rv0TK9ngs2SMYhyY/uWEIvPdzeDlnbQD4evDdobnsKaI2hs8GiF
 rlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247352; x=1796852152;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ZKh7CfRp4Y/6EqicanHkUQF+KML7nH/Y+eZOjdPPSY=;
 b=L07odj5XQPd9ziD0ruU1dcR8Dn6EOkyd9++nXO+U5Gzv1yG0a06U63moDV8D5McIbT
 OOHORC6KzoTtQ1rlCAVyeNkGEzn1RluUOaw8TSauW+BUUnszIhPIXFu0yagipmGtXohh
 u/briWynx/8hRbfXsHLjcbTRlHeqwT+PYRTH6ZkWfP5tQQezAxEW++W4EV/g+yupAFsd
 4QyqLcmGTZIDKBOm6/wqTtJKztt2j1TlS1PgcQzswYfBHYDjUYgMQehtb75x2G17pPw1
 KEttZqQ9q47/qUpeUTdenrJs++AZZM4t5ZpOHdgH2CULIdrkfbKF/kirXkZOfdHr/o4K
 8OPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgC+dx8mgS9MOKkWQaJp9kKn0qvIBjUshlbsyrD+yu7Ct9gEmE3xJ/4vncGJrYy6JeLI5UaV+oUlwL@nongnu.org
X-Gm-Message-State: APuU4Z85EL/MiYn68My8zpw+Jtu4K5YPGCVUzENQPqWU6T4XlWIRxhv1
 gOAuiGY6JwKTdW4I/IXcPS/ubwke2hG1VzFBgNCvbFmTmWS9zBmEeYe5ZTgYDP3IVfQeRk4dPJ1
 IA3t6DAOh3HxIXs+F9foaiNSARU/o26Fs3SSWd9dRY9pgFqwTbLOgScfdggZaIos8hw==
X-Gm-Gg: AZFdTZdnhkNPTMjfpdJLPNTbf5dbMkuS2lpazCubaffkjcmFbzYmwGQwYy2a6zASZix
 dtwOAAKYJS74Te44jCpUSnas1bmMjEsHY3y0q1aStGrjuc791vbPg2YVrYM7ZNeypzUmZxIEBV9
 fi7TvSH0bxVJqnvYoFV2hlG7ykYOka+YXaobQ+edkEIuFMdtj4N5Wd6QyZy96kHyRUAoWaxy6KO
 +MQ9sggamL6A7xY3WM7JJeS9eN7e7XT1DnL6YDp9QHPJ5lCULS/ZmEfk1yyVcBa1A6b8BVbZjCB
 /4870Jz52c2pnBNHkFKDMR62n/a1boJUv1rXZ1wXJFnsibLTfh62LOehJQ2Vq5pGZXIqP+yGG/g
 3mwjWOnq+7Aa3HsiFPQqvYyKO9h7WTdIQiGwA+7ACVyDuJ3gdbqR4kJr+B0k0Skt+F2m3xLQUZS
 viOP/rzmPCvCVA5npAB4UACCFfE4gFWmA6cn3JXzD8Tw==
X-Received: by 2002:a05:7301:5f14:b0:387:428e:611e with SMTP id
 5a478bee46e88-387428e6718mr166017eec.23.1796247351580; 
 Wed, 02 Dec 2026 13:35:51 -0800 (PST)
X-Received: by 2002:a05:7301:5f14:b0:387:428e:611e with SMTP id
 5a478bee46e88-387428e6718mr165981eec.23.1796247351081; 
 Wed, 02 Dec 2026 13:35:51 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm133953312eec.26.2026.12.02.13.35.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:35:50 -0800 (PST)
Message-ID: <c1115f4f-abe3-4283-80f3-96d0f1198e93@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:35:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org,
 Gary Zancanelli <quic_gzancane@quicinc.com>, Jay Chang
 <jay.chang@sifive.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Gary Zancanelli <gzancane@qti.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 42oiE8hEv8YTyiOLtrSaooyvESOp7wAG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfXwyIjgK/GBHuD
 94bsKIJe1TQJlprognXZgEJoVubNBZ6qMpn2CPhJznfi19Ss5auYHl7SU4yQARxa4D3pLZE1SOU
 EoRCxW8yeIsKbon5bqm1BtMslYt7/EU=
X-Proofpoint-GUID: 42oiE8hEv8YTyiOLtrSaooyvESOp7wAG
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b108f38 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=aWiw1l-37fvUq-CG5XgA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX7Vt0dE2vWmxl
 2YOvmSWJ+LcxmY0H2zHfDrkxQhNM0dE6c2GmwydMWEaVJpoWZGqna9YtqzyKOHWeQmjUofiHTKH
 NUObBIEZHj0D+Wt/5M3g1yvVZJmFCq8l0exv87XJ1iiXZAX2FJUeJEwb/oq5wm2eqxdhdgI0BbX
 yiwKirhN7TBm23BFOuWSV3xnD+FU8fC5jLdV0MjUoZEzdscIv2fN9PWey+TDX3SGNaT/C+NkSe5
 hQzf1EJiK1YuE8yyxDFAfieoamtn7ewH8W/Cx1xv2J+AQEBtTqdb2dr3ekZR/CKcYaz5ezLZwZ1
 o3JlkrTyHP4X2+HtWlcEP7VkIZPnKqRq9sqNcbH8PDTUgDuay467z6rqSfjl04nPtMQBvqItdi4
 qyNwKJSRDOR+A6cIg0ccmL908yW0lSJbS43GYb/nrlMwHuR/xjwcaMUbkzor5DMA+jfoFYOXbWl
 sQN2SN3mve9Lsbg8IrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020086
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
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
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 1:33 PM, Pierrick Bouvier wrote:
> From: Gary Zancanelli <quic_gzancane@quicinc.com>
> 
> See https://www.sifive.com/cores/automotive-s7-ad for more details.
> 
> We are using this cpu internally at Qualcomm. After a conversation with
> SiFive folks, we publish this in case it might interest upstream.
> 
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  target/riscv/cpu-qom.h |  1 +
>  target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>  2 files changed, 25 insertions(+)
> 

v2
--

- Add Gary's SoB
- Add link to sifive website in commit description

Regards,
Pierrick

