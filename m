Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F09C606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QcGhvkSS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=c9lBkKQA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=crQ3ZL8k7QqvjK0YrOHlwLCb5fgTN8SUHT9XWQyJToQ=; b=QcGhvkSSOUFwJzAflXhhS5BJvi
	VWu5gu2p+f2L8lZRbzd7t0jnKsemxi7woT/IFC7YMEwLp8V/XXQuB303c9sgrprixlOlCPGw6KDPh
	7gUh7Pyt2iAosSGTqfuwRChipYghHHQa27C4MnGPikI4pEP/W+kS+RECLTsh6yujGnEDq+im2+Crf
	fHxQJgcML3op+bVcH0VAAkbytjnW8lCB8S83hBTS6aYCOTLCwzbzgNoDWXMAj0fOaITlxdB4cvtR5
	nFhd4KQE+CfHM3jseR+TKuxtO2qsSMn6Jcj297Rwc9okq1aavgnF/zW7Q360/RJBxZiD3o/8SGKQq
	5uNZkDmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDHs-0000000CFR9-4AzO;
	Wed, 23 Dec 2026 03:45:13 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFE-0000000CEA6-2V0Q
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:29 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-89d6bd67045so760975b3a.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997348; x=1798602148; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKxWdwxmct+rr/YaCltMeNlIxAZ1Dptg70GVMluZNds=;
        b=c9lBkKQAnkbLgMQ7pw4RlcPVmp7UMe5F38EOOZeqpwkRMNqgXepa4/WXDiY8YNsoWT
         78PGI9aQl4OWpMHk9EDNKqNa7JPGnzyfAetQeJsflwk9tOvo8qX49i8HLeStllu1UTSQ
         Gq0i4kERn2BBuc+B4ps+JHRKr6oCKM3X6yzU0fKKN5vFPAJ68nrw8wh7GDEte60jv5kw
         JnQmFn5Y8G4ZDmsh3SeukrQUT5XSNx5zPdtM1cPMiTYXM895YCxrKxFBYQfHbLM/EGcN
         2I5mDoeXWuq2IPqD8Z4DTOAPo+aOwxnKmww6CLkV3vMIl6EZmpnPbVGfle7Cb653jlyo
         p/Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997348; x=1798602148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKxWdwxmct+rr/YaCltMeNlIxAZ1Dptg70GVMluZNds=;
        b=Z5nPAhldQia0G+aWsPg4gqCssJBozmMg+yw0WTWwjVV3kQlgrtLqnvjZaQ+0el1jY2
         jVsQYYUQpaJ5mFqVsME1JmZH+QYw/s/CTdh4fozZ7DYqwiEMy0tVEKUguHethREnZXN2
         Nywwapf0JQclehuHWIcX8IS1dUI3HqchtjiP1Y65TplsaG3rhciiJ1WKdgumVYYASH1X
         +lI+j76pZ+fzgb2rEgyxEM0tuY0X6qCFsy5cOv7AC4kpmEznSBiDgoI/UDuNJrUGFC3L
         ituXlmtx7TPFdmqG45sChFbubFuweN3EwDOI72j1jq6NHNnLm2w2lDha6wwO3vuEZxK+
         e27A==
X-Forwarded-Encrypted: i=1; AL+hErFqEdgmi2O3InJlJYuKt8jdQglzERwmUXV2zrLPJ3qjS/yL4VIp0zyGUqRsmqj7bF+DQGYqHSEvq7sECA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdb82qyy84eKlHchHLaLAZScrPfCI8JO2HjDy7F7BXW3ISOZMj
	2FQrcabUQz1ikj2dXtGXi99qnMyGVTa84KTHMlj820udGLbF/AA1/dArym8JxVmDQOU=
X-Gm-Gg: AZFdTZePLw1t1Vh4QO12I+D8NUXn7Ho37nSlCOLOwnvMQwEIDi7WSYljl+wAsRzO3/X
	K2JgOoSoGGPNXdcNpwfKk7s/zjsO2RoEKbhwg8cobosfkWshLgWjK645IT80w25KpknqzS62qRr
	0/LJ2J/6Do5R0abB7XM7XvaM6IZeZkokF9/kQxlCu7iYPpe9p5Vn1ebpbYFQykoCdzY+BCBmp6P
	tjYmrMrVuxOkoRUlsScf306HMhUa5dPMfe9XrY5mV/6HCLPGk2GiWzunjud77wkoGDbcRXxi/MG
	kHDxRPEtD1UpdvQ9EVpR6HA6ZN800lRq5uzhfu8nC2wkZHTueglWalx2Z2RHAQhjGyAlmj9R/X4
	zwMt+jFPYLMwE2SP+3qnru7h9wwjUgDrF0nE7CxQ6D6Qd7+yaxkyV7FWpsF4YTNwbY4NM6fs673
	toGM/wZn3pdojtoxnj4K/Ef7ADLMyzwA8y4b49gx6aZR9lRbYvPxHgrFldLoU0prwDupGbjNTUx
	H4COZlawiFakFCSS2J7QypMF6yFWcvjwDviO0u7SIcx/dzEpmQ+aB8+I/7pdUGCQeIMjUeByrlQ
	cGsTaAZuz8CzLWhGQd1IHRadd73N1mYx6cKs51N+1TfGm+VEj9HlLD6Uyi+j/BZkp6JTRGsY1Fd
	F7oEgRj+skB+P
X-Received: by 2002:a05:6a00:aa89:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f26fc40030mr3496536b3a.34.1797997347676;
        Tue, 22 Dec 2026 19:42:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:27 -0800 (PST)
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
Subject: [RFC PATCH v2 18/25] arm_mpam: Read and write allocation settings using the mapped PARTID
Date: Wed, 23 Dec 2026 11:39:13 +0800
Message-Id: <20261223033920.69380-19-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194228_668842_944B7E60 
X-CRM114-Status: GOOD (  22.53  )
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

A request PARTID can select a different internal PARTID. Resolve the
mapping so reads of schemata show the group's effective settings and
writes update the entry it actually uses.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  |  60 +++++++++-
 drivers/resctrl/mpam_internal.h |   6 +
 drivers/resctrl/mpam_resctrl.c  | 204 ++++++++++++++++++--------------
 3 files changed, 182 insertions(+), 88 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 4bb3ff3fc..dac19c62c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -291,7 +291,7 @@ static void mpam_assert_partid_sizes_fixed(void)
 		WARN_ON_ONCE(!partid_max_published);
 }
 
-static u16 mpam_component_cfg_max(struct mpam_component *comp)
+u16 mpam_component_cfg_max(struct mpam_component *comp)
 {
 	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids > 1)
 		return mpam_partid_max;
@@ -3281,6 +3281,55 @@ static u16 mpam_binding_intpartid(void *binding)
 	return policy ? policy->intpartid : 0;
 }
 
+/*
+ * The resctrl group lock protects the returned policy from being removed
+ * while the caller is using it. A tracked default binding has a NULL policy.
+ */
+int mpam_lookup_policy(struct mpam_component *comp, u16 reqpartid,
+		       struct mpam_policy **policy)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	void *binding;
+
+	*policy = NULL;
+	if (!reqpartid || !scope || scope->scope_nr_intpartids < 2)
+		return 0;
+
+	guard(mutex)(&mpam_policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+
+	binding = xa_load(&scope->policy_bindings, reqpartid);
+	*policy = mpam_binding_policy(binding);
+
+	return !!binding;
+}
+
+int mpam_read_policy_config(struct mpam_policy *policy, struct mpam_component *comp,
+			    struct mpam_config *cfg)
+{
+	struct mpam_policy_config *config;
+
+	guard(mutex)(&mpam_policy_lock);
+	if (comp->partid_scope->policy_mapping_failed)
+		return -EIO;
+	if (!policy) {
+		*cfg = comp->cfg[0];
+		return 0;
+	}
+	if (policy->scope != comp->partid_scope)
+		return -EINVAL;
+
+	list_for_each_entry(config, &policy->configs, list) {
+		if (config->comp == comp) {
+			*cfg = config->cfg;
+			return 0;
+		}
+	}
+
+	return -ENODATA;
+}
+
 static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 				     struct list_head *mscs, u16 reqpartid,
 				     struct list_head *changes)
@@ -3505,6 +3554,15 @@ int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
 	return mpam_change_policy_bindings(reqpartid, &selection, 1, true);
 }
 
+void mpam_policy_disable(void)
+{
+	if (!mpam_is_enabled())
+		return;
+
+	mpam_disable_reason = "Failed to retire resctrl policies";
+	schedule_work(&mpam_broken_work);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index a9f019be7..610a140c1 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -542,11 +542,17 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+u16 mpam_component_cfg_max(struct mpam_component *comp);
+int mpam_lookup_policy(struct mpam_component *comp, u16 reqpartid,
+		       struct mpam_policy **policy);
+int mpam_read_policy_config(struct mpam_policy *policy, struct mpam_component *comp,
+			    struct mpam_config *cfg);
 struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
+void mpam_policy_disable(void);
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index a2ccd25c6..1e79b03e3 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1409,136 +1409,166 @@ static int mpam_resctrl_monitor_init(struct mpam_resctrl_mon *mon,
 	return 0;
 }
 
-u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
-			    u32 closid, enum resctrl_conf_type type)
+static u32 mpam_control_value(struct rdt_resource *r, struct mpam_config *cfg)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_props *props = &res->class->props;
+
+	switch (r->rid) {
+	case RDT_RESOURCE_L2:
+	case RDT_RESOURCE_L3:
+		if (mpam_has_feature(mpam_feat_cpor_part, cfg))
+			return cfg->cpbm;
+		break;
+	case RDT_RESOURCE_MBA:
+		if (mpam_has_feature(mpam_feat_mbw_max, props) &&
+		    mpam_has_feature(mpam_feat_mbw_max, cfg))
+			return mbw_max_to_percent(cfg->mbw_max, props);
+		break;
+	default:
+		break;
+	}
+
+	return resctrl_get_default_ctrl(r);
+}
+
+static int mpam_control_config(struct rdt_resource *r, u32 value,
+			       struct mpam_config *cfg)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_props *props = &res->class->props;
+
+	switch (r->rid) {
+	case RDT_RESOURCE_L2:
+	case RDT_RESOURCE_L3:
+		cfg->cpbm = value;
+		mpam_set_feature(mpam_feat_cpor_part, cfg);
+		return 0;
+	case RDT_RESOURCE_MBA:
+		if (!mpam_has_feature(mpam_feat_mbw_max, props))
+			return -EINVAL;
+		cfg->mbw_max = percent_to_mbw_max(value, props);
+		mpam_set_feature(mpam_feat_mbw_max, cfg);
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int mpam_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			   u32 closid, enum resctrl_conf_type type, u32 *value)
 {
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+	struct mpam_component *comp = dom->ctrl_comp;
+	struct mpam_policy *policy;
+	struct mpam_config cfg;
 	u32 partid;
-	struct mpam_config *cfg;
-	struct mpam_props *cprops;
-	struct mpam_resctrl_res *res;
-	struct mpam_resctrl_dom *dom;
-	enum mpam_device_features configured_by;
+	int ret;
 
 	lockdep_assert_cpus_held();
 
 	if (!mpam_is_enabled())
-		return resctrl_get_default_ctrl(r);
-
-	res = container_of(r, struct mpam_resctrl_res, resctrl_res);
-	dom = container_of(d, struct mpam_resctrl_dom, resctrl_ctrl_dom);
-	cprops = &res->class->props;
+		return -EIO;
+	if (!r->alloc_capable)
+		return -EOPNOTSUPP;
 
 	/*
-	 * When CDP is enabled, but the resource doesn't support it,
-	 * the control is cloned across both partids.
-	 * Pick one at random to read:
+	 * If the control is duplicated for CDP, either copy represents it.
 	 */
 	if (mpam_resctrl_hide_cdp(r->rid))
 		type = CDP_DATA;
-
 	partid = resctrl_get_config_index(closid, type);
-	cfg = &dom->ctrl_comp->cfg[partid];
+	if (partid > mpam_policy_partid_max)
+		return -EINVAL;
 
-	switch (r->rid) {
-	case RDT_RESOURCE_L2:
-	case RDT_RESOURCE_L3:
-		configured_by = mpam_feat_cpor_part;
-		break;
-	case RDT_RESOURCE_MBA:
-		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
-			configured_by = mpam_feat_mbw_max;
-			break;
-		}
-		fallthrough;
-	default:
-		return resctrl_get_default_ctrl(r);
+	ret = mpam_lookup_policy(comp, partid, &policy);
+	if (ret < 0)
+		return ret;
+	if (ret) {
+		ret = mpam_read_policy_config(policy, comp, &cfg);
+		if (ret)
+			return ret;
+	} else {
+		if (partid > mpam_component_cfg_max(comp))
+			return -EINVAL;
+		cfg = comp->cfg[partid];
 	}
 
-	if (!r->alloc_capable || partid >= resctrl_arch_get_num_closid(r) ||
-	    !mpam_has_feature(configured_by, cfg))
-		return resctrl_get_default_ctrl(r);
+	*value = mpam_control_value(r, &cfg);
+	return 0;
+}
 
-	switch (configured_by) {
-	case mpam_feat_cpor_part:
-		return cfg->cpbm;
-	case mpam_feat_mbw_max:
-		return mbw_max_to_percent(cfg->mbw_max, cprops);
-	default:
+u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			    u32 closid, enum resctrl_conf_type type)
+{
+	u32 value;
+
+	if (mpam_get_config(r, d, closid, type, &value))
 		return resctrl_get_default_ctrl(r);
-	}
+
+	return value;
 }
 
 int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type t, u32 cfg_val)
 {
-	int err;
-	u32 partid;
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+	struct mpam_component *comp = dom->ctrl_comp;
+	struct mpam_policy *policy;
 	struct mpam_config cfg;
-	struct mpam_props *cprops;
-	struct mpam_resctrl_res *res;
-	struct mpam_resctrl_dom *dom;
+	u32 partid;
+	int ret;
 
 	lockdep_assert_cpus_held();
 	lockdep_assert_irqs_enabled();
 
-	if (!mpam_is_enabled())
+	if (!mpam_is_enabled() || !r->alloc_capable)
 		return -EINVAL;
 
-	/*
-	 * No need to check the CPU as mpam_apply_config() doesn't care, and
-	 * resctrl_arch_update_domains() relies on this.
-	 */
-	res = container_of(r, struct mpam_resctrl_res, resctrl_res);
-	dom = container_of(d, struct mpam_resctrl_dom, resctrl_ctrl_dom);
-	cprops = &res->class->props;
-
 	if (mpam_resctrl_hide_cdp(r->rid))
 		t = CDP_DATA;
 
 	partid = resctrl_get_config_index(closid, t);
-	if (!r->alloc_capable || partid >= resctrl_arch_get_num_closid(r)) {
-		pr_debug("Not alloc capable or computed PARTID out of range\n");
+	if (partid > mpam_policy_partid_max)
 		return -EINVAL;
-	}
 
-	/*
-	 * Copy the current config to avoid clearing other resources when the
-	 * same component is exposed multiple times through resctrl.
-	 */
-	cfg = dom->ctrl_comp->cfg[partid];
+	ret = mpam_lookup_policy(comp, partid, &policy);
+	if (ret < 0)
+		return ret;
+	if (ret) {
+		if (!policy)
+			return -EPERM;
+		cfg = (struct mpam_config) {};
+		ret = mpam_control_config(r, cfg_val, &cfg);
+		if (ret)
+			return ret;
+		return mpam_configure_policy(policy, comp, &cfg);
+	}
 
-	switch (r->rid) {
-	case RDT_RESOURCE_L2:
-	case RDT_RESOURCE_L3:
-		cfg.cpbm = cfg_val;
-		mpam_set_feature(mpam_feat_cpor_part, &cfg);
-		break;
-	case RDT_RESOURCE_MBA:
-		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
-			cfg.mbw_max = percent_to_mbw_max(cfg_val, cprops);
-			mpam_set_feature(mpam_feat_mbw_max, &cfg);
-			break;
-		}
-		fallthrough;
-	default:
+	if (partid > mpam_component_cfg_max(comp))
 		return -EINVAL;
-	}
+
+	cfg = comp->cfg[partid];
+	ret = mpam_control_config(r, cfg_val, &cfg);
+	if (ret)
+		return ret;
 
 	/*
-	 * When CDP is enabled, but the resource doesn't support it, we need to
-	 * apply the same configuration to the other partid.
+	 * When CDP is enabled, but the resource doesn't support it, apply
+	 * the same configuration to the other PARTID.
 	 */
 	if (mpam_resctrl_hide_cdp(r->rid)) {
-		partid = resctrl_get_config_index(closid, CDP_CODE);
-		err = mpam_apply_config(dom->ctrl_comp, partid, &cfg);
-		if (err)
-			return err;
-
-		partid = resctrl_get_config_index(closid, CDP_DATA);
-		return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
+		ret = mpam_apply_config(comp, resctrl_get_config_index(closid, CDP_CODE),
+					&cfg);
+		if (ret)
+			return ret;
 	}
 
-	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
+	return mpam_apply_config(comp, partid, &cfg);
 }
 
 int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
