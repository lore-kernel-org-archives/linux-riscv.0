Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BEA606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBj90iMl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=uYoHLkZ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QxfrKwSsIeSocmUfOqxCwyP/FjClUynFKi/BWSuO2JE=; b=bBj90iMlGtsnbdlPpQWz3eCxby
	YgvMql+nWDSaYse7VEVK7RwBIHSwvl0UeN8KT0A/AwsR4QSzpp0HGu+Er2PwUeV2jHvRT0A9duOS0
	01roLuvfssLp/qDoNKO2ljxM5T7opXDvcIeviunN1NZNDDc0J/dCsO7cSBw9cZw4Jaw/3qENU5sYg
	SKIO9PYBFnsQrObu6RjFOi0lZL3AdioKyVbDli9WWI7pjRn6TMgF6yXb2/RyGZzrGQTR9zUqpgTY0
	+hWuBAgNRfBecJxdgVclRIjOIemM2MLqem289YNXJlWAe9NSwLYtQCpKRs4HOGAU1ik0q+UeGuAE/
	aCLkGXpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRa9-0000000ATFH-398Y;
	Tue, 15 Dec 2026 12:24:38 +0000
Received: from mout-p-101.mailbox.org ([80.241.56.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRa6-0000000ATEB-3maY
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 12:24:36 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpbp82HDBz8tr8;
	Tue, 15 Dec 2026 13:24:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337472;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ruM19OTLkf/uSxhlfwsZPbByN/EjRLXRkwT/eMFrDzc=;
	b=uYoHLkZ+pafniHWPmUqQEiMbs9G4f7rcAgucmIAiuENm5EvRYxXyEtp9P0SRuaNndV1BmW
	bzK5xLfqzH5sxJVVa3Pt2cznA/nqxYh+aTL2Wn6fsoAJTtpJZIn3RcObgFs1+tOCvZPZbl
	UKJJIBNit75KFRiwd7AGT1V6aeaWKweHF9hCaf61UbInVvabGG+SLe8vgOz+lUFRMx0Gb6
	io5/jT/aws4LTq2AVr5aDXst/0EqyyiigI3a3JegLZKMMkdcpc1LxhOJG8pw1KaPYxiyW7
	aT+qgrtXroQNlEPFc712fE+jq6+jZ1nrSiDkSTm+sXYSacjLWp3AQ0Yve8JVSA==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Tue, 15 Dec 2026 20:24:00 +0800
Subject: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
In-Reply-To: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Shuwei Wu <shuwei.wu@mailbox.org>, Aurelien Jarno <aurelien@aurel32.net>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=1887;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=UtYnIHSZ3aIn9WTk0+oWfGgDHhPoMsok2zlluj5Lcls=;
 b=EcDzOT7POfIxvNogY7DqN5FPW0Mzf+im7E2lGLkcVRbbyJsCUiGPoDKYE0+qOjLth/GvawqBI
 wAZIeVSE+0IBet5QlsaemQb6PBCGpnxP+qEbRLwWoUA1x9QXLh56gs0
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 7dd7f97cca40a74f551
X-MBO-RS-META: j6k7h73j5jrrnzffceqam8sedaurfm9u
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_042435_096017_D8BA3FA2 
X-CRM114-Status: GOOD (  12.28  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a sync_initial_opp flag for platforms where multiple policies
share a regulator. When set, apply each policy's initial OPP before
calling cpufreq_register_driver().

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
 drivers/cpufreq/cpufreq-dt.h |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
index eb15650f99bf..f4a861bc88dd 100644
--- a/drivers/cpufreq/cpufreq-dt.c
+++ b/drivers/cpufreq/cpufreq-dt.c
@@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
 static int dt_cpufreq_probe(struct platform_device *pdev)
 {
 	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
+	struct private_data *priv;
 	int ret, cpu;
 
 	/* Request resources early so we can return in case of -EPROBE_DEFER */
@@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
 		if (data->have_governor_per_policy)
 			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
 
+		if (data->sync_initial_opp) {
+			list_for_each_entry(priv, &priv_list, node) {
+				ret = dev_pm_opp_sync(priv->cpu_dev);
+				if (ret) {
+					dev_err(priv->cpu_dev,
+						"failed to sync initial OPP: %d\n",
+						ret);
+					goto err;
+				}
+			}
+		}
+
 		dt_cpufreq_driver.resume = data->resume;
 		if (data->suspend)
 			dt_cpufreq_driver.suspend = data->suspend;
diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
index fc1889aeb4f1..e926298520fa 100644
--- a/drivers/cpufreq/cpufreq-dt.h
+++ b/drivers/cpufreq/cpufreq-dt.h
@@ -13,6 +13,7 @@ struct cpufreq_policy;
 
 struct cpufreq_dt_platform_data {
 	bool have_governor_per_policy;
+	bool sync_initial_opp;
 
 	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
 					    unsigned int index);

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
