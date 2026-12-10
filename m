Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6656606A329
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 20:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hs3tfPOI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8UzAdPk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbkZB-0006Dj-CV; Thu, 10 Dec 2026 15:16:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkZ5-0006DJ-JR
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 15:16:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkZ0-0005Jf-3p
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 15:16:29 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAJk1oN1778144
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 20:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KBm+ywuuRi4Gx939rabU7c891mDepjNUZQkIIC1Qu8w=; b=Hs3tfPOIBQ+T5cYr
 EYMjnEVj/iE4/sI9b3iqhmkndYOmKFbu8/xdp8NI1gd2rc8Cgv05dsKGcrr/Dn1r
 QPu77rK1ZW8TworOR64npVApl525ZfwnS0IiUwIGQgo0hIGeGZod8FocxClxgblA
 u1whQXohdl6l62fb885K4J773ZbEdOdgPuqvSGH6Z0oIMdqopidyD6K3YZLagqNG
 FBUrRNBO1khA8V7gevbm0qWiQaoztWgZxrTeEtLiF1qv+SUokInsrXD5SOCW5C03
 r9obQz3P8UzOC5mIUNInwU3jMEM1ZYyF1K7DyrumbqFWXYa6OZwTUqx1tdJo9vFd
 vpV0eg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd85pu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 20:16:22 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so151807c88.0
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 12:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796933781; x=1797538581; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KBm+ywuuRi4Gx939rabU7c891mDepjNUZQkIIC1Qu8w=;
 b=f8UzAdPk/zXwo+sEUAprYGCp/752lT7oEpnXUgXr6J0alH8rtQWMAnkNO7Fiz4peuv
 7yPddLRFYh6tABakKs1TsDImwOyu2RjHwxgL4rk0ytWLZFV7StqP5t2gsmbQmpkV9/TN
 ogKztdbBhghy+CSXTcw1Sn7RkwGVsYzumMmz4tsVRGMssPRJmWTpgExq6FPiFWGVFc4L
 RaHIJxth4JRoy6lp3RSDsqTQavvCkAMnzmZ2CXbPEk48/HeVYdCNuaNZ9nORUMdsbiVc
 m45oAaH1o03RaP7RtumdpfG/bfy31T6oUB+OzKXky2uChidK3/3R6KVz/dCrcfd/uP01
 by5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933781; x=1797538581;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KBm+ywuuRi4Gx939rabU7c891mDepjNUZQkIIC1Qu8w=;
 b=aTeqp+Tn5741GD2NdCbOKingZH5w9OIdkXGS3OudqZSTFvELdWNkkK01oetsneHzrm
 oBJr3QktCJul8ZjenlLocNrUFsA3LI9EF0Pd7Y8UQ5k+HvKuouCZoM4itQEEXSRE5QGA
 L+VhbisVf93R48vrgDeEAbNBAibjhZ+puc452v2DB+K2GdrCQRvqY0Wo4TUZsidW7BB/
 wWCAASV8AjnbLafMyTs7mCuPHUVFK+ADFW4ZD4n2PUqzwm4uBZMm943cXRoc/cSrQ8qz
 qeZ2Gb1tSe/0QNiP5xFgzrfKlRXhuiyoS/MQV+IVBrOpY7K71uTlN6YApIMW82EX7Uhw
 HgfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEmOxFGobjzgzTISWTNMOAb9t7X9hunZuNs9iXOdH6N23iMyLZ58DjRmYMsKPlZ1kniYu2FDRDunwys@nongnu.org
X-Gm-Message-State: APuU4Z9c7tLDpdEdyPwugWI4VajLqhlNBRsOBp/IncYvQtqHCGHtxa8X
 JVBkxxg6uaAzBVR3x2gKhrqwDOYYj5A04ssiwtTNyhNCXo2vqdnVO9fB1B+TiKTX2BkbvcwtQG5
 zIHFUteDrnzp1XTMGUlbkEyDgWDl8Vq2AF8jGGeRgK1Esjfre6Jlr13HLkA==
X-Gm-Gg: AZFdTZc14QF6VPatM7dT4ayZ8V1Y7j+ObKDyCuc2tIBiFJrBOCo6gCDj1lmmACKsCzO
 fQnkRRaD2CnoU2q2bNBlVs1IIXyphFZVCXJaaIDK4D6+YKNDUpEk7EHkYaV+p/TKrBVx73xqeJO
 724KUHRcAInC8srtUMsfmMUiQ15l9HftKdIL/RePbC6JkfcT3Yrvx6H0lqUnFJn/y0XjOW0dXll
 x1b/M4LgJ7ynAuZu25Cqk1f+yfQ+ttbA/54j6qvotjCpxhbpAlX7H2SIC20eX+HLTQSdWXBHPrV
 nc30OfO1dRUiZhzAHxLZPqKkJK8e8kFtnR6RKH9S4uitihlpy03m3gMaRiMQ0htn53BdTdkSQrN
 5CJenHWdJh0sYeCMZhXI5LeJjOdM4QwhvpydL8UGKo8fLq00kPGDvJfZIvj3zdQ5VHegPS7X8KA
 /4k35LYDEQimxVnXn9k4lC9t9pXVoScuYE5JcrFjxWMWk=
X-Received: by 2002:a05:701b:4194:20b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b614dd89e0mr601815c88.17.1796933781164; 
 Thu, 10 Dec 2026 12:16:21 -0800 (PST)
X-Received: by 2002:a05:701b:4194:20b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b614dd89e0mr601786c88.17.1796933780518; 
 Thu, 10 Dec 2026 12:16:20 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b615777ab3sm760602c88.15.2026.12.10.12.16.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 12:16:20 -0800 (PST)
Message-ID: <f20bcb06-4dd3-4684-8189-51f2cf79142e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:16:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>
References: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6xOHAENHCbasOb-yhfDpE5yZejdxqkjn
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b0896 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=KhqUSGDuAMp8WV558RkA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: 6xOHAENHCbasOb-yhfDpE5yZejdxqkjn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4MCBTYWx0ZWRfXzCJJsMOZ0a57
 9EUPJpQQEUtK0Y62Me0Ex9/vuV3FQHVVlU1BUQPXcLeQJuIk1WCjOxZ/KpCHQEL2mlGg2VLoilj
 VJGtJniWGMxg/z1hobMiwtstGbG2lT4Q16/XkRfT+7bwgKIaeOaC/dt5zco3s6+VwexdQb5yEpx
 EDaTzb+S6fUMNKkiiCN6vw/rSEQXN2XOZSPrzfvcYAOzP3BtybzYPL7RxZiNng9dKTvEDIsLZPQ
 ztbekyNkYeFTc/V66DrxYUHJRk8LaIra07deZNxts+TuBT9Erhr0bWoA7V/6NWRzpNz7U8FrhCp
 2NS/ayCasY/sztLCC0KmEFnFk2PH0rd2Q9HxSA2ngTvr8pcwFLrlyvQtxZSM/3lLsw0mPT2VxPn
 8jCsxDVJ7nSVrj2XTLJDFr5HCOfhYS5sWhgh0njEI4pkBpKi+wZlG9VE6yYs1tJiyx+g8eTMV6t
 ps4bNQevIxKC/wEEdcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4MCBTYWx0ZWRfX/cXzZx7TGYqr
 Ul5HXgk10dFTsuBjT1hQSvb9t4ANSnUUmsXEnHXDJtyXlDZGCnboVfebvfU7MLe6PGYhT/HXsm+
 y8iWrKND5z4p+GS2Wx6hrASb+4OS6cs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100080
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

On 12/7/2026 8:34 AM, Pierrick Bouvier wrote:
> Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
> testing, ship a libc targeting RVA23. Tests statically linked against
> it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
> some of the RVA23 extensions.
> 
> Use the rva23u64 cpu instead.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  tests/tcg/riscv64/meson.build | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

This was merged into master (848d75adaeb03c8b1e158d52435810f91f6d301d).

Regards,
Pierrick

