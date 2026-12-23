Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6705C606A336
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WY5e+Dlb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XNopryBt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ALoHx2nKCffpfkvZHsGvqO7G7DDxZ0nwVH4VKUNd0Gs=; b=WY5e+Dlb6P1lJVqMST6cLW0/Jp
	kBmf8JbYHc3vPsgNfb3PlH6rg+DaLO+Nv83fbi5WUFRI1Lf1QfbrG8/XOz+EoMpG3hgIZYyvd6TKk
	AQlRqCMJN8wpFsWa1bMX4qYzZj/slya9c+Xt6rVKKZYf+2PgsFto0llYzgRHSiuQUgQ5TznlJE3FR
	80S+ieoID7TsOnUHs93FrrePuRTOc4eqOkLgXwbMYoudgX78VB11pbeqWK+vWfRi1JfDdQCrnCeJZ
	I/CbEBnMYE0ztMto3RnkU+ezjO0guIK0ToFt7Bq6xbleLPCJ/cElfKGck5I/qBMQqjk17g+F0NGmO
	XlsSqRSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKr-0000000CGoD-0HMy;
	Wed, 23 Dec 2026 03:48:17 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKO-0000000CGOW-3wzF
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:47:50 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cd69954c755so1329414a12.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997668; x=1798602468; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=XNopryBt07zXjYVe9Yxft5nDogYcscLCE/KuU5M4CJIPuGrQb/tTwsG+J5dCHxV/AC
         oMTqrVnszVOOAXeBgF0HPWll7v0PxPp4j+Cu3gaXqmiE1XyDfzDW7QoTOROqbaeH/TmA
         nAAiFcBUxdBH/+860mAixeGve+BndZNtJsu0s/MfznJVvGuPBDjg9TfqudfQFzepUC/w
         rc1KTl+sE+2BE/gbqgn+kTiAFNnV0IKGw7r7ZqDSxwIO1dyVQM+9Qv09O/+BnqgvrbDe
         2RvrLMOCyM4doI7Wf5VAmm0yVKWed6ZB6wE9TMMBWY1E4nINyc7wr6nB4W8vLNe5vFWy
         OyBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997668; x=1798602468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=xkBv68bo1RbOA5qKhJjBQOFvqMf89zS3g1B5arApqueUdOcCpY/pjTZz8Npz3WoOlb
         B8OpoGIBgqoPYof5jzwD3klkzochT0AkfejeN38UZ+RpQryRUtfSEjHYGzKlGvp024oq
         SZx+KXqfINGYNOBRHX8v496ihOOitA2xkcq9RdAG1pdwzprGPeMFOsCTb3oZ0xjUqFBd
         fnEvV7gyzZx4BODUZ8DaRi7uE4bJ/l7WEQ5vz3xt/gnx+b8Rr8yY2YB/UWeNceNtuhXB
         gDiUD27q1FR20dXuhBSeue3FKrF35169BEkkaXf591Yf7M5bac6kC0q50gxKjHfnezCj
         DUZQ==
X-Forwarded-Encrypted: i=1; AL+hErEQKKaSULIk+8xxXejs/Lnz/Kzj0w833fIGoHcJh9jkng3VYSexZnSa8WlM9Sl9szH98AEyg4AMmRtsKA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFLNGO9zAOazYCu3coOJz3WFt0kKnf2THJIDSOFZRh/RIrjpm0P
	b+uTMRL2gtMp7kMJqNlzWXaWHTXEMRE00mbBGZTfINOX4o61MHtqe8pyQP5CMRP0qKYc/wBPLTo
	g8yBMVSc=
X-Gm-Gg: AZFdTZd8BzUPOHZrdud/yLfN3K01z2rC0qyua76M+l8d4G6AUT84da2yhyCQt532opR
	VFFa6zy+5hAIVj44ayEXfKpQM/yuTxv2fvxNmiS+aFwNeNL2RkwFXtVkEHcmGNVh7dcbm4SenW5
	S1tLXZBLMMtbIYDi27p/5o6w5oCXLnodZQ6/RNmXOePRc67XguTx9spAD/0gPgh9ucxGFeQPRRy
	n36y44ZfuD3JH7xn2z6wJOkisy5hQtWSa+xx2sxgBk/rSKv1KDAhCyLJcGmLFo/+zNPuXLRupXh
	V2fOunGAbmg0Ps4QLS23R8xAx8nJN5/VyJMAjbZI1/KMHFIKNVB+1fp11iikPjMkHgQvTbG2oTm
	LepieDIZkgHRrJefp8gxn/EleY5yckW8b59ZSvjTdCCMbdG2upLvMBDELnnOuvoZkrD144/wZN3
	LzKrBu3nLNWeoZ2rE3JmlK6RZRoWeDXx123i30j/89TKhCK5s6I9rT7XS843e/QmBaTTN0qMUD1
	6dywvsRAm80QHw9qNc8pOKhsl9m0miY3BGix472JVW3OJF23BYWbVE+M9k3L3yb1XjyAYJJoa6V
	cAjPGrSzihcu6qSFHJhW4XyonTtj6puul+UgM05oqiYqB0XUIICnHAgQvUoNdM0GIwcKcDr2114
	eS/YCYys3uxGH
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr3983631a91.58.1797997242400;
        Tue, 22 Dec 2026 19:40:42 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:41 -0800 (PST)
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
Subject: [RFC PATCH v2 07/25] resctrl: Report errors when group allocation reads fail
Date: Wed, 23 Dec 2026 11:39:02 +0800
Message-Id: <20261223033920.69380-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194748_987658_BB3DDD74 
X-CRM114-Status: GOOD (  16.69  )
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

A failed allocation lookup can otherwise appear as a valid default in
schemata. Return the error so users can distinguish the failure from a
group using its default settings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c | 26 ++++++++++++++++++--------
 fs/resctrl/internal.h    |  2 ++
 fs/resctrl/policy.c      | 12 ++++++++++++
 include/linux/resctrl.h  |  3 +++
 4 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 718cda02a..3d39139c1 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -399,13 +399,14 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 	return ret ?: nbytes;
 }
 
-static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
-		      char *resource_name, int closid)
+static int show_doms(struct seq_file *s, struct resctrl_schema *schema,
+		     char *resource_name, u32 closid, bool group)
 {
 	struct rdt_resource *r = schema->res;
 	struct rdt_ctrl_domain *dom;
 	bool sep = false;
 	u32 ctrl_val;
+	int ret;
 
 	/* Walking r->domains, ensure it can't race with cpuhp */
 	lockdep_assert_cpus_held();
@@ -416,16 +417,22 @@ static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
 		if (sep)
 			seq_puts(s, ";");
 
-		if (is_mba_sc(r))
+		if (is_mba_sc(r)) {
 			ctrl_val = dom->mbps_val[closid];
-		else
+		} else if (group) {
+			ret = resctrl_policy_get_config(schema, dom, closid, &ctrl_val);
+			if (ret)
+				return ret;
+		} else {
 			ctrl_val = resctrl_arch_get_config(r, dom, closid,
 							   schema->conf_type);
+		}
 
 		seq_printf(s, schema->fmt_str, dom->hdr.id, ctrl_val);
 		sep = true;
 	}
 	seq_puts(s, "\n");
+	return 0;
 }
 
 int rdtgroup_schemata_show(struct kernfs_open_file *of,
@@ -455,9 +462,12 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid ||
-				    resctrl_policy_managed(rdtgrp))
-					show_doms(s, schema, schema->name, closid);
+				if (closid >= schema->num_closid &&
+				    !resctrl_policy_managed(rdtgrp))
+					continue;
+				ret = show_doms(s, schema, schema->name, closid, true);
+				if (ret)
+					break;
 			}
 		}
 	} else {
@@ -968,7 +978,7 @@ int resctrl_io_alloc_cbm_show(struct kernfs_open_file *of, struct seq_file *seq,
 	 * either CDP resource are identical and accurately represent the CBMs
 	 * used for I/O.
 	 */
-	show_doms(seq, s, NULL, resctrl_io_alloc_closid(r));
+	ret = show_doms(seq, s, NULL, resctrl_io_alloc_closid(r), false);
 
 out_unlock:
 	info_kn_unlock(of->kn);
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index cf5f5594f..b04b84e9d 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -336,6 +336,8 @@ int resctrl_policy_add_info(struct kernfs_node *info);
 int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
 
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 073444dfe..735da62f8 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -202,6 +202,18 @@ bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_doma
 	       policy_ops->supports_domain(r, d);
 }
 
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (policy_ops && policy_ops == s->res->policy_ops && policy_ops->get_config)
+		return policy_ops->get_config(s->res, d, closid, s->conf_type, value);
+
+	*value = resctrl_arch_get_config(s->res, d, closid, s->conf_type);
+	return 0;
+}
+
 u32 resctrl_policy_request_count(void)
 {
 	lockdep_assert_held(&rdtgroup_mutex);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 6b2a69a08..7bbdb9a0f 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,6 +353,7 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
+ * An optional get_config() can return errors for effective allocations.
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
@@ -369,6 +370,8 @@ struct resctrl_policy_ops {
 	int (*apply)(const struct resctrl_policy_update *updates, unsigned int count);
 	int (*retire)(u32 closid, bool private);
 	void (*disable)(void);
+	int (*get_config)(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			  u32 closid, enum resctrl_conf_type type, u32 *value);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
