Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E053606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BanvQM7N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BxEBeslu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=P/YmQarJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bn0ngzgjxoMqs3Bl0UXoAR0r7JPm4IvZpteYvKxlTus=; b=BanvQM7NOWUv9BTRbh2C5oaylb
	z+Mv9FRUlgtRgromzFGMfgK1w0Jijz74Lqdr5LsHzy0hkXF3MvHLob9slPASZuC0AOTEuwuPu0Rsl
	Nnb5MxzkzRfDev4fW6NBCv0YYrPb2GVrMwsk0REnVFkk8khenwfVlx5YJ5h6anSah+OKUrxQ8WKh0
	WnsyGFI6fCpws9+ERhqFgSKbAPea5mKQgHDJMSQPc9ewEx+RTCb4Fra+t0arOZOU+2coiBeoOUGl8
	OuuVHEYHiRDbSGMIUoYzlVIgpIOEyEeKt65TP/fH05BEbObB01uNV3excYrdlvj+2ZMnR8wVmoytf
	GbAuCOLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDN1-0000000CIdk-3uhd;
	Wed, 23 Dec 2026 03:50:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDMA-0000000CI6f-3BVd
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:49:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=; b=BxEBeslumHR3ZbssCnDH3MdoSR
	qWcZewqYznyeaGJVtd42UF7/JcsdV4pYAEJ0mZUbKnIJcYueZqai7j4DF9jL21TXrUPlXLUBmrF3R
	rNJR+1CazRLv91HEvhAkkPcT2gnY6s3ehkKK2Rd06HEkIUy8wVaW+vqVkuA1Q++MJWwwshViPLsAn
	fYfaltFDLqmlo7DGy9q4JHnJK+RjvkrGa3ygyrqOkWEugxITcLi6uArMbuV3CCIRVMtfvN0/5U610
	f6d/lQ+j+vyziTvqSo7afPgOgoJF0dWsIc3+zkK/SH+wF7Z/Ftvp6674y6EIaoX5nj2OO2Q42XXLb
	5TSJL33g==;
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDM1-0000000BtOw-2tyS
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:49:33 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so999874b3a.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997768; x=1798602568; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=P/YmQarJolvqrTHlhtgHSU9OH1IldryBnso4E+CjeW6E9IRxh1jJ2dUE1ehHi9UCFf
         bAYJv+gvcjGTmsLG9261yvfdzrQL4eh53KG9h5xnRwZ7nbNOToKBHGFdZ/lAd3gyrp5w
         E4VWu9foGbMg/7BzkFgBQkVQ0tOafTAfvuNPptvz3o7BN6LmF7gZHjZs6UHDIfhtZfOV
         0uBIy9JEcieHyKgwGcVe++tIiwL5jpEyR7p3RWtAewtc7oRbHyBu5Hv0gDW60pA/VwdG
         T23PordRcOZT8hvnIzl5ugSxucMfULDfNczjPB0A0Y8G+7+wg2SJcszWlzZmC8HGD2LM
         OK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997768; x=1798602568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=IdQuFuVUPAxuYQUsMYFJHYtH02wmmAVRemnBIhqVEUrUaU4M8PHRZHhvFNt8g1Fxm1
         d8Yh7Gd6OnVqn3LGLzUsZrBXejwBcj6ITbedjCNO4ZuOoupyDl7VTCbnqrXfpy2dmD9C
         TMTFc24HWgmz9mgoPQLYeXMeyO73Iddngw5dvqFji0TU/AIGvIaQRyDK2+xr1g2MOrCZ
         rE1hCg4Jo+I9bmpQja3W4k1pInGiPe5e2/YMA/1Ag1ZZgQBldIrlzgKJAOY4sMPko8oW
         6MLJsWQ79r75baLCcckmCMrfM6CxXGzyaTu8sLEgiqURjyBrvybQgvaoxlt1QJ7+RuG9
         7sEg==
X-Forwarded-Encrypted: i=1; AL+hErEkIJD73bdZYw6qivCGi92GjZsjqtLszSNdyq6GoEeSzeUCI6nyooiEjBX/YitjGL1opOk/nU8TlHHeug==@lists.infradead.org
X-Gm-Message-State: AB4q+uGyhvB+C0n4AKCy6aj2FJI13G3xYJawTHmrAr5aj32JMS+X8/Eg
	UkiBJ1TvUlxVYHI0POnTomEtdhV2ZyLh8xuZhXJP4nJBnxglNQ73koZJHYG66KT3aRhwf0YdYBf
	IXOXGobo=
X-Gm-Gg: AZFdTZeY1bhREH+q6aelksJ150jCF3P4LlH88wH4hkyYqQwNiYJXIm7aC8nSymi4+P5
	zwO29gO/LGXr3OqZqEyeZHJ2G4WdNkRAzgcYVNhnf+vjlVjzLgEAqLUAi7tXFZBxRxINBUG/rli
	qe+CgOuOrK8bqbUOLyuAhmrbr1YpJfMf+n8ZiLPcDyruxP3UO6ZLCogMcisufwxjMNaiaY7D0vi
	lqu40Yc7uXlV4kqYn8zsjh2bIRMrpNXZwZBgVMVA7AsIOyTqGm0a5GzDAUslyc37NvTpoh0WtrQ
	Y6XloFEVG+2eRbZDfBvvRv9VVaN3owmgoETXVt/y76A+fKdU4WPO0Q3sYpEw8rIUBzIN7NpN2zA
	qEuZUa8Ga1T4/yPsKILJ126B/TwiumMuW118CDHwspvpZ5Rh7tsSnkOjmFgTNzbVu0qJMChZ64L
	cYulfF4GmFJAB9PQZwoBr1uSZExEyhBmO4pdSkZ0mxEh+ymNVfDjpV/uB1ZWyiTbsqxigYAbej8
	6WCSECSw84hFsYrsb4t6fOQw+xB6nYk/7Qwxz0ePYrn5BgnitYRhEkSgPt1AoQUwNN082/3Ug+L
	XVKgvplxgi68gVYZU5tohJrI7rLGiexMXEZln6O5fU783OHQ6/qHzELHo8Pt1txwJgEsRvb5A05
	qG0lqeV8LzgZP
X-Received: by 2002:a17:90a:d884:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3bbbaeb7ab8mr3752540a91.8.1797997300055;
        Tue, 22 Dec 2026 19:41:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:39 -0800 (PST)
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
Subject: [RFC PATCH v2 13/25] arm_mpam: Bind a request PARTID to a policy entry
Date: Wed, 23 Dec 2026 11:39:08 +0800
Message-Id: <20261223033920.69380-14-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034931_489516_81EE61D6 
X-CRM114-Status: GOOD (  17.40  )
X-Spam-Score: -0.2 (/)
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

A request must select the same policy entry on all MSCs in its scope.
Verify the mappings before publishing a binding and restore the previous
mappings if a write fails.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 199 ++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |   5 +
 2 files changed, 204 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 651a65c34..7222d1138 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -547,6 +547,7 @@ static void mpam_init_policies(struct mpam_component *comp)
 {
 	mutex_init(&comp->policy_lock);
 	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+	xa_init(&comp->policy_bindings);
 }
 
 static struct mpam_component *
@@ -582,6 +583,7 @@ static void mpam_destroy_policies(struct mpam_component *comp)
 
 	xa_for_each(&comp->policies, index, policy)
 		kfree(policy);
+	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
 	mutex_destroy(&comp->policy_lock);
 }
@@ -2956,10 +2958,14 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		struct mpam_component *scope = NULL;
 		struct mpam_msc_ris *ris;
 
+		msc->partid_ris = NULL;
 		list_for_each_entry(ris, &msc->ris, msc_list) {
 			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
 				continue;
 
+			if (!msc->partid_ris && ris->nr_intpartids)
+				msc->partid_ris = ris;
+
 			comp = mpam_partid_scope_root(ris->vmsc->comp);
 			if (scope)
 				comp->partid_scope = scope;
@@ -3063,6 +3069,199 @@ int mpam_free_policy(struct mpam_policy *policy)
 	return 0;
 }
 
+struct mpam_map_access {
+	struct mpam_msc	*msc;
+	u16		reqpartid;
+	u16		intpartid;
+	bool		write;
+};
+
+static int __mpam_access_policy_map(void *data)
+{
+	struct mpam_map_access *access = data;
+	struct mpam_msc *msc = access->msc;
+	u32 reg;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(msc->partid_ris->ris_idx, access->reqpartid, msc);
+	if (ret)
+		return ret;
+
+	if (access->write) {
+		reg = MPAMCFG_INTPARTID_INTERNAL | access->intpartid;
+		ret = mpam_write_partsel_reg(msc, INTPARTID, reg);
+		if (ret)
+			return ret;
+	}
+
+	ret = _mpam_read_partsel_reg(msc, MPAMCFG_INTPARTID, &reg);
+	if (ret)
+		return ret;
+
+	reg = FIELD_GET(MPAMCFG_INTPARTID_INTPARTID, reg);
+	if (access->write)
+		return reg == access->intpartid ? 0 : -EIO;
+
+	access->intpartid = reg;
+	return 0;
+}
+
+static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
+				  u16 *intpartid, bool write)
+{
+	struct mpam_map_access access = {
+		.msc = msc,
+		.reqpartid = reqpartid,
+		.intpartid = write ? *intpartid : 0,
+		.write = write,
+	};
+	int ret;
+
+	guard(mutex)(&msc->cfg_lock);
+	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
+	if (!ret && !write)
+		*intpartid = access.intpartid;
+
+	return ret;
+}
+
+struct mpam_map_change {
+	struct list_head	list;
+	struct mpam_msc		*msc;
+	u16			old_intpartid;
+	bool			attempted;
+};
+
+static int mpam_snapshot_policy_maps(struct mpam_component *scope,
+				     struct list_head *mscs, u16 reqpartid,
+				     struct list_head *changes)
+{
+	struct mpam_msc *msc;
+
+	list_for_each_entry_srcu(msc, mscs, all_msc_list,
+				 mscs != &mpam_all_msc || srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_map_change *change;
+		int ret;
+
+		if (!msc->partid_ris || msc->partid_ris->vmsc->comp->partid_scope != scope)
+			continue;
+		if (reqpartid > msc->partid_max)
+			return -EINVAL;
+
+		change = kzalloc_obj(*change);
+		if (!change)
+			return -ENOMEM;
+
+		change->msc = msc;
+		list_add_tail(&change->list, changes);
+		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
+					     false);
+		if (ret)
+			return ret;
+	}
+
+	return list_empty(changes) ? -ENODEV : 0;
+}
+
+static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
+				   u16 intpartid, struct list_head *changes)
+{
+	struct mpam_map_change *change;
+	int ret;
+
+	list_for_each_entry(change, changes, list) {
+		if (change->old_intpartid == intpartid)
+			continue;
+
+		change->attempted = true;
+		ret = mpam_access_policy_map(change->msc, reqpartid, &intpartid,
+					     true);
+		if (ret)
+			goto restore;
+	}
+
+	return 0;
+
+restore:
+	/* A failed write may have reached the controller before it failed. */
+	list_for_each_entry_reverse(change, changes, list) {
+		if (!change->attempted)
+			continue;
+		if (mpam_access_policy_map(change->msc, reqpartid,
+					   &change->old_intpartid, true))
+			scope->policy_mapping_failed = true;
+	}
+
+	return scope->policy_mapping_failed ? -EIO : ret;
+}
+
+static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				  struct mpam_policy *policy,
+				  struct list_head *mscs)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	void *target = policy ? (void *)policy : xa_mk_value(0);
+	struct mpam_map_change *change, *tmp;
+	void *old;
+	int ret;
+	LIST_HEAD(changes);
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return -EOPNOTSUPP;
+	if (!reqpartid || (policy && policy->scope != scope))
+		return -EINVAL;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+
+	old = xa_load(&scope->policy_bindings, reqpartid);
+	if (old == target)
+		return 0;
+
+	/* Reserve metadata before touching registers. */
+	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
+	if (ret)
+		goto release;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid,
+				      policy ? policy->intpartid : 0, &changes);
+	if (ret)
+		goto release;
+
+	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
+	if (old && !xa_is_value(old))
+		((struct mpam_policy *)old)->nr_bindings--;
+	if (policy)
+		policy->nr_bindings++;
+	goto free;
+
+release:
+	xa_release(&scope->policy_bindings, reqpartid);
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f09431cf8..523ed5a20 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -114,6 +114,8 @@ struct mpam_msc {
 
 	/* mpam_msc_ris of this component */
 	struct list_head	ris;
+	/* A narrowing RIS used to select the shared request mapping table. */
+	struct mpam_msc_ris	*partid_ris;
 
 	/*
 	 * part_sel_lock protects access to the MSC hardware registers that are
@@ -391,6 +393,7 @@ struct mpam_component {
 	/* Serializes entry ownership and binding changes in this scope. */
 	struct mutex		policy_lock;
 	struct xarray		policies;
+	struct xarray		policy_bindings;
 	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
@@ -536,6 +539,8 @@ int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
 struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
