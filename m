Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8AB606A686
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dda3zlmI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=X6IO/y7c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k/AwpDXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UGHXoQDKhIPSSV5L9uHNowzE4nPE/7SXlK5KHnKyKjU=; b=Dda3zlmIDn/CwuSvkBFdzhYa/1
	kICP7uQIXfL6mTDApRkm02mKRvYaK83iFh0JRsjlo+hBzcr8YlOuoGcgKO3B9QbTijWOTqhcJRhtZ
	fdQKxllLUv73Swnw3S0MgMil34U1V8xRvcv7WFf9Dd6X6zcOqUzAUwlG+X9Yk7lEl0WgqXQ5ZD59S
	ulgw7JQNMawY1pKkJ7cDs0MfDL3qXVOvaABTA4fMdzKXzOkNsBNw7toMJfGkO3KMt/7mD1gLg0ElR
	hUOA5q1TTx2HnA7g/SF3X3eX4YtsCLkHxLFBxJVtpaJN6IHX9dDS2dDPXmY4M7Gog2ZPVmNmaYdAw
	0v8d1kqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDER-0000000CD8W-2mI0;
	Wed, 23 Dec 2026 03:41:39 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDL-0000000CBPk-1SJm
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:40:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=; b=X6IO/y7cr2jiC7dQMg3ofTmQgi
	uQEGMJ0pIZxpRIIqhpPQwOy7a3/S3F+jVMDX0Q13dMPV67/EMlmiM2z9gXfzAC4+srTu3M7B+juy8
	jZOQTx+YROyFPewehti2KQruthToVKodM4bpN6NEOAZmIm0Xt7JqdmKuYXVI8e91pvLzsr3Ehly7L
	0AING5ldvSdmPOcC8xuxhQkOftbGzPzdvzM2WDYfNN0N0Y2Xq/finVqiJZRJB9VLwDubduyJyd76L
	id1Vp84N8SpVPYYsE7nxswr2pYGHpOKPeQC99zjnTKY3JYGAjdym6vt3qfxZSepXzpJieaBIl1Mgu
	xBTqY1Ng==;
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDF-000000074nt-1FAA
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:29 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce1ded16011so868253a12.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997223; x=1798602023; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
        b=k/AwpDXfVYmhJRCrF5h1VpBa/RLWBTmkXJgLpAi4b1J1U8rarZn3TJVwCkA3lLWkm7
         SoPKWgN9gBdZ6+1j1SzLRd1Sfcewk+w60yqvRUmGBMTRVDG+POB1+o4/lwy2iKOmK2DR
         VJDW0yqq6QujFX/McVwze5/ua48d0sQWUZ6c1moyJw/6BRAgQuvGOTCxpiWRX1JSgKwF
         gVyKC9Wd1FLLYFm8lvenr2GGpr7o/wi5UX6lNHERDDX8ce52HWJkOxo7Xsth+hSMvEVP
         INl39ou1Oh6SvTOHFjyvBt45cfNtMyZhsn+rQXkk0jELPvzSPk35KuPEsGNqRCNsgzaE
         pkmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997223; x=1798602023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
        b=0BnaXjsc5OfCwqGrJc7gNdNHhRJaIo6OcT356mu97Vxx61HTGxS7MhPLkV7ybeQ6Gk
         1Yx7Y+MSXPuq+6UpGLGhZpINFycfEXh9aAO1P3xRKIoXw8TDCecyNBSTmVuCHQvYpK8i
         fVzyKiEeFqMxLo0/lqPMCJPiBvjzUkzS9Vw5ipWxg9dH8P7uGx+BEYuQIcZ2KSF3BPsF
         y+fKNX55Xb5zyz5U+OW41ErhZN6auaSy40JZliEcHyhKg5/AhVv+E0dtaZQPAZW9aGmY
         sDNAtFQ7DxBh2lRJkIYZLTrZqcfJ9ZAM9s+VCTQFRTkey7J/An1CAG7ecYQ3KRsicNzk
         MASQ==
X-Forwarded-Encrypted: i=1; AL+hErGrsEs+b5Fc57WHviaf4Do39UAT1hKycPBrY3ITKzIYHcbfG1XnJUZ2TgZP2ruF714LLrtMe60VGyFKOg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEM+Mj4t+9s6mn9rr9zcILyvzGRdcy+/aaX8O5ageJeUnBRRzC6
	TvcZten9/1jV1e9c+NVP274s2PTV4RfEEjqOKqYHNACyY5+e9dwuVKKp3oCLEunuDRQ=
X-Gm-Gg: AZFdTZd+U2Elotq/r9eEEtYvvnZQI2t0vl3xOEM11leoKLxrCt0MUX6dvW0IrQSdp+q
	mqhPLC3PmbdSCLueF7dCMwbl35G3zT2JJvoJxvPV8vxbUUyEy+uHl7X7uPtEUD8kMpV3JeBSuR2
	rDjA5P3CjSYFByIeQbsmV6bTnyxJmP8J//8O3GxEuA+t4cp6ypwt27ZBKdTzDGTjouQJAF/7CA7
	mm79XBezhXgLvVhJKSZ1Hq7mBbvKDaZRl1e0Rpe4W7M6vxt1462rk9bkDk1dpxd/lRgc4d2cfix
	d+no+WUDW35+Z9R9+zedl4RcIVfR/2FsTANAFvVRyOFVH/P7UiZuprCx0/JEmIJr7q1f+yzdZUz
	ZepgaTpQ0Wz3OhvWPsmyG/4gYNUV3WZy+UNC96szF/LHVusfn+wUZZ+coX3uzZkptpxz6VFpiQc
	gSb7LzE2NIMAG/W9dUqzQi8vb3yoleNgXBmFOGkY7UFDdc5sirRDbosSs0G31e5ETotjWI8ygEi
	/TZuN2rzNpKTaIhEIw3asv5B14bzmNldYG+q0V/99EndbchnGEXL6uGTYAQzatWp4yV+DcXIvQU
	y54bHSlsKMo2D78aPTaU5wJMomaI4ZnAYTIYBIEqRRqTC6BEgUS8E5jMD+9zcYvr/UvUh+uITtc
	fLq1YJ8R43XdH
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3bbbb6bbedamr3362632a91.57.1797997222654;
        Tue, 22 Dec 2026 19:40:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:22 -0800 (PST)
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
Subject: [RFC PATCH v2 05/25] resctrl: Support named policies on direct-indexed hardware
Date: Wed, 23 Dec 2026 11:39:00 +0800
Message-Id: <20261223033920.69380-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034025_337838_C7164D6A 
X-CRM114-Status: GOOD (  19.29  )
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

Named policies also let users manage common settings on hardware where a
CLOSID directly selects its allocation. Apply the selected settings at
each group's existing CLOSID.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h   |   1 +
 fs/resctrl/policy.c     | 214 ++++++++++++++++++++++++++++++++++++++--
 fs/resctrl/rdtgroup.c   |   5 +-
 include/linux/resctrl.h |   4 +-
 4 files changed, 213 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index f98e88bc5..69963fee4 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -332,6 +332,7 @@ int resctrl_policy_init_group(struct rdtgroup *group, bool managed);
 int resctrl_policy_retire_group(struct rdtgroup *group);
 int resctrl_policy_add_group_files(struct rdtgroup *group);
 int resctrl_policy_add_info(struct kernfs_node *info);
+int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 4ad894e7c..42240bf80 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -33,6 +33,152 @@ static const struct resctrl_policy_ops *policy_ops;
 static bool policy_cleanup_failed;
 static struct kernfs_node *policies_dir, *policy_groups_dir;
 
+struct resctrl_direct_change {
+	struct list_head	list;
+	struct rdt_resource	*res;
+	struct rdt_ctrl_domain	*domain;
+	u32			closid;
+	u32			old_value;
+	u32			new_value;
+	bool			attempted;
+};
+
+static bool resctrl_direct_policy_supports_domain(struct rdt_resource *r,
+						  struct rdt_ctrl_domain *d)
+{
+	return r->alloc_capable;
+}
+
+static u32 resctrl_direct_policy_num_closid(void)
+{
+	struct resctrl_schema *s;
+	u32 limit = U32_MAX;
+
+	list_for_each_entry(s, &resctrl_schema_all, list)
+		limit = min(limit, s->num_closid);
+	return limit == U32_MAX ? 0 : limit;
+}
+
+static const struct resctrl_policy_control *
+resctrl_direct_find_control(const struct resctrl_policy_control *controls,
+			    unsigned int count, struct rdt_resource *r,
+			    struct rdt_ctrl_domain *d)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++)
+		if (controls[i].res == r && controls[i].domain_id == d->hdr.id)
+			return &controls[i];
+	return NULL;
+}
+
+static int resctrl_direct_policy_prepare(const struct resctrl_policy_update *update,
+					 struct list_head *changes)
+{
+	struct resctrl_schema *s;
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		struct rdt_ctrl_domain *d;
+		struct rdt_resource *r = s->res;
+
+		list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list,
+					lockdep_is_cpus_held()) {
+			const struct resctrl_policy_control *control;
+			struct resctrl_direct_change *change;
+			u32 old, value;
+
+			control = resctrl_direct_find_control(update->controls,
+							      update->num_controls, r, d);
+			value = control ? control->value :
+				resctrl_arch_get_config(r, d, RESCTRL_RESERVED_CLOSID, CDP_NONE);
+			old = resctrl_arch_get_config(r, d, update->closid, CDP_NONE);
+			if (old == value)
+				continue;
+
+			change = kzalloc_obj(*change);
+			if (!change)
+				return -ENOMEM;
+			change->res = r;
+			change->domain = d;
+			change->closid = update->closid;
+			change->old_value = old;
+			change->new_value = value;
+			list_add_tail(&change->list, changes);
+		}
+	}
+	return 0;
+}
+
+static int resctrl_direct_write(struct resctrl_direct_change *change, u32 value)
+{
+	struct resctrl_staged_config *staged = &change->domain->staged_config[CDP_NONE];
+	struct resctrl_staged_config saved = *staged;
+	int ret;
+
+	/* Use the architecture's normal domain programming and CPU selection. */
+	staged->new_ctrl = value;
+	staged->have_new_ctrl = true;
+	ret = resctrl_arch_update_domains(change->res, change->closid);
+	*staged = saved;
+	return ret;
+}
+
+static int resctrl_direct_policy_apply(const struct resctrl_policy_update *updates,
+				       unsigned int count)
+{
+	struct resctrl_direct_change *change, *tmp;
+	LIST_HEAD(changes);
+	unsigned int i;
+	int ret = 0;
+
+	if (policy_cleanup_failed)
+		return -EIO;
+
+	for (i = 0; i < count; i++) {
+		ret = resctrl_direct_policy_prepare(&updates[i], &changes);
+		if (ret)
+			goto free;
+	}
+
+	list_for_each_entry(change, &changes, list) {
+		change->attempted = true;
+		ret = resctrl_direct_write(change, change->new_value);
+		if (ret)
+			break;
+	}
+
+	if (ret) {
+		list_for_each_entry_reverse(change, &changes, list)
+			if (change->attempted &&
+			    resctrl_direct_write(change, change->old_value))
+				policy_cleanup_failed = true;
+		if (policy_cleanup_failed)
+			ret = -EIO;
+	}
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+static int resctrl_direct_policy_init(u32 closid, bool private)
+{
+	const struct resctrl_policy_update update = { .closid = closid };
+
+	if (policy_cleanup_failed)
+		return -EIO;
+	return private ? 0 : resctrl_direct_policy_apply(&update, 1);
+}
+
+static const struct resctrl_policy_ops resctrl_direct_policy_ops = {
+	.supports_domain	= resctrl_direct_policy_supports_domain,
+	.num_closid		= resctrl_direct_policy_num_closid,
+	.init			= resctrl_direct_policy_init,
+	.apply			= resctrl_direct_policy_apply,
+};
+
 bool resctrl_policy_active(void)
 {
 	return !!READ_ONCE(policy_ops);
@@ -51,7 +197,9 @@ bool resctrl_policy_managed(struct rdtgroup *group)
 
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
-	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
+	return policy_ops &&
+	       (policy_ops == &resctrl_direct_policy_ops || r->policy_ops == policy_ops) &&
+	       policy_ops->supports_domain(r, d);
 }
 
 u32 resctrl_policy_request_count(void)
@@ -74,19 +222,20 @@ static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
 {
 	struct resctrl_schema *s;
 	struct rdt_ctrl_domain *d;
+	bool direct = false;
 
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		const struct resctrl_policy_ops *ops = s->res->policy_ops;
 
-		if (!ops)
-			continue;
 		list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list,
-					lockdep_is_cpus_held())
-			if (ops->supports_domain(s->res, d))
+					lockdep_is_cpus_held()) {
+			if (ops && ops->supports_domain(s->res, d))
 				return ops;
+			direct |= resctrl_direct_policy_supports_domain(s->res, d);
+		}
 	}
 
-	return NULL;
+	return direct ? &resctrl_direct_policy_ops : NULL;
 }
 
 int resctrl_policy_setup(struct kernfs_node *root)
@@ -145,7 +294,10 @@ int resctrl_policy_retire_group(struct rdtgroup *group)
 	if (!state)
 		return 0;
 
-	ret = policy_ops->retire(group->closid, !state->managed);
+	if (policy_ops->retire)
+		ret = policy_ops->retire(group->closid, !state->managed);
+	else
+		ret = policy_cleanup_failed ? -EIO : 0;
 	if (ret) {
 		policy_cleanup_failed = true;
 		rdt_last_cmd_printf("Request ID %u quarantined: %d\n",
@@ -730,6 +882,52 @@ int resctrl_policy_add_info(struct kernfs_node *info)
 	return 0;
 }
 
+int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	struct resctrl_group_policy *state;
+	u32 default_value;
+	int ret = 0;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (policy_ops != &resctrl_direct_policy_ops || !r->alloc_capable)
+		return 0;
+	if (policy_cleanup_failed)
+		return -EIO;
+
+	/* The architecture calls this while bringing up the domain's first CPU. */
+	migrate_disable();
+	if (!cpumask_test_cpu(smp_processor_id(), &d->hdr.cpu_mask)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	default_value = resctrl_arch_get_config(r, d, RESCTRL_RESERVED_CLOSID, CDP_NONE);
+	list_for_each_entry(state, &resctrl_policy_groups, list) {
+		u32 value = default_value;
+		unsigned int i;
+
+		if (!state->managed)
+			continue;
+		for (i = 0; i < state->num_selected; i++) {
+			struct resctrl_policy *policy = state->selected[i];
+			const struct resctrl_policy_control *control;
+
+			control = resctrl_direct_find_control(policy->controls,
+							      policy->num_controls, r, d);
+			if (control) {
+				value = control->value;
+				break;
+			}
+		}
+		ret = resctrl_arch_update_one(r, d, state->group->closid, CDP_NONE, value);
+		if (ret)
+			break;
+	}
+out:
+	migrate_enable();
+	return ret;
+}
+
 void resctrl_policy_teardown(void)
 {
 	struct resctrl_policy *policy, *tmp;
@@ -740,7 +938,7 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
-	if (policy_cleanup_failed)
+	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
 	kernfs_remove(policies_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 40382051c..ef61c7e8e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4730,11 +4730,12 @@ static int domain_setup_l3_mon_state(struct rdt_resource *r, struct rdt_l3_mon_d
 
 int resctrl_online_ctrl_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
-	int err = 0;
+	int err;
 
 	mutex_lock(&rdtgroup_mutex);
 
-	if (supports_mba_mbps() && r->rid == RDT_RESOURCE_MBA) {
+	err = resctrl_policy_online_domain(r, d);
+	if (!err && supports_mba_mbps() && r->rid == RDT_RESOURCE_MBA) {
 		/* RDT_RESOURCE_MBA is never mon_capable */
 		err = mba_sc_domain_allocate(r, d);
 	}
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 438bacc4b..084d45f80 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,7 +353,9 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
- * retire() runs once the group has no assigned tasks or CPUs.
+ * retire() runs once the group has no assigned tasks or CPUs. An optional
+ * retire() releases backend-only state. An optional disable() handles
+ * an unrecoverable retirement failure at teardown.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
