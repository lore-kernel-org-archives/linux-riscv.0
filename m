Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A389C606A684
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=act5s1Ds;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K0foPce2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jm9MhGk71YFPuVQlzHibdT1u/dESClwYG1o39JxzRHE=; b=act5s1DstPXn07XhyPXcnrRPvt
	tlSI7vd8H2C9XMTlZSEG9eLQ+D3IVKJo4SxoN3APVBrKSy97hppQCI/WTwV+IXff21E3eX25lrVHw
	hzjw9JTIgHZFXRLvdZLcVQMvEfskP0zjJ8GiKh/FjJONRZm7U5hLzJkzvZd0J7IhCPM8tYiV4gwza
	NiRBWpj3DMdyiRFdUlIzp5f8EQfMKd23N/39oFnB+9vxXdNxGjb5CIViRbd5x8VmlckAN1E4CMOKt
	L06WLk48qRwOesH/fN54y2lSt9mqo0ozmEqVqm1YEL5Gctw+hTrBc7M+0NrHt6XHdXXrbQNqjbiNy
	vaSTFLxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjQ-000000078Ow-0zcT;
	Thu, 31 Dec 2026 09:46:00 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjN-000000078OA-3fLc
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:45:59 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38d1f92f073so4544360eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710357; x=1799315157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
        b=K0foPce2k/YUhTUd+pD/t2TSFooFPhGZKoo1aRn7r7ME5nmDsq7UsXKnUbDOxonnQb
         M4ywwAu6H6hyTisGWchI2djL0bx0BibAt2nSVSioy8W28ABoo6TL6MQd0/grZjB50Rdo
         M5ISwXDVXsWPPL5t8mZLvSqjIlzHtvlxLdCYzbD8DT3S2cbqikk6dcaWhl0Wx5e/breh
         SYhVex9yaFsjXd2UpmcjHW3tGujwhFeKqgkkMdRhXdDDySNFcHOC2p4jQjC+SUXYcLUg
         ytpC5Wcns9dmMEZzb6X6DUv/5hI0gOlrYrF7s2BhcF+BHJRKJ5LU8RZAUxzZ2UGbl4Mm
         hm6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710357; x=1799315157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
        b=Bws/J4xYW++q4PRA+pjZHbf1ONY6j9Dt/7Sed73bV021yy5RI8jNpuIuo2oXVqi7OA
         8djs9ewhOjMz5c49nPYCKLuWWfTPhGiXMze4tEH3KfYAQZK8gd3lBvqsJS5jESAaZS4i
         YB2uTRu0Oen3AnchYsxYJ+GNIPJFTNSoudew2iWLQi/QBod2LuFHQrk4CXRrPV/E3pER
         8i/7dUbyWN7QVkzEewPKquwMj8UbSILvj4tHtGITbJQ20QhOKczVAGt8RPgBp+CJvUJD
         Pi5A13C4UsJSYGlAuEBzZwd0WJ/Qz0N2K+AxilzA2aUTTR7H8UIHxp9zxPquGyL69gQK
         5ikg==
X-Forwarded-Encrypted: i=1; AL+hErGzsal7XQYbFkegATvi0381JISn4xc14SJdGTd6geq0r5B7yAo4eK2txG1jYOJ+sOSPp6hE1UqTLJNd/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uH96BHCIDEmXJ6zgX+s/LY4Cm6wdSuqOkdPRdS0ZaAvKYcqmams
	DEpqiVLgQmGy/1ZdULNgSacXMeNkIRPTnaunXpPSR5TLeh83bHZiSCLfK7SFFbl5Wmk=
X-Gm-Gg: AZFdTZf1vXRVXZgfEOa1jMICpMg5O/v2DucHM+YoNzbkHuZSLAN8o3b+c6IbbtCWr87
	KFMiylXdm/yfEtBE8xBMkwjYB8uDTfkDXFzBFzwAhkqh/Pp7UObZ5wtZZlDsEdMGKwB/p7ETLYX
	851nkCiFJ9h6VZsvltG1fdiJ7TOT86bhWR57pzN+/ctkyxkKLMY0bUhCQ4Ben5exYHcy4wpIkSK
	RJXg7BVdADXhGVQPfdDhMJ+vBSf8eu0wgzEt+q8EhYxOSrT/CH7JnHv76TTYwh6ltkXv539/N3/
	NU7qgEks9YKNAZmItAIh3Ex3PMc8Lti56+lUfwrr3bcm7TrLs8koFpKXIXrVtY7kYm+V+22VdMF
	o//z64uNeFyNeoFKsLTCDr4zB/O9GH1L8OxSkT+AU9GCOOlet0mmyJLLZJPd+Z+YKZncB5ClZVh
	m08EneBWer4BkdYIgydoEd1YF49Tyk0xZbAN+ZmJGL3fSNE6pcjlQ2nCJX/0TyKR0NbyuekHoL1
	nfVeJHBh6qTHGrXNCSZBTmE8KPlh9M/mmXqediv+ubkxTgENvQCglwq1Dnc7IRWd4BeT79sbLhp
	0aVSiDbAUN90ZrfWWFgonDB6b1h5pytAwRwE/rDyul8wbutOLbIPBrEDB6friUfpHmbggxwKjn8
	7iARvbqyZOgPw5Qlyn1OJBVlG6rp+iA+JlllekXTbJijbzBpncg==
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr25503188eec.1.1798710356892;
        Thu, 31 Dec 2026 01:45:56 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:56 -0800 (PST)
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
Subject: [PATCH v2 2/7] drivers/perf: riscv: Restore event state on SBI START failure
Date: Thu, 31 Dec 2026 17:45:37 +0800
Message-ID: <20261231094534.8784-11-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014557_936294_96593C6C 
X-CRM114-Status: GOOD (  15.45  )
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

riscv_pmu_start() sets prev_count for the next period before asking
SBI to start the counter. If START fails, the counter still holds
its old value. A subsequent read can charge the difference to the
new period.

Mark the event stopped and up to date on failure so reads use the
saved count. Treat SBI_ERR_ALREADY_STARTED as success.

Check the event state before enabling user access on start or mmap.
The overflow handler temporarily sets PERF_HES_STOPPED to read the
snapshot. Mark the counter for reload with PERF_HES_ARCH at the same
time so a concurrent mmap can still enable access on each CPU.

A failed reload leaves the user page index at zero. Keep existing
access until unmap or counter release since the interrupt may have
preempted a reader that already fetched the old index.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Fixes: cc4c07c89aad ("drivers: perf: Implement perf event mmap support in the SBI backend")
Link: https://lore.kernel.org/r/sashiko-outbox-292541@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2a86bb4dba..ab8f830e8d 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1140,7 +1140,12 @@ static u64 rvpmu_ctr_read(struct perf_event *event)
 
 static void rvpmu_set_scounteren(void *arg)
 {
-	struct perf_event *event = (struct perf_event *)arg;
+	struct perf_event *event = arg;
+	int state = READ_ONCE(event->hw.state);
+
+	/* A counter awaiting reload is only temporarily stopped. */
+	if ((state & PERF_HES_STOPPED) && !(state & PERF_HES_ARCH))
+		return;
 
 	if (event->hw.idx != -1)
 		csr_write(CSR_SCOUNTEREN,
@@ -1170,9 +1175,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event *event, u64 ival)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->idx,
 			1, flag, ival);
 #endif
-	if (ret.error && (ret.error != SBI_ERR_ALREADY_STARTED))
+	if (ret.error && ret.error != SBI_ERR_ALREADY_STARTED) {
+		/* The counter still holds the old period's value. */
+		hwc->state |= PERF_HES_STOPPED | PERF_HES_UPTODATE;
 		pr_err("Starting counter idx %d failed with error %d\n",
 			hwc->idx, sbi_err_map_linux_errno(ret.error));
+	}
 }
 
 static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
@@ -1556,8 +1564,8 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		 */
 		overflowed_ctrs |= BIT_ULL(lidx);
 		hw_evt = &event->hw;
-		/* Update the event states here so that we know the state while reading */
-		hw_evt->state |= PERF_HES_STOPPED;
+		/* Mark the counter for reload while accounting for the overflow. */
+		hw_evt->state |= PERF_HES_STOPPED | PERF_HES_ARCH;
 		riscv_pmu_event_update(event);
 		hw_evt->state |= PERF_HES_UPTODATE;
 		perf_sample_data_init(&data, 0, hw_evt->last_period);

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
