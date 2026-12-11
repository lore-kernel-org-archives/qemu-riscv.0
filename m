Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D895A606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 02:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=wdoxksrK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eJTGsNbJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbqm7-0006er-2x; Thu, 10 Dec 2026 21:54:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbqm3-0006eN-5O
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 21:54:19 -0500
Received: from fhigh-a2-smtp.messagingengine.com ([103.168.172.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbqm1-0003VQ-5B
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 21:54:18 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 41EF214001E4
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 21:54:16 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
 by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 21:54:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796957656; x=1797044056; bh=i/v+Pv4CaAxvGw/IQh2j5DFM/7R6mtdg
 APtaFEIYPCw=; b=wdoxksrKT3UxvnNED/j8HfCWJb0ljxOVOEkjGoUbjNCgqxoM
 lGUKNdJKca93APZ8dsz1Hqp52NJ8WK0DFIVcKHL9EnUWJah6H5s6EN1UH93dx75R
 UBbffLGHTmkG+TU7O2/UY37ZEH8hG5GQYCCRtBQPOc+02Hs4iRkyEHGCW7AN9w+O
 M/8iIjBb1PBj4U+Gr1wGx4v8NwwYm5L2xzYDCT+gTK6WnPvOX5pu6aLptfxkVLqt
 7Hnt7STu2r0SS8r3KUtEaskT7ugvZLnZUpuLUK6DOCCaEQdVSauhq3QVe6ly+TBk
 WBZkRHxEUJ2KnbWEBq/9Vojj7zHPZZ7ZUDo5cQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796957656; x=
 1797044056; bh=i/v+Pv4CaAxvGw/IQh2j5DFM/7R6mtdgAPtaFEIYPCw=; b=e
 JTGsNbJi/suGxFs0aL/Pvm1PSth7mEKUs5LizI3hELmGre3cSSAn88AVwQCfclCI
 DWcmjAbAOkMILxJCcX/aEXaXgeh0FSBQT+BFnwxEtho+HQczumXua6yFhfjY4U7p
 92gIb1+jmupHxfwes2uvAFSawJYn3mogwg3QKjvcWQKuZYGOOvEV2Y+bq/E38fuc
 Vb+e0eHEOI5JiJwTkUgpz48UggklYxwh0Yu7dpNB40l7vJrsNrwzNQbn5ua0iJzs
 DnYUi6vK0esNNCm0VKmrEwgirh8T+Yt0pCqBksYP1dw+EUw1ywtWgb8tF7eu2vlO
 vPY0exZOEHbstaPcEINDA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796957656; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtcmlzY3ZAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:uTqgUR3pKoiHfe2QE8tNE5nw61SGoG1XpRcoVur1fgtnGat
 MIDt4fXuSS0uz8KmoEiiG892+GzmIPk2kdX2qXirhbhkXvEEqlw5bint8+hnD6J2
 2yKerWSPG4EYHFSfdknikET5fsOxSeJqodJ9Qf+mCovcx+dWT/KpsEnFV/v84sWu
 dJhmZa8XetN/xSxsgHJVog89hznC0wAyul29nvvBKMeN7ThsUOTbHLubuwQI5atA
 DQy4145awFo0yqNnmkO2wo/ca/ou+rdwYJWqVWg2Xxfk8PuR4NhErUFsGgSNPg80
 TADgKi8Iou4Ml/eUEXqGEtHIgsk7Z1RADWajgoQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:t5Ok9zHFqwE3CUZmWy5HNgz51t+Pfy5/x6LRq5ai/rA=:e+KcL9ABVgKtg1614dZFkU5fGoGcRWKQavcCUilrGWc=;
X-ME-Sender: <xms:12UbaxpWlcUAPvAaEVjf0ph8fE2qY0mGIKR_obI3RpOrtOXJVd7SDg>
 <xme:12Uba-fYdxPevKfcts72f8F_Y0DXBohHMYQjOnDX3q1-605YWA4jI3HjpyTaS0AJc
 b5vLAdiATKReHf85DdXo3mHdXgDzXYrglOUE7XIHeqL5CGQCdMaHACc>
X-ME-Proxy-Cause: dmFkZTGVgGvTUvRBZHZjUIMICtbZ21KFe0pp6R2JqM4wURSA1VynaIYRFA/swmkKanSS6d
 j+MVqYbNPfjGd7xXhMNpMvBEmh0neVGTrV298IqfpzDwhmIaBhl22J4RYk6QgcjKk09AZW
 Xh77koEA6CXnDX4Xdp0N83FqgqHGWdR/lMeD0iZp0MjS4qiNurslLdVybB5I3FRAALXqMT
 GX5K3xiaD+JuhB5BFUIjTVe1Sx1ZmKWLj+fnnDcXLXubiIR3ixIDJ8v8hkCFa9GtchT8lm
 7ZE38r3ZLPbOZm3ZoDwglVaKQa+whAvb+8f/cTNpaxvqUNhX9zbOBUH3ZLA+T3Bz2TxiaW
 izohEAAnSec/MYr/36gGol+NaWnEbfza03zSQezi47iUHJLBSMo1Anls4xZqOuI3uzYu9F
 XN7idHUvajCiMRk+LAECwHSk+sIy8oGLKWNA+eH/xIp41LLjec6X2PE7lRLC/glVGLQSv1
 5/cpmpPzN6XLdvHAkH41M5Vku/Ki7Yam6nTGS1DM0N+w1lvX0TnWi+1IJo+ZrdfIybA9k1
 MxNOwHANofUdd+Rzk5OTZrNrt07MiyTxbNxxKMXD6kIRBY2ekgjuBzhUDvuplqkJkh75Ym
 s+3ivubnRYuhDdfb0vBogkaOG7FizCsg63xb7YY5eI4eqdTTPATtahorfNCA
X-ME-Proxy: <xmx:12Uba_QnScYoH3lIZD-6xFQ-xt_KUY-dKcorzq08Bfo9GC2X7Xm7lw>
 <xmx:12Uba62aSOYf1GKEjleIHSN8LSw__xvpZxwTU8BRrFvpLy81THT_8g>
 <xmx:12Uba0ulN1kvEaRy3jkvRnwGO0O6TMJ86igtxocd2Nh7L6I8JQr9aQ>
 <xmx:12Ubawi-v_TU-iqC6Vilfz3hiL6ZVmLHjEabCqwgg6ZPsyj0vLIMBg>
 <xmx:2GUba1ZPaSz5xM-J4K9qHazftyOaNXoKeEBVvqERJ9eNMXa4TMKmRiLh>
Feedback-ID: ifd214418:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
 id A62052400098; Thu, 10 Dec 2026 21:54:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AWG1NXgBXH4Z
Date: Fri, 11 Dec 2026 12:53:55 +1000
From: Alistair <alistair@alistair23.me>
To: "Chao Liu" <chao.liu@processmission.com>
Cc: qemu-riscv@nongnu.org, "Alistair Francis" <alistair.francis@wdc.com>,
 "Weiwei Li" <liwei1518@gmail.com>,
 "Liu Zhiwei" <zhiwei_liu@linux.alibaba.com>,
 "Daniel Henrique Barboza" <daniel.barboza@oss.qualcomm.com>,
 "Palmer Dabbelt" <palmer@dabbelt.com>
Message-Id: <c056c4aa-499a-4944-9009-13302b911271@app.fastmail.com>
In-Reply-To: <20261210054854.68042-1-chao.liu@processmission.com>
References: <20261210054854.68042-1-chao.liu@processmission.com>
Subject: Re: QEMU RISC-V Community Call
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=103.168.172.153;
 envelope-from=alistair@alistair23.me; helo=fhigh-a2-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, at 3:48 PM, Chao Liu wrote:
> On Thu, 10 Dec 2026 14:23:11 +1000 Alistair <alistair@alistair23.me> wrote:
> 
> > Hey,
> > 
> > Just a reminder that the RISC-V community call is on Tuesday.
> > 
> > Let me know if anyone has anything they want to discuss
> Could you send me the meeting link again? I'd like to add it to
> my calendar. thx :)

Palmer needs to do that, he is somehow the one who created the
calendar event that everyone is using

Alistair

> 
> 
> Regards,
> Chao
> > 
> > Alistair
> > 
> > 
> 
> Sent using hkml (https://github.com/sjp38/hackermail)
> 

