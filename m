Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E84606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a69CSgJL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cUrBSoZ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B5W3r2uTkbPVh4fxkrFLwkb5IuvEOLIbmhqvMaHWyHY=; b=a69CSgJLLZ0GHEMFRo7GYxI+uz
	O+OrF1pAO+/VNH/baNpImV/BRKyrBeOCujgJ1OxaQEHe3bj9K8c3KxPVk2hGYhXoyuyF6pcjw55oG
	WY7OZoADWqCZjl1iHgcbsPqiMOE+JEVGk1SzIURxVRzlgV1ei8DX0ygB3MNDDOuP6vcPekNtOARDC
	B3we4ocxwHKKBwZnkxDuV7QHgjXwSfZsptDv0GVz0nozTDPLaRkD0s9bpdErlp8j9g2D4MhfEOot/
	J9xv4dhN0/yKO6651o91Cesj1y5ddE/CYJBhMFuAtXIWmqXde/hQG/M/3n2hpuKiwA1J3/14kGNeM
	CV9cSBfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjN-000000078O6-0blq;
	Thu, 31 Dec 2026 09:45:57 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjJ-000000078NJ-2BgX
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:45:55 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503221eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710352; x=1799315152; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
        b=cUrBSoZ1wG6YeHHSCv0Gmxm4SdNFaONyvykY86rfqd1HvnhTHxbFAo5FxdhnOnxe44
         9o8FCmho0ZaFyNFcQnXrPHbtKCVonLWiLNvIJ/bkcWJaj5pjdKfTjHsl3lyCKBcU+5db
         p21LK3+XPvbrF5dHNQ/ut9g1JWVKiJCKYOt8vCWNAh4H27LEHFPRs1YLGjVqAH3VkMvv
         ncHh8BIbkiExqyFjQtGovFcM9XUeokK9BG1LZpmrixbhTVbbiZIRQ4226VPQUd24/cLU
         knUzKPaU1lXPcxRAof0khXBhF2IRTWMdvrMky38w4r0VbVCNed/m9Vf5mwvUEOkfIXco
         zR2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710352; x=1799315152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
        b=LvA/xaJkO0vMvROU39tIuwaInjsD7B0YTMplPGwegTLBflED5GnSrJ0jjp7IEJOtyF
         yYusCcmNJEW5AseUmmCH1a7g7x3tD2MeYWxWLB6xWM36/FBwjzw930ZPA37PV/PnNua9
         XSqU6J5+6veRFrL5H771jiAoiXNV75PPgyJiOYkSe18o8nClJG9fqj1ENT1kV35kGU/B
         T8I9vC6/z27WBvTVqbGvjp6VXKX611mz0w1efBn6x4kM4v33zh8JGbbXXSI5aQn104so
         8Igs61Z0tIYdm/ZAYi89ao6ubyITUffz2JXDp+TKxmCiv5XqtPtkn2DM6RqcHgiRTdQx
         9keg==
X-Forwarded-Encrypted: i=1; AL+hErGD7B1n3uknWTGOIZ/CMLWbidnwGI1cKSG8eb/K9LORMs8H09sR16Zu4jnMFVK4l/Ym4rLxjCw6ZlbaDA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOAx0NW/H9QKO7a2sbtLEcv3NVJEerBsEOQPG5UT3h82p1FE7h
	R2O4O7Dlyc+ZJm69sCmRtP5ZRFblffr8WoFJNg7ypEnz8N86FWVm3WJAw/HKR4Hg5rE=
X-Gm-Gg: AZFdTZeHyoR4pDT2SdJaK9zUZvCs+jxc3TXgh+1Aca3FmETxTDqNudT9Vy+2F4hNObq
	eFr+KWUX4Nm8TMGPoOcXHCHHrs5YaLsYPUxvcMDuGxsbNzbFMgqxcXx2y7gNRSEEqlb8Z6QhYY1
	bpO5DkEKzMfvtqVORErrYQBBnZvB57ht5DBIjLamoOD8TpqAVOXnBlyw0bCYkr6WdzYoWDrxkKx
	pzkf9qfILps00Xj8sM74mhnV7ySe32ABpO36jHSPOU0TK+b7MXxZXJ4JuelZXvLmmcfLvHtesDq
	cHh/sG/sORGitFnrI1891Uo0lnQCJ94Jl6M0spFc273i3YJaUh8GAdbI3kdYNNyqIuAjddXfWVX
	P1zEJt0Z9OE0k7QXLNY9Xi9wbhQ3P7Eqosp/4f96JaCYJwI6QhsOhnjbcIy4piPc3SsTg8YVY6z
	sOauAt5cglYrAlnbHE7NtC4EBCOIMTO25sseO+uTlJNREBxs5/l2t70nYxoY88t+4ijy0cpfqIn
	hZqCpNJmZ27+KPwyJYw05BniHrGArc2/MjmCmthD7JHVhH5ysb9oEBdl9ermwqBBF7mmAJeGl53
	zeBlL/9kZpXE3293JlkNDah0xzkzUobAEN1VERFJH2Dre9jLWrEWcD300aEQfFJ0jO654T0r2FR
	iK6Jv/vJZhtF3DzvT+kl2VDB2aYNKT+lJe2IE3ud1YPSlwwVypA==
X-Received: by 2002:a05:693c:88c6:20b0:38d:3263:e359 with SMTP id 5a478bee46e88-38d3263e682mr17806694eec.29.1798710352487;
        Thu, 31 Dec 2026 01:45:52 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:52 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: liutong <liutong@iscas.ac.cn>,
	cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] perf: riscv: Fix counter_idx_base in PMU snapshot restart
Date: Thu, 31 Dec 2026 17:45:36 +0800
Message-ID: <20261231094534.8784-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014553_928565_8DFE11B9 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liutong <liutong@iscas.ac.cn>

In rvpmu_sbi_start_ovf_ctrs_snapshot(), after for_each_set_bit() finishes
iterating used_hw_ctrs[i], idx is left at BITS_PER_LONG. The subsequent
sbi_ecall() uses idx * BITS_PER_LONG as counter_idx_base, passing an
out-of-range value (4096 on 64-bit) to SBI_EXT_PMU_COUNTER_START.

This causes the firmware to reject the call and overflowed counters are
never restarted.

Use the outer loop index 'i' instead of the exhausted iterator 'idx'.

Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Signed-off-by: liutong <liutong@iscas.ac.cn>
Reviewed-by: Anup Patel <anup@brainfault.org>
Link: https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2f36ecea3a..2a86bb4dba 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1408,7 +1408,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
 		/* Start all the counters in a single shot */
 		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
-			  idx * BITS_PER_LONG,
+			  i * BITS_PER_LONG,
 			  cpu_hw_evt->used_hw_ctrs[i], flag);
 	}
 }

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
