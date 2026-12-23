Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6120A606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XbnLlaam;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=c8hzdfMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K9SGWFdnFmrf/ZgRONZEdV3yVs1h3iHUhYtI9qu82t0=; b=XbnLlaamVTYL3EWabQqhKYeLlD
	Qkjm9qI8xvps2zP7Ss6HBWc27e+gqIIv8j/zwr3wmGhhBFse4ma4xqtoH0PyEDTD1VF3zDvJ4nVlu
	KS/MpcqWcrySPvFHiiZZdyFmHQe76HlKH0SaAQbcN5e4cUImhAX5nhtGcaJ3qyOMgIYVO2OhKC92L
	BN1qexBF+PcNDpmiss/hFF9Bl8dmCoJGpANy2sCyTp8wqmU+6fAjMV53YtXoUHfsRkWvWYnGK9Qgw
	2AAwRbDiLWSOisDJKEbAvMIJpLReF6wtc87maOBR0cHtWbd4pa27zEd15F3UqgzHgpV/BYpPXPh32
	7bDgZSaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDIV-0000000CFgj-1YYi;
	Wed, 23 Dec 2026 03:45:51 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFi-0000000CEZ4-0aqs
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:59 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8f156ce1844so798680b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997377; x=1798602177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=c8hzdfMqTo/L7ZQKMuIvF6Gb7InZ+m1bN+WWAuyHAf7J4Ed0AMd4LOKyhil762eC2N
         3nfaZudTgXS74e68U16V81kaZ/jDUSGYIGrafDWuob4dtvepDc4vrsq9TCABgKdrebzk
         bU7LMww++tP7hOPx7cnOB4HOD1CmwH+UuEWiMHTsNBdQ8ZoUT5Dze4LZCl/fRc0NdfLs
         SCk15NyoJegZ+7TbPY7DkGrvej0lerJLTwaFryUqrJdf8HNvyivYQ3s3JqBaox3FSy+Q
         7b8/F4PTelfMnfCENsBJ/PlIgvt/HWeAUAFVcBgKlvuke8ymguRtM5uFxovP11WtQ2SY
         xbgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997377; x=1798602177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=aMYGTx01WH+FiZjwMF4/BKCd1YlzmFYZF6282fTf5RkFBK+xZTgOOu2gO72t/kvJ0X
         OIpHt07+JJJT0NHobcVuriWruDMZvPafYz6JyAK0SrLyJEdmd//vCvz4Tf8zsAxAm7QT
         7tdxXzpo8KM5iVNTv2iVB3wjjTT/SXjF+VCRjq9TL1AlXewUpWhwQqqQ2Tfw9J7vgUg9
         ACMqRyjmneiUA6naQ0O9LyaDP4y/696FbwVS7qtjRclQi6PHFqXK9yhQYscVqldu5wkg
         3rafBjTygYI99g9Bkosq1IiZygyVdGq2i8FSHxW6WqPNgho2m9+E9gmUO6cuc2qNB6uM
         8l0g==
X-Forwarded-Encrypted: i=1; AL+hErHq7EXOqFBD7Inafidhgo6AUbxfTNU5ArLJo2IuNNqMvuBUhV9R5DHTj73PiWoQdV8PV1C6JEQkcrtxXQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF77QN18aJNvpLU3C7dkI6LqPmOqNU0ECcLt2X8bMeEq9A9+R+y
	DTRXkXG48bhr1n2Qn/VnYHXH7DZqC4/n2kfFgEtniYXiFFT7M6Q0JhrZKSnDAb6yyko=
X-Gm-Gg: AZFdTZfL5J0t92l5yieCvRc8IEGqJHMID1+QPKzczX+ToAUkqWjBFMOq1MnzFIW+AG+
	Ktq3MTbHSjAUbsByfVFjQOuJfu0xULA4HQseR/AFwJghH7T6fa9p/z8WVzrMTrSp6bT+p+zs2r9
	YMQQQ7v62E/icfgEyceHAn8WH4tmyEKoDqYeVk8qW6FJJA+if8B9U7ZwNf7GbVG80+v8YY6NrPw
	fjke/QsvrxJLvYLjGSbIkr189P5wxaC0jQ7/a6ypR197KSPPHVqtpcHYrL5hS9A9xhHP1sXVLIz
	fnQqMDtEXr/cOVTc7yk2UAe9hhbAkXR5yB3FZ7QCMgL9JUCVuYlB490+4V/tIB1x32DSbhz/JtD
	mjvxdDXtBPQKHQzUcbr1kgh8NpFMb4PReyRecIYsypfPhyuDQ3gjjWwsSf52Df5A/zUgIi4zziF
	NJ9Noxcr5kTVg6XygWy5Rp1CygSLknUi/2WpWXHOxw4T5fh3jDY2LHBG29WRVZNiM2CwqVKmnFN
	DOn4CrJfLq5EN2GWu/OxfX22+MzNyNDKUkiSOGslS8eVhsq68Y/biAG3VNH101dnO25VMv9F5oE
	2HAAo7vqnPfiiaO5BDtC1WhMdvIQsZ9geyJ39B7VLtlqlTH9lcAIkX3AyQLu25xsFgMcClunhFL
	oWoa61kaSAfJ44g==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr30474765ad.23.1797997376987;
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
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
Subject: [RFC PATCH v2 21/25] arm_mpam: Wire up named resctrl allocation policies
Date: Wed, 23 Dec 2026 11:39:16 +0800
Message-Id: <20261223033920.69380-22-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194258_229798_18A43C9C 
X-CRM114-Status: GOOD (  18.98  )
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

Policy groups can share an internal entry while monitoring still uses
request PARTIDs. Connect named resctrl policies to MPAM and make the
full request range on a policy mount available for monitoring.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_resctrl.c | 274 ++++++++++++++++++++++++++++++++-
 1 file changed, 273 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 1e79b03e3..998120940 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -291,7 +291,7 @@ u32 resctrl_arch_get_num_closid(struct rdt_resource *ignored)
 
 u32 resctrl_arch_system_num_rmid_idx(void)
 {
-	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
+	return (mpam_pmg_max + 1) * (mpam_policy_partid_max + 1);
 }
 
 u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
@@ -1919,6 +1919,276 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 	}
 }
 
+static bool mpam_policy_scope_usable(struct mpam_component *comp)
+{
+	return comp->partid_scope && comp->partid_scope->scope_nr_intpartids > 1;
+}
+
+static bool mpam_resctrl_policy_supports_domain(struct rdt_resource *r,
+						struct rdt_ctrl_domain *d)
+{
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+
+	return mpam_policy_scope_usable(dom->ctrl_comp);
+}
+
+static int mpam_resctrl_policy_scopes(struct mpam_policy_selection **scopes)
+{
+	struct mpam_policy_selection *list;
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	unsigned int count = 0, i = 0;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				count++;
+
+	if (!count)
+		return -EOPNOTSUPP;
+	list = kcalloc(count, sizeof(*list), GFP_KERNEL);
+	if (!list)
+		return -ENOMEM;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				list[i++].comp = comp;
+	*scopes = list;
+	return count;
+}
+
+static struct mpam_component *mpam_resctrl_policy_component(struct rdt_resource *r,
+							    u32 domain_id)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_component *comp;
+	struct rdt_domain_hdr *hdr;
+
+	hdr = resctrl_find_domain(&r->ctrl_domains, domain_id, NULL);
+	if (hdr)
+		return container_of(hdr, struct mpam_resctrl_dom,
+				    resctrl_ctrl_dom.hdr)->ctrl_comp;
+
+	/*
+	 * Memory-controller MBA is exposed only when its domain spans all
+	 * CPUs, so it stays in ctrl_domains during CPU hotplug. Cache
+	 * domains use the component ID and can be resolved after removal
+	 * from ctrl_domains.
+	 */
+	if (res->class->type != MPAM_CLASS_CACHE)
+		return NULL;
+
+	list_for_each_entry_srcu(comp, &res->class->components, class_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		if (comp->comp_id == domain_id)
+			return comp;
+	return NULL;
+}
+
+static int mpam_resctrl_policy_prepare(const struct resctrl_policy_update *update,
+				       const struct mpam_policy_selection *scopes,
+				       unsigned int count,
+				       struct mpam_policy_selection *selection)
+{
+	struct mpam_policy_control *controls __free(kfree) = NULL;
+	unsigned int i;
+	int ret;
+
+	if (!update->closid || update->closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	if (update->num_controls) {
+		controls = kcalloc(update->num_controls, sizeof(*controls), GFP_KERNEL);
+		if (!controls)
+			return -ENOMEM;
+	}
+
+	for (i = 0; i < update->num_controls; i++) {
+		const struct resctrl_policy_control *control = &update->controls[i];
+		struct mpam_component *comp;
+
+		comp = mpam_resctrl_policy_component(control->res, control->domain_id);
+		if (!comp || !mpam_policy_scope_usable(comp))
+			return -EOPNOTSUPP;
+		controls[i].comp = comp;
+		ret = mpam_control_config(control->res, control->value, &controls[i].cfg);
+		if (ret)
+			return ret;
+	}
+
+	for (i = 0; i < count; i++) {
+		struct mpam_policy *entry;
+
+		entry = mpam_get_shared_policy(scopes[i].comp, controls,
+					       update->num_controls);
+		if (IS_ERR(entry))
+			return PTR_ERR(entry);
+		selection[i].comp = scopes[i].comp;
+		selection[i].policy = entry;
+	}
+
+	return 0;
+}
+
+static int mpam_resctrl_policy_apply(const struct resctrl_policy_update *updates,
+				     unsigned int groups)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy_selection *selection __free(kfree) = NULL;
+	struct mpam_policy_binding *bindings __free(kfree) = NULL;
+	unsigned int i;
+	int count, ret;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	bindings = kcalloc(groups, sizeof(*bindings), GFP_KERNEL);
+	selection = kcalloc(array_size(groups, count), sizeof(*selection), GFP_KERNEL);
+	if (!bindings || !selection)
+		return -ENOMEM;
+
+	ret = 0;
+	for (i = 0; i < groups; i++) {
+		struct mpam_policy_selection *group = &selection[(size_t)i * count];
+
+		ret = mpam_resctrl_policy_prepare(&updates[i], scopes, count, group);
+		if (ret)
+			break;
+
+		bindings[i].reqpartid = updates[i].closid;
+		bindings[i].selection = group;
+		bindings[i].count = count;
+	}
+	if (!ret)
+		ret = mpam_change_policy_batch(bindings, groups);
+	for (i = 0; i < count; i++)
+		mpam_free_unused_policies(scopes[i].comp);
+	return ret;
+}
+
+static int mpam_resctrl_policy_init(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_config cfg = {};
+	int i, count, ret;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	if (private) {
+		for (i = 0; i < count; i++) {
+			struct mpam_policy *policy = mpam_alloc_policy(scopes[i].comp);
+
+			if (IS_ERR(policy)) {
+				ret = PTR_ERR(policy);
+				goto free_private;
+			}
+			scopes[i].policy = policy;
+			ret = mpam_configure_policy(policy, scopes[i].comp, &cfg);
+			if (ret)
+				goto free_private;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, false);
+	if (!ret)
+		return 0;
+free_private:
+	for (i = 0; i < count; i++)
+		if (scopes[i].policy)
+			mpam_free_policy(scopes[i].policy);
+	return ret;
+}
+
+static int mpam_resctrl_policy_retire(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy **entries __free(kfree) = NULL;
+	int count, i, ret, err = 0;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+	if (private) {
+		entries = kcalloc(count, sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+		for (i = 0; i < count; i++) {
+			ret = mpam_lookup_policy(scopes[i].comp, closid, &entries[i]);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, true);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < count; i++) {
+		if (!private) {
+			mpam_free_unused_policies(scopes[i].comp);
+		} else if (entries[i]) {
+			ret = mpam_free_policy(entries[i]);
+			if (ret && !err)
+				err = ret;
+		}
+	}
+	return err;
+}
+
+static u32 mpam_resctrl_policy_num_closid(void)
+{
+	return mpam_policy_partid_max + 1;
+}
+
+static int mpam_policy_enter(void)
+{
+	struct rdt_resource *l3 = &mpam_resctrl_controls[RDT_RESOURCE_L3].resctrl_res;
+	u32 num_closid = 1;
+
+	if (resctrl_arch_alloc_capable())
+		num_closid = mpam_policy_partid_max + 1;
+
+	l3->mon.num_rmid = (mpam_pmg_max + 1) * num_closid;
+	return 0;
+}
+
+static int mpam_policy_leave(void)
+{
+	mpam_resctrl_set_num_rmid();
+	return 0;
+}
+
+static const struct resctrl_policy_ops mpam_policy_ops = {
+	.supports_domain	= mpam_resctrl_policy_supports_domain,
+	.enter			= mpam_policy_enter,
+	.leave			= mpam_policy_leave,
+	.num_closid		= mpam_resctrl_policy_num_closid,
+	.init			= mpam_resctrl_policy_init,
+	.apply			= mpam_resctrl_policy_apply,
+	.retire			= mpam_resctrl_policy_retire,
+	.disable		= mpam_policy_disable,
+	.get_config		= mpam_get_config,
+};
+
 int mpam_resctrl_setup(void)
 {
 	int err = 0;
@@ -1950,6 +2220,8 @@ int mpam_resctrl_setup(void)
 			pr_debug("Failed to initialise rid %u\n", rid);
 			goto internal_error;
 		}
+		if (res->resctrl_res.alloc_capable)
+			res->resctrl_res.policy_ops = &mpam_policy_ops;
 	}
 
 	/* Find some classes to use for monitors */
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
