Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA142606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C2nqsoiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5pswQOq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgInz-0002Ua-KY; Wed, 23 Dec 2026 04:38:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIny-0002TM-T4
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInt-0001D0-9B
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:42 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7p0JO4111514
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=a4zk7wfKjP8
 Ls+cAw6Ro56wI7YBHoMHejKHo3IcHpE8=; b=C2nqsoiYwEzuefEz8zXeIop3QAH
 OHOMDXu/8fhsPPckRtat3uPOAC1fm8O60Nlr0JDA7GO3RpP2sGt6pD0vqHA8wDfY
 CV2UBrxrbXOEXc2FjJYz4hPEHxqXcErCD1iKWbLQANfYYNGluVtYmI9p/cM5z/D7
 /sYadAdLeBOrKofG/Q5x185BwOBoXwkRd1QqDZWoPsR/HWvjP9hbbl6OJpBtfgFy
 MvS4vY+m7y660KKShHpto1jnmRS8W4tH2ef2gYq78kI2INMJipK9YqhWNiW2ud0B
 cmsmj2ReRu7493T4DqWcHs4LqN1+4s6PvZalj6fSDOJtJBeMYD7026mueFA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqur47-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9525571f5ccso398679085a.3
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018715; x=1798623515; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a4zk7wfKjP8Ls+cAw6Ro56wI7YBHoMHejKHo3IcHpE8=;
 b=h5pswQOq/c1K5SJndHqwDSEM/uKEVGUhOBbSe5ghydOyV0FUzDS0IShlhj4PX1bDK5
 tkG0aNIyjR5d+0CErmrbk9W5EpF6xJOgMt0RosYCwjirm2Q7MRIBMKTE/5MUA5o2HAHy
 EUrVgAnSePhYdeMY3q5ZHmh+bv5DMT0m8SPFEb6ML1Y6/Q42HKyTAia5M5fpJlUhgEU6
 vMW9IyQvLE6E+7jQdvaEUvxdJ3pdDm0fExIFu8dZ5BttGA9FwC1n8kbwE+VxUQnKaTJ7
 rYXAVGDq98hzbsf35gR9s3+RIWiZovjdM7UMBnomsgi2rwE67UP3OSgZkYh1GmvZ5bjZ
 Ewvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018715; x=1798623515;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a4zk7wfKjP8Ls+cAw6Ro56wI7YBHoMHejKHo3IcHpE8=;
 b=1yccvueL0ndwqs/oCHJEPj+FKL8oEOM+yx6O0yOq7dEcA1vRi+r6gC2xF78fXSCwPX
 wjJ1aV8boks81/PioxPySPHX2Cwe/at9vC0zeSMLL5W/jalxcaHt7O5vaH2NtkmYde52
 j23paoUcYNIdX7bO3aqjZg1ep/9CIS9zDylljoD6tZdibIZnuPWJhS7TWCSohyxqbkCc
 7TCEJ39eB4UL7l/mrTtiUtLUTf4JS6CwF2NT4TyembWCvZt0mKOXfrdG2ugUMpp8mTCd
 GBE7ZCy/kAee1TuGzvqif9w67iFeueyVVviHEQNlt1oLLOErztKRb40Ubh62IHRcVkjR
 sj4g==
X-Gm-Message-State: AB4q+uFlEzf7KVRqqu9lVxnSn+Jrf9+L3TYskoVweR36T7NBT8kdAgXg
 LSu/aPjoECGFi3dL1xVneWDEwnnnEvnPt6t/4/Iae8XODJ07j3PjWG1fnMX7MceRBLZa6ZHl1wh
 DtLHzgxPh2ioXWyTj4Iv/mOnIKLqipzD7W1kbPdr5l19AsujqK2qlxRfTxw==
X-Gm-Gg: AZFdTZfiOLGr2h8lwcv4xY5jIFuLd03gVc+G/8ihK7l1/gXozIAv+VfHEAgmun4qcNK
 kkDfL/xESR/ByQuA4Ig6g6YRUEJX/0aCRQSEt4uCOrEHDt1hoD9ZdRKrsnSkfrRrKl7p9t4k/7Y
 2DucYte+KBiz7lHTD2MiwyyehHDzHoxvlOJmWonpmXPDrONQXo0Ww32EETX3JszeZlGb7s58lIX
 95Zl2R++6QEIjgqxMluMG/tQTV7nMnnTPvmtshvly4UKcdTtc//C21fV4oZzR32xF2f5Xq3YEiS
 1fLw2Tj4ga11vt8fl4XqzHZInYWosgnNLvawPbR1wRclI9WXhPsnxE+YJzXYn1DZylCBhRnqcYh
 47INtug8XQbvz48vQjIOfTi5h+6QkuNfuq4HCmI6N0hTjt2H6ZHxism4uKXd1PGCrmnPNTQpDA2
 WInB3XkkGnc6qpmH877VA=
X-Received: by 2002:a05:620a:2941:b0:949:7069:3fa6 with SMTP id
 af79cd13be357-9562bd1b0eamr855610185a.75.1798018714814; 
 Wed, 23 Dec 2026 01:38:34 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:949:7069:3fa6 with SMTP id
 af79cd13be357-9562bd1b0eamr855606785a.75.1798018714359; 
 Wed, 23 Dec 2026 01:38:34 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:33 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 02/12] target/riscv: fix counter delegation/config rmw
 functions
Date: Wed, 23 Dec 2026 06:38:13 -0300
Message-ID: <20261223093824.55556-3-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2osXKzDjgwIR8qQtIt_wQDjJc4ReHQbM
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b969b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=5xFs5LeUHsrzU-gh3FYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 2osXKzDjgwIR8qQtIt_wQDjJc4ReHQbM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5O/XADVBamWt
 q0xLNVD/JmmsUF3Rinc6CEw+lHzc8kyxWRgm6HnvlRQRzxA/XdLdGKn5I/6KUWj5bh8tm5I/pXS
 S+ei02Hlvxwi9cVZFZlkmmAn7s8bczw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX2zxBI7R4xW5s
 sKEjeIHJcSSThvXRABvSD14fQICBb9JZG9kSpGMmPDRZfaL5cAIZh0lz/nAd1aDd8wt8Pg3ff0R
 eOQ3HntDCzY3nG1cHM2MmtzdMFsYfgxeSlJi7pcQNxuY/W9CjscDYF5mACVfhj4CRIcfK751xBH
 OEJ/vJsRk8Ig28L5/CN/jcbnluy7vWuikS+oi+vGzIilYVcJiK0Ll3lDDSQEFwxnbp9Cuws6pah
 /kNy9kqxjfXFkVkwtt8b9sIHTT7kO3ZkEV4aTVa50nutZq4rRp3HiF/1HNpZc7ooPq01eO6JDZ8
 Mgkz1Ku0cNV6RAkds7I6I9Iyvhrarq1x7CtYuYCaqmJnAa0CdMx+sPfM1s4LQIkTFGe5JnXSfQ6
 QbuMSFLp0DPyk2iLoga6B0GxwDtmz8ET14P/s2tf6BgCNIzUeNEVgTO9pBYGI5scVqwBa3F3PS3
 THFwOGzoohW3AUmibeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RMW functions need to be flexible because there's no guarantee
whether they'll be used by a read, a write or both at the same time.

If we have a valid 'val' pointer we should always write it with the
existing register value.  A non-zero wr_mask means that we should always
write the register.  It's not a "one or the other" situation.

Fixes: 6247dc2ef70b ("target/riscv: Add counter delegation/configuration support")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4833
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 68 +++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 38 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 9cf0caea73..fd50f067b6 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1493,16 +1493,12 @@ static int rmw_cd_mhpmcounter(CPURISCVState *env, int ctr_idx,
                               target_ulong *val, target_ulong new_val,
                               target_ulong wr_mask)
 {
-    if (wr_mask != 0 && wr_mask != -1) {
-        return -EINVAL;
+    if (val) {
+        riscv_pmu_read_ctr(env, val, false, ctr_idx);
     }
 
-    if (!wr_mask && val) {
-        riscv_pmu_read_ctr(env, val, false, ctr_idx);
-    } else if (wr_mask) {
+    if (wr_mask) {
         riscv_pmu_write_ctr(env, new_val, ctr_idx);
-    } else {
-        return -EINVAL;
     }
 
     return 0;
@@ -1512,16 +1508,12 @@ static int rmw_cd_mhpmcounterh(CPURISCVState *env, int ctr_idx,
                                target_ulong *val, target_ulong new_val,
                                target_ulong wr_mask)
 {
-    if (wr_mask != 0 && wr_mask != -1) {
-        return -EINVAL;
+    if (val) {
+        riscv_pmu_read_ctr(env, val, true, ctr_idx);
     }
 
-    if (!wr_mask && val) {
-        riscv_pmu_read_ctr(env, val, true, ctr_idx);
-    } else if (wr_mask) {
+    if (wr_mask) {
         riscv_pmu_write_ctrh(env, new_val, ctr_idx);
-    } else {
-        return -EINVAL;
     }
 
     return 0;
@@ -1533,23 +1525,19 @@ static int rmw_cd_mhpmevent(CPURISCVState *env, int evt_index,
 {
     uint64_t mhpmevt_val = env->mhpmevent_val[evt_index];
 
-    if (wr_mask != 0 && wr_mask != -1) {
-        return -EINVAL;
-    }
-
-    if (!wr_mask && val) {
+    if (val) {
         *val = mhpmevt_val;
         if (riscv_cpu_cfg(env)->ext_sscofpmf) {
             *val &= ~MHPMEVENT_BIT_MINH;
         }
-    } else if (wr_mask) {
+    }
+
+    if (wr_mask) {
         wr_mask &= ~(MHPMEVENT_BIT_MINH | MHPMEVENT_WPRI);
         /* wr_mask is 64-bit so upper 32 bits of mhpmevt_val are retained */
         mhpmevt_val = (new_val & wr_mask) | (mhpmevt_val & ~wr_mask);
         env->mhpmevent_val[evt_index] = mhpmevt_val;
         riscv_pmu_update_event_map(env, mhpmevt_val, evt_index);
-    } else {
-        return -EINVAL;
     }
 
     return 0;
@@ -1562,23 +1550,19 @@ static int rmw_cd_mhpmeventh(CPURISCVState *env, int evt_index,
     uint64_t mhpmevt_val = env->mhpmevent_val[evt_index];
     uint32_t mhpmevth_val = extract64(mhpmevt_val, 32, 32);
 
-    if (wr_mask != 0 && wr_mask != -1) {
-        return -EINVAL;
-    }
-
-    if (!wr_mask && val) {
+    if (val) {
         *val = mhpmevth_val;
         if (riscv_cpu_cfg(env)->ext_sscofpmf) {
             *val &= ~MHPMEVENTH_BIT_MINH;
         }
-    } else if (wr_mask) {
+    }
+
+    if (wr_mask) {
         wr_mask &= ~(MHPMEVENTH_BIT_MINH | MHPMEVENTH_WPRI);
         mhpmevth_val = (new_val & wr_mask) | (mhpmevth_val & ~wr_mask);
         mhpmevt_val = deposit64(mhpmevt_val, 32, 32, mhpmevth_val);
         env->mhpmevent_val[evt_index] = mhpmevt_val;
         riscv_pmu_update_event_map(env, mhpmevt_val, evt_index);
-    } else {
-        return -EINVAL;
     }
 
     return 0;
@@ -1593,20 +1577,24 @@ static int rmw_cd_ctr_cfg(CPURISCVState *env, int cfg_index, target_ulong *val,
      */
     switch (cfg_index) {
     case 0:             /* CYCLECFG */
+        if (val) {
+            *val = env->mcyclecfg & ~MHPMEVENT_BIT_MINH;
+        }
+
         if (wr_mask) {
             wr_mask &= ~MCYCLECFG_BIT_MINH;
             env->mcyclecfg = (new_val & wr_mask) | (env->mcyclecfg & ~wr_mask);
-        } else {
-            *val = env->mcyclecfg & ~MHPMEVENT_BIT_MINH;
         }
         break;
     case 2:             /* INSTRETCFG */
+        if (val) {
+            *val = env->minstretcfg & ~MHPMEVENT_BIT_MINH;
+        }
+
         if (wr_mask) {
             wr_mask &= ~MINSTRETCFG_BIT_MINH;
             env->minstretcfg = (new_val & wr_mask) |
                                (env->minstretcfg & ~wr_mask);
-        } else {
-            *val = env->minstretcfg & ~MHPMEVENT_BIT_MINH;
         }
         break;
     default:
@@ -1627,22 +1615,26 @@ static int rmw_cd_ctr_cfgh(CPURISCVState *env, int cfg_index, target_ulong *val,
     switch (cfg_index) {
     case 0:         /* CYCLECFGH */
         cfgh = extract64(env->mcyclecfg, 32, 32);
+        if (val) {
+            *val = cfgh & ~MCYCLECFGH_BIT_MINH;
+        }
+
         if (wr_mask) {
             wr_mask &= ~MCYCLECFGH_BIT_MINH;
             cfgh = (new_val & wr_mask) | (cfgh & ~wr_mask);
             env->mcyclecfg = deposit64(env->mcyclecfg, 32, 32, cfgh);
-        } else {
-            *val = cfgh & ~MCYCLECFGH_BIT_MINH;
         }
         break;
     case 2:          /* INSTRETCFGH */
         cfgh = extract64(env->minstretcfg, 32, 32);
+        if (val) {
+            *val = cfgh & ~MINSTRETCFGH_BIT_MINH;
+        }
+
         if (wr_mask) {
             wr_mask &= ~MINSTRETCFGH_BIT_MINH;
             cfgh = (new_val & wr_mask) | (cfgh & ~wr_mask);
             env->minstretcfg = deposit64(env->minstretcfg, 32, 32, cfgh);
-        } else {
-            *val = cfgh & ~MINSTRETCFGH_BIT_MINH;
         }
         break;
     default:
-- 
2.43.0


