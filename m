Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A67A606A33D
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Ho+YN6l0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg9j8-0008DI-5t; Tue, 22 Dec 2026 18:57:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ik-00086e-Np
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:43 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-0002gn-K2
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:42 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b90d6e5074so12914527b3.3
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 15:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983795; x=1798588595; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oZlK5Gy6hyRo9bs5SWDfW2cqiqmiDI0oZ8L44ZWLg3Y=;
 b=Ho+YN6l0X9zCLEEHKJh2j3CvKZlAlZltmWImd1PK70EgICwMNHTe+ybuy1eAsUMw1h
 7Uq9lRDbcG/S145tnE8CUmZX8KLSqC2T9rD6gvJ5tZR6TgyG6TYyZdwzcPLIveLaZ510
 FhQng0L70P9kgP4RJsuGVBcKmHo1IAL46g5dx+XMwyF1wDu1ypG7jTsEmf9UDKCwU8bO
 bSxK2tI09MS0Evs2pAsHePPIspHNjjZafJFlF1n2GqhQccutid74f/lWcAR57vdME19a
 /a29KDc77IcwMMcnk/MeA5HVPOoFO0xS+mbq5nMIgEHZyDqmMECGtvF+ob5FYfCdEGgZ
 lUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983795; x=1798588595;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oZlK5Gy6hyRo9bs5SWDfW2cqiqmiDI0oZ8L44ZWLg3Y=;
 b=X+cpFIJs7iRouCsKLdtf8G1P2Kcss7jk4zj1yVrCt+aB1yZkC+SZuTEuB/hpos3/cs
 1HKwUgtdX5krK/rE1oqcmElqc/OlytGDSkJGdfeU7EqG7r6BZwlHHckoEDBDOVKGTtKk
 sPzSCrICanxOntRLIQhcOUCXYZINml8Au76+z5XAUKc+Yf+iZlDE8hoQy+8WN8tc2Urs
 mtiThsenv6bLI8L5geXHTxg0B6f711H+FhQgC4yuuVR8YLhq6yFQLzxIf9ZtXNgoX0qe
 gi9nEgayETy9zdKg8cEfSPaCD13JnyFdmWQotKTSVdLRXhBF7j8jSt1mF0XuSgyk2WJD
 hxqA==
X-Forwarded-Encrypted: i=1;
 AL+hErHN/Nvrx9VBkxbK1WLfLsn9zho/j2WRwv8i/izFp/lS7BCrZro0Zw5mVfpGwd8oRvANiETXHFy37WKH@nongnu.org
X-Gm-Message-State: AB4q+uG7Qz6x7xeLAdkCQQlCMfLqlr9/nfeZWjOUg5UZmvpaRNH3UmSl
 zcIAB5XhdCek7hmrjH9VOtp5k2ubCU+ZRhGt98gnIhSxP8TtoOkPYHn1uLTDScaZgCAbim2BSrP
 ZfqXU5fk=
X-Gm-Gg: AZFdTZcbe0VlZ99pai41Pu+ccq9sskFs1jVRo3deH+89VGiKwxqk7WPYmJ44/zqNHzH
 HCWPnV+RcdU2MIqMA35EQumaEJ6VqdxORQwMrF00F9b/ArvqHe5d5cFyIDVuRFO0WGwlynCEm51
 GqcNSFHl5ROR14tE+rOEQaGEHEDVEWShRakUskl5Y7ORRnnHa6hquaIANT4CmyBP6CZDo+w0Uqf
 it/6PFU09H3P/74gAxDWY1yFGpXy8fR9Llz2ukt+HiTN+cErwcZSgYF11QC6HINZaoBVb9lNrbL
 oTBvSPkQyQeP1A6E7Ii4duAY3VNTD+bJVHoxcJN1E0t9oiZGXKh0Y6I7IQDeV3i9UJvE1qxqH1D
 0x9gcE7pIA81KOuoH08c4siL91CPOxzwLvcE3pwG/2OxKdA+FsoyIPhI9VxX6nC9DJG+Lpp4T2x
 MVJGOILxgGVpj6TrdBoQwQp8x/p0F5fOhlYU8Xdw8RLPoA8sa++hBxThInIL+5qWS8Qe49kkxJZ
 hUNBY/arYI9iZIjF2VM/XAdDBA8OD3l7+aRjC8UgAiGnosIW6BjNbg7I+kpmkm2gzoS6T2OZ0HS
 flEIJM1p0IjdlZNOs5IbYC8SaoC0vTXZBGpnqN5/lEmDsxnZJESndx+bQWULYi9eTjoXT2UuG/U
 YhGJgx7b9Pb+p3JTcnHx3F3FpCrYChA==
X-Received: by 2002:a05:690c:e3cd:b0:8b5:f6bc:d6f4 with SMTP id
 00721157ae682-8b91925c7f9mr12800897b3.56.1797983795100; 
 Tue, 22 Dec 2026 15:56:35 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 9/9] tests/functional/riscv64: Check Atlantis boot mode
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Portia Stephens <portias@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>, 
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org, 
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Alistair Francis <alistair.francis@wdc.com>
In-Reply-To: <20261222012301.201324-10-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-10-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377162.625402.3829146742202884967.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:23:01 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> The Atlantis machine supports setting the boot mode through a machine
> property. Check that the bootrom image is detecting the correct default
> boot mode, NOR.

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

