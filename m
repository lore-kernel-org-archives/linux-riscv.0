Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96F7606A68C
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wbsQewzs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Z6an6Jrx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Yt2Za3MsRZ9lrFFK5oObtssy9Z8ewZ9i46dbZOGEOQ=; b=wbsQewzsSKFqdwWKa6b+3upQVj
	uY5Jr3CPzJbbfkBQ6Ra50UISpiSkO/tTeq2+Vlda7f1bslBgj0TSyxY4iu+q/3fnwBj6eqSh2z6jg
	MLVkH38iUAowvqoawVflC9kO4SToiHWy3SswPu6LrEydX4lW3lfuL9PRdIP92+zJZCqpw71ty3YOT
	XxwgIkbDmWVrmdZTRh5HQFei/QyyOxvVDuwvl/z2IiotOn4qmTJT3Aa5k2b5En1kjguckjz2gxOCU
	TSMxAGgZDfHLUre2M62X5evLuWDYE8Y00lWsPUsysRFRCPLUsoKUKFpUyIIIWbvOxCWSziGPyjfxX
	ydZ+Lq0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGM-00000005FOC-2d6f;
	Wed, 30 Dec 2026 08:42:26 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGK-00000005FMY-1xM7
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:42:25 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4248517c88.1
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620143; x=1799224943; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
        b=Z6an6JrxsUbytsQi4bNYb5dTtcxc2W1Nh/zEwLtrX0VQfavFTTenpfOcFpYJSHcmH1
         29U4AWXb570V5/hsUQaNu19Yq8MvnFwtcmuzIjaJWu7JTRO6C54ta2K0O/V/VspbYzuK
         gtCHUd3+YzKe61yQief1981/ulG6IeIYJCNq+J4QA4nkvfmgjef9ZLv7elQvun5bEiCc
         WA+zg8dLiOkVYI4SlM5899OdZKS56NLu6FUAHFhs+SdEiCt096By/Mi/pO3Zro2xWX7s
         lIB4uEYqk4I86BhHrT+/TkWUClMQ0Ys8QRxneIkUuGdbl8xUHyyHj44xtCmxs44zlVkx
         OrdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620143; x=1799224943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
        b=c4DrWBQuQXef+f62rQakJ6AYgsKY5uRSknoAB5qnDe8Z43n1LBcLnBoQm+qidKHsps
         GoM27R5eV+Ji21CcuVzrKE2ljB63pip9RrwV04DNMAafDC3yhw9JhdSy11bpyZEryAK6
         czbZr9tUqP9buteNaB+nIO4p19fJd1nl/+UWAPsOXR5X4xRVBVk1o5Hn7dAymXY3nvhT
         XlXI9mzjc1PKsjtYRwRiAeJsRnxSjxSq+qIXMc3DTGw0t8lhR41LyKmNfoNTW4ciltjn
         u4klhMlFz4DJjQAlar38jlWbE50I20xBqXrvMa2n8y83W6lVVg0D05LXe+B0MQAukZme
         400A==
X-Forwarded-Encrypted: i=1; AL+hErHdjQPwVIH62iB987V/WJu0e94tuXR2CBoRl0WTTBE+zWDoMVNOl4UpBfJQ7J34+OhFtEMNkY3ne+pwrQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFRuwYl7hYtnbdQ3np5CWuSNheYD2jn+jYN4jXT4IerWHzSYzWM
	2bfg3b8uJlzxDoYJtfwfqgD6ycVhMJLGdfLFWme9lcTrSMI5xVbQsWXkJQx1HdmVVTI=
X-Gm-Gg: AZFdTZfQF9J4ian0dbAmJuIJOkXbRf31qp2iRNU3keDCnUrf1CEdVZF6Xu6oTs2lUX4
	C+KOnvAX9j7sqgqUfMBNmlZM7RWnN9+WvJT1plWKGIUvgpuu3ZlpeNQDkwmM0WNk1lMOuV2dU58
	RZTyoP86z9fcMwnuhbur8pTZYvauynWNry4z7J7z9icE42wCvg1P3pzRKAPxBb1oQJwesBCPvKS
	HblEMzA7YCxFMmZoSxVj/y2hUkkUFL4sTphy6SrPcl9He6dxpXECH2T3xdt/nu3afH79khG7c1Z
	i0wFRDE6gmn2ibaC1SsRSm3NQTuZnZ8796H6mH7sdBt6cohr0i65+cXwSczrHwAJgZiTtMhKyX3
	gV7spCAVsK3qHYhJ3tX/Q/Yq2vny5xCfPjFwrlM7GUQ7/isb1btnqsx/eEmFjVIQ9fUuXkfBOxg
	tTopyF0dDgpQRNFDLBKaJqCr0MWIZWXbgCQJiMkw5iSR4PAdmMzAdDzDpBTNeRQkdZja1Iyb+X/
	VeT0bAeoMJaBm+AmogCJqi+Z2Q9U6Q3hJDpq6kdJmFQJtrLGvjDt+mN/7fgDmEefMcUyHSyvOaK
	+10aMcB1WPUwB+JY58fxeaNOtOWMt0H9x1Kjr4BmZeGh8PLGqOufww1E9Dp3DoUD8lcIau097/f
	bz6ScrtRPXqwF2zLXAyXy/OMP0Wpu
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr22242468c88.29.1798620143438;
        Wed, 30 Dec 2026 00:42:23 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:23 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] drivers/perf: riscv: Track counters rearmed by overflow callbacks
Date: Wed, 30 Dec 2026 16:41:58 +0800
Message-ID: <20261230084153.81032-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004224_511602_96926048 
X-CRM114-Status: GOOD (  11.43  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvm_riscv_pmu_overflow() restarts the counter before returning to
the overflow handler. With counter delegation, a second reload
discards counts accumulated since the callback. On the SBI path,
the handler issues a redundant START.

The handler sets PERF_HES_STOPPED before calling perf_event_overflow().
If the callback clears it, record the counter as restarted and exclude
it from both batch restarts and individual reloads. A stop request
from perf still takes precedence.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d41b268b47f5..b5c8b4f6ed6f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1442,7 +1442,8 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 }
 
-static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
+static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
+				      u64 restarted_ctrs)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1452,7 +1453,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	u64 ctrs_to_restart;
 
 	/* A later overflow can throttle a group member we already handled. */
-	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
@@ -1505,6 +1506,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct perf_event *event;
 	u64 overflow;
 	u64 overflowed_ctrs = 0;
+	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
 	u64 start_clock = sched_clock();
 	struct riscv_pmu_snapshot_data *sdata;
@@ -1596,6 +1598,12 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			continue;
 		}
 
+		/* KVM can call ->start() from its overflow callback. */
+		if (!(hw_evt->state & PERF_HES_STOPPED)) {
+			restarted_ctrs |= BIT_ULL(lidx);
+			continue;
+		}
+
 		/*
 		 * A sibling's overflow can trigger a group read or stop.
 		 * Keep UPTODATE set until we reload the counter from prev_count
@@ -1604,7 +1612,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		hw_evt->state &= ~PERF_HES_STOPPED;
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
