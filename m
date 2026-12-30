Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA1C606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxdtGQ/b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=War0DY4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nwVmWy6NzJ4747op3y6o/6fULTJPEGIKyZoDBBfzKY8=; b=cxdtGQ/b5ihM76/t9lshHjXmDl
	qJ+6TWuEZl0tv/lzwH1D5T3yzqWufdzYdo0IQkcMgnMdBCE2xKT6lnsKERsiRwO+Y7tWb4WSNLdsu
	9h3GwXBtsFVIg3FFK8gN+B85ffm3+oiaYHCOHcpKsHi5kpXjPDyeM5CheMkf804miiZfFk/z/4YsO
	+kiMuEufAvu5krdve118dUJMymS/b2UEUPeoEZXUQd2uyC5gMjNlt18xxl4q3PbqcpM2rMKbs7mlZ
	LOuaZjafJSpk5L4YPf0pCyekfmVZa4zvnbUV+UykoU6FgJcP7ysvBdsJR3OFtz1yc5lIlk9VX0mLS
	RRSjci8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGQ-00000005FRM-34Qk;
	Wed, 30 Dec 2026 08:42:30 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipGP-00000005FPY-0kih
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:42:30 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6764157c88.1
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620148; x=1799224948; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3myJQMnk32Z/o08OlzSaYVQ1VJJWsqFg2XzgHL9RJNU=;
        b=War0DY4ZTJfqOObmthcYZ0L0+1L1WTvOaHUGkzIkBSh8Av8vJnmg8NnbzsfO9h+btx
         kFiviPV426G6bhM8nCHWZtlMov0SK5iNCxxmPnd6qoCdhADC/q6Z7G/IVpN+Q/oEbyqH
         LpwYatt8qjzMBmHvb/QnLhl9QpTMsJhxwLDl2oTOl0E3JUGmtCq03UL2Rz351LmazeWC
         GFd1Jvm/FJUFpBmhxQzpKYjfiJxin3dWajeBXEN/pImxUSvmjGWij/HbJkUe7FQkTjCe
         8w9BMxjdFPayiQ/HhyyRC19MXJzfj/CTES/QQGmxZHiEwKh8qWptKHUlmhck69T2jpjF
         qjIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620148; x=1799224948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3myJQMnk32Z/o08OlzSaYVQ1VJJWsqFg2XzgHL9RJNU=;
        b=cGyh1RAAg0KenImdefEQ4VAPBn7Hf3yGR/ceR+OR3FO46i7CmovLQp7hFzIhq/8aZQ
         APlk3p+7Gp1l/l7s6W0anPyCeK6hTH3RcePR8tMc+2C0dlHUszs4wZfXJ7y8rSVl3/pL
         fTsS47HOkHsf3c/Qxq13K09EG2a40tQtrSuITfTKLsyMc0wQUnpRqptBVh/SJhBCpO5V
         mernTuwi6TF4Gr8FmZTyOdOBiieZQUjIEHErBRyEr4rha8CwDyp8rjDZ9/4bjqmj40IK
         oHfDdY+LjvINgQ6MfO/mv9DQ7eqTNnI862zzDHyRxfC1EjxPNhdFIiPQ4Hl31/oVJY5C
         QM/g==
X-Forwarded-Encrypted: i=1; AL+hErFInETkSFNqOlvIjP2l468k1hoY3KhhW0w+WcLIXN11+Lyi63qYM2w4skj0WBXefnFyFmfdQ7C/o9j1eA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEYUt0B0HQx09yyzDxrvRxbw0YFsfoKUvFb3+6P2/BZjKPT/HYG
	/EvEw+NBunxdYM3/nA+TGRN0Ytfap481QijE4YdM7rTM9pm950B/t2kX8A2G1MHJypU=
X-Gm-Gg: AZFdTZe6r1wgEeo5cZzz/I4Q9ZGmR9PaLc7YbRIjXQ/AuefYMZ0iIum5i00eH477MRg
	hL965EhDr680Gi5Dn0zW/fD63ACtTHxcYHwp9Jg+b2GBEqcmVBzEXBAbRYpgpP3vwLj0fQ3cQg1
	NwdsgPya2g2zGDpWX3JoLZv8HNP9eyMSFBdOB4aFzs43zPvG3iIakMkadty8B6Q/Ym0kHU6ZKef
	gxJDsgiOpF9UQzdDtQUpSkNJEGhqx2QW6pzjubUon3D55UNcc2863+/8MfNHHymP5qK1BFodBoU
	ClIVW0obz7Frfn0ALKEhMWTb2oeXVmqWAPPE4+YMKGfcsQ+ehXj6GNZqPYJ4pR2wg9tw7FnL07O
	QRq3Mxivg23udeQBTebTI/jG7HFlh9HuNwQcyscdoh71OY/i6tAxWQFjfi0uDkRgXzZIwIlRovg
	mp/UochG3CudJaROhSXSIWalHQ+PJ5rZJ1i70dUPnUPHwdNe93yWK2aZ+ujmBzyo8GcbT6iBMYS
	EVjYCKHmeRH8MZYWWR+lTZhrU0UJs09080krje0vm9oIBxEhs9rrkNUPA431vYfvwgy8qYRTpeq
	w2xdJsQJYcN5hu78bnWBuhERPTU4fg1L5DMTKgebmb40DGPXChowWeIn8w+YiHdV7vlXhZVfsxd
	mO3rNSLiiRC0kTKpukxX1Kofc8Z2T
X-Received: by 2002:a05:7023:a5c:10b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1c8b7cd377amr25775237c88.14.1798620148103;
        Wed, 30 Dec 2026 00:42:28 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:27 -0800 (PST)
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
Subject: [PATCH 5/6] drivers/perf: riscv: Resume counters on an empty overflow interrupt
Date: Wed, 30 Dec 2026 16:41:59 +0800
Message-ID: <20261230084153.81032-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004229_217851_1F43AB83 
X-CRM114-Status: GOOD (  13.26  )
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

An event can overflow while interrupts are disabled and be scheduled
out before the IRQ arrives. Resetting its counter can clear the
overflow bit while the interrupt remains pending.

The handler pauses the remaining counters before reading the overflow
status. If the mask is empty, it returns IRQ_NONE and leaves those
counters frozen even though perf still considers them running.

Resume the active counters before returning IRQ_NONE. When no counter
needs a reload, use SBI START with both initialization flags clear so
each counter continues from its current value.

This also preserves the counts if KVM stops the counters but fails to
write the snapshot to guest memory. In that case the driver's shadow
copy contains zeros, which would overwrite the counts saved by KVM.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index b5c8b4f6ed6f..1cb0dc12133f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1457,7 +1457,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
-	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
+	if (ctr_ovf_mask && sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
 		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
 	/* Counters that did not overflow can resume without a reload. */
@@ -1552,9 +1552,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 */
 	ALT_SBI_PMU_OVF_CLEAR_PENDING(riscv_pmu_irq_mask);
 
-	/* No overflow bit is set */
-	if (!overflow)
+	/* The event that triggered the IRQ may have been scheduled out. */
+	if (!overflow) {
+		rvpmu_start_overflow_mask(pmu, 0, 0);
 		return IRQ_NONE;
+	}
 
 	regs = get_irq_regs();
 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
