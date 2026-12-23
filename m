Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65CA606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4NnJSutd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kUarxbDh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P812PJNnxSnpgVYncKrWUxEVNIXpFPjQ4A3MihF8jwM=; b=4NnJSutdlhAbXYdCc74rPSOuZd
	e6i8uogK2kuGLOz/ZyMugUXKAIfD6E0G9/Nhl4HlNwoS3AqqDuzANsZx3KlJ7eC/6IYjEe9Dr5+z0
	NSHkEpD3jhouPh6SfkwQI8S6Ebff+fG7Tnq1P4d81mWXHUlVjkkOH3iYs21/skYxIPLsbJWN9j8cq
	2wYFI4xneCzlBvbi9lyKsRKxWIZxgBYwGdgexu4y217TyJHGmK5to7zgB+pwA15rzzviStjmGNUrb
	Z46dZp72c/tJZXhEKCI46e43s+LDsqxUL9jblJPKdxiJtPTVavMqgPk+Edf+ab4h75oXe8V07DEJW
	iQjcIr0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDHm-0000000CFPH-0JFB;
	Wed, 23 Dec 2026 03:45:06 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDF5-0000000CE2Q-14VP
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:27 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso976172a12.2
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997338; x=1798602138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a06QT4RPKlybraJp51QEOEmUUYUShlpfobijmlwR/c8=;
        b=kUarxbDhtzV02FyFK86uKbrlY1EMzh0ASzxtdCkwijr0N1xWfDPaL3NL1zDqM5Sooi
         zIhkB8PX9hZv6vtuEVcI0XONjACKJTfctg254k3isrg025zFvWnsCB2Av2ZKu9uXemjY
         uk1R223RKXWq+fy59IIyygLhjj/9ookfQgUYA3qR08IAei/TzvsS/Ivq6yADMms7AWQU
         DSJAwgf9bKkvSQ0/jTAXD9Hpelvqmw5++fFIXSyBhszDmv1JDTk9pfWdehWpLRxmjkiw
         JJ+bZXQnxsxDJqoT9jgpWE0u1gKfbpxI+7Fc68wZVENjpC8W7hkFUrp8gK1WN1qrfmub
         DrvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997338; x=1798602138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a06QT4RPKlybraJp51QEOEmUUYUShlpfobijmlwR/c8=;
        b=kiEFn2oVV22tsX4vLMliVZeI6LDhmeAGzHysojQQ+K3Gwva/hLIMJhhx26W/d2coaT
         FyqJplskhRYN9zMQtczSE07uRI4+9uvO3ZQAYXo+tR6Ubm2HsFCijJCRccaYorEavvz5
         te/MgDbCzEPFqKZrGD2fxrOFLcofDl51Si5eKqbFm4tcYGxU5WzsG6gKFnImChJN+InF
         oByRdsTV46KtSh2Tz4+ZmQPN62GONol7Ex4RSHRdg7lyfdH3b88nT/FY6MCIshj6Vhct
         vhWro+R7CSoHHnKxLo3q4HelsFE7TPsMlohztxRwJudCDV6pUyYyJ98rup9+ypXDgkHb
         XWsA==
X-Forwarded-Encrypted: i=1; AL+hErGPYl39yXIiPyGxZWhQd6kVwz6E8IWMovyTC7BbYjEVstRDZYUS9EISx86gk4sXwsZ/ZyLVoPy2U80Jpg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF1q+7kT+GDBRqu3FaonLS9U/o6ciGZzZ3IYYj+HzQZD39b/Shk
	EZLGSWygGLx/HfKMZpI6vrFFZ7Hm9FDa8ElGhKteNiT42pBr/10nlv0rd8SBt4XK2Vw=
X-Gm-Gg: AZFdTZfXnVuuozH7vpH598r7AOvj1siY8o2ap0EoFk3pQVDrZwHxeKiJ7IgfAReN4WF
	wktDKw+YsO8hMHZNCgfniiq54rAR51a169b37lqWJ2xJimsaSzJb1Al16mhQLGLsFRb5BsCdKrN
	iHwCxF7Omy84YUjm13Rdz3KSssntkqpEhNx338yCFgLK+z0baYQHbgpRnFonNDGqcZXeoWFRqIn
	y5zxGc2pLt3hHEc4NCWzB2dE9jFUZMp48VlBv6Ut+PrVV/XqX3Xo5LTygTRLXJDGkn+8vpiCPAF
	o4xp7pAgAEJ6BJ51bMVjNGoWMzGWncrglaS1yJolwEsRsQCMES/17uqp0m1syOTNdZmhRtDNL10
	G4NLu2TZZKW994tVsZv/ZDA9z7xzj6Mr6UbaK78Rlu6naR7ccsNbgq4hVM0dVktTCErMtMkuttu
	AJ6rMrEj/KShH4ZbBs2X6QftmdC0RFpamiXmhcj+CvllYy4OycyYT/itwIdpTke0JO+tPcxnCZd
	IwGvUXbx0Tw61sBFco0p+OS5Irmy4rSGDNWcw8xOgDgJbERITDjDPiIAJFVxOHQfKdPU5JFSm4x
	30uEwJwClefgsYKZjyMH8Iv1v+8ndDW4P9AeceXBcd+WVsh0nlNyepIEmOOHvJvebZevh+NjXzk
	NNPphja0KGlMgox9SP5pnkcJtxREAG4ij7w==
X-Received: by 2002:a17:90a:dfc4:b0:3bb:b491:76fe with SMTP id 98e67ed59e1d1-3bbbb44e551mr3518729a91.23.1797997337985;
        Tue, 22 Dec 2026 19:42:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:17 -0800 (PST)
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
Subject: [RFC PATCH v2 17/25] arm_mpam: Map one request PARTID across multiple policy scopes
Date: Wed, 23 Dec 2026 11:39:12 +0800
Message-Id: <20261223033920.69380-18-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194219_354701_18841234 
X-CRM114-Status: GOOD (  20.62  )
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

One group can use allocations in several policy scopes. Update its
request mapping across those scopes together so a write failure can be
rolled back for the whole group.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 256 ++++++++++++++++++++------------
 drivers/resctrl/mpam_internal.h |  11 +-
 2 files changed, 172 insertions(+), 95 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 87f289d00..4bb3ff3fc 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -53,6 +53,9 @@ static void __iomem *t241_scratch_regs[T241_CHIPS_MAX];
 static DEFINE_MUTEX(mpam_list_lock);
 static LIST_HEAD(mpam_all_msc);
 
+/* Serializes policy configuration and binding transactions across scopes. */
+static DEFINE_MUTEX(mpam_policy_lock);
+
 struct srcu_struct mpam_srcu;
 
 /* PCC channels might be serving multiple MSCs, so keep a refcounted list. */
@@ -545,7 +548,6 @@ mpam_class_find(u8 level_idx, enum mpam_class_types type)
 
 static void mpam_init_policies(struct mpam_component *comp)
 {
-	mutex_init(&comp->policy_lock);
 	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
 	xa_init(&comp->policy_bindings);
 }
@@ -607,7 +609,6 @@ static void mpam_destroy_policies(struct mpam_component *comp)
 		mpam_destroy_policy(policy);
 	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
-	mutex_destroy(&comp->policy_lock);
 }
 
 static void mpam_component_destroy(struct mpam_component *comp)
@@ -3144,7 +3145,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 	if (scope->scope_nr_intpartids == 1)
 		return ERR_PTR(-ENOSPC);
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return ERR_PTR(-EIO);
 
@@ -3170,7 +3171,7 @@ int mpam_free_policy(struct mpam_policy *policy)
 {
 	struct mpam_component *scope = policy->scope;
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return -EIO;
 	if (policy->nr_bindings)
@@ -3241,6 +3242,13 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 	return ret;
 }
 
+struct mpam_map_update {
+	struct mpam_component	*scope;
+	void			*old;
+	void			*target;
+	bool			prepared;
+};
+
 static u16 mpam_legacy_partid_max(void)
 {
 	return READ_ONCE(mpam_partid_max);
@@ -3255,16 +3263,36 @@ static u16 mpam_retired_intpartid(u16 reqpartid)
 struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
+	struct mpam_component	*scope;
 	u16			old_intpartid;
+	u16			target_intpartid;
 	bool			attempted;
 };
 
-static int mpam_snapshot_policy_maps(struct mpam_component *scope,
+static struct mpam_policy *mpam_binding_policy(void *binding)
+{
+	return xa_is_value(binding) ? NULL : binding;
+}
+
+static u16 mpam_binding_intpartid(void *binding)
+{
+	struct mpam_policy *policy = mpam_binding_policy(binding);
+
+	return policy ? policy->intpartid : 0;
+}
+
+static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 				     struct list_head *mscs, u16 reqpartid,
 				     struct list_head *changes)
 {
+	struct mpam_component *scope = update->scope;
+	u16 expected = mpam_binding_intpartid(update->old);
+	u16 target = mpam_binding_intpartid(update->target);
 	struct mpam_msc *msc;
 
+	if (!update->target)
+		target = mpam_retired_intpartid(reqpartid);
+
 	list_for_each_entry_srcu(msc, mscs, all_msc_list,
 				 mscs != &mpam_all_msc || srcu_read_lock_held(&mpam_srcu)) {
 		struct mpam_map_change *change;
@@ -3272,6 +3300,8 @@ static int mpam_snapshot_policy_maps(struct mpam_component *scope,
 
 		if (!msc->partid_ris || msc->partid_ris->vmsc->comp->partid_scope != scope)
 			continue;
+		if (!mpam_msc_is_online(msc))
+			continue;
 		if (reqpartid > msc->partid_max)
 			return -EINVAL;
 
@@ -3280,29 +3310,34 @@ static int mpam_snapshot_policy_maps(struct mpam_component *scope,
 			return -ENOMEM;
 
 		change->msc = msc;
+		change->scope = scope;
+		change->target_intpartid = target;
 		list_add_tail(&change->list, changes);
 		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
 					     false);
 		if (ret)
 			return ret;
+		if (update->old && change->old_intpartid != expected) {
+			scope->policy_mapping_failed = true;
+			return -EIO;
+		}
 	}
 
-	return list_empty(changes) ? -ENODEV : 0;
+	return 0;
 }
 
-static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
-				   u16 intpartid, struct list_head *changes)
+static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 {
 	struct mpam_map_change *change;
 	int ret;
 
 	list_for_each_entry(change, changes, list) {
-		if (change->old_intpartid == intpartid)
+		if (change->old_intpartid == change->target_intpartid)
 			continue;
 
 		change->attempted = true;
-		ret = mpam_access_policy_map(change->msc, reqpartid, &intpartid,
-					     true);
+		ret = mpam_access_policy_map(change->msc, reqpartid,
+					     &change->target_intpartid, true);
 		if (ret)
 			goto restore;
 	}
@@ -3315,121 +3350,159 @@ static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
 		if (!change->attempted)
 			continue;
 		if (mpam_access_policy_map(change->msc, reqpartid,
-					   &change->old_intpartid, true))
-			scope->policy_mapping_failed = true;
+					   &change->old_intpartid, true)) {
+			change->scope->policy_mapping_failed = true;
+			ret = -EIO;
+		}
 	}
 
-	return scope->policy_mapping_failed ? -EIO : ret;
+	return ret;
 }
 
-static int mpam_change_policy_scope(struct mpam_component *comp, u16 reqpartid,
-				    struct mpam_policy *policy, bool unbind,
-				    struct list_head *mscs)
+static int mpam_prepare_policy_maps(u16 reqpartid,
+				    const struct mpam_policy_selection *selection,
+				    unsigned int count, bool unbind,
+				    struct list_head *mscs,
+				    struct mpam_map_update *updates,
+				    struct list_head *changes)
 {
-	struct mpam_component *scope = comp->partid_scope;
-	struct mpam_map_change *change, *tmp;
-	struct mpam_policy *previous;
-	void *old, *target;
-	u16 intpartid;
+	unsigned int i, j;
 	int ret;
-	LIST_HEAD(changes);
 
-	if (!scope || !scope->scope_nr_intpartids)
-		return -EOPNOTSUPP;
-	if (!reqpartid || (policy && policy->scope != scope))
-		return -EINVAL;
+	for (i = 0; i < count; i++) {
+		struct mpam_component *scope = selection[i].comp->partid_scope;
+		struct mpam_policy *policy = selection[i].policy;
+		struct mpam_map_update *update = &updates[i];
 
-	guard(mutex)(&scope->policy_lock);
-	if (scope->policy_mapping_failed)
-		return -EIO;
-	if (policy && list_empty(&policy->configs))
-		return -EINVAL;
+		if (!scope || !scope->scope_nr_intpartids)
+			return -EOPNOTSUPP;
+		if (scope->policy_mapping_failed)
+			return -EIO;
+		if (policy && (unbind || policy->scope != scope ||
+			       list_empty(&policy->configs)))
+			return -EINVAL;
 
-	/*
-	 * A live group selecting the default is tracked for replay. A
-	 * retired group restores its unused mapping without a replay record.
-	 */
-	target = policy;
-	if (!policy && !unbind)
-		target = xa_mk_value(0);
+		update->scope = scope;
+		update->target = policy;
+		if (!policy && !unbind)
+			update->target = xa_mk_value(0);
 
-	old = xa_load(&scope->policy_bindings, reqpartid);
-	if (old == target)
-		return 0;
-	previous = xa_is_value(old) ? NULL : old;
+		for (j = 0; j < i; j++) {
+			if (updates[j].scope != scope)
+				continue;
+			if (updates[j].target != update->target)
+				return -EINVAL;
+			break;
+		}
+		if (j < i)
+			continue;
 
-	/* Reserve metadata before touching registers. */
-	if (target) {
-		ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+		update->old = xa_load(&scope->policy_bindings, reqpartid);
+		if (update->old == update->target)
+			continue;
+
+		/* Reserve metadata before touching any of the mapping tables. */
+		if (update->target) {
+			ret = xa_reserve(&scope->policy_bindings, reqpartid,
+					 GFP_KERNEL);
+			if (ret)
+				return ret;
+		}
+		update->prepared = true;
+		ret = mpam_snapshot_policy_maps(update, mscs, reqpartid, changes);
 		if (ret)
 			return ret;
 	}
 
-	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
-	if (ret)
-		goto release;
+	return 0;
+}
 
-	if (old) {
-		u16 expected = previous ? previous->intpartid : 0;
+static void mpam_publish_policy_binding(struct mpam_map_update *update,
+					u16 reqpartid)
+{
+	struct mpam_policy *old = mpam_binding_policy(update->old);
+	struct mpam_policy *new = mpam_binding_policy(update->target);
 
-		list_for_each_entry(change, &changes, list) {
-			if (change->old_intpartid != expected) {
-				scope->policy_mapping_failed = true;
-				ret = -EIO;
-				goto release;
-			}
-		}
-	}
+	xa_store(&update->scope->policy_bindings, reqpartid, update->target,
+		 GFP_NOWAIT);
+	if (old)
+		old->nr_bindings--;
+	if (new)
+		new->nr_bindings++;
+}
 
-	if (unbind)
-		intpartid = mpam_retired_intpartid(reqpartid);
-	else
-		intpartid = policy ? policy->intpartid : 0;
+static int mpam_change_policy_scopes(u16 reqpartid,
+				     const struct mpam_policy_selection *selection,
+				     unsigned int count, bool unbind,
+				     struct list_head *mscs)
+{
+	struct mpam_map_change *change, *tmp;
+	struct mpam_map_update *updates;
+	LIST_HEAD(changes);
+	unsigned int i;
+	int ret;
 
-	ret = mpam_commit_policy_maps(scope, reqpartid, intpartid, &changes);
-	if (ret)
-		goto release;
-
-	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
-	if (previous)
-		previous->nr_bindings--;
-	if (policy)
-		policy->nr_bindings++;
-	goto free;
-
-release:
-	xa_release(&scope->policy_bindings, reqpartid);
-free:
+	if (!reqpartid)
+		return -EINVAL;
+	if (!count)
+		return 0;
+
+	updates = kcalloc(count, sizeof(*updates), GFP_KERNEL);
+	if (!updates)
+		return -ENOMEM;
+
+	guard(mutex)(&mpam_policy_lock);
+	ret = mpam_prepare_policy_maps(reqpartid, selection, count, unbind, mscs,
+				       updates, &changes);
+	if (!ret)
+		ret = mpam_commit_policy_maps(reqpartid, &changes);
+
+	for (i = 0; i < count; i++) {
+		struct mpam_map_update *update = &updates[i];
+
+		if (!update->prepared)
+			continue;
+
+		if (ret)
+			xa_release(&update->scope->policy_bindings, reqpartid);
+		else
+			mpam_publish_policy_binding(update, reqpartid);
+	}
 	list_for_each_entry_safe(change, tmp, &changes, list) {
 		list_del(&change->list);
 		kfree(change);
 	}
+	kfree(updates);
 	return ret;
 }
 
-static int mpam_change_policy_binding(struct mpam_component *comp,
-				      u16 reqpartid, struct mpam_policy *policy,
-				      bool unbind)
+int mpam_change_policy_bindings(u16 reqpartid,
+				const struct mpam_policy_selection *selection,
+				unsigned int nr_selections, bool unbind)
 {
 	lockdep_assert_cpus_held();
 	if (!mpam_is_enabled())
 		return -EIO;
 
 	guard(srcu)(&mpam_srcu);
-	return mpam_change_policy_scope(comp, reqpartid, policy, unbind,
-					&mpam_all_msc);
+	return mpam_change_policy_scopes(reqpartid, selection, nr_selections,
+					 unbind, &mpam_all_msc);
 }
 
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy)
 {
-	return mpam_change_policy_binding(comp, reqpartid, policy, false);
+	struct mpam_policy_selection selection = { .comp = comp, .policy = policy };
+
+	return mpam_change_policy_bindings(reqpartid, &selection, 1, false);
 }
 
 /* The caller has moved the CPUs and tasks off this request PARTID. */
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
 {
-	return mpam_change_policy_binding(comp, reqpartid, NULL, true);
+	struct mpam_policy_selection selection = { .comp = comp };
+
+	return mpam_change_policy_bindings(reqpartid, &selection, 1, true);
 }
 
 static char *mpam_errcode_names[16] = {
@@ -4026,7 +4099,7 @@ static int mpam_replay_policy_controls(struct mpam_msc_ris *ris)
 	u16 legacy_max = mpam_legacy_partid_max();
 	int ret;
 
-	lockdep_assert_held(&scope->policy_lock);
+	lockdep_assert_held(&mpam_policy_lock);
 	for (u32 intpartid = 0; intpartid < ris->nr_intpartids; intpartid++) {
 		struct mpam_config *cfg = &reset_cfg;
 
@@ -4063,18 +4136,15 @@ static int mpam_replay_policy_bindings(struct mpam_msc *msc,
 	u16 legacy_max = mpam_legacy_partid_max();
 	int ret;
 
-	lockdep_assert_held(&scope->policy_lock);
+	lockdep_assert_held(&mpam_policy_lock);
 
 	/* Unbound extended request IDs use the default entry. */
 	for (u32 reqpartid = 0; reqpartid <= reqpartid_max; reqpartid++) {
 		void *binding = xa_load(&scope->policy_bindings, reqpartid);
 		u16 target = reqpartid <= legacy_max ? reqpartid : 0;
 
-		if (binding) {
-			struct mpam_policy *policy = xa_is_value(binding) ? NULL : binding;
-
-			target = policy ? policy->intpartid : 0;
-		}
+		if (binding)
+			target = mpam_binding_intpartid(binding);
 		ret = mpam_access_policy_map(msc, reqpartid, &target, true);
 		if (ret)
 			return ret;
@@ -4096,7 +4166,7 @@ static bool mpam_replay_msc_policies(struct mpam_msc *msc)
 	if (scope->scope_nr_intpartids <= 1)
 		return false;
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed) {
 		ret = -EIO;
 		goto fail;
@@ -4190,7 +4260,7 @@ static int mpam_configure_policy_scope(struct mpam_policy *policy,
 	if (comp->partid_scope != scope)
 		return -EINVAL;
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return -EIO;
 	if (list_empty(&policy->configs))
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 3c87051c5..a9f019be7 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -381,6 +381,11 @@ struct mpam_policy {
 	unsigned int		nr_bindings;
 };
 
+struct mpam_policy_selection {
+	struct mpam_component	*comp;
+	struct mpam_policy	*policy;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -391,8 +396,7 @@ struct mpam_component {
 	struct mpam_component	*partid_scope;
 	/* Valid on the scope representative. Zero if narrowing is unusable. */
 	u32			scope_nr_intpartids;
-	/* Serializes entry ownership and binding changes in this scope. */
-	struct mutex		policy_lock;
+	/* Protected by mpam_policy_lock. */
 	struct xarray		policies;
 	struct xarray		policy_bindings;
 	bool			policy_mapping_failed;
@@ -543,6 +547,9 @@ int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
+int mpam_change_policy_bindings(u16 reqpartid,
+				const struct mpam_policy_selection *selection,
+				unsigned int nr_selections, bool unbind);
 int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
 			  const struct mpam_config *cfg);
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
