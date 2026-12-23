Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7E4606A681
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZqUy2t7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=CsbyCsh8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cCLVSzhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=foRSQOIEuZ3p2o2jGfP0ksWVcCAmlX4AcBrBx1+OZBU=; b=qZqUy2t7h9GdYufpfAs3pArCEI
	W7o3/LqJ4/wZAtx6/JCls7GteRt8iCoENaxjNBtv3wy1Qlh8zsIqZxWViZYKDwemrJRHxeR7Qg3R1
	CGbgymM2GZCzF+gAkeO6VzmCjvTEU0jE4AN0nqm8MkVBUjLvxreIZ49PeC2XWVakIHblqzUO3ithL
	zypoq8OPd0RwBN9bTKtEqDqkpmrv/Fojdt8nVmQrgblG4zW597S+pA2MJBijixi5BmIBCqsqAizk8
	aS3wUFXmCwTodZrO/5YNjzc/tSJNzJsep/YI8X3k3dOipIlehMqp1ZkUVtjsp1QDzOVc/ktYsBECN
	+Mhd9tvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEF-0000000CCrL-18eo;
	Wed, 23 Dec 2026 03:41:27 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDI-0000000CBNt-115m
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:40:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Bf7bdcvRNwCUNWWuZHvzJrG5WZ23OavVSyEtNFd6jmQ=; b=CsbyCsh8ydNvEZzfrUa9upZoUk
	iaCK2SUVDk9ly0aN/pO49sCBPw9FtHE1A8sYPNFbqrklavvhoHRuMRUQIxxldRRFMbhCypRSr+K3a
	EvMVfFIuQ6q551TOizdY0aVYAGfQPna+0+Pe1ufDxdjR/fIOtiURSeSU8pPcgFg4XvNUuZObTIc+f
	uBsOTYap6n7R4ZAj089peG1nV5OGtGMwhqBKHZiZ1ykX32RXU3CF6zGXZlkm4m3zjUvgWsBAOb1U4
	7U7iX1JknIbFhrJaeAHIffBzmCx3KGpdJLbz4nGKmbk35xVL5lcEv7UBU4vJS4h73QfZ4pJm5F9Mf
	BvSOlYkg==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDA-000000074kt-3NiJ
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:24 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f2384e6587so652021b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997213; x=1798602013; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bf7bdcvRNwCUNWWuZHvzJrG5WZ23OavVSyEtNFd6jmQ=;
        b=cCLVSzhYWwwWPOpkC1XYHNwY99o4ljbVHd6YRQApjzdEHKXeEfJ+D0BHZ0Knm0aTjS
         5BSk+6MUtCZdOBQkN7I/2+K2SjmzJR4DbjqcX1yYIdpXCb+gf/OBL0J27SuZveUgVZdx
         v8EsLb6jKO6p5PpHw2tzNPufguov3gOCxju73blXuTTxPEwtFgvpRys4LEuJk2d51lgc
         c3N7ZSSBZfC+y2xIHSwhnOGFTreb6qequYC5+WtW/lj04rzTdHq8+qyTDAgzMVPO2CsB
         vQs6d7Bfrau54ffb44hW9PNNfSyYIgrdGg4EBC/Mz7ZY9UDsBOhrOXjLVoDnbW7lIBV1
         WX+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997213; x=1798602013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bf7bdcvRNwCUNWWuZHvzJrG5WZ23OavVSyEtNFd6jmQ=;
        b=sg/nSKe8kz7ILZjCvbvfVKA/+3kkejGxYfYZxTxNTLGaV7NAviKf/m1fuUwG94ZF8z
         frVCHbKhdJNXHgGdLbSN8yetsVleMtbVjxhWr6WeTeOkBA0Pnj+JtYq2QXOBQU3omdfe
         3ZgfogzMhPmRujRmpw7cBO7Lqp+bfTU67p3evPWjr5fdZYDP9/5U8b1WKWvKefhXD7UM
         LOV+SY3EmFTjqz7THqgK19Num4dVdmnUkhBqK7bbxB2LxezUN51zu9JVqOixKsu8D79S
         cAEYuivpe80Z+fD/cV+jvUB8NKm6ewALit+GfB0iVO2rZn376+rT6JN/VSshDQXXx39P
         noTA==
X-Forwarded-Encrypted: i=1; AL+hErEQZSODxfPCv6JooFKAA89vvD2rpWxliz99a1nCHBxJ08l5AB9E/KY9vjU51nJdhF/vPK7ze5By9WfF2g==@lists.infradead.org
X-Gm-Message-State: AB4q+uF2JGJAthTbJEzeT7W2zgAMkyvSKxtPA0d3m/5fi29nGZw117To
	VgqYjiGJ67mftejfqr9jumhtySXAqPGMPtngNi4Zox9IRmS9yOOxNYLvR8e6TtzlICs=
X-Gm-Gg: AZFdTZfkvTeECX4DyLP/aSalyZ49VdNIx4Z13jaHcTW3AOmhfcEi1h4yqmWQ0c9UQoT
	Wv/OUJC19DB/IVt7RoZY9yN1PZuASK+1OEepZpyK9Qm72izp/blIaFJrvIKXSentzk0vBxMndqO
	wS7enGfUUbsE2mu2ztc1fjjBGwDexZIGgYwkLixRrDOl+lZKXDscN83QeUZMMUALQVsC8bQa7gd
	d+TEudBAB5FK/qQ8/btpDUC69PVS9gwD6O34i6HYQtRB259uTk+PwB8fGbWAYmIuY5OUzJq/lh+
	XHABenlQa8Q2RnGdiHkV9tw7J0riwlQOpiMpzwGdaME4fABOfRMMRRWk5+DAEvblAwAip9LSesa
	CfEKIF7qyr4gsFlbNP4jod4xEidJiLiJGtHqPOSz941gYTF/k02I2y4nXl53hKr0Uc6/CxvN6eJ
	0fVLFwH66StUH5pOX7jv4UKEa89dEj4K5LECC5x0sA5NBU8+RVQ2TSU2YvruW+t90onvv0E7JyR
	8fYQLWV6GktYoY94JWPWk2AMgeVhffNzaPw2lvTB5xTaouP/RVwIvYwiOC4gQOre5wHwLCkLweN
	hv+1wUTcq2PSSobRziAtHmoMHLEVGyUYT65iGNFhZH17tCZxNcSHT0RmxFtDNmbZPOAteurQg7Y
	Xtkremd2CXvbcQw==
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr3563905b3a.34.1797997213243;
        Tue, 22 Dec 2026 19:40:13 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:12 -0800 (PST)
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
Subject: [RFC PATCH v2 04/25] resctrl: Allow groups to select multiple named policies
Date: Wed, 23 Dec 2026 11:38:59 +0800
Message-Id: <20261223033920.69380-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034020_898742_FEBDF93F 
X-CRM114-Status: GOOD (  19.31  )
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

Groups may share cache settings and need different bandwidth limits.
Allow them to combine policies for disjoint controls and apply an edit
to all groups that use the policy. Prevent reuse of request IDs whose
mappings could not be retired.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c |   2 +-
 fs/resctrl/internal.h    |  12 +-
 fs/resctrl/policy.c      | 376 ++++++++++++++++++++++++++++++++++++++-
 fs/resctrl/rdtgroup.c    | 101 +++++++++--
 include/linux/resctrl.h  |  22 ++-
 5 files changed, 488 insertions(+), 25 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 22b438181..5ca67ef8b 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -826,7 +826,7 @@ static int resctrl_io_alloc_init_cbm(struct resctrl_schema *s, u32 closid)
 
 	rdt_staged_configs_clear();
 
-	ret = rdtgroup_init_cat(s, closid);
+	ret = rdtgroup_init_cat(s, closid, false);
 	if (ret < 0)
 		goto out;
 
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index a0954429e..f98e88bc5 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -204,6 +204,7 @@ struct mongroup {
 
 /**
  * struct rdtgroup - store rdtgroup's data in resctrl file system.
+ * @policy:			named allocation policy selection
  * @kn:				kernfs node
  * @rdtgroup_list:		linked list for all rdtgroups
  * @closid:			closid for this rdtgroup
@@ -219,6 +220,7 @@ struct mongroup {
  * @plr:			pseudo-locked region
  */
 struct rdtgroup {
+	struct resctrl_group_policy	*policy;
 	struct kernfs_node		*kn;
 	struct list_head		rdtgroup_list;
 	u32				closid;
@@ -319,10 +321,18 @@ extern struct mutex rdtgroup_mutex;
 int resctrl_policy_setup(struct kernfs_node *root);
 void resctrl_policy_teardown(void);
 bool resctrl_policy_active(void);
+bool resctrl_policy_broken(void);
+u32 resctrl_policy_request_count(void);
 bool resctrl_policy_is_parent(struct kernfs_node *kn);
+bool resctrl_policy_is_group_parent(struct kernfs_node *kn);
 int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode);
 int resctrl_policy_rmdir(struct kernfs_node *kn);
 int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value);
+int resctrl_policy_init_group(struct rdtgroup *group, bool managed);
+int resctrl_policy_retire_group(struct rdtgroup *group);
+int resctrl_policy_add_group_files(struct rdtgroup *group);
+int resctrl_policy_add_info(struct kernfs_node *info);
+bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
 
@@ -465,7 +475,7 @@ ssize_t mbm_L3_assignments_write(struct kernfs_open_file *of, char *buf, size_t
 				 loff_t off);
 int resctrl_io_alloc_show(struct kernfs_open_file *of, struct seq_file *seq, void *v);
 
-int rdtgroup_init_cat(struct resctrl_schema *s, u32 closid);
+int rdtgroup_init_cat(struct resctrl_schema *s, u32 closid, bool managed);
 
 enum resctrl_conf_type resctrl_peer_type(enum resctrl_conf_type my_type);
 
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index b0434098d..4ad894e7c 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -2,8 +2,10 @@
 
 #include <linux/cred.h>
 #include <linux/err.h>
+#include <linux/overflow.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/string.h>
 
 #include "internal.h"
@@ -16,26 +18,58 @@ struct resctrl_policy {
 	unsigned int			num_controls;
 };
 
+struct resctrl_group_policy {
+	struct list_head		list;
+	struct rdtgroup			*group;
+	struct resctrl_policy		**selected;
+	unsigned int			num_selected;
+	bool				managed;
+};
+
 /* Protected by rdtgroup_mutex, with CPU hotplug excluded. */
 static LIST_HEAD(resctrl_policies);
+static LIST_HEAD(resctrl_policy_groups);
 static const struct resctrl_policy_ops *policy_ops;
-static struct kernfs_node *policies_dir;
+static bool policy_cleanup_failed;
+static struct kernfs_node *policies_dir, *policy_groups_dir;
 
 bool resctrl_policy_active(void)
 {
 	return !!READ_ONCE(policy_ops);
 }
 
+bool resctrl_policy_broken(void)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+	return policy_cleanup_failed;
+}
+
+bool resctrl_policy_managed(struct rdtgroup *group)
+{
+	return group->policy && group->policy->managed;
+}
+
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
 	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
 }
 
+u32 resctrl_policy_request_count(void)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+	return policy_ops ? policy_ops->num_closid() : 0;
+}
+
 bool resctrl_policy_is_parent(struct kernfs_node *kn)
 {
 	return kn && kn == READ_ONCE(policies_dir);
 }
 
+bool resctrl_policy_is_group_parent(struct kernfs_node *kn)
+{
+	return kn && kn == READ_ONCE(policy_groups_dir);
+}
+
 static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
 {
 	struct resctrl_schema *s;
@@ -58,7 +92,7 @@ static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
 int resctrl_policy_setup(struct kernfs_node *root)
 {
 	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
-	struct kernfs_node *policies;
+	struct kernfs_node *groups, *policies;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 	if (!ops)
@@ -67,12 +101,85 @@ int resctrl_policy_setup(struct kernfs_node *root)
 	policies = kernfs_create_dir(root, "policies", 0755, NULL);
 	if (IS_ERR(policies))
 		return PTR_ERR(policies);
+	groups = kernfs_create_dir(root, "policy_groups", 0755, &rdtgroup_default);
+	if (IS_ERR(groups)) {
+		kernfs_remove(policies);
+		return PTR_ERR(groups);
+	}
+
 	WRITE_ONCE(policy_ops, ops);
 	WRITE_ONCE(policies_dir, policies);
+	WRITE_ONCE(policy_groups_dir, groups);
 	kernfs_activate(policies);
+	kernfs_activate(groups);
 	return 0;
 }
 
+int resctrl_policy_init_group(struct rdtgroup *group, bool managed)
+{
+	struct resctrl_group_policy *state;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!policy_ops)
+		return managed ? -EOPNOTSUPP : 0;
+
+	state = kzalloc_obj(*state);
+	if (!state)
+		return -ENOMEM;
+
+	state->group = group;
+	state->managed = managed;
+	group->policy = state;
+	list_add_tail(&state->list, &resctrl_policy_groups);
+
+	/* The mkdir failure path retires the request before it can be reused. */
+	return policy_ops->init(group->closid, !managed);
+}
+
+int resctrl_policy_retire_group(struct rdtgroup *group)
+{
+	struct resctrl_group_policy *state = group->policy;
+	int ret;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!state)
+		return 0;
+
+	ret = policy_ops->retire(group->closid, !state->managed);
+	if (ret) {
+		policy_cleanup_failed = true;
+		rdt_last_cmd_printf("Request ID %u quarantined: %d\n",
+				    group->closid, ret);
+	}
+
+	list_del(&state->list);
+	kfree(state->selected);
+	kfree(state);
+	group->policy = NULL;
+	return ret;
+}
+
+static bool resctrl_policy_selected(struct resctrl_group_policy *state,
+				    struct resctrl_policy *policy)
+{
+	unsigned int i;
+
+	for (i = 0; i < state->num_selected; i++)
+		if (state->selected[i] == policy)
+			return true;
+	return false;
+}
+
+static struct resctrl_policy *resctrl_policy_find_name(const char *name)
+{
+	struct resctrl_policy *policy;
+
+	list_for_each_entry(policy, &resctrl_policies, list)
+		if (!strcmp(rdt_kn_name(policy->kn), name))
+			return policy;
+	return NULL;
+}
+
 static int resctrl_policy_control_cmp(const void *a, const void *b)
 {
 	const struct resctrl_policy_control *x = a;
@@ -85,6 +192,112 @@ static int resctrl_policy_control_cmp(const void *a, const void *b)
 	return 0;
 }
 
+/*
+ * Compose a prospective selection without modifying the stored policy or
+ * group. An edited policy uses the pending controls during this operation.
+ */
+static int resctrl_policy_compose(struct resctrl_policy **selected,
+				  unsigned int count,
+				  const struct resctrl_policy *edited,
+				  const struct resctrl_policy_control *pending,
+				  unsigned int num_pending,
+				  struct resctrl_policy_update *update)
+{
+	struct resctrl_policy_control *controls;
+	unsigned int total = 0, pos = 0, i;
+
+	for (i = 0; i < count; i++) {
+		unsigned int n = selected[i] == edited ? num_pending : selected[i]->num_controls;
+
+		if (check_add_overflow(total, n, &total))
+			return -EOVERFLOW;
+	}
+
+	if (!total)
+		return 0;
+
+	controls = kcalloc(total, sizeof(*controls), GFP_KERNEL);
+	if (!controls)
+		return -ENOMEM;
+
+	for (i = 0; i < count; i++) {
+		struct resctrl_policy *policy = selected[i];
+		const struct resctrl_policy_control *source = policy->controls;
+		unsigned int n = policy->num_controls;
+
+		if (policy == edited) {
+			source = pending;
+			n = num_pending;
+		}
+		if (n)
+			memcpy(&controls[pos], source, n * sizeof(*controls));
+		pos += n;
+	}
+
+	sort(controls, total, sizeof(*controls), resctrl_policy_control_cmp, NULL);
+	for (i = 1; i < total; i++) {
+		if (resctrl_policy_control_cmp(&controls[i - 1], &controls[i]))
+			continue;
+		rdt_last_cmd_printf("Policies overlap at %s:%u\n",
+				    controls[i].res->name, controls[i].domain_id);
+		kfree(controls);
+		return -EINVAL;
+	}
+
+	update->controls = controls;
+	update->num_controls = total;
+	return 0;
+}
+
+static int resctrl_policy_apply(const struct resctrl_policy_update *updates,
+				unsigned int groups)
+{
+	int ret = policy_ops->apply(updates, groups);
+
+	if (ret == -ENOSPC)
+		rdt_last_cmd_puts("No free hardware policy entries\n");
+	return ret;
+}
+
+static int resctrl_policy_edit(struct resctrl_policy *policy,
+			       const struct resctrl_policy_control *controls,
+			       unsigned int count)
+{
+	struct resctrl_policy_update *updates;
+	struct resctrl_group_policy *state;
+	unsigned int groups = 0, i = 0;
+	int ret;
+
+	list_for_each_entry(state, &resctrl_policy_groups, list)
+		if (resctrl_policy_selected(state, policy))
+			groups++;
+
+	if (!groups)
+		return 0;
+
+	updates = kcalloc(groups, sizeof(*updates), GFP_KERNEL);
+	if (!updates)
+		return -ENOMEM;
+
+	list_for_each_entry(state, &resctrl_policy_groups, list) {
+		if (!resctrl_policy_selected(state, policy))
+			continue;
+		updates[i].closid = state->group->closid;
+		ret = resctrl_policy_compose(state->selected, state->num_selected,
+					     policy, controls, count, &updates[i]);
+		if (ret)
+			goto out;
+		i++;
+	}
+
+	ret = resctrl_policy_apply(updates, groups);
+out:
+	while (i)
+		kfree(updates[--i].controls);
+	kfree(updates);
+	return ret;
+}
+
 static int resctrl_policy_add_control(struct resctrl_schema *schema, char *entry,
 				      struct resctrl_policy_control **controls,
 				      unsigned int *count)
@@ -236,10 +449,13 @@ static ssize_t resctrl_policy_schemata_write(struct kernfs_open_file *of,
 	if (ret)
 		goto out;
 
-	kfree(policy->controls);
-	policy->controls = controls;
-	policy->num_controls = count;
-	controls = NULL;
+	ret = resctrl_policy_edit(policy, controls, count);
+	if (!ret) {
+		kfree(policy->controls);
+		policy->controls = controls;
+		policy->num_controls = count;
+		controls = NULL;
+	}
 
 out:
 	kfree(controls);
@@ -350,6 +566,7 @@ static void resctrl_policy_remove(struct resctrl_policy *policy)
 
 int resctrl_policy_rmdir(struct kernfs_node *kn)
 {
+	struct resctrl_group_policy *state;
 	struct resctrl_policy *policy;
 	int ret = -ENOENT;
 
@@ -361,6 +578,13 @@ int resctrl_policy_rmdir(struct kernfs_node *kn)
 	if (!policy)
 		goto out;
 
+	list_for_each_entry(state, &resctrl_policy_groups, list) {
+		if (resctrl_policy_selected(state, policy)) {
+			ret = -EBUSY;
+			goto out;
+		}
+	}
+
 	resctrl_policy_remove(policy);
 	ret = 0;
 out:
@@ -370,6 +594,142 @@ int resctrl_policy_rmdir(struct kernfs_node *kn)
 	return ret;
 }
 
+static ssize_t resctrl_group_policy_write(struct kernfs_open_file *of,
+					  char *buf, size_t nbytes, loff_t off)
+{
+	struct resctrl_policy **selected = NULL;
+	struct rdtgroup *group = rdtgroup_kn_lock_live(of->kn);
+	struct resctrl_policy_update update = {};
+	struct resctrl_group_policy *state;
+	unsigned int count = 0;
+	char *name;
+	int ret = -EINVAL;
+
+	if (!group || !resctrl_policy_managed(group)) {
+		ret = -ENOENT;
+		goto out;
+	}
+	rdt_last_cmd_clear();
+	if (!nbytes || buf[nbytes - 1] != '\n' || memchr(buf, '\0', nbytes - 1))
+		goto out;
+	buf[nbytes - 1] = '\0';
+	buf = strim(buf);
+	if (!*buf)
+		goto out;
+	if (!strcmp(buf, "default"))
+		buf = NULL;
+
+	while ((name = strsep(&buf, " \t"))) {
+		struct resctrl_policy **next;
+		struct resctrl_policy *policy;
+
+		if (!*name)
+			continue;
+		policy = resctrl_policy_find_name(name);
+		if (!policy || !policy->num_controls) {
+			rdt_last_cmd_printf("Policy %s has no configured controls\n", name);
+			ret = -ENOENT;
+			goto out;
+		}
+		next = krealloc_array(selected, count + 1, sizeof(*next), GFP_KERNEL);
+		if (!next) {
+			ret = -ENOMEM;
+			goto out;
+		}
+		selected = next;
+		selected[count++] = policy;
+	}
+
+	update.closid = group->closid;
+	ret = resctrl_policy_compose(selected, count, NULL, NULL, 0, &update);
+	if (ret)
+		goto out;
+	ret = resctrl_policy_apply(&update, 1);
+	kfree(update.controls);
+	if (!ret) {
+		state = group->policy;
+		kfree(state->selected);
+		state->selected = selected;
+		state->num_selected = count;
+		selected = NULL;
+	}
+
+out:
+	kfree(selected);
+	rdtgroup_kn_unlock(of->kn);
+	return ret ?: nbytes;
+}
+
+static int resctrl_group_policy_show(struct seq_file *seq, void *v)
+{
+	struct kernfs_open_file *of = seq->private;
+	struct rdtgroup *group = rdtgroup_kn_lock_live(of->kn);
+	struct resctrl_group_policy *state;
+	unsigned int i;
+	int ret = -ENOENT;
+
+	if (!group || !resctrl_policy_managed(group))
+		goto out;
+	state = group->policy;
+	for (i = 0; i < state->num_selected; i++)
+		seq_printf(seq, "%s%s", i ? " " : "", rdt_kn_name(state->selected[i]->kn));
+	if (!state->num_selected)
+		seq_puts(seq, "default");
+	seq_putc(seq, '\n');
+	ret = 0;
+out:
+	rdtgroup_kn_unlock(of->kn);
+	return ret;
+}
+
+static const struct kernfs_ops group_policy_ops = {
+	.atomic_write_len	= PAGE_SIZE,
+	.seq_show		= resctrl_group_policy_show,
+	.write			= resctrl_group_policy_write,
+};
+
+int resctrl_policy_add_group_files(struct rdtgroup *group)
+{
+	struct kernfs_node *kn;
+
+	if (!resctrl_policy_managed(group))
+		return 0;
+	kn = __kernfs_create_file(group->kn, "policy", 0644,
+				  current_fsuid(), current_fsgid(), 0,
+				  &group_policy_ops, NULL, NULL, NULL);
+	return PTR_ERR_OR_ZERO(kn);
+}
+
+static int resctrl_policy_request_show(struct seq_file *seq, void *v)
+{
+	struct kernfs_open_file *of = seq->private;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+	seq_printf(seq, "%u\n", resctrl_policy_request_count());
+	info_kn_unlock(of->kn);
+	return 0;
+}
+
+static const struct kernfs_ops policy_request_ops = {
+	.seq_show	= resctrl_policy_request_show,
+};
+
+int resctrl_policy_add_info(struct kernfs_node *info)
+{
+	struct kernfs_node *kn;
+
+	if (!policy_ops)
+		return 0;
+	kn = __kernfs_create_file(info, "num_request_ids", 0444,
+				  GLOBAL_ROOT_UID, GLOBAL_ROOT_GID, 0,
+				  &policy_request_ops, NULL, NULL, NULL);
+	if (IS_ERR(kn))
+		return PTR_ERR(kn);
+	kernfs_activate(kn);
+	return 0;
+}
+
 void resctrl_policy_teardown(void)
 {
 	struct resctrl_policy *policy, *tmp;
@@ -380,7 +740,11 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
+	if (policy_cleanup_failed)
+		policy_ops->disable();
+	kernfs_remove(policy_groups_dir);
 	kernfs_remove(policies_dir);
+	WRITE_ONCE(policy_groups_dir, NULL);
 	WRITE_ONCE(policies_dir, NULL);
 	WRITE_ONCE(policy_ops, NULL);
 }
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 7d515443e..40382051c 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -262,6 +262,15 @@ enum rdtgrp_mode rdtgroup_mode_by_closid(int closid)
 	return RDT_NUM_MODES;
 }
 
+static bool closid_quarantined(struct rdt_resource *r, u32 closid)
+{
+	if (resctrl_arch_get_io_alloc_enabled(r) &&
+	    closid == resctrl_io_alloc_closid(r))
+		return false;
+	return closid_allocated(closid) &&
+	       rdtgroup_mode_by_closid(closid) == RDT_NUM_MODES;
+}
+
 static const char * const rdt_mode_str[] = {
 	[RDT_MODE_SHAREABLE]		= "shareable",
 	[RDT_MODE_EXCLUSIVE]		= "exclusive",
@@ -1107,7 +1116,7 @@ static int rdt_bit_usage_show(struct kernfs_open_file *of,
 		exclusive = 0;
 		seq_printf(seq, "%d=", dom->hdr.id);
 		for (i = 0; i < closids_supported(); i++) {
-			if (!closid_allocated(i) ||
+			if (!closid_allocated(i) || closid_quarantined(r, i) ||
 			    (resctrl_arch_get_io_alloc_enabled(r) &&
 			     i == resctrl_io_alloc_closid(r)))
 				continue;
@@ -3020,10 +3029,18 @@ static void free_all_child_rdtgrp(struct rdtgroup *rdtgrp)
 static void rmdir_all_sub(void)
 {
 	struct rdtgroup *rdtgrp, *tmp;
+	bool policies = resctrl_policy_active();
 
 	/* Move all tasks to the default resource group */
 	rdt_move_group_tasks(NULL, &rdtgroup_default, NULL);
 
+	if (policies) {
+		list_for_each_entry(rdtgrp, &rdt_all_groups, rdtgroup_list)
+			cpumask_or(&rdtgroup_default.cpu_mask,
+				   &rdtgroup_default.cpu_mask, &rdtgrp->cpu_mask);
+		update_closid_rmid(cpu_online_mask, &rdtgroup_default);
+	}
+
 	list_for_each_entry_safe(rdtgrp, tmp, &rdt_all_groups, rdtgroup_list) {
 		/* Free any child rmids */
 		free_all_child_rdtgrp(rdtgrp);
@@ -3041,6 +3058,7 @@ static void rmdir_all_sub(void)
 			   &rdtgroup_default.cpu_mask, &rdtgrp->cpu_mask);
 
 		rdtgroup_unassign_cntrs(rdtgrp);
+		resctrl_policy_retire_group(rdtgrp);
 
 		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP ||
 		    rdtgrp->mode == RDT_MODE_PSEUDO_LOCKED) {
@@ -3059,7 +3077,8 @@ static void rmdir_all_sub(void)
 			rdtgroup_remove(rdtgrp);
 	}
 	/* Notify online CPUs to update per cpu storage and PQR_ASSOC MSR */
-	update_closid_rmid(cpu_online_mask, &rdtgroup_default);
+	if (!policies)
+		update_closid_rmid(cpu_online_mask, &rdtgroup_default);
 
 	kernfs_remove(kn_info);
 	kernfs_remove(kn_mongrp);
@@ -3135,6 +3154,7 @@ static void resctrl_fs_teardown(void)
 		return;
 
 	rmdir_all_sub();
+	resctrl_policy_teardown();
 	rdtgroup_unassign_cntrs(&rdtgroup_default);
 	mon_put_kn_priv();
 	rdt_pseudo_lock_release();
@@ -3148,17 +3168,23 @@ static void resctrl_fs_teardown(void)
 static void resctrl_unmount(void)
 {
 	struct rdt_resource *r;
+	bool policies;
 
 	cpus_read_lock();
 	mutex_lock(&rdtgroup_mutex);
+	policies = resctrl_policy_active();
 
 	rdt_disable_ctx();
 
+	if (policies)
+		resctrl_fs_teardown();
+
 	/* Put everything back to default values. */
 	for_each_alloc_capable_rdt_resource(r)
 		resctrl_arch_reset_all_ctrls(r);
 
-	resctrl_fs_teardown();
+	if (!policies)
+		resctrl_fs_teardown();
 	if (resctrl_arch_alloc_capable())
 		resctrl_arch_disable_alloc();
 	if (resctrl_arch_mon_capable())
@@ -3188,6 +3214,10 @@ static int rdt_get_tree(struct fs_context *fc)
 		ret = -EBUSY;
 		goto out;
 	}
+	if (resctrl_policy_broken()) {
+		ret = -EIO;
+		goto out;
+	}
 
 	/* Avoid races from pending operations from a previous mount */
 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
@@ -3309,6 +3339,7 @@ static int rdt_get_tree(struct fs_context *fc)
 out_closid_exit:
 	closid_exit();
 out_schemata_free:
+	resctrl_policy_teardown();
 	schemata_list_destroy();
 	rdt_disable_ctx();
 out_root:
@@ -3756,7 +3787,7 @@ static int __init_one_rdt_domain(struct rdt_ctrl_domain *d, struct resctrl_schem
 	cfg->new_ctrl = r->cache.shareable_bits;
 	used_b = r->cache.shareable_bits;
 	for (i = 0; i < closids_supported(); i++) {
-		if (closid_allocated(i) && i != closid) {
+		if (closid_allocated(i) && i != closid && !closid_quarantined(r, i)) {
 			mode = rdtgroup_mode_by_closid(i);
 			if (mode == RDT_MODE_PSEUDO_LOCKSETUP)
 				/*
@@ -3816,12 +3847,14 @@ static int __init_one_rdt_domain(struct rdt_ctrl_domain *d, struct resctrl_schem
  * If there are no more shareable bits available on any domain then
  * the entire allocation will fail.
  */
-int rdtgroup_init_cat(struct resctrl_schema *s, u32 closid)
+int rdtgroup_init_cat(struct resctrl_schema *s, u32 closid, bool managed)
 {
 	struct rdt_ctrl_domain *d;
 	int ret;
 
 	list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list, lockdep_is_cpus_held()) {
+		if (managed && resctrl_policy_supports_domain(s->res, d))
+			continue;
 		ret = __init_one_rdt_domain(d, s, closid);
 		if (ret < 0)
 			return ret;
@@ -3831,12 +3864,14 @@ int rdtgroup_init_cat(struct resctrl_schema *s, u32 closid)
 }
 
 /* Initialize MBA resource with default values. */
-static void rdtgroup_init_mba(struct rdt_resource *r, u32 closid)
+static void rdtgroup_init_mba(struct rdt_resource *r, u32 closid, bool managed)
 {
 	struct resctrl_staged_config *cfg;
 	struct rdt_ctrl_domain *d;
 
 	list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list, lockdep_is_cpus_held()) {
+		if (managed && resctrl_policy_supports_domain(r, d))
+			continue;
 		if (is_mba_sc(r)) {
 			d->mbps_val[closid] = MBA_MAX_MBPS;
 			continue;
@@ -3851,6 +3886,7 @@ static void rdtgroup_init_mba(struct rdt_resource *r, u32 closid)
 /* Initialize the RDT group's allocations. */
 static int rdtgroup_init_alloc(struct rdtgroup *rdtgrp)
 {
+	bool managed = resctrl_policy_managed(rdtgrp);
 	struct resctrl_schema *s;
 	struct rdt_resource *r;
 	int ret = 0;
@@ -3861,11 +3897,11 @@ static int rdtgroup_init_alloc(struct rdtgroup *rdtgrp)
 		r = s->res;
 		if (r->rid == RDT_RESOURCE_MBA ||
 		    r->rid == RDT_RESOURCE_SMBA) {
-			rdtgroup_init_mba(r, rdtgrp->closid);
+			rdtgroup_init_mba(r, rdtgrp->closid, managed);
 			if (is_mba_sc(r))
 				continue;
 		} else {
-			ret = rdtgroup_init_cat(s, rdtgrp->closid);
+			ret = rdtgroup_init_cat(s, rdtgrp->closid, managed);
 			if (ret < 0)
 				goto out;
 		}
@@ -4079,7 +4115,7 @@ static int rdtgroup_mkdir_mon(struct kernfs_node *parent_kn,
  * to allocate and monitor resources.
  */
 static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
-				   const char *name, umode_t mode)
+				   const char *name, umode_t mode, bool managed)
 {
 	struct rdtgroup *rdtgrp;
 	struct kernfs_node *kn;
@@ -4091,7 +4127,11 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 		return ret;
 
 	kn = rdtgrp->kn;
-	ret = closid_alloc(false);
+	if (managed && !resctrl_policy_is_group_parent(parent_kn)) {
+		ret = -ENOENT;
+		goto out_common_fail;
+	}
+	ret = closid_alloc(managed);
 	if (ret < 0) {
 		rdt_last_cmd_puts("Out of CLOSIDs\n");
 		goto out_common_fail;
@@ -4100,13 +4140,14 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 	ret = 0;
 
 	rdtgrp->closid = closid;
+	ret = resctrl_policy_init_group(rdtgrp, managed);
+	if (ret)
+		goto out_closid_free;
 
 	ret = mkdir_rdt_prepare_rmid_alloc(rdtgrp);
 	if (ret)
 		goto out_closid_free;
 
-	kernfs_activate(rdtgrp->kn);
-
 	ret = rdtgroup_init_alloc(rdtgrp);
 	if (ret < 0)
 		goto out_rmid_free;
@@ -4127,6 +4168,10 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 			rdtgrp->mba_mbps_event = mba_mbps_default_event;
 	}
 
+	ret = resctrl_policy_add_group_files(rdtgrp);
+	if (ret)
+		goto out_del_list;
+	kernfs_activate(rdtgrp->kn);
 	goto out_unlock;
 
 out_del_list:
@@ -4134,7 +4179,8 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 out_rmid_free:
 	mkdir_rdt_prepare_rmid_free(rdtgrp);
 out_closid_free:
-	closid_free(closid);
+	if (!resctrl_policy_retire_group(rdtgrp))
+		closid_free(closid);
 out_common_fail:
 	mkdir_rdt_prepare_clean(rdtgrp);
 out_unlock:
@@ -4149,13 +4195,21 @@ static int rdtgroup_mkdir(struct kernfs_node *parent_kn, const char *name,
 	if (strchr(name, '\n'))
 		return -EINVAL;
 
+	if (resctrl_policy_is_parent(parent_kn))
+		return resctrl_policy_mkdir(parent_kn, name, mode);
+	if (resctrl_policy_is_group_parent(parent_kn)) {
+		if (!strcmp(name, "mon_groups"))
+			return -EINVAL;
+		return rdtgroup_mkdir_ctrl_mon(parent_kn, name, mode, true);
+	}
+
 	/*
 	 * If the parent directory is the root directory and RDT
 	 * allocation is supported, add a control and monitoring
 	 * subdirectory
 	 */
 	if (resctrl_arch_alloc_capable() && parent_kn == rdtgroup_default.kn)
-		return rdtgroup_mkdir_ctrl_mon(parent_kn, name, mode);
+		return rdtgroup_mkdir_ctrl_mon(parent_kn, name, mode, false);
 
 	/* Else, attempt to add a monitoring subdirectory. */
 	if (resctrl_arch_mon_capable())
@@ -4243,7 +4297,8 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	rdtgroup_unassign_cntrs(rdtgrp);
 
 	free_rmid(rdtgrp->closid, rdtgrp->mon.rmid);
-	closid_free(rdtgrp->closid);
+	if (!resctrl_policy_retire_group(rdtgrp))
+		closid_free(rdtgrp->closid);
 
 	rdtgroup_ctrl_remove(rdtgrp);
 
@@ -4264,6 +4319,13 @@ static struct kernfs_node *rdt_kn_parent(struct kernfs_node *kn)
 	return rcu_dereference_check(kn->__parent, lockdep_is_held(&rdtgroup_mutex));
 }
 
+static bool rdt_kn_parent_is_policy(struct kernfs_node *kn)
+{
+	guard(rcu)();
+
+	return resctrl_policy_is_parent(rdt_kn_parent(kn));
+}
+
 static int rdtgroup_rmdir(struct kernfs_node *kn)
 {
 	struct kernfs_node *parent_kn;
@@ -4271,6 +4333,9 @@ static int rdtgroup_rmdir(struct kernfs_node *kn)
 	cpumask_var_t tmpmask;
 	int ret = 0;
 
+	if (rdt_kn_parent_is_policy(kn))
+		return resctrl_policy_rmdir(kn);
+
 	if (!zalloc_cpumask_var(&tmpmask, GFP_KERNEL))
 		return -ENOMEM;
 
@@ -4288,7 +4353,9 @@ static int rdtgroup_rmdir(struct kernfs_node *kn)
 	 * If the rdtgroup is a mon group and parent directory
 	 * is a valid "mon_groups" directory, remove the mon group.
 	 */
-	if (rdtgrp->type == RDTCTRL_GROUP && parent_kn == rdtgroup_default.kn &&
+	if (rdtgrp->type == RDTCTRL_GROUP &&
+	    (parent_kn == rdtgroup_default.kn ||
+	     resctrl_policy_is_group_parent(parent_kn)) &&
 	    rdtgrp != &rdtgroup_default) {
 		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP ||
 		    rdtgrp->mode == RDT_MODE_PSEUDO_LOCKED) {
@@ -4451,6 +4518,8 @@ static int rdtgroup_show_options(struct seq_file *seq, struct kernfs_root *kf)
 
 	if (resctrl_debug)
 		seq_puts(seq, ",debug");
+	if (resctrl_policy_active())
+		seq_puts(seq, ",policy");
 
 	return 0;
 }
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 838b5f3eb..438bacc4b 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -341,9 +341,29 @@ struct resctrl_policy_control {
 	u32			value;
 };
 
-/* Control-domain capabilities are evaluated with CPU hotplug excluded. */
+struct resctrl_policy_update {
+	const struct resctrl_policy_control	*controls;
+	unsigned int				num_controls;
+	u32					closid;
+};
+
+/*
+ * Policy operations run under rdtgroup_mutex with CPU hotplug excluded.
+ * apply() receives the full explicit configuration of each group, with
+ * omitted controls using the default. It must retain the previous bindings
+ * if preparation or programming fails. A backend unable to restore a
+ * binding must prevent reuse of the affected hardware state.
+ * retire() runs once the group has no assigned tasks or CPUs.
+ */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+	int (*enter)(void);
+	int (*leave)(void);
+	u32 (*num_closid)(void);
+	int (*init)(u32 closid, bool private);
+	int (*apply)(const struct resctrl_policy_update *updates, unsigned int count);
+	int (*retire)(u32 closid, bool private);
+	void (*disable)(void);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
