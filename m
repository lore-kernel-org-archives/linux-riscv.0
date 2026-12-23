Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C85D606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNMicm7F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=t78zgAxV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ni8USLC5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=crMY4PzyuukY4uIlkkdH7RZ0+LjFgn97R3uvE1xGouA=; b=FNMicm7FCJVC2HioiwG9JU2lAg
	MQbbgNfCw1vTSGlgwB4HQ0w2Ek0TtkaHVsxFpfyP18J148AYd8xkxjIRDhTZRhq4HwVsy8Ji9DEwb
	DmfvFF0dHiD23B7nAmZyEtQMu2xzqngqgTNTSU4lbi8W0Ag4nuus8BwQnRIh8Emxxn0Yq2/c6JkNP
	kW/z4AHi72BrReMVow9SEcAEpFF0wnKOYqqfOn7GH3Lw8J24/eQsh7KWdGu4XSu2wwwS1fnkZWYnr
	X0dwvtnBTNKljJnJPqWmujpeVk36Ry/ERCeoq52MNTvj6ub3pHglI7oemE8/5v2Zkv2oigO0rv26u
	32XdVo8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDHL-0000000CF6m-2XAX;
	Wed, 23 Dec 2026 03:44:39 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEV-0000000CDDj-1tAM
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=; b=t78zgAxV2wSAWE2lac5McetoHl
	ysfSsEoHxxPg2f+uj0SIJ6apq3gtdtkLM8LICJg7lI3uIZRba5e5GAMSwl1wRAsS6QEKiHGTFSwhL
	9dI7tWnB3lj34+EkMt1pUCda3igyiAHcVnzNklunlp/9cLC0bEMmoUCzZ2YfHE0NT1I3AzoPwKBQo
	h83eWJmng6xJHliZ5JLqQ0AnUEo3b22tEWt2czBzeL668KO8iFl/xH32ah+6DPJFdWkx0hCLbXYU1
	oPWcD9M+2nknDBnjVCRvmyH/xnVrf1388ggDk68ajAvOKbarntlZPJOxXtbhsq1T4pT1Wv1Cetwjq
	Lfb/9R8w==;
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEK-000000075Ed-3iFA
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:39 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so684683b3a.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997290; x=1798602090; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=Ni8USLC5RUgXJAbXruoAGkS/stnyOMyeTI7kobq9i0i+Ax8/E0iXgzwIxj7lulKT1o
         jHkzavtUGyOONGYhBjOYhLBOO1Nn/f+eRYVgollqdKcrRhjvlAVI3hPI7y2WzVCGFLkz
         DnoQIEm4TPGMMuC+9q7WYMZbSGxMv59uDdgsDMrLAF3M7TVyKEBOAtVKsbGd7DCqwLSn
         w96WlqZtRS1QpnCVK/JnnBjLZjVkl++ZFHLEeTeAlt0chz7eYjUimKpUMSXWS1/5rB+H
         7hiZPZERJFK4gQl2iSWI0toAoVCVB/5NzFXaYeP19IkKANKeGeNTMR5j3yrPDUr8s4X3
         Msng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997290; x=1798602090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=fhhzRZDNJVF44X6wUxbNHPaI6nh39BjSmZ4m9/gMSz84LQgmb0xh3UjgsfrL0S5fPO
         Cv4DlSMIX0JJdz5WqD006Wg/g3X7GBeMDMntHir2PHsfhEEc4ds9IYuutFNKhdzKKLgj
         hTXLgUDY9VhAHdn0VggfXeAe8xX9UWfnhjY0pa6r0LlfHnFI6ZeWnJlAxYKGvMu/i6zt
         6WO/xTwoH7S8jYZh2S0cUICurrIdC6xsvHoIv7ChYJDXPZyKpZAkEb/IHclLUGFe4du8
         yB1mGqqtwdo3teWwHCz/cXEibBjAL/ZsA81CMU/WnOTqFQHVaQglmjhl1n+To6wbygh7
         nfFA==
X-Forwarded-Encrypted: i=1; AL+hErF0czlmtr9tRWf8fyjUQQ1zqXw7R0WAddVlU7dxVBTO/z2hgLkse5fqbbNVJUf0HBXarxgmrsKyIq92Hw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHwcYWXBnOQVvr1mofOMVKmAKl3RWHCL/s0W5lxKcDJg/+PSh6V
	Qbb3bphbGDweNN2beg01HvQ85XyuQq/baS4zL9JtfxD6Q6bdlk2RKUmwf1Q45SLVXZc=
X-Gm-Gg: AZFdTZf32uwZOjhq1yAb8b9Wh5a/AinfUZByFUbPXNZj6YLKCbucfRrEO+6c1eOm2h2
	MGGFZMIJyOO9HtfXDki+lR7A/BpDnWkaaJT4yrhTIUVgwKOXA+h7Bi4C19WMdQmhedm7UADx/ir
	1szsFQkUMQNuN2LHGArFZP+aO3q2IT/MFcDUH2L1NJGKdc7fs/UstLQxuTLow6U/bTXM2GdSulg
	QkUTI5oL0/N520BEz8NPK5WsqiuNgbD5lEsAgLqTvQ2PS09m9DAyXfiVFQ6R8DtQAlW7kGvMxf7
	Qn+a3Szh1VLGgxoVPjkXM9KhEb9+fuQL2N84TuXEsYvDuh8CqlifAIUGz+3gpDWQBuW2uZ+W9aO
	cVTaDtqWuh21LM1M7X81zWA8S/jd0zjcxuDVNnWMlchLVk2VxgQ8VjmLLowXi4gPfGizZIRaywh
	BMycjQRTu7CCPjZ1c6D+slPhkbIALsbX5HMmwowu0CSbvjdRAKNA2NmZNbr562MBsPfPT7gU2q8
	0JMlcruIXWLf5ZFnFGKPK94NgM2EkoJV12fRe+wo+XJZWtD8dOtAOVagA53KZ3w6BLVciZYyYya
	VIdoNUPXhI5Q6mf/0iqeQpRWJNY7chFcUhKdU8XYEc63/evqrCPyIRS6mPG1kOHwL+1BAkf+I0n
	lqgCaLYsBbdJz
X-Received: by 2002:a05:6a00:1816:b0:8e0:632:bfe with SMTP id d2e1a72fcca58-8f274b9f829mr3706290b3a.8.1797997290075;
        Tue, 22 Dec 2026 19:41:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:29 -0800 (PST)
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
Subject: [RFC PATCH v2 12/25] arm_mpam: Add a per-scope allocator for policy entries
Date: Wed, 23 Dec 2026 11:39:07 +0800
Message-Id: <20261223033920.69380-13-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034133_374989_9F1A9310 
X-CRM114-Status: GOOD (  13.96  )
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

Several request PARTIDs can share one allocation. Allocate entries
within each policy scope independently of the request IDs so they can be
shared and later reused.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 72 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h | 13 ++++++
 2 files changed, 85 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index ffa4e542f..651a65c34 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -543,6 +543,12 @@ mpam_class_find(u8 level_idx, enum mpam_class_types type)
 	return mpam_class_alloc(level_idx, type);
 }
 
+static void mpam_init_policies(struct mpam_component *comp)
+{
+	mutex_init(&comp->policy_lock);
+	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+}
+
 static struct mpam_component *
 mpam_component_alloc(struct mpam_class *class, int id)
 {
@@ -557,6 +563,7 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 	comp->comp_id = id;
 	INIT_LIST_HEAD_RCU(&comp->vmsc);
+	mpam_init_policies(comp);
 	/* Affinity is updated when RIS are added */
 	INIT_LIST_HEAD_RCU(&comp->class_list);
 	comp->class = class;
@@ -568,6 +575,17 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 static void __destroy_component_cfg(struct mpam_component *comp);
 
+static void mpam_destroy_policies(struct mpam_component *comp)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+
+	xa_for_each(&comp->policies, index, policy)
+		kfree(policy);
+	xa_destroy(&comp->policies);
+	mutex_destroy(&comp->policy_lock);
+}
+
 static void mpam_component_destroy(struct mpam_component *comp)
 {
 	struct mpam_class *class = comp->class;
@@ -575,6 +593,7 @@ static void mpam_component_destroy(struct mpam_component *comp)
 	lockdep_assert_held(&mpam_list_lock);
 
 	__destroy_component_cfg(comp);
+	mpam_destroy_policies(comp);
 
 	list_del_rcu(&comp->class_list);
 	add_to_garbage(comp);
@@ -2991,6 +3010,59 @@ static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
 	return capable ? max : legacy_max;
 }
 
+/*
+ * Allocate at the same internal index on all MSCs in a scope. Index zero
+ * belongs to its default policy. A request PARTID is allocated separately.
+ */
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_policy *policy;
+	u32 intpartid;
+	int ret;
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return ERR_PTR(-EOPNOTSUPP);
+	if (scope->scope_nr_intpartids == 1)
+		return ERR_PTR(-ENOSPC);
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return ERR_PTR(-EIO);
+
+	policy = kzalloc_obj(*policy);
+	if (!policy)
+		return ERR_PTR(-ENOMEM);
+
+	ret = xa_alloc(&scope->policies, &intpartid, policy,
+		       XA_LIMIT(1, scope->scope_nr_intpartids - 1), GFP_KERNEL);
+	if (ret) {
+		kfree(policy);
+		return ERR_PTR(ret == -EBUSY ? -ENOSPC : ret);
+	}
+
+	policy->scope = scope;
+	policy->intpartid = intpartid;
+
+	return policy;
+}
+
+int mpam_free_policy(struct mpam_policy *policy)
+{
+	struct mpam_component *scope = policy->scope;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+	if (policy->nr_bindings)
+		return -EBUSY;
+
+	xa_erase(&scope->policies, policy->intpartid);
+	kfree(policy);
+
+	return 0;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index e5a06aaeb..f09431cf8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -17,6 +17,7 @@
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 
 #include <asm/mpam.h>
 
@@ -371,6 +372,12 @@ struct mpam_config {
 	struct mpam_garbage	garbage;
 };
 
+struct mpam_policy {
+	struct mpam_component	*scope;
+	u16			intpartid;
+	unsigned int		nr_bindings;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -381,6 +388,10 @@ struct mpam_component {
 	struct mpam_component	*partid_scope;
 	/* Valid on the scope representative. Zero if narrowing is unusable. */
 	u32			scope_nr_intpartids;
+	/* Serializes entry ownership and binding changes in this scope. */
+	struct mutex		policy_lock;
+	struct xarray		policies;
+	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
 
@@ -523,6 +534,8 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
+int mpam_free_policy(struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
