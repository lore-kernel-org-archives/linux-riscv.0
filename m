Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D04606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lx9sHFIj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WEC0c8F7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wXSztkkzLL5JHGEPQVYQuCK35gqEpugUEGan3rz5Fuk=; b=lx9sHFIj2ywbhieqaOZMMVZbSE
	lAXl0Jy+9q+22X5f2IYj2YtZgBZ2kVSRuZweyzaSt6hyi2frjDye31Ayx2G3zLEvrXFjVQkDBjhYd
	WxEDbfBBcnB3FNk6OLmkDeiXkEZg3/5Jgu1El1Qv/VRsmyOJLOR/slaGZrYbbUKZn8lS0QHtkmNq1
	hU9ZGK4E9E3SP9dRVH6WB+Coivqr24VMwTUUoHCq/6M//X29/ctVNWyzeXrAFcmM2XwAeDeSH9rAw
	KjKSHzdzYi3yWO8tiKiylVcnbfX8Dq1QRCeSnkTDzTGJOpIjydi8X5oIyd97feGJYUDm5kfQZRSnM
	tBOqg9wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKp-0000000CGlM-3eUL;
	Wed, 23 Dec 2026 03:48:15 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDK1-0000000CGMK-2hnv
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:47:26 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-95460a4e78cso149718585a.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997644; x=1798602444; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
        b=WEC0c8F7E3utSSxaK7PCf91Gb3XxkzifVUYeyWWOC+58B+ZAxZP51JeBFz3ScQDsDT
         wI3dqJnixDFTveZEb+ShuzUltCuhucYJ09geM4XmEFDhNK7ZUhYEDXf2h43uIp5JcRgz
         4kP1+L8/g8NoDBDttBHFMS7ulaELeeD3cmVonO0XBKsimF3gdz0vpCMMG1PpxF5WdWiw
         CXFPn2rAZ4u4X/mkiQHiYZKfz35Ud8M84QeVUI1kybFEFUTPypKEmJLT4qlo5+kvuwsR
         QxWK6ralhBxTyXbZ9PKNOvE1Fgt5+CyptPh6VUYgZh4u3ds7+kXxka07dTe8VLGmD8Bj
         TEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997644; x=1798602444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
        b=Z3Pgg7kn1OnPWxBfGLrlL0GQiQeSx1qFxDxAdq4zqVlWzi7UlwrShQCkq8E6wAn0hd
         6xQRH/UMNkP+/F73yHvavV6Vmh/PJRt0A/eM7BfaTiLshAXWfaKarzV7FRGHT2yAN24z
         dbDYwjVUZyclpWBBXMLzYxA3Og/iOFbfzSIazYM9dr4ae+nYlOqVK3murz4YH2/BHqVZ
         EZa2HRP6FP/WCMCtNzQ16J7ATPBIJ9fiTXUHmzrFvi9bq8CT5iOjnxgNuzj7jsB2/aUn
         NpkVZiIMICiEusT8FMBATWZow0QkoqOVPTP6ezeHKyXKTFsMMtxXK5bGSehHLzr4klVS
         3Nfg==
X-Forwarded-Encrypted: i=1; AL+hErFGrG6jmJya0ogjLU0fyyo0WvoWo+PeqzGOncVzlojgNSOWgXQk3c9bqxdaUzIK8QGhEjZ/btNm8UFvLQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGwSOR81NFkYsizuPhWpjRsz4PEaUvS3ASjK0DcN1G14gnIlDYS
	N4bnuqngEhMs1lTJOGVxr4ewuD2SKYLR0Zgoheoo8JzYPT3UQRi04PyWymHd0mo3JM7dHn2kOqj
	pl3VoLa4=
X-Gm-Gg: AZFdTZfnvkYr+tZnmhneMtX4KXpIFmuywLmFEUdcUNIQc4R/Zsoxkql3FQDGAz5Tzpk
	xTDWQN7jn+eRpA7KPAMV/ZnMd5waB3G+8DayvD08fPA5dU/gTrdSFfDan9iA3yhLO22gmKeWEuh
	HNvsjxmbFBTQSjkz6YRmFj9RwANKzoFb7UVf34Uu6CZtH+ud6VLEymKmO9AZjnIxlkVU5cKx5bV
	51RomeL3BVob4Z0jQyqHuEMzkul8uZUKZC2tmbwW2NzUd+Xl/rdhLaF3dNmZbtG+a5qUhxIQ/eR
	+tMHSwu+YfkKhCxQUjgUqdIWXBFb7R3bpIaGcq0iNRvj1Leqdu90evMakjzALBR7dJn1BqirRh6
	KLctc8g1Ko3dpPEYT3JrDLngimiFXXPcqm37af9BxShPJyu+9EZTxIwrpq10zdd2fvOx4UP9s0J
	WOQZrK8Vj8jt+VEKzn3fWA5Jzy8GzD7uVChMftnikwaI3FK+27DG2D/dcgWptlxVUxSsUeVk92E
	22jpSLrzkQEHJIr1gV028xSOEgMigpc5ZHZnWkBPLTUTTfVAevjk7d4uR6MIB4yWNDZSRaYWhiE
	/7zPgma/WRI8zu3MWpsWW0TxN1Qy6huKpc8MFE5XRwfoIcs8IYAuX77QPdF8Hmol+JGl8rch0aZ
	gTY2+vAOQmeY8
X-Received: by 2002:a05:6a00:f87:b0:8f2:3cdd:b8a9 with SMTP id d2e1a72fcca58-8f274b9f4afmr3403327b3a.6.1797997318834;
        Tue, 22 Dec 2026 19:41:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:58 -0800 (PST)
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
Subject: [RFC PATCH v2 15/25] arm_mpam: Unbind a request PARTID from a policy entry
Date: Wed, 23 Dec 2026 11:39:10 +0800
Message-Id: <20261223033920.69380-16-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194725_771313_61CD44FD 
X-CRM114-Status: GOOD (  15.87  )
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

A policy entry can be reused once its requests have been redirected.
Restore identity mappings for retired legacy PARTIDs and the default
mapping for retired extended PARTIDs before releasing the old binding.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 83 +++++++++++++++++++++++++++------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 69 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bce7a91b0..e2d57a5c5 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3160,6 +3160,17 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 	return ret;
 }
 
+static u16 mpam_legacy_partid_max(void)
+{
+	return READ_ONCE(mpam_partid_max);
+}
+
+static u16 mpam_retired_intpartid(u16 reqpartid)
+{
+	/* Only the legacy range is safe for an identity mapping on every MSC. */
+	return reqpartid <= mpam_legacy_partid_max() ? reqpartid : 0;
+}
+
 struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
@@ -3230,14 +3241,15 @@ static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
 	return scope->policy_mapping_failed ? -EIO : ret;
 }
 
-static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
-				  struct mpam_policy *policy,
-				  struct list_head *mscs)
+static int mpam_change_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				    struct mpam_policy *policy, bool unbind,
+				    struct list_head *mscs)
 {
 	struct mpam_component *scope = comp->partid_scope;
-	void *target = policy ? (void *)policy : xa_mk_value(0);
 	struct mpam_map_change *change, *tmp;
-	void *old;
+	struct mpam_policy *previous;
+	void *old, *target;
+	u16 intpartid;
 	int ret;
 	LIST_HEAD(changes);
 
@@ -3252,27 +3264,54 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	if (policy && list_empty(&policy->configs))
 		return -EINVAL;
 
+	/*
+	 * A live group selecting the default is tracked for replay. A
+	 * retired group restores its unused mapping without a replay record.
+	 */
+	target = policy;
+	if (!policy && !unbind)
+		target = xa_mk_value(0);
+
 	old = xa_load(&scope->policy_bindings, reqpartid);
 	if (old == target)
 		return 0;
+	previous = xa_is_value(old) ? NULL : old;
 
 	/* Reserve metadata before touching registers. */
-	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
-	if (ret)
-		return ret;
+	if (target) {
+		ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+		if (ret)
+			return ret;
+	}
 
 	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
 	if (ret)
 		goto release;
 
-	ret = mpam_commit_policy_maps(scope, reqpartid,
-				      policy ? policy->intpartid : 0, &changes);
+	if (old) {
+		u16 expected = previous ? previous->intpartid : 0;
+
+		list_for_each_entry(change, &changes, list) {
+			if (change->old_intpartid != expected) {
+				scope->policy_mapping_failed = true;
+				ret = -EIO;
+				goto release;
+			}
+		}
+	}
+
+	if (unbind)
+		intpartid = mpam_retired_intpartid(reqpartid);
+	else
+		intpartid = policy ? policy->intpartid : 0;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid, intpartid, &changes);
 	if (ret)
 		goto release;
 
 	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
-	if (old && !xa_is_value(old))
-		((struct mpam_policy *)old)->nr_bindings--;
+	if (previous)
+		previous->nr_bindings--;
 	if (policy)
 		policy->nr_bindings++;
 	goto free;
@@ -3287,15 +3326,29 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	return ret;
 }
 
-int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
-		     struct mpam_policy *policy)
+static int mpam_change_policy_binding(struct mpam_component *comp,
+				      u16 reqpartid, struct mpam_policy *policy,
+				      bool unbind)
 {
 	lockdep_assert_cpus_held();
 	if (!mpam_is_enabled())
 		return -EIO;
 
 	guard(srcu)(&mpam_srcu);
-	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+	return mpam_change_policy_scope(comp, reqpartid, policy, unbind,
+					&mpam_all_msc);
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	return mpam_change_policy_binding(comp, reqpartid, policy, false);
+}
+
+/* The caller has moved the CPUs and tasks off this request PARTID. */
+int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
+{
+	return mpam_change_policy_binding(comp, reqpartid, NULL, true);
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f25c5ec5d..3c87051c5 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -542,6 +542,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
+int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
 			  const struct mpam_config *cfg);
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
