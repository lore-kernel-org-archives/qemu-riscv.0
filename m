Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C9C606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 21:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+BKBcqN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg7BF-0001Zd-Ja; Tue, 22 Dec 2026 16:13:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xg7BE-0001Xe-2H
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 16:13:56 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xg7B9-00056H-St
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 16:13:55 -0500
Received: by mail-qt1-x830.google.com with SMTP id
 d75a77b69052e-55ece5e9717so15118441cf.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 13:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797974026; x=1798578826; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BGvFvbHiC/fNa8KbKZLnhDwzVDD8cZMf+AZu3gxWpCk=;
 b=l+BKBcqNfQr1pu41l2k0HQq+YuAKaN1hm22oI7v4ZDmSgysCI7QdOSEXFUkG/162nt
 LaKzPKVjXBkIeQ83RU8Qq1prl7lY08V7sKzdoPOtBWzHJnz9AFa7CHTaQVSQL9kLrPiy
 WaTZz/W68U8texQdVI7Dlm5Xejidt0idrM8T9KqiE01rEJ1rsMsNz54JcvROpzNGhbj4
 pHh8Tm4tebubPbo6R8BUPI6HjadNKDEMhNfwDnPW7O6Cmw0tFe3NBOSk86Y3e3dJrvQa
 acOY4wB0xrbOK2O8NvgbxjHCJFTO9jVV3y6Fq58epyGQkso0n8li0k5FAvPOek8jE9BB
 upOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974026; x=1798578826;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BGvFvbHiC/fNa8KbKZLnhDwzVDD8cZMf+AZu3gxWpCk=;
 b=CvtTV0/4YB6NX+TxM8E8+9bTvaID/mNKOxX7h/89TvFGJ7xHbkU+GZpgVIQB98Dcrb
 voApBe+cd7g9+xsXMOMrqxt6uG1wSP4gnaUS0WR3jlQ8iya+N65SXZDhM9WzcKzV9SSU
 ChTFz5gswNyuZi/OEzGJ6qRXbK9XHCIVxvn4t+CLPIKvlkeAlpPBzamkD9uC+L6HhbNX
 yGRyN6nLRdbMXCb/pfYnE1cJDg4zQSboySklBQtxFHFroOPhzoIeUhdvccl2+x3CSNTW
 jlKYiPCNJIgrqwGbcBunDYhP9QpUJgSDPcFzPB3cDmwj1U6g8bISa3XMAs0SefaDOmb3
 wWLA==
X-Forwarded-Encrypted: i=1;
 AL+hErHSE4SPfJK7pQiOVTDplCQTuEQ8IYF4mr+uQo067wD+G1oahZ6VXaUQICvOHObm1DtV13PHe3SjXx3A@nongnu.org
X-Gm-Message-State: AB4q+uH+SXYlZchuNAn5T7K1W2K8IefluCCO/pLvwhzQmZFeSVdyWkGV
 f6g+as6SEPtxnw37nPXnwaFB7vMyPglhk0zt7L8s30TfBxFiCii9zK/XhT7VxvQeH4U=
X-Gm-Gg: AZFdTZdfa4fs50EKf19/fvlaENEgozzZ6Ny3bXkrp/wSdkqqbILq/iU6vleM2VGcaMz
 ZuR+mVYEL5XScY22B0QYXyCkr7MOk0l3KS7Xi5VX2nB0NmF1nX7hgXsdAW8pbwtiBrD+K8mhbaq
 2DdxBKYpgza86IU5M4rxAsgVfYwL+TygrDi4DLkHs8v0T/6gIiwOBplRRRX0eZDy/Akv+sUrMxT
 N23NEiTs7L3l7HbrUeMsx0/H0fc4UPY8vtBbhpNAOB7g1LN+wl2kg3I+A2u0DuEo8q2BYCt7aXD
 lQBz0P85H2jOR4wW3pqCDu1MDFnCEEI3ImCe5ludh+IDaP22HeuwVyl/lRDSO8Czng4JSEzTfo1
 K48XxLFq5hhfAxvnH3bUpPVlRKgIZkVEQ4hsaA6HnMl4lzsLUa3UR7KjGsoNlR4KhS+5g7QXtIE
 ceR3jSLH5hLjccpLwLLmsPl8tBATq/MPz+2m5bMwoJH9wRpO3h7ihpppX8PMwi9nqmrlau5BKFM
 9c8ur+z6aWfwwaYhXWJmG9UI1k7AtpsEVrKwXcuSgCjmxb38YVzIeY++OULE+ol+ziWqyAmqb/d
 UMP6Tu5inkmJyzJelw27lGafbaD0Hgc2uuz82EmUvsuljsL3SIKRcWLkhhTldG7/D7LgXPiBnPy
 VhWlcxMEYjtUL1FoE/Q0=
X-Received: by 2002:ac8:5f50:0:b0:560:76cc:13f9 with SMTP id
 d75a77b69052e-5608c7bbf58mr81792991cf.6.1797974026534; 
 Tue, 22 Dec 2026 13:13:46 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560813f7c3csm58157631cf.28.2026.12.22.13.13.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:13:45 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Subject: [PATCH 0/2] target/riscv: fix atomics-related feature
 advertisement
Date: Tue, 22 Dec 2026 16:13:34 -0500
Message-Id: <20261222-ziccamoc-v1-0-bbdd8cb24e8e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP7nKmsC/yXMyw5AMBCF4VeRWWvSTrHwKmLBGIzEJS0ixLsrl
 l/yn3OBZyfsIY8ucLyLl3kKMHEE1FdTx0qaYECNmUE06hSiapxJEWXWpFYnGi2EfHHcyvFdFeV
 vv9UD0/ru4b4fGgM/C2wAAAA=
X-Change-ID: 20261221-ziccamoc-cc6315304023
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797974016; l=4323;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=82WFSGYacL3d4JKgMiR/kfb0K7Q5KIZzX3SAdeUqB7U=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QFtjuJOV91cnoeN39moeBlsevKLzvzC3pQsHzbC0BI/CLU3cTtrYL0MzNx/+HS6VboPwt3gDdh3
 NwVUCu8QGRwE=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=tgamblin@baylibre.com; helo=mail-qt1-x830.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is a result of my research into adding an RVB23[1] CPU
target, which I am planning to submit soon. While reviewing the
extensions list, I noticed that Ziccamoc (in RVA23 and RVB23's
development options) wasn't defined as an internal extension, so I went
looking for prior examples and wrote a patch gating it on the presence
of Zacas, which it requires[2]. However, while doing that investigation
I also found that Ziccamoa wasn't depending on Zaamo as required[3].
This second change was slightly more complicated, as CPUs which target
older versions of the spec (i.e. prior to Zaamo/Zalrsc being split from
A) such as the thead-c906 provide the requisite instructions without
explicitly naming the Zaamo extension. The patch gates Ziccamoa on
either A or Zaamo so that thead-c906 keeps its current behaviour.

In addition to the usual 'make check' and 'make
check-functional-riscv64', I built qemu-system-riscv64 with and without
the changes in two worktrees, then dumped the QEMU dtb to /tmp for the
relevant test cases and then checked for both extensions' presence in
the riscv,isa string. Example commands (with '-cpu max'):

|tgamblin@alchemist ~/workspace/git/qemu/qemu (b4/ziccamoc)$ ./build/qemu-system-riscv64 -M virt,dumpdtb=/tmp/ziccamoc-fixed-max.dtb -cpu max
|tgamblin@alchemist ~/workspace/git/qemu/qemu (b4/ziccamoc)$ dtc -q -I dtb -O dts /tmp/ziccamoc-fixed-max.dtb | grep -m1 'riscv,isa =' | grep -qE ziccamoc && echo yes || echo no
|yes
|tgamblin@alchemist ~/workspace/git/qemu/qemu (b4/ziccamoc)$ cd ../qemu-base/
|tgamblin@alchemist ~/workspace/git/qemu/qemu-base ((no branch))$ ./build/qemu-system-riscv64 -M virt,dumpdtb=/tmp/ziccamoc-nofix-max.dtb -cpu max
|tgamblin@alchemist ~/workspace/git/qemu/qemu-base ((no branch))$ dtc -q -I dtb -O dts /tmp/ziccamoc-nofix-max.dtb | grep -m1 'riscv,isa =' | grep -qE ziccamoc && echo yes || echo no
|no

The '-cpu' cases I've tested for both extensions, with indicators of
what the series changed:

1. max (ziccamoc now advertised)
2. rv64
3. rv64,zacas=on (ziccamoc now advertised)
4. rv64,zacas=off
5. rv64,a=off,zawrs=off (ziccamoa no longer advertised)
6. rv64,a=off,zawrs=off,zaamo=on
7. rv64,zaamo=off
8. rva22s64
9. thead-c906 (no changes in either case)
10. rv64,h=off,zacas=on,priv_spec=v1.11.0
11. rv64,h=off,a=off,zawrs=off,zaamo=on,priv_spec=v1.11.0
12. rv64,a=off,zawrs=off,zacas=on

With case 9 I saw "warning: disabling zfa extension for hart 0x0 because
privilege spec version does not match", while I saw the same warning for
zicbom with 10-11. Case 12 reported errors and a "Zacas extension
requires A extension" message. However, all four of these were expected.
Case 11 is also an odd example, because it turns Zaamo on despite only
being included in v1.12+. Ziccamoa is still advertised in this case, but
since it's an unusual combo I've left it alone. Do we want to fix that
one too? I had considered possibly lowering the spec version required
for Zaamo (and Zalrsc) to 1.11 or even 1.10 (since A technically
implements them), but that seemed like a bigger change that'd be more
difficult to justify.

Finally, as a side note, I've used an LLM to help build a test script
for these cases so that I didn't have to re-run the QEMU/dtc commands
each time. If you are curious, you can find it on my GitHub oss-tools
repo[4]. I don't intend on submitting it, but I also want to be clear
that it was used.

[1]: https://docs.riscv.org/reference/rvb23/v1.0/rvb23.html
[2]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoc.yaml
[3]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoa.yaml
[4]: https://github.com/threexc/oss-tools/blob/main/qemu/check-atomics.sh

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
Trevor Gamblin (2):
      target/riscv: gate ziccamoa on A or zaamo
      target/riscv: add ziccamoc, gate on zacas

 target/riscv/cpu.c                |  3 ++-
 target/riscv/cpu_cfg_fields.h.inc |  2 ++
 target/riscv/tcg/tcg-cpu.c        | 15 +++++++++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261221-ziccamoc-cc6315304023

Best regards,
--  
Trevor Gamblin <tgamblin@baylibre.com>


