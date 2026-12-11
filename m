Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6B4606A325
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 09:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VKVqOU5K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Ts51XI9n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8o3Y31/rRKsG6XQmUqiOGtUGwrwroVBOV3js0sITCfI=; b=VKVqOU5Klf2dpxKLW0CuH6F9te
	3wUXY+eZynzOkEdvb4x5JXNiZMrDYWje1r3129ATmtOOS6cC1D5cga/nhD0VLU4n332mjBedyz33Z
	IQXmKb5Uhb++kWY+LCbNzH8tN7lrePbEitR83ECsJ3WXTZLTdTG/aAudgMP1RVUGaHzlqGf9YqJGc
	Z6HywodvGUsndZe0H8wXRewgv8ifRHc5oUdu7RPAUJWswZScHbMU8Wgip5G0H6NVvRxtr6R+fKho+
	KktCCFyIZRvRnkfFZYh4zveGGd0lcQ0IkH1iEcir6ahPDCAW/UdWb64R4l8wsuQzMyD39MGmvXwbO
	5rH6MAaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnU-00000000Ccs-39RA;
	Fri, 11 Dec 2026 09:20:12 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnS-00000000CbH-0V7I
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 09:20:11 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a2b7;
	Fri, 11 Dec 2026 17:20:07 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: fustini@kernel.org,
	guoren@kernel.org,
	wefu@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: thead: Unregister TH1520 power domains on removal
Date: Fri, 11 Dec 2026 17:20:06 +0800
Message-Id: <20261211092006.1139287-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2646717b403a2kunme3c49137b61d9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCThhNVkxDHhoeGE5MH08eTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Ts51XI9nRrJLe/PgTOmNALC9kJjz8e/+i3EGSM9Jvnp8YmnYDcwJVEqOZYb7oCO//RYac7D71uIVJRQrsaUiSlRjNL95KGABBmslkjJA6hXwvTC6HvBNjWna5yIeNQ7UaGCrA+O2Dy+mJyyo2vZxAVbvhdfpU2ZfydYAfNnDzxo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=c52xDrqESUJ9PSNEInHAA3g9qVJ9tnmYoyTp+4IG6U4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012010_407886_AC37198F 
X-CRM114-Status: GOOD (  12.14  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The managed power domains are freed on unbind while the OF provider and
domains are still registered. Pair the mailbox channel, domains and
provider with cleanup actions so the auxiliary children are removed
before the domains and the channel they use.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: dc9a897dbb03 ("pmdomain: thead: Add power-domain driver for TH1520")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/thead/th1520-pm-domains.c | 63 ++++++++++++----------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/drivers/pmdomain/thead/th1520-pm-domains.c b/drivers/pmdomain/thead/th1520-pm-domains.c
index 3d1a959f59f3..40b844f95689 100644
--- a/drivers/pmdomain/thead/th1520-pm-domains.c
+++ b/drivers/pmdomain/thead/th1520-pm-domains.c
@@ -85,6 +85,11 @@ static struct generic_pm_domain *th1520_pd_xlate(const struct of_phandle_args *s
 	return domain;
 }
 
+static void th1520_remove_pm_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
 static struct th1520_power_domain *
 th1520_add_pm_domain(struct device *dev, const struct th1520_power_info *pi)
 {
@@ -101,6 +106,9 @@ th1520_add_pm_domain(struct device *dev, const struct th1520_power_info *pi)
 	pd->genpd.name = pi->name;
 
 	ret = pm_genpd_init(&pd->genpd, NULL, true);
+	if (ret)
+		return ERR_PTR(ret);
+	ret = devm_add_action_or_reset(dev, th1520_remove_pm_domain, &pd->genpd);
 	if (ret)
 		return ERR_PTR(ret);
 
@@ -185,6 +193,16 @@ static int th1520_pd_reboot_init(struct device *dev,
 	return 0;
 }
 
+static void th1520_pd_remove_provider(void *data)
+{
+	of_genpd_del_provider(data);
+}
+
+static void th1520_pd_release_aon(void *data)
+{
+	th1520_aon_deinit(data);
+}
+
 static int th1520_pd_probe(struct platform_device *pdev)
 {
 	struct generic_pm_domain **domains;
@@ -198,17 +216,17 @@ static int th1520_pd_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(aon_chan),
 				     "Failed to get AON channel\n");
 
+	ret = devm_add_action_or_reset(dev, th1520_pd_release_aon, aon_chan);
+	if (ret)
+		return ret;
+
 	domains = devm_kzalloc_objs(dev, *domains, ARRAY_SIZE(th1520_pd_ranges));
-	if (!domains) {
-		ret = -ENOMEM;
-		goto err_clean_aon;
-	}
+	if (!domains)
+		return -ENOMEM;
 
 	pd_data = devm_kzalloc_obj(dev, *pd_data);
-	if (!pd_data) {
-		ret = -ENOMEM;
-		goto err_clean_aon;
-	}
+	if (!pd_data)
+		return -ENOMEM;
 
 	for (i = 0; i < ARRAY_SIZE(th1520_pd_ranges); i++) {
 		struct th1520_power_domain *pd;
@@ -217,10 +235,8 @@ static int th1520_pd_probe(struct platform_device *pdev)
 			continue;
 
 		pd = th1520_add_pm_domain(dev, &th1520_pd_ranges[i]);
-		if (IS_ERR(pd)) {
-			ret = PTR_ERR(pd);
-			goto err_clean_genpd;
-		}
+		if (IS_ERR(pd))
+			return PTR_ERR(pd);
 
 		pd->aon_chan = aon_chan;
 		domains[i] = &pd->genpd;
@@ -240,27 +256,16 @@ static int th1520_pd_probe(struct platform_device *pdev)
 
 	ret = of_genpd_add_provider_onecell(dev->of_node, pd_data);
 	if (ret)
-		goto err_clean_genpd;
-
-	ret = th1520_pd_pwrseq_gpu_init(dev);
+		return ret;
+	ret = devm_add_action_or_reset(dev, th1520_pd_remove_provider, dev->of_node);
 	if (ret)
-		goto err_clean_provider;
+		return ret;
 
-	ret = th1520_pd_reboot_init(dev, aon_chan);
+	ret = th1520_pd_pwrseq_gpu_init(dev);
 	if (ret)
-		goto err_clean_provider;
-
-	return 0;
-
-err_clean_provider:
-	of_genpd_del_provider(dev->of_node);
-err_clean_genpd:
-	for (i--; i >= 0; i--)
-		pm_genpd_remove(domains[i]);
-err_clean_aon:
-	th1520_aon_deinit(aon_chan);
+		return ret;
 
-	return ret;
+	return th1520_pd_reboot_init(dev, aon_chan);
 }
 
 static const struct of_device_id th1520_pd_match[] = {

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
