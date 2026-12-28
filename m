Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F1D606A686
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 20:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e2W6ObPT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YO1lpr2G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QIHOkx0jpuY5B/n5tdFRB5eUqcKdQC53jz5MIE2CfRE=; b=e2W6ObPTBtelwtEM8/MjXpXSYd
	hy6GI1Y9IybI0hS+rTkoeJz5BjIQp+IGEAgISN6c2ApQSOXrvLnkJ88QJ49PxsUX6EHn79664hQTq
	WVdqw70wJsKx77la2dumT3e21B/wWFsfMVeYZf3YJusjRv1MXfo34yTzKbQBY+pYuHqLv17L/fENu
	+jF82IbuBL2M7/8Da4KYhPGf8iKL0lC9n+Pl2s1xNipC9WlBy99zKbBmKN9pB31FseSfp022GJppH
	+CIjdGW15Sv5AKtVes1CcEDDoit2tR4YLct1u3T5VzjTWKMfDqr6qhJeRsGO9fqt94hzMZcFduZ6q
	QMaxmRHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQN-00000002p8O-0zw8;
	Mon, 28 Dec 2026 20:34:31 +0000
Received: from out-225.mta0.migadu.com ([2001:41d0:1004:224b::e1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQK-00000002p6B-1OmK
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 20:34:29 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=+aPCe69oZsK6K0IEaTvynx5l/tzDzsLSLp4z/Zv/l9s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490066; v=1; x=1799094866;
 b=YO1lpr2GL87bWqbqNxqelntTbkvCHciudkRZ9rFZsBE5r+AR59zwKRcYs8ulxvKzRD6ErWlg
 MlPPznGXj/PkuDV6jqaIQvBwVV4v+pN6VCtJB3gumipVEzcGjEUku1dICxViNE0/Vr4TSGcjinA
 P+Zlg3OygZgSwtgYnbPRAH2I=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id c7c6a9662cc862f7;
	Mon, 28 Dec 2026 20:34:26 +0000
X-Mizu-Trace-ID: c7c6a9662cc862f7
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:16 -0800
Subject: [PATCH v2 1/8] drivers/perf: riscv: Restore SBI PMU fixes lost in
 a rebase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-1-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_123428_538545_701E437C 
X-CRM114-Status: GOOD (  11.07  )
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

Restore three SBI PMU fixes that were lost during the counter delegation
rebase:

1. Restore the widened event config format from config:0-47 to
   config:0-55 across SBI and counter delegation modes.
2. Skip the SBI_EXT_PMU_COUNTER_START ecall when ctr_start_mask is empty.
3. Remove the duplicate riscv_pmu_sbi_available() macro definition.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 32 +++++---------------------------
 1 file changed, 5 insertions(+), 27 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 546f0912412af..d0973adfddf2c 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -68,20 +68,7 @@ asm volatile(ALTERNATIVE(						\
 #define PERF_EVENT_FLAG_USER_ACCESS	BIT(SYSCTL_USER_ACCESS)
 #define PERF_EVENT_FLAG_LEGACY		BIT(SYSCTL_LEGACY)
 
-#define RVPMU_SBI_PMU_FORMAT_ATTR	"config:0-47"
-#define RVPMU_CDELEG_PMU_FORMAT_ATTR	"config:0-55"
-
-static ssize_t __maybe_unused rvpmu_format_show(struct device *dev, struct device_attribute *attr,
-						char *buf);
-
-#define RVPMU_ATTR_ENTRY(_name, _func, _config)	(			\
-	&((struct dev_ext_attribute[]) {				\
-		{ __ATTR(_name, 0444, _func, NULL), (void *)_config }	\
-	})[0].attr.attr)
-
-#define RVPMU_FORMAT_ATTR_ENTRY(_name, _config) \
-	RVPMU_ATTR_ENTRY(_name, rvpmu_format_show, (char *)_config)
-
+PMU_FORMAT_ATTR(event, "config:0-55");
 PMU_FORMAT_ATTR(firmware, "config:62-63");
 PMU_FORMAT_ATTR(counterid_mask, "config2:0-31");
 
@@ -92,9 +79,6 @@ static DEFINE_STATIC_KEY_FALSE(sbi_pmu_snapshot_available);
 	static_branch_unlikely(&sbi_pmu_snapshot_available)
 
 static DEFINE_STATIC_KEY_FALSE(riscv_pmu_sbi_available);
-#define riscv_pmu_sbi_available() \
-		static_branch_likely(&riscv_pmu_sbi_available)
-
 static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 
 /* Avoid unnecessary code patching in the one time booting path*/
@@ -110,7 +94,7 @@ static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 		static_branch_likely(&riscv_pmu_sbi_available)
 
 static struct attribute *riscv_sbi_pmu_formats_attr[] = {
-	RVPMU_FORMAT_ATTR_ENTRY(event, RVPMU_SBI_PMU_FORMAT_ATTR),
+	&format_attr_event.attr,
 	&format_attr_firmware.attr,
 	NULL,
 };
@@ -126,7 +110,7 @@ static const struct attribute_group *riscv_sbi_pmu_attr_groups[] = {
 };
 
 static struct attribute *riscv_cdeleg_pmu_formats_attr[] = {
-	RVPMU_FORMAT_ATTR_ENTRY(event, RVPMU_CDELEG_PMU_FORMAT_ATTR),
+	&format_attr_event.attr,
 	&format_attr_firmware.attr,
 	&format_attr_counterid_mask.attr,
 	NULL,
@@ -606,14 +590,6 @@ static void rvpmu_check_std_events(struct work_struct *work)
 
 static DECLARE_WORK(check_std_events_work, rvpmu_check_std_events);
 
-static ssize_t rvpmu_format_show(struct device *dev,
-				 struct device_attribute *attr, char *buf)
-{
-	struct dev_ext_attribute *eattr = container_of(attr,
-				struct dev_ext_attribute, attr);
-	return sysfs_emit(buf, "%s\n", (char *)eattr->var);
-}
-
 static int rvpmu_ctr_get_width(int idx)
 {
 	return pmu_ctr_list[idx].width;
@@ -1427,6 +1403,8 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	} else {
 		for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
 			ctr_start_mask = cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
+			if (!ctr_start_mask)
+				continue;
 			/* Start all the counters that did not overflow in a single shot */
 			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
 				  ctr_start_mask, 0, 0, 0, 0);

-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
