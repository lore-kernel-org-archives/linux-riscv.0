Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DBB606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zTbgi/fz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmnNR64M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7/jTHP8vNn7WcNTvPczjh0Mao2c0oubToHxei70tSaU=; b=zTbgi/fzAuzSfiw0g98hsqVJ13
	X+JbyQIuDxRSVGuO78fzA3HhWXlbZCIx+SwEl51c67qOi0DsfhpH+mhpsgl0DWmCMg4R5qUX4oRCQ
	gQpEwKJOUzvzdssHKLXb3QHRQl61zKZY3ve27KL333c+1jh7UfrfUZSm8hKfzmX4ivV7pa+8AP1aD
	PaSWoNY0z5uEJNuZRkUaeZMVSZHc2r1NaRXxGdxeduyLycYyriWSdZXXVbo6K3vdXggk1bj04vBMs
	gMEfCtktM2t4yI5fySvkpA/3IWKpYomfj7F/gjjSFx8A8iZBUfD/UQNVsqsLcXpjkLPnek/l6gOcD
	JQwIwwGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjh-000000078Zs-37lp;
	Thu, 31 Dec 2026 09:46:17 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjf-000000078Xf-2hrG
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:46:16 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503481eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710375; x=1799315175; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
        b=hmnNR64MCbxF0ELZP0J1Cj5q0MaziZjXorof1de5VX2A9dbWQoLO1f6p+Go3hSWIUy
         NoMe5ySwDhgV6umOiwaiOe/reL6O8ZbSgvT+5Zv3fD/doN5vBaSmn6El7FAWjCNinqM2
         sxwalyBdTs/mXdusnhGzWoa2IUQs2kd/dbosicvSg+AutvB7voyl/YQMRwT7ck+ETj8/
         J1wjk3wgwjDJmtrbyzpU8umDnrDIoQg+aX3hDKnvias0+Onx2NZuZTt9i7yBaipNh8iF
         eOj3m6I4F3aYDw3icRG5hfhTbvkqH2WeIe95hSKVfhy2gph7cL/UwAKq2vRCfH3Qteqn
         H2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710375; x=1799315175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
        b=gFeCUXp4P1Fz0rT0CzF+tOSHhkOmJo2UwPanJT/w4GmmgWs8l9k5U2OhAfF42gosS6
         w5i4Op2gRwEM9evZ5C4TcpJktQF95D+FeryrkSRtCFqu3cvE0s5YoBko+RK/e3Yeo6tL
         5jx+m87iBqIZqDi2B4nUzrMH1aBjI2yPJzinnmJK9qSCc2bVDwHOZzwFPjgWINsaW2fZ
         CkI7QvLPDOrWEe7bMwcksoxOtX0QvQGdvkcDYvX3KwibTwua0eEFbWA6hMp0TJdwQG4k
         aY5wR9TxiUBFe+3iGPAog2T5zAaVTYSXmp6rGNKNRmD2BuEaDwUzDOpVsuqEKCRBV5HQ
         OaXA==
X-Forwarded-Encrypted: i=1; AL+hErH/MhsNfkWxQ1shLLu3IzAy1L+KsuoZA+8qH7z6bj1h+noQk6MTfw/GyZs/in05adF5dkXKI9+he+Q2zw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEfME99MaqY6V/wXX44KSohy+1bhjJQ3GcEDzI0JjrE1+Tz/otx
	7KGjO8cxmf2vo/MJ83g5Ijc9f3s2BdLf5XPnPvw0tFzvEd2bjltyWsUXlxkzGk28VlJk3JKgbIU
	Y4Doe
X-Gm-Gg: AZFdTZel8Vvl+C5LtMTDyFngTS+0AJvmv/DG2YgzxvVKperDMWmpu0U7BSy6FC4cjIV
	5yvo0GbxirfexWktkVsK0Y+/SUwcnp9FZo4sSxTpcQanggrU9cjT6237+J1YRQkjt1Xc9SQqaoT
	L/GELqxj5zOHdMhRumZs0OezvLbea11ur5ntSKoRUf5t7cxARm2uHVQ2VMg6tQJ4Pish9eoXXGh
	kiqCdYpV+dj8eJG1j51wOMhwRlPphtyw2hPSB2EH/uFbfuf2vQW+T1+7RFKiP2o3KvJqqeYwHEx
	/WOOHBmV30+wyHFX9lBRqHnn4Yz9UZynusr7wzkM/w4zz8AJ8zS0sivEh99EXBXh4Py+zAn4XMv
	JuypHkXxarasquHOn0ELhQHPOaEVKqpc7KCvWaexQH8hpuejAhQOqzX1WydgWf+u5tFKzsup1Vy
	dBJEnCmHMVFwyfho1JGIbE5aN7Vc3gL9rWrqRhAsgMhOIrDlfOemCT6oy2XpHIFvT77l/SPoyaH
	wFxvWaY/fuKvB8OlxTBmm1Ap1urZZ3Zh/5lZw8j4M8Lbbi5l+PKXxyb+eFhcGOmn5ijbq0gDMgM
	z1qKW/T48JT1YPmTpXdLv14ufASPpNOGLL/WNGuk8gKJ1OKG9AZtPv9mFbfpfvR7PFJk2xYHEj3
	nD59pZswu1PH1wXOhv9cqro7jNi8A
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr40278555eec.11.1798710374693;
        Thu, 31 Dec 2026 01:46:14 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:14 -0800 (PST)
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
Subject: [PATCH v2 6/7] drivers/perf: riscv: Restart only counters stopped for CPU PM
Date: Thu, 31 Dec 2026 17:45:41 +0800
Message-ID: <20261231094534.8784-15-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014615_684388_17AA15F7 
X-CRM114-Status: GOOD (  11.62  )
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

A throttled event retains its counter. The CPU PM notifier restarts
all allocated events on exit or failed entry, so either path can
resume an event while perf is still throttling it.

Set PERF_HES_ARCH on the events that the notifier stops on entry.
Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
riscv_pmu_start() clears the bit when it resets the hardware state.

Restore the configuration of all delegated events, including those
that perf will restart later when it lifts the throttle.

Fixes: e9a023f2b73a ("drivers/perf: riscv_pmu: Add riscv pmu pm notifier")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 18127dbc1f..b358424ae5 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2086,20 +2086,25 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 
 		switch (cmd) {
 		case CPU_PM_ENTER:
+			if (event->hw.state & PERF_HES_STOPPED)
+				break;
+
 			/*
-			 * Stop and update the counter
+			 * Mark only events stopped by CPU PM so throttled events
+			 * stay stopped on resume. riscv_pmu_start() clears the bit.
 			 */
+			event->hw.state |= PERF_HES_ARCH;
 			riscv_pmu_stop(event, PERF_EF_UPDATE);
 			break;
 		case CPU_PM_EXIT:
 		case CPU_PM_ENTER_FAILED:
-			/*
-			 * Restore and enable the counter.
-			 */
+			/* Restore the configuration even for throttled events. */
 			if (rvpmu_is_deleg_event(event))
 				write_deleg_hpmevent(idx, event->hw.config,
 						     get_deleg_priv_filter_bits(event));
-			riscv_pmu_start(event, PERF_EF_RELOAD);
+
+			if (event->hw.state & PERF_HES_ARCH)
+				riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:
 			break;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
