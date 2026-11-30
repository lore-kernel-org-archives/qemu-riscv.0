Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F024E606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 20:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3Fq+byC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXotznIn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY87D-0003L3-Qk; Mon, 30 Nov 2026 15:36:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY86i-00035a-L4
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:36:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY86g-0005rP-JB
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:36:16 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQQkv3745178
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:36:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Lhatzqxa1Ie6lUcBmiyPVUvqy7oAkHWQ2DfORgdctwA=; b=K3Fq+byCyDLrdSu5
 Z+McUjot5OYRYsVFOGr7fk6QHxkDhNBwgaBmlwUuFA9Ui2i3kq3EmqdUh3HwJjSL
 ER+TERM+t91WHJr4X8EM6HJwN+H/uxQTAhtmtmmNh1oYAsBdaoOr8lBroJK6iVb2
 GBAN8cszb/zQ8VNkXZAVOJknSBQtbIqKbk3XQ3+iUJS5eXHiZ4XuavXwbGknDYYi
 V5BiA2nAsNxTZ1e0RcfIbtns3j6adjXzNVe2lBi4At1NKmPao65/APiz9+numFO+
 GleztnSBUBXYka3OcSqqAv/8jzuZy1kVDLCOofGNmMEeudBhZiCOunToG9Q/KqeN
 QqI54A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndtxsj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:36:06 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b59be340dbso2190430c88.1
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 12:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070966; x=1796675766; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lhatzqxa1Ie6lUcBmiyPVUvqy7oAkHWQ2DfORgdctwA=;
 b=BXotznInx6fZEL1VK7UWbztVMtG8QtVvx+SStBBNwJaKYDUZm6CTShWDO8ACj2VdQD
 X4K67SKsBogIsA5N6eLQizB+vxqRO17igK9CzG1mFrsp5Zxtckg5k1dpLCH89MOUA5Ub
 qd3QWdD8VRWPCgtTho/fam4V7q5XHYlvakoSZ9NobDX+2Lyl4GEZyJXZyA+5zpCzZRBl
 Aov0hxYdXuQ+CpD4V49zFpebZn079ufWAcrgQT8svPsF0l67A6MvI9sscYWIsgfcsyuJ
 sloOhHC2uL+sz0/jw6Ov2KUUt0M0YmcdPK9wbjRGGTpSDSobbNaAWBVRGU88e41qMrv8
 hFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070966; x=1796675766;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lhatzqxa1Ie6lUcBmiyPVUvqy7oAkHWQ2DfORgdctwA=;
 b=1fTh9ihPk4JhXCwgeDDplpDUZqRsSjgqX+B14ZXE5qmwSYINBmmu4Ln7v9xm8MAMfr
 fcdy3uRJueey47l6tJeUrBwbbOXUvsLXpWxk8e/WFb9Ie5HNUKpb+C/GAahJQPZoZHJG
 tTtrk9CzU3alO7Ay67fVG3pdgjPG4qFpGjIwlROvteDWqpP1rDB2LZyUYJVnmVXowHrI
 JERL2ZHOEmFbkp/VqMV/Th6WQ7/tm5yDPNQfoZl1CqdgNd16x+Nkl/9ZGVHIcTZ+Eawj
 s3Fm6svPIQ7a2mzRwQ6X9zR+zfoCiChcLz7D7k8nsXm3EnKyXuoCcc+L4ZqSqbBwZb+5
 rhnA==
X-Forwarded-Encrypted: i=1;
 AL+hErFrtUQ4NGL3jhhhmm4rhVsfkoZJSABx18U4iE3lDpGklvWBkbAGGL7QFzKmSOQHWUXnhVfKpuLRSCHO@nongnu.org
X-Gm-Message-State: APuU4Z+ePBw5373cmq3duEIyXGpml9PS1r6LMYkql7LCZ5f82NC6/9x1
 GszGwHQqlwXkSg5vdqTEu6xOBvwa7wkeFwJ3u+2C4QGbL0O7AOHtIh/dNUliX+7Ntg0N5FY0gek
 7vrkSid3VJklhFewPnCkxqGgcFKOz0FsWRUAzzVb/TvMVqEbKy76uDjLBuw==
X-Gm-Gg: AZFdTZdLf7nKhaZ4eqBd1Q5LKOuWEA9oLX0xulrcDDslxCsr2acBdd7qBIyQ5WZKA3E
 gTzN5uMx5zbbx5yLUaKoF0KN6qefrbMoIPDeYzCCUX/vEz67dwr3SO1dd+2jYZAJg255T2ZbHcS
 I8dNzRI+NLtg+VQ7NhNJWNwhBEHqs8FX6Fn5If+DW93fjv9mGSxkEROgRk0QEZtoka3TLipztXL
 AeFN3UtQN8Z+cvZ4u4HIty+9LUf1DeYGG2sKS2r2GhRW2ykvrKnItyP6jOagUU/R60sdujbVaSK
 JpzXBDmce/ZIHmPuRRouKmHMWbpUAaD9D6DiSC4JpFuTY6AGfydevwUkIj9euZXo5ht+OZqnT9k
 A4nbqviV5YhYhSHfFlwK9FDNhGSYNecctyGSfyUJV3GfiJ5NkueQ/ffku226mgkGCaNRiTiStOs
 ppVpMpc/AdDfSrmWjC6BbZm5qitCPbe204LzURiIItr6k=
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id
 a92af1059eb24-1b562a82cffmr28627317c88.2.1796070965671; 
 Mon, 30 Nov 2026 12:36:05 -0800 (PST)
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id
 a92af1059eb24-1b562a82cffmr28627280c88.2.1796070964986; 
 Mon, 30 Nov 2026 12:36:04 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm122574936c88.14.2026.11.30.12.36.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:36:04 -0800 (PST)
Message-ID: <14ce24e1-28f4-4869-ba69-a28e58ceda08@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:36:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] [soft|hard]float: tests and bug fix for #5203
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
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-1-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dde36 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=WGTZ0KO54iAoJXrCeoIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: Cb5buyo3jxNm3m8kIyAPzrTcxYOTXxoN
X-Proofpoint-ORIG-GUID: Cb5buyo3jxNm3m8kIyAPzrTcxYOTXxoN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfXxXLtxBzvGY4D
 7sPYZEKA5JKFzXRoHzcIHyhv0GUF5wO3u9xgyoPcqVMq8q8M5XaJG8y6V0LqRVosQfQeKS6Qfrh
 0cUNuvPeQM0XWcfeUsMMkaxow0jed4M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfX+zZq5rtkMNOw
 RXF8nHmWTvhK38Bq1UXbWdfUTs43wpVmLx0bhle2Sv3TfKPiSin34aIQap70muE4I08dByWPY+X
 oCqNBoUe8Ivw5+xym769+lerLzeyDghoXL5faPIkJnekOoJbTwUtnLXK/bBxHXavKkQF8Z8VpcZ
 CAheFXJUcZ45cLlIxxD9lxQ7JMoj2JjECSwM7QSjiuXYChGC5s5rvZW4GUtFCRAzfYfq91uOcmK
 eEIrsoisGB+Jn/iFZ7revYuoOMulXJXirw4xG0YkP8ZiskW6veqLEacfMGDJ3wNbhqxvVVAE8CG
 L40YvWoz7wpBdTtBqKESnk+MYXEgnmGVLTQo9xoyM6HdpHpKjpLPBI6CYrvCdnHbvTO2EJmpl8+
 /KOyv7Rvv+28o9kT7vu2M+sb00i6qiesXW3+dWyid+YtRMm+LuDO2zURcmjfQOCo4FViAjHorZA
 BmZnoHg7W3O/SlxL8tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300082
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We had a bug reported that fma fails on some platforms. I can't test
> the fix but I took the opportunity to extend the TCG test cases to
> cover a few more of the fma corner cases along with what is hopefully
> the fix.
> 

would that be a 11.2 candidate?

Regards,
Pierrick

