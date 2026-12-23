Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C965606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yox47fAN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=YiplY5Ri;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fZq0VAMY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ps1+OtJd6Vo1BoqmjPuqD3R/dvlOQuoiSqNAMJHoaQI=; b=yox47fANuKeHmoMKKp/ypRCsHY
	Dg5eO4t/riI9t3fA4a3IdNWI+oKJR70Utg8ZYNAR06p+I9CAH9TIFmNOlClaMRuePxp1lbCavGP4A
	yBtBbiCPEzKTipAppDpL7YE03vRC4GgkBiv1cD1iHgk9OFYRb/zYJhTsVUxM2El1a9jUc+zum13yX
	2zZYt4/eOux5JgkSmO7Y46P+P8Dy7EnWvO+R/q9GZJjI6Ob5pwCS21/lPDqf14VVr0BVtbvOKDcCr
	tWVR18o8b2myjur0SAMUYS/9UWfE+R6tUBi3NyhZKgGdHy8RPcdVbZpmu8tE3TZuwSGNgRMd5nh+G
	Sm2zpJxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDH3-0000000CF2X-40F0;
	Wed, 23 Dec 2026 03:44:22 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEK-0000000CCxk-01sq
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=; b=YiplY5Ri/zKYCvJsPXLEn4yBqR
	pzGKf4WAiywR0HxIwPP0FZNDNvteOl+K/6MxEbYJbKE81XWIk4PAbURGss6eZ4cuB25mFfKnFiYrS
	MbA8mVZI4skTDJydtO+gq/BGrSYvs9wrfYDbLaJOQE4AlbN9YLFB7zZxSrtvKP5MVLowDpoIelyqb
	bzA4ci7PAEvqESS9b6XZueP7rD8aXFCkKqUTG8DZubjs64fKMKriA25K760WnzN3NlRNriTuPi9R1
	r4BH5U6FcTeymO+ZYKsUVQlmg7Iy9dl0VpdWclTC58MiThqlkFyNHlvMZRObpNvOPFkh0hc75sf+w
	LgdHunuQ==;
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEA-0000000759m-3qEw
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:29 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8f22973cad1so713429b3a.2
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997281; x=1798602081; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
        b=fZq0VAMYDyIMgU17TihMwzlgtfLT2fiQTdLUSVgkwIRV2YkcgnxMgn1EqPEVT/SJEZ
         ITOtqz+GHzCx8xYUt0zK6DYMKK/Ym3NyuU8lwaN87gvDM7c6bxECQ8LKvHLzUhBkZYUo
         FfiS1xOw+FiZqqtKuyomK7IYx+UjQAJxglNPsRcHnAMrNfNvyEPGx5nrZYQ9mxClR3z9
         OFEmIxx+cBdla/Dc9C+8IKK14UaCo1+d0M49MiK0AgQoryzt2xb1qqGMSf26IQq5zO9Y
         SQswoROrs4Nut8HruHGLqDHmP/zAHHJv56mOg4g0dkIixs4+4Jh4htx+qqtKqbEsdh43
         mQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997281; x=1798602081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
        b=aMRw1kZyzba57QaOqNmvak8Q0zI/1HBVEU6Bc1Rvk8lUZGhWqcpwR545VOF6UysRMc
         /spfLBEkS5chqGTBvim236u70183GyVrbk66b6MmtD3QZVpFFeIalLwz5Lk//I5wuKvE
         dGOzAcK3d/bS92pkJT74Ez0JyvI5PsYQitxzoEk2toQxBBlMq0JWMvadUgiEGKt/0Qh5
         oNFPh1PB3Kab+bdNGtMjHZU8xQ5b1HPmn9aGa5F3rpoYYf39UWWxef05OYWQQgZoP8Mf
         fMHd7ukLo694LsWAhvFpyNQFw9+j8xIPMNzhIUux0RER8wSX8TGr6n9J7KfzHfr6Z/kI
         9otw==
X-Forwarded-Encrypted: i=1; AL+hErEgh2B2Y6kEYTzxMjMvlIm8Av94lV7B9+3BiubYjVlleSV7+xA5kGCdXRzl8M6S2Bzg8oNIxMiORQ5PZQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH6Gh123ht6EmrxGA6dNrtUF02YkRUgLd50uhKvQJqY4N1Kh0xE
	FZmOIpFvsqELpIno5SLbsPXRVzefUkXs65MpBIrfQ0au0PP2Jcy0y8xhaQgxeZFczLY=
X-Gm-Gg: AZFdTZeJlX45bW2YBG/eal3wvt1wxVvTdTvEXS8G79l77ikb73i5e4aMVRsYLHwhD44
	nUnmSn1eMvPuQFbEhccVnZUnzGx8HvjWo0Rotu92lXK9vqNUhW1vP3eXTCFsyGTO0P69jKgkQXF
	i9M7phIpJTZReu7jxee0lHG35gdvXnqGbgZZ8HH78qEBBGpjwOArztwC7MoZfsLLkIr/7sdO02T
	M0VkRslVCdRkk4CygPPfz1hh3F+wck5wYCjIpkOXLyktM3lfhr1S3f8AOfBDmH8UzZ/cdwskFUh
	x3cKZI2Gans+62JMS+dWXomM98+/YzQ5ramUQdewYJEoZmp6YoGPBzrOyn+EoMtVLWj6XR0fvwY
	sGQXheKys+pPHYJkJO6rnecWuS97kcebu4nFGNW6OIJyeMg9xF8OTp3lElvXLkWG43Q+MORbYco
	xIRyOCnW11kAAw+JQvcsK8zTLIFpoWXYg0AHQs5Furjrc1iiqh6IFyMv2VR/pn1n+efrRnWsl6x
	syLKS96Xm94GO5hHFF2cQu9DnumI8KUdrb+ce476epKlkYJNfIuImB1y6zhALmP51KnBT2b4pOL
	qQ50PG/+sloGEUTGQeZGeZNfY4xd7SwOyUk82TTMZSuFsBCT9Wq59E1sWlnIQfWHCEe6G/QHvWW
	YmFacIzA38+Q5
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr3449876b3a.57.1797997280666;
        Tue, 22 Dec 2026 19:41:20 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:20 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 11/25] arm_mpam: Set the request PARTID limit for policy groups
Date: Wed, 23 Dec 2026 11:39:06 +0800
Message-Id: <20261223033920.69380-12-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034123_174897_D7037599 
X-CRM114-Status: GOOD (  15.55  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Separating request PARTIDs from allocation entries gives policy groups a
wider request range. That range still has to fit all requestors and
MSCs, including the internal range of any narrowing resource that
requires identity mappings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 68 ++++++++++++++++++++++++++-------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bf62b5cb2..ffa4e542f 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -158,6 +158,7 @@ static DEFINE_MUTEX(mpam_cpuhp_state_lock);
  * Generating traffic outside this range will result in screaming interrupts.
  */
 u16 mpam_partid_max;
+u16 mpam_policy_partid_max;
 u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
@@ -287,6 +288,14 @@ static void mpam_assert_partid_sizes_fixed(void)
 		WARN_ON_ONCE(!partid_max_published);
 }
 
+static u16 mpam_component_cfg_max(struct mpam_component *comp)
+{
+	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids > 1)
+		return mpam_partid_max;
+
+	return mpam_policy_partid_max;
+}
+
 static int __mpam_read_reg(struct mpam_msc *msc, u16 reg, u32 *res)
 {
 
@@ -469,14 +478,16 @@ int mpam_register_requestor(u16 partid_max, u8 pmg_max)
 	guard(spinlock)(&partid_max_lock);
 	if (!partid_max_init) {
 		mpam_partid_max = partid_max;
+		mpam_policy_partid_max = partid_max;
 		mpam_pmg_max = pmg_max;
 		partid_max_init = true;
 	} else if (!partid_max_published) {
 		mpam_partid_max = min(mpam_partid_max, partid_max);
+		mpam_policy_partid_max = min(mpam_policy_partid_max, partid_max);
 		mpam_pmg_max = min(mpam_pmg_max, pmg_max);
 	} else {
 		/* New requestors can't lower the values */
-		if (partid_max < mpam_partid_max || pmg_max < mpam_pmg_max)
+		if (partid_max < mpam_policy_partid_max || pmg_max < mpam_pmg_max)
 			return -EBUSY;
 	}
 
@@ -2121,7 +2132,7 @@ static int mpam_reset_ris(void *arg)
 		return 0;
 
 	spin_lock(&partid_max_lock);
-	partid_max = mpam_partid_max;
+	partid_max = mpam_component_cfg_max(ris->vmsc->comp);
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
 		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
@@ -2189,6 +2200,8 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	mutex_lock(&msc->cfg_lock);
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
+		u16 partid_max = mpam_component_cfg_max(ris->vmsc->comp);
+
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
 			mpam_touch_msc(msc, &mpam_reset_ris, ris);
 			ris->in_reset_state = true;
@@ -2198,7 +2211,7 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
-		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+		for (u32 partid = 0; partid <= partid_max; partid++) {
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
@@ -2949,6 +2962,35 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 				comp->scope_nr_intpartids = 0;
 }
 
+static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
+{
+	struct mpam_msc_ris *ris;
+	struct mpam_msc *msc;
+	u16 max = U16_MAX;
+	bool capable = false;
+
+	lockdep_assert_held(&mpam_list_lock);
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		max = min(max, msc->partid_max);
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			struct mpam_component *scope = ris->vmsc->comp->partid_scope;
+
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			/* The firmware-described RIS could not be configured. */
+			if (!ris->nr_intpartids)
+				return legacy_max;
+			if (scope->scope_nr_intpartids > 1)
+				capable = true;
+			else
+				max = min_t(u16, max, ris->nr_intpartids - 1);
+		}
+	}
+
+	return capable ? max : legacy_max;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3190,7 +3232,7 @@ static void mpam_reset_component_cfg(struct mpam_component *comp)
 	if (!comp->cfg)
 		return;
 
-	for (i = 0; i <= mpam_partid_max; i++) {
+	for (i = 0; i <= mpam_component_cfg_max(comp); i++) {
 		comp->cfg[i] = (struct mpam_config) {};
 		if (cprops->cpbm_wd)
 			comp->cfg[i].cpbm = GENMASK(cprops->cpbm_wd - 1, 0);
@@ -3210,7 +3252,7 @@ static int __allocate_component_cfg(struct mpam_component *comp)
 	if (comp->cfg)
 		return 0;
 
-	comp->cfg = kvzalloc_objs(*comp->cfg, mpam_partid_max + 1);
+	comp->cfg = kvzalloc_objs(*comp->cfg, mpam_component_cfg_max(comp) + 1);
 	if (!comp->cfg)
 		return -ENOMEM;
 
@@ -3274,16 +3316,9 @@ static int mpam_allocate_config(void)
 
 static void mpam_enable_once(struct work_struct *work)
 {
+	u16 policy_limit;
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3295,6 +3330,13 @@ static void mpam_enable_once(struct work_struct *work)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
+		policy_limit = mpam_limit_policy_partids(&mpam_all_msc,
+							 READ_ONCE(mpam_partid_max));
+		spin_lock(&partid_max_lock);
+		mpam_policy_partid_max = min(mpam_policy_partid_max, policy_limit);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 8bfc67997..e5a06aaeb 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -510,6 +510,7 @@ extern struct list_head mpam_classes;
 
 /* System wide partid/pmg values */
 extern u16 mpam_partid_max;
+extern u16 mpam_policy_partid_max;
 extern u8 mpam_pmg_max;
 
 void mpam_disable(struct work_struct *work);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
