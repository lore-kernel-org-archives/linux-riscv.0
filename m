Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C2C606A335
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCV/8cJ+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UQGliC51
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+nSwtplVxyJzcmWaZV9C9vVKUTfhQivcEfowPwtQDeQ=; b=lCV/8cJ+0ZXCBDYHYF/D+5ZCpX
	ZuJ6rWEHqx6gRAg+CCz3B9x/7LRZfodFniwbVy1Ua+ZtKTWX0gJmwl3t95L9M8ny8BNkV5pbBtQ8e
	5L9aiVPOfSigJJaeVogka1bemTti6YKeFQb8pXTpupQBYD1+tRoxg2SjS3OzEC6FRNEyN4pN5rJev
	b6/7LAHN9fjS5Ivlep/CLjIMnEdPSfYhzRxsXkIuUQWsJpGrMdJr2or7g3feVyR1Q6fpKr6Ta+YbI
	YGrHyRfsYHp5T/Me28lQoErOyNBbQtRw/ZFxQac6bK62t01wrcUW3sK5iYZT4148BwgqbHw9E8TFw
	RICZ+w3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGE-00000005FIN-1c6c;
	Wed, 30 Dec 2026 08:42:18 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGA-00000005FFj-2glS
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:42:15 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1a3c08d6928so8299068c88.0
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620134; x=1799224934; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
        b=UQGliC516aTlfXXwELKtelRr2bZZhtDRvHZmQ05XQQ4BORPmQ9bd4HQ5KUF90eN7l+
         /IAKW2yfYt42CQKefHq7KUJQX2FfTNuQLJX2eqxmEFXqUOeGr4te1kx5q4UAYgN60waJ
         FVN9sqvpIRvsTOeHzNuzZuY5uiy9YpzllaUg+UYL4mHIIV3SGT4FWnR+YRLmt7zyl52a
         BCmqyuGQbNoT1YghwE8/Ut3WAK/0LZfhjAmcZBvz8xUE06yoZU3IsL0hAB/1jJ6KgwlA
         8cjFc+yrUQRK4CkH1j8zhMlz3wUdGPgxciahufYI5duSGtMwzoH8ZOhPJvNiuEZITeth
         xG7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620134; x=1799224934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
        b=xFuByWiVJBovlJ9xbbboZT373Mxgho94BwtL7WQlIDVGPkmUVClFQkCZFOqhzN7tSW
         w1iQPODQ5tnJzU/Zlpr7cDZDGw/BtcjJrgBEztVkNsc6J1MdbW9IAWVOKTgASb94pjEK
         hHODJ9uTLsqYQH07OYuAHElDZ4xCck3Qq6I3pTcIYeJXtV+vrFqs2ru+6jxw+t5SPFQK
         GNNuqQ/Uf8AWHI7GIwqGG8W6ydKkeyaCSg6P8E5Ct34ZzV463KXKmKqNdiSeiZhrOqTb
         ApAvASFuVBRsg6oZG9IGXhZjUkxv5mMAB/RaD3CR0fYMCnd9au+cMR8g+6RQDVawmgxJ
         ehTw==
X-Forwarded-Encrypted: i=1; AL+hErEHReLOUjUAJXAdz/iEc6wf1/o0zGBGPIs3QOTK9DJw1zniAsvGd/HsrN/YyGoBGURnK0f8AZubm+3foA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH/7zwj3w3EFMCcrcmghAs+JWy7oORilb3bY9am1MEcH3g5io/b
	qFRzHR1nqRnCnWbmOpw0NQZUDzc/S05fN7WWkfV209wFGgNQkwU6nytNIUM60cilVcE=
X-Gm-Gg: AZFdTZefk1ftit8EzkSEKG2pGBkZCXn6nc7Vm0cD+v73Sg7OSn/ndlAxRK969AHLx1m
	4B72TQQvqO1k6Ujg3QxULvVcOnzzu4NpzXDWBa5SfcoKK1A3CuP8c0FvYSpUmboxrGZrAFf2vc1
	TDlBNo2mmccCGGFCZOhOROPZhnbj9lcADgFrZZeUgoy2HpPTiVdtONyLlo881nWGQHNiCSODp0m
	HNkbCbtv1Xf/yrwrrMtG9tBxvyMtkRoFA1ON7c3Sogi/cHTXI/PFvfNB+p98Cl9rkHGbjLM46U0
	6C+TAmvASq+1qgZBiN8xRoxGmut+dLXxmDEY5ceVbnV4ObAzvnPniAJwBCKB2f5oeU9UmVfw1L7
	RMEGPhG8wR+T5I0sbg4XuW8mFsOkTR0sTn7MfUh/DQrpvwl3IiCRLUXTbc7mK4TTdnqebhDBxbV
	XQSYs3cvtZ3Q5sY5Z0magFzgTKVZ8cCTk/tmOBFAHqYbG7nsGL4japgYCVVcaDWTU9omKDISUNT
	5YQfzzYWgc4iVZ7B5Kwmd8xU7733hD0z2jwewQ3DtrwEeKt7RedqaftITz2MOU9Km+Kt5AoLKn0
	1kS5gy+8+r55tOJ3eDctqASa24aomRfs+BeLuvNgZT1R8nQxQ2UYJb8bb4HVwkOq+HwysECLCZ5
	xxLC4YsoWkuuFKHTpoW0vN/L+Z1n4
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr23710916c88.28.1798620133654;
        Wed, 30 Dec 2026 00:42:13 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:13 -0800 (PST)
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
Subject: [PATCH 2/6] drivers/perf: riscv: Restore event state on SBI START failure
Date: Wed, 30 Dec 2026 16:41:56 +0800
Message-ID: <20261230084153.81032-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004214_688210_79A09C46 
X-CRM114-Status: GOOD (  11.18  )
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

riscv_pmu_start() clears hw.state and sets prev_count for the next
period before asking SBI to start the counter. If START fails, the
counter still holds its old value. A subsequent read can charge the
difference to the new period.

Restore PERF_HES_STOPPED and PERF_HES_UPTODATE on failure so that
subsequent reads use the saved count. Enable user access only when
the counter is running. Treat SBI_ERR_ALREADY_STARTED as success.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2a86bb4dba34..e106c24524d8 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1170,9 +1170,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event *event, u64 ival)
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
@@ -1786,7 +1789,8 @@ static void rvpmu_ctr_start(struct perf_event *event, u64 ival)
 		rvpmu_sbi_ctr_start(event, ival);
 
 	if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
-	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
+	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT) &&
+	    !(hwc->state & PERF_HES_STOPPED))
 		rvpmu_set_scounteren((void *)event);
 }
 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
