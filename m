Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95CC606A683
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKmsLqu8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e3/a+usm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EBSaiGMX3Nwq+m8RCrQGvNHZEWUEjEyOBQ4I0+GYVII=; b=JKmsLqu8v/C6S1sPAJGperqL7q
	OxtCqnp7E4CtTmj5Jqe+C4VzlgzbAjyAEenQG5/cNBNbtnDKhALQOqBGo9oN/ew9N1FeBzfKL3McM
	bpmPXHD3snHuEaGN0YCN5h/l4vmC42hZYD4xmpNRg5p5wqlPJ3Jk+WmpGNgkY+qY1z01EW8l2naxE
	0P8Aq+WvV7jhKYx3XQ8UUJ3W3hg1nJHYrsfoCMduyNaHDWahCPiBAMSKnrPSdjvqjkUcESgGozKKV
	xmtUP9+IpA/1mxRde+NSrZN8FIkAhf7K07LNGZS266SR/0jcHFgfcvEpXhG58ZxLn0IyLOSayrHFS
	+P+CqdUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGW-00000005FXM-3eMW;
	Wed, 30 Dec 2026 08:42:36 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGT-00000005FTq-2aH1
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:42:35 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6764219c88.1
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620153; x=1799224953; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
        b=e3/a+usmikPs6ngDeSNgJVBRz5IIo1f0MlmFlK0mu/OFipC16ayCyxMI08NgMDl2Me
         aLdyPLApwsdbBb8Qv8aLNzVQVq3nIuOzznO/Mg5wFYjr/Ng2FeLuD11lztRKgXWWentl
         t6St9t8bEo8eQ4lHRpiiaI6rK/j1zH+fubHIXoWAHzPp63+7g27LiDR2KVwVKRUIrzzU
         lrwvUyqtzsKXUpdcWZGhCrpzpfC/IXzVV9me85SB0c3NAI8Tbyrq0Y7RH1Br4a8qBocE
         SgNV2o9ZmEUIQFa+VA9WTA8Ymt/X96AHYPDyiFET8ofY/a3hYi+Pb+4IIPE7juvaPD//
         VqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620153; x=1799224953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
        b=lLfftK4YWnnyx9JDLxb2zLKsVAIp6ipmps9l0eLmHELfX97Bw7LaSZo25kUfP2pkEs
         EVigJTlrtmkOvDs/ErByR124qUnByTO2+SWOT/abTpUMHoqWN4BMSqtmwWruD4L9Jtyf
         a+ADBNZ6PVb4p71VdAfYISHqR71Z/Y0gV2B/jjGmRBftopS49PFUKBjJdiv/WIoD9Zi8
         Wqbx/DbKeQ6olAgOkyT7AP3MrRSj3nOOrECmaGG3Ocv6OAJurd/xMHSs2YHFzRgbvi1n
         MkB+Sxz/mUNAKGFCR+vEbkKAqGR2oXyAe9BFxrd685RbqwzqqxREsrE1NK2WrNXLbhfH
         XGIg==
X-Forwarded-Encrypted: i=1; AL+hErFZxmUDZ45BTIJr6gh1HxutVJxl8of7tub8huF9QZo4q3O+oPBNNODKgZiKxm1Bd1DosTWRcegGIMObVw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGbwHAmQNJ4nwsEpJUgnpbZuRFBJOQD2A+4pn14Kp+8df1MpoRQ
	SiKCzpKIZoziR8u+6xSIjjeDPeuKU9L4LwUQAGLRVoq9E553BIiTi8VSE1bz/6Rxflw=
X-Gm-Gg: AZFdTZcYx21DnxXyV646hDpsYC12b69SG+1PSKsUfSSTGGnejh+qK+KsrAaL1KW0Mkn
	jdPmmGj/Pf5+LbBn7NWTJnkjmIkHf84e55NZd/jG0cDGgCftBTSyq5secbHFCRZtK60p/B+FUi0
	kwRhliBjUCa7lDQEnfIaaO/PRNlPt8GDJwgoDSjw1TZ/OLa7IkYg78vXfzJSyfHNepe5dWyL6OV
	ZdjMM/+TD5/ea7/QnogLhIAaZ8zyI+SxwT4OpzfC3rYRLlzH55YpeRgpCqiH+tljoXSln4wVQzp
	1+3mBaC6y9oaRDIXQunSx2yrAJzG3uo19OwyNEebqeC8Z91k63A63w3FKg1ilNtO4nsghe2vvit
	KujkqoS7of5wPk7rNVvMMehkT0jHUvHXtW/DGFmFZiWt59y3327ngVBhuNANTxK4xMSv3ER6Dfa
	zRUOd16rNwA0lxgd7TtlI8oACL/bBDuEaFMSJH/RYW8Rc4iIk8Cl6NdzCxhU9t4ImqPeDxWkKlD
	uxSO7Xi/K36uFlvnUyJxykpKdMFv787JrwIdKElEDvk1WYMETezFB63qg7o1fHLqQzNfqHYRYZ2
	8KBksl/xeGxH4i0kh9bYvIqA1aOuJnF/7MYO3iX2PB/rRbZoyzo3mh6fZ2XvGUiSVLI6LvBDCK4
	uiBx/7cAOOuMglXK3DvwwNVnKPl8W/1y/Kz4qZRQFCX+LNILEHw==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr27713551c88.11.1798620152615;
        Wed, 30 Dec 2026 00:42:32 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:32 -0800 (PST)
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
Subject: [PATCH 6/6] drivers/perf: riscv: Restart only counters stopped for CPU PM
Date: Wed, 30 Dec 2026 16:42:00 +0800
Message-ID: <20261230084153.81032-14-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004233_659282_D2DF08EC 
X-CRM114-Status: GOOD (  11.59  )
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

A throttled event retains its counter. The CPU PM notifier restarts
all allocated events on exit or failed entry, so either path can
resume an event while perf is still throttling it.

Set PERF_HES_ARCH on the events that the notifier stops on entry.
Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
riscv_pmu_start() clears the bit when it resets the hardware state.

Restore the configuration of all delegated events, including those
that perf will restart later when it lifts the throttle.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 1cb0dc12133f..3a039bc6969f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2066,20 +2066,25 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 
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
 			riscv_pmu_stop(event, PERF_EF_UPDATE);
+			event->hw.state |= PERF_HES_ARCH;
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
