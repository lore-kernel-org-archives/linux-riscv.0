Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEEB606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mIps2IEU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QCgg65ML
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jli+g5f55AKMh96L/YfojsiNExSxRG55l0FMIKfrc5s=; b=mIps2IEU/52T4NA/vWGUGfWjaz
	ZSa3FdO4G6XQyhBCHO2c8T0JmHFDqGR48hYcDZBvHOrt189z6u3RJeJ31uJcNfyJNvx5dgek/hsHL
	aAoqPyUGMoBy3Y6J0ZmP7RPVTwWCn0Ss6qWfYKtiQW8Tz9Ypy0BwszS6GpD+yQzlUHyn/LuRWRtvH
	j89PcrruGYQElxN3RB3fjeFAVUVRwex7Vro7Px4qphZwnbb6QTUdGBWHk6CiWR8/YQ7awonb6ALk+
	Ry708gjscro420o/SwGG4OkoaOfQsnBRC5wOsX9tONQBSkksAEVWcs+vHqtraG37UgmQVf9Ccuigh
	2spnVp2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDLI-0000000CHOd-3wC8;
	Wed, 23 Dec 2026 03:48:44 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKj-0000000CGXh-2Q1t
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:48:11 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-8665b74fb4fso862129a34.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997688; x=1798602488; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=QCgg65MLI/CCFkBFtWKLYhDDtdjIBHHxHv5YW1zGdxiMNG291myZxMfSc8eZlpsUfG
         MT0qUbdNnLQuNn9JeFARIXbVb9ziF6P3wjN1Y2Nz3G4NTePKY63E1oYdptYy0XMdUxqe
         Be7XchC4EIbdIUi99wX2AmNYK9fhjskJxLgUf+aQ4wBy71yHU5RLFeRdHQGjr/cJnlwX
         pF47tFEDKq1wlLSPulHmxnW2pCCxOlNzAwE74i4oMPrBax40sOv2Rq09sxZJBYozQHGH
         5OkZpwTNuvixvbmHRlDXFHDqw7ADxrMo6+E6GkXSPwfwAnk2JLpqf1885B8Q+2VDE1DV
         d8JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997688; x=1798602488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=m0zDePZNZ/dNrgjVr3Gyxwk8YC9CGx8CIC6Snt3l88tUTnePHHvbFpOwR8aLRC1XiK
         3E55jjhI90qx/R4vaxkWJdbZEB4QET7ZN9L2hW5Kid5CvjA8BoeR7THdMfy2ydbFxTzv
         0SYMq7gYvTCJmRrJ33qrPigYuQNilRW+fgArSsYhohmeZ8evfG2kTsD/51taDQF/KyaR
         kugy9iGN3AidtSJs4vv53DefPu31ydbgXp89vcr/8Qn+QktWDwGeqeIe9y3vwVc2dyNh
         MpMbYCPABgx26S2FQZzReWuBV/Eue4l/S9jzRM4aQQz35thm/IZ1hPTzNIxJ82Sq3Gl9
         HXYw==
X-Forwarded-Encrypted: i=1; AL+hErEO5VLcy9Q6+68DCBmRaSu8eBe4vexZS9VTaw3OiiUa5xuTmboa6+e22/LKjVsqVAGedxxBBNPFSodRtg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHxBTwM2ENArhZaoMzzJBArmWcZTmzoqfcrXIDz8JP8p/JGVgRW
	oXnEsbRsU21atOby6d0GjpmloyzXH+/W7S9kZsEHsd1Szj2m14pLpLlnLzxqD2N/WZZLhkFlEvf
	UP27Ga2A=
X-Gm-Gg: AZFdTZeoeqStjaKyJgGOaHOQ8M/Hqse74LWN41CUWTQq7gLoZnXZvsdx3PDI0Z5Kosj
	CziEDVzBngBuNO1Nij9EgaKhu0hapasn7SGagaulYj+XufUFE5VKss7q40xs3size1GooLSb7nS
	9tjCT7wrOb4frCX0wgPW4RoKG7ef5y/J/SoIf00vM5lGn5cYWBU2EMHxLRY88//QzGK5gjQAF1l
	Kxa+hbfSeYSmyShx8lSr4TwSIww6EXsyP9VulcIUvPrgetNjX/cMcL2BuDQBq4yaow1hyWDMCeN
	8GUGLr9Is/TwZ5w6EQEK8Ds8qsL04+veZn4WV/nbjisccbcB8tDMyvrGD7c31Hv2dKpS6B/Kk76
	xcu7rg5NswcALKo9dADQWURYzQ3N0BEtoSo4irwuFeSdFz/M++yA4gnfLqzfdUr5flKeSC4Qqfw
	dol9wJ9WKdeufUTjrDaqah69gDlCqpXsPn+zm7fZFBkM0cBpbkkUokG9dCdVRzcosw/mQllfIP/
	xbyHzbn3EFJZKzJlK6IHp7HR1EBvDBfavt3Xt/V9oDdvY1p0YqiEUm94dMyNb0chy8xzNn8Agh1
	zy8mFyFZz0PMgaN7gKBew+2U70gwDQMGNZ9/Q37svYF6Bt4Ym9yPshRUHmoRo5Nanik8aUllUic
	kirsheXmv+DzR
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr3160833a91.37.1797997232195;
        Tue, 22 Dec 2026 19:40:32 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:31 -0800 (PST)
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
Subject: [RFC PATCH v2 06/25] resctrl: Enable named policies with -o policy
Date: Wed, 23 Dec 2026 11:39:01 +0800
Message-Id: <20261223033920.69380-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194810_446663_72A92F17 
X-CRM114-Status: GOOD (  18.58  )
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

Make named policies opt-in so existing resctrl mounts retain their
allocation behavior. Policy mounts show the effective settings in
managed groups' schemata and support only shareable mode. Reject CDP and
mba_MBps until named policies can honor their allocation rules.

Pair architecture setup and cleanup with the mount lifetime, and record
cleanup failures so later mounts cannot reuse stale allocations.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c |  9 ++++++++-
 fs/resctrl/internal.h    |  1 +
 fs/resctrl/policy.c      | 12 ++++++++++++
 fs/resctrl/rdtgroup.c    | 28 +++++++++++++++++++++++++++-
 include/linux/resctrl.h  |  3 +++
 5 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 5ca67ef8b..718cda02a 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -323,6 +323,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		return -ENOENT;
 	}
 
+	if (resctrl_policy_managed(rdtgrp)) {
+		rdt_last_cmd_puts("Change the selected policies through policy\n");
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
 	/* Valid input requires a trailing newline */
 	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
 		rdt_last_cmd_puts("schemata: Invalid input\n");
@@ -449,7 +455,8 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid)
+				if (closid < schema->num_closid ||
+				    resctrl_policy_managed(rdtgrp))
 					show_doms(s, schema, schema->name, closid);
 			}
 		}
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 69963fee4..cf5f5594f 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -42,6 +42,7 @@ struct rdt_fs_context {
 	bool				enable_cdpl3;
 	bool				enable_mba_mbps;
 	bool				enable_debug;
+	bool				enable_policy;
 };
 
 static inline struct rdt_fs_context *rdt_fc2context(struct fs_context *fc)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 42240bf80..073444dfe 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -242,6 +242,7 @@ int resctrl_policy_setup(struct kernfs_node *root)
 {
 	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
 	struct kernfs_node *groups, *policies;
+	int ret;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 	if (!ops)
@@ -256,6 +257,15 @@ int resctrl_policy_setup(struct kernfs_node *root)
 		return PTR_ERR(groups);
 	}
 
+	if (ops->enter) {
+		ret = ops->enter();
+		if (ret) {
+			kernfs_remove(groups);
+			kernfs_remove(policies);
+			return ret;
+		}
+	}
+
 	WRITE_ONCE(policy_ops, ops);
 	WRITE_ONCE(policies_dir, policies);
 	WRITE_ONCE(policy_groups_dir, groups);
@@ -938,6 +948,8 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
+	if (policy_ops->leave && policy_ops->leave())
+		policy_cleanup_failed = true;
 	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ef61c7e8e..915785186 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -1553,6 +1553,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
 
 	buf[nbytes - 1] = '\0';
 
+	if (resctrl_policy_active() && strcmp(buf, "shareable")) {
+		rdt_last_cmd_puts("Policy mounts support only shareable mode\n");
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	mode = rdtgrp->mode;
 
 	if ((!strcmp(buf, "shareable") && mode == RDT_MODE_SHAREABLE) ||
@@ -3218,6 +3224,11 @@ static int rdt_get_tree(struct fs_context *fc)
 		ret = -EIO;
 		goto out;
 	}
+	if (ctx->enable_policy &&
+	    (ctx->enable_cdpl2 || ctx->enable_cdpl3 || ctx->enable_mba_mbps)) {
+		ret = invalfc(fc, "policy cannot be combined with CDP or mba_MBps");
+		goto out;
+	}
 
 	/* Avoid races from pending operations from a previous mount */
 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
@@ -3241,7 +3252,13 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init(0);
+	if (ctx->enable_policy) {
+		ret = resctrl_policy_setup(rdtgroup_default.kn);
+		if (ret)
+			goto out_schemata_free;
+	}
+
+	ret = closid_init(resctrl_policy_request_count());
 	if (ret)
 		goto out_schemata_free;
 
@@ -3258,6 +3275,10 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret < 0)
 		goto out_closid_exit;
 
+	ret = resctrl_policy_add_info(kn_info);
+	if (ret)
+		goto out_info;
+
 	if (resctrl_arch_mon_capable()) {
 		ret = mongroup_create_dir(rdtgroup_default.kn,
 					  &rdtgroup_default, "mon_groups",
@@ -3355,6 +3376,7 @@ enum rdt_param {
 	Opt_cdpl2,
 	Opt_mba_mbps,
 	Opt_debug,
+	Opt_policy,
 	nr__rdt_params
 };
 
@@ -3363,6 +3385,7 @@ static const struct fs_parameter_spec rdt_fs_parameters[] = {
 	fsparam_flag("cdpl2",		Opt_cdpl2),
 	fsparam_flag("mba_MBps",	Opt_mba_mbps),
 	fsparam_flag("debug",		Opt_debug),
+	fsparam_flag("policy",		Opt_policy),
 	{}
 };
 
@@ -3393,6 +3416,9 @@ static int rdt_parse_param(struct fs_context *fc, struct fs_parameter *param)
 	case Opt_debug:
 		ctx->enable_debug = true;
 		return 0;
+	case Opt_policy:
+		ctx->enable_policy = true;
+		return 0;
 	}
 
 	return -EINVAL;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 084d45f80..6b2a69a08 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -356,6 +356,9 @@ struct resctrl_policy_update {
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
+ * Optional enter() and leave() are called when the policy interface is
+ * activated and torn down. A failed enter() must undo any state it
+ * installed.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
