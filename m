Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8E3606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 05:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=CibJ91xu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbX1x-0004uW-G8; Thu, 10 Dec 2026 00:49:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX1u-0004tz-5L
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 00:49:22 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbX1r-0001zr-Cr
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 00:49:21 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oxVh6V7/tW3lgjRlzGc5Y/cPNsqyLD2R7lvG9JvllKP3sjdKWrQelHsJpD230MimtaACsnFh0wn8K7erUVHfDGK+/yXJDE9q+0kZPu3uJN3iLmnWrdjbn/e/HXTY4KE4DN2Eg8+JFPjDXa3yoa9JPo2HKEDbLLzn5seqO4LKSU189ytIHAh/H+hBihqL0cssWzaiONR0pBiLoKGoGebnspFtVPxRrD1lmqVkqH/xYMIJ7GEyhs4TeOgG4shElm8qJVmUWXBe7enkeVykyxaC1i9gUV0Sf2St5q9h5UgvJixsJNQMiEWf8bzOoJogNm6hHCV7lG6X601PhyXqhaQ2lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=seBoXrCCmKCsQoZkVjxCJ1TM88jHUR+3aL9cGtkWc0Y=;
 b=Ibm0wFfHjQpMV1Tm+95O7wvfC7acblSWlZxA/tDy+PWAr1b4GDWSITRiYskvw1p14Qm+Y3yHIGkCX+0F4NlwmmIHio+lfn8mIB3wtzY9oJffwK2aMS5DkqiaNYeDpHnWWa5BvpDDybgBlLx/u1J0vS2cIb3dggtrAAkLfaw/bvCGCG/ruepqespJWYwn7QMJbIgECNskVrR7cjNyXmafqFQ3wvHd86fbVPK+HfI0ETpWaadp2C8DCm2ORVL7RBze5p6bbVMwPx4TLtHjV23LMF4U1WDxSokalnKs90Uwt0ctpw6gplupUSplWuWVXF5SG2GIaq/qPMkPDdxTBUDeiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=seBoXrCCmKCsQoZkVjxCJ1TM88jHUR+3aL9cGtkWc0Y=;
 b=CibJ91xuvajLbEoJJb+8EKAGBhS0Pq8PquHpf2kgDLk9Nz46d8SrClPoxxjFiPfuQlDjfKd5k8zwWHlda2QKcW+gki5diCGx3eBD0eaQasB6GsErj63YujT5Si9ytUkg0muN+e5khoEVNS3BD4cE9qMH3rrZ3qkr2wkGlw772VkQTuVK1KYol2yBwrZU2Zpe+RY9anO57HDtquABHZTbWiotDeqTLh7q94w8ftvQqtXmcXbyZ+rXrRQuf79CW63WuFf9/vly//XtyFs2+xr05q9ulOLnd2SK4ny8nphjh6QZZUZWWabwAIpQ/oe9rK9xlA9m0bJUZkO0k7UycPSpBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SEYPR02MB7836.apcprd02.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 05:49:10 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:49:10 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Alistair <alistair@alistair23.me>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: QEMU RISC-V Community Call
Date: Thu, 10 Dec 2026 13:48:53 +0800
Message-ID: <20261210054854.68042-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aeaf5af7172fd6ff7bdb322dae0702fd651ae77f.camel@alistair23.me>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P223CA0010.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::20) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SEYPR02MB7836:EE_
X-MS-PublicTrafficType: Email
client-request-id: fa84d100-97d9-4a78-b694-e9f54d1b17ae
request-id: 3e73acb4-cbdf-4c64-95ff-08df56814fc9
X-MS-Office365-Filtering-Correlation-Id: 3e73acb4-cbdf-4c64-95ff-08df56814fc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: sifflT9R366DpD8UbHJyR7Q6fQgSq57Sdy90lPshHLFV+3CeYBZT9bIb3KA6eatiu69SJdDnHYlpkYtYgE6a11bvmNDSVU1tuugDFGOsT69F1RVFTOfDWuQd0ccmjNWgzuTqlVV2PkqRTfRCnmZwFmEWavoHLi+UCM0xLsHSMwB83oG/qQ6bduTTnEYKHbeYP+wD4Nw9PANG84k8Kb9QcUZOXhh4mOhrx7EjyVzuqAZfPkB37Rt21UpoO14tfSCM82NEAh66OiHCfNcio61jEjmNva260gSe13N5HQ1Ivx5oggTcFbFu7dzR3YP/H43j4l5L90mc4KdpRxUUIPYBZEhbCVhymdMnva0BHvcv9NMNWaTZ3QfrNVKblUuk9asgqrIuNg+n1yLwXmyn03+nnXiqFyMtHUB+yXiL89hTdE66HPnRcbvaXLr+9L9bPy3o3/F+VjN5mAS7w6lWkdOz9ooNllOPEFT34L7VFXOsUtv2iEems71ErMkt/jc6hFpbZmMSwHkBjzR1Bdb4RE+yRu6+9WWUkWv1EHFHqrmrjctWyIl3hOrHuQW8TyRN4z0Ev4BxgQKoINvXABkRXHLl+7dDu9DadKReGlCwBsmeR8RaQu/4HJj1ekFZTWDI+oJeODIQOsaZIE/t1x3+7rZEo77FCbjdw1303MgT6G68GlI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8QnjqybjvqbOj7j+xVZL1qsfydEi2hr28nD06OmL7tRrlwss7Lt9IBwnfaws?=
 =?us-ascii?Q?Dew5VrQIeSnwY7eWe1TLY4fooEbq+qwHM3LsVie64wUnR/JNtMBwkez65rEz?=
 =?us-ascii?Q?a8cq9GU3qiUqGRxns2BJoTVytnv+1PVu5ZTfYD6Xg5pQAOWZmsU0i8k44NkT?=
 =?us-ascii?Q?Mbx3KGcM2xO9i175PaD/mqfRrWAScIW0gV7HIrcW1RdHJoV9pSgG5rAiveMe?=
 =?us-ascii?Q?a4XlOTGo2y+O2Uz8frH2iiWJ8VFSojOTkPXLizzmyOa19/6wIKHc7LeHu79q?=
 =?us-ascii?Q?uXLuAxErB7mVClTmQ+aFd+KM6GJXDfddWSjvlh1k5vfG6RC2WkvGnMTYHkeA?=
 =?us-ascii?Q?E4yGIQTgbhZRvpPXcSdufrHN/IyE1URHn+HVlZAKmLRnAvFriYtGM42qpjvE?=
 =?us-ascii?Q?zDOa0PI/7e2l4K6kAv86DWTJG7N/hpcRiFQZ00OpXJ+BnKr7oBSd2yEkzk9o?=
 =?us-ascii?Q?ZAq959s/GlQYSrezvK+Z3TUR4bChCuz57ZOvdZOWJTsibnrCXN1BqVnR0kGL?=
 =?us-ascii?Q?e4l0hwsXPHGXB7RggYHXZhDC8fZtVf0cl9Gw8nqJ30e9LgddXPo2TaxdHnyH?=
 =?us-ascii?Q?wVEVmFeDn7oHB3dGWwnYm1/U7NGLW0jt3iLi2NiZSigKsCGcs3Hz1LhrYBZV?=
 =?us-ascii?Q?65nmAQr0Wzxxd4ewL9O57M1Xn3RUW992F7MWWVBsNuDzyps1Dt8klfjTVkhu?=
 =?us-ascii?Q?XKarTs7Bh2dEP53TsS0rRDTWu+gv8zzB30pnEVlhEn8txZsY9UNzCldBTZAB?=
 =?us-ascii?Q?hg2MpH27tVKh9wWG7aMpqJ6hCSkI87v+yeHuTyXWxWBeULwo6k2DEO7rgtSH?=
 =?us-ascii?Q?svcVnLiBme4sSCqQP/Fomc+HWA8A8Wflf7nCCYXjXrD41esvi9NvpFdnqyZu?=
 =?us-ascii?Q?idgM6F0VQigraK9bsy04Y0hIShMLyh320sQecjeIunNrd6J3nf/EjJHzUbIT?=
 =?us-ascii?Q?wE7AI4+8sNwb0U1cJquUbXdy8MlUWwH1KiW1hF1ReRRNzaplBTpMEOwzbrCe?=
 =?us-ascii?Q?hoLSN2JSxnglzWkJWsiGLWBrTLJM/zlECJ9dvhuZR3cVtu2CYoTSN7SjnCIa?=
 =?us-ascii?Q?dzUaotQ+DSSNyWVhtR9I/CuPcM2EHyxyeAHJsvkJTrREHDdb14UYPyr52cQG?=
 =?us-ascii?Q?8Hu9ZcT1K+M6YO9pIOw2AzcW9APpr5kKPE2fnysOtXECs9wlaWOQcjFVN/Vz?=
 =?us-ascii?Q?U61lD3ZYFep6IaN3jawrVBpHxbSZ265qwdYl/Xua+97xbvbxVK23+3Do4MrY?=
 =?us-ascii?Q?DbZXz93HOpR5/xhSf4/fVKi/y3KNiFDuCITT2agtUpiJKVzEPzzK5BUSH1TH?=
 =?us-ascii?Q?rvJVyzBv4DmdCiLIsjsjfXRQHU3NZX9CS6Cklfm82y58XW2LImB3FnjKu9C7?=
 =?us-ascii?Q?l+xYiLwbO4dsd8J7MqZw1kkrpQuZ0vofARPnOZc4FnzjaC5USq7gLF1nAETK?=
 =?us-ascii?Q?6pLzW83Nkyyz5dNA4D4YImUAcVjItrWBi/GJYCMewME494yj7BxNpht7piZj?=
 =?us-ascii?Q?qvB9Yky2sIzHPvLeKru32aD6C17uvp5fnUIVItcZkc/pOIjiyx/ER/AbOMFO?=
 =?us-ascii?Q?2ZrDb05ZJqbTxZ6gcaHsQLJMggA3bVsmb2BV2kWxM5qmCKsOPS56RN2mHLOH?=
 =?us-ascii?Q?lwzOFj6wOKoFGgxW9fVJ/wPHYQfGxUoFE6GCmFdLd+o/9xxaeZGMLE7sM9VV?=
 =?us-ascii?Q?udbxSKFavzxas+CoKXg3ION6xUqzZwNIQ5Qjjd4US6i8bWF5nISNpvTj3D3W?=
 =?us-ascii?Q?36ZYf6CDt0mSQOczza1ZY/mT2XSedPc=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e73acb4-cbdf-4c64-95ff-08df56814fc9
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:49:10.2112 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QWyvqQogBMPugySLnC4ynDGx9BC1faYrRn0kBBDAYltbqRF1qOys9oRpgr4MKFVUkzaY0XeO2oqSwP5gVGAyrqg+SAUfWjopsxG+RDT7WNk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB7836
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=chao.liu@processmission.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:23:11 +1000 Alistair <alistair@alistair23.me> wrote:

> Hey,
> 
> Just a reminder that the RISC-V community call is on Tuesday.
> 
> Let me know if anyone has anything they want to discuss
Could you send me the meeting link again? I'd like to add it to
my calendar. thx :)


Regards,
Chao
> 
> Alistair
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

