Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7359606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M+X/GZBa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GiLnk88n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ncDIJVtgpaC5VjIleb1B8OTyEKA24zihkacvbJweIxQ=; b=M+X/GZBadfQF40NFTUwJg9w51Y
	rEyvoSqR3vvHIaOGPEiyAluxHUP/KmxtcrOqa3IPVo1OZOuA7Qt51gaNKB6h0KhS7lBK54wwFWZq5
	onV1SSjAY8/fVRXzS8eRbEYSRU3Ht57WBozpmL/72D4hOt/mD8wRRLVY5TYMXxcZipa708/oaUUOH
	FHWrKzrr12AtS2nexPggQOhLBDKeL73cvBHhSQ0r6rbHQjxDXmfbsiuQkCpbpAAFlYrlh2JysGY4Q
	ZBEWbGYUMddPlPM2OrcVhCgw25rqBh8q0klttsZtGFdZVhFn91nHQi2B/X/w2hC1KHcP9TyJc8uIV
	FkRIUPjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDIB-0000000CFap-2ksA;
	Wed, 23 Dec 2026 03:45:31 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFX-0000000CERF-3RJF
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:48 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8f156ce1844so798627b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997367; x=1798602167; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
        b=GiLnk88nFzSn/NvBDZJUWYUGJwV1b0z7EYKeQS6zSIrknBnGbVYmsNBLjsRYGRnXdz
         e1zAt94FiZQzn5r2B6HOFiWkEd2sDNDw/jvnrLAXjCxxGXGNM+l+tYd3fjbGYFr58jTf
         DCq5hQf3FTktPHV4CFBlwcAN00tGkLTFYkFMrYEvH7h3YKsM5swx5ZnLrZHRx0kBpDd2
         FHIB7hZ9kgZSKh36LwioBWSJqJw9q2+BKEKl5TpVbPlzDaKQskFCfrQ3RjSwYv9sE0+R
         5t4/KUzF5x50tmomRlAL5PXHqtQnwR/td7z2hNpppFQm5R6AZO9zQhLLGvyJJOStBpXv
         UvnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997367; x=1798602167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
        b=sB/aOiSpUgN87U9hnFshq+BQStH1W6aejRVAHLRajxd3oYH8fHaFsyFg8HjhcGPPfT
         tmZd4Plf5IWWc1TWF8vl2sWQQOgMfWpI6cCbBOBdFDd30n8OEERmKj8auuia2pFzXFED
         TqZe7Nq6PzUB5yozODdMGMFlArK6/xi/I5MN0H0pbx/R7coz6lGmgSsfudPcPLPGHKiP
         8yx0xnZaSUdZjvxewWTOqWBQNtwnET5eEeEpDuW9PiTHMso7/JZeOxNmmWdQO+053Tvi
         a0UjYMNv3ARtZY+B1+gIsfsyFh6aYqze+ttJaqGV/dh6flbdiTbDCvpTJTX+fbyFGuFs
         nhkw==
X-Forwarded-Encrypted: i=1; AL+hErG+NkZWL9gLeiYr4x2rcaOTfPD0UkYFBCrdexXssvleM6wnguxoeObu4q3IAPbKg5IR9tVrIfnvu1XsXA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9r+1dU1LdCPWdNWnFDbaU25psta5sLbeJOBds8M2sZpvMUKeE
	ALwvi5XHiohk10ZbFJ38UDx8GBaGizyvpSNrQOULesjHom5Wh+CT/GwZ8MyWocjDAJI=
X-Gm-Gg: AZFdTZdao18HMsp8JAOEI+J5yglNGZRdRSH/RqS4z8B2X/JF50zNSjoPGS8pyVSwt1J
	WYjj0oF03xOAfvHNyv0Yr3mWpwNWRdc9RzZVLTBWYkHd6AOaF5KsN/2my4C2qdyHF0cgWUxbmBN
	5lxxD92CFwbp4fst4XxfMQQF/aGhQ8FzD79IGPWUAwIWoUSGWH79jXwRIQnXcUC5AQ+X4aHnjUk
	JIACcQ9f+kYWvc9cz8vjsqE6TvmoimLs6/coPmNAZsm1Xq1zoCgcuOyt/OyEPOGWFOM3rgt4Wuk
	oBA8opb3t6qJ9ZmvatEf8I9GudqAf7ZbFy+PRcR+sfNCETkoMxrO1RaPCGbL47kkDeIJ3tNq322
	0d/klkTEBIXZpPvb0LAE+byzZI3l3V0EixuZbjfHWXcmxeCoDo9cxOYXSTMUmOwbHp2u8BFV00J
	3OttFmegb97CUpOhmlF/x7UPD/U/BmI3GvjBhcXx8WgPqApTpSZVBP+nuuiPKni2D6Z9BskPI2T
	EKu9dRiQYroj37y9AvnFjwmhPJpkMxf0Qu0l+m1uJFrlgK2UX0FkiGJCfQFNE4g3LCxcQo8ZoFS
	VJb7Ynve/cLiCVvtpwGK3lpBzSiT+cGHek7ufxCLtSzUMQ3UlOs0SBGwNBVJ3Z2zq4YxuCKrfhc
	mAhVyyNsTlbJu
X-Received: by 2002:a05:6a00:181c:b0:8f2:3809:5782 with SMTP id d2e1a72fcca58-8f274e34a36mr3061416b3a.58.1797997366960;
        Tue, 22 Dec 2026 19:42:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:46 -0800 (PST)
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
Subject: [RFC PATCH v2 20/25] arm_mpam: Map multiple request PARTIDs in one update
Date: Wed, 23 Dec 2026 11:39:15 +0800
Message-Id: <20261223033920.69380-21-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194247_873351_C7E1A605 
X-CRM114-Status: GOOD (  17.35  )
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

An edit to a shared policy can change the allocations of several groups.
Apply their request mappings as one batch so a failed write can be
rolled back for all affected groups.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 78 +++++++++++++++++++++++++--------
 drivers/resctrl/mpam_internal.h |  9 ++++
 2 files changed, 68 insertions(+), 19 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bf209ddff..b703b81d5 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -4,6 +4,7 @@
 #define pr_fmt(fmt) "%s:%s: " fmt, KBUILD_MODNAME, __func__
 
 #include <linux/acpi.h>
+#include <linux/overflow.h>
 #include <linux/atomic.h>
 #include <linux/arm_mpam.h>
 #include <linux/bitfield.h>
@@ -3251,6 +3252,7 @@ struct mpam_map_update {
 	struct mpam_component	*scope;
 	void			*old;
 	void			*target;
+	u16			reqpartid;
 	bool			prepared;
 };
 
@@ -3269,6 +3271,7 @@ struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
 	struct mpam_component	*scope;
+	u16			reqpartid;
 	u16			old_intpartid;
 	u16			target_intpartid;
 	bool			attempted;
@@ -3365,6 +3368,7 @@ static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 
 		change->msc = msc;
 		change->scope = scope;
+		change->reqpartid = reqpartid;
 		change->target_intpartid = target;
 		list_add_tail(&change->list, changes);
 		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
@@ -3380,7 +3384,7 @@ static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 	return 0;
 }
 
-static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
+static int mpam_commit_policy_maps(struct list_head *changes)
 {
 	struct mpam_map_change *change;
 	int ret;
@@ -3390,7 +3394,7 @@ static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 			continue;
 
 		change->attempted = true;
-		ret = mpam_access_policy_map(change->msc, reqpartid,
+		ret = mpam_access_policy_map(change->msc, change->reqpartid,
 					     &change->target_intpartid, true);
 		if (ret)
 			goto restore;
@@ -3403,7 +3407,7 @@ static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 	list_for_each_entry_reverse(change, changes, list) {
 		if (!change->attempted)
 			continue;
-		if (mpam_access_policy_map(change->msc, reqpartid,
+		if (mpam_access_policy_map(change->msc, change->reqpartid,
 					   &change->old_intpartid, true)) {
 			change->scope->policy_mapping_failed = true;
 			ret = -EIO;
@@ -3437,6 +3441,7 @@ static int mpam_prepare_policy_maps(u16 reqpartid,
 			return -EINVAL;
 
 		update->scope = scope;
+		update->reqpartid = reqpartid;
 		update->target = policy;
 		if (!policy && !unbind)
 			update->target = xa_mk_value(0);
@@ -3485,42 +3490,53 @@ static void mpam_publish_policy_binding(struct mpam_map_update *update,
 		new->nr_bindings++;
 }
 
-static int mpam_change_policy_scopes(u16 reqpartid,
-				     const struct mpam_policy_selection *selection,
-				     unsigned int count, bool unbind,
-				     struct list_head *mscs)
+/* Each binding set owns a distinct request PARTID. */
+static int mpam_change_policy_sets(const struct mpam_policy_binding *bindings,
+				   unsigned int count, struct list_head *mscs)
 {
 	struct mpam_map_change *change, *tmp;
 	struct mpam_map_update *updates;
+	unsigned int total = 0, prepared = 0, i;
 	LIST_HEAD(changes);
-	unsigned int i;
 	int ret;
 
-	if (!reqpartid)
-		return -EINVAL;
-	if (!count)
+	for (i = 0; i < count; i++) {
+		if (!bindings[i].reqpartid)
+			return -EINVAL;
+		if (check_add_overflow(total, bindings[i].count, &total))
+			return -EOVERFLOW;
+	}
+	if (!total)
 		return 0;
 
-	updates = kcalloc(count, sizeof(*updates), GFP_KERNEL);
+	updates = kcalloc(total, sizeof(*updates), GFP_KERNEL);
 	if (!updates)
 		return -ENOMEM;
 
 	guard(mutex)(&mpam_policy_lock);
-	ret = mpam_prepare_policy_maps(reqpartid, selection, count, unbind, mscs,
-				       updates, &changes);
+	ret = 0;
+	for (i = 0; i < count; i++) {
+		const struct mpam_policy_binding *binding = &bindings[i];
+
+		ret = mpam_prepare_policy_maps(binding->reqpartid, binding->selection,
+					       binding->count, binding->retire, mscs,
+					       &updates[prepared], &changes);
+		prepared += binding->count;
+		if (ret)
+			break;
+	}
 	if (!ret)
-		ret = mpam_commit_policy_maps(reqpartid, &changes);
+		ret = mpam_commit_policy_maps(&changes);
 
-	for (i = 0; i < count; i++) {
+	for (i = 0; i < prepared; i++) {
 		struct mpam_map_update *update = &updates[i];
 
 		if (!update->prepared)
 			continue;
-
 		if (ret)
-			xa_release(&update->scope->policy_bindings, reqpartid);
+			xa_release(&update->scope->policy_bindings, update->reqpartid);
 		else
-			mpam_publish_policy_binding(update, reqpartid);
+			mpam_publish_policy_binding(update, update->reqpartid);
 	}
 	list_for_each_entry_safe(change, tmp, &changes, list) {
 		list_del(&change->list);
@@ -3530,6 +3546,30 @@ static int mpam_change_policy_scopes(u16 reqpartid,
 	return ret;
 }
 
+static int mpam_change_policy_scopes(u16 reqpartid,
+				     const struct mpam_policy_selection *selection,
+				     unsigned int count, bool retire,
+				     struct list_head *mscs)
+{
+	const struct mpam_policy_binding binding = {
+		.selection = selection, .count = count,
+		.reqpartid = reqpartid, .retire = retire,
+	};
+
+	return mpam_change_policy_sets(&binding, 1, mscs);
+}
+
+int mpam_change_policy_batch(const struct mpam_policy_binding *bindings,
+			     unsigned int count)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_change_policy_sets(bindings, count, &mpam_all_msc);
+}
+
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind)
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 60bd83393..cbf8af481 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -392,6 +392,13 @@ struct mpam_policy_control {
 	struct mpam_config	cfg;
 };
 
+struct mpam_policy_binding {
+	const struct mpam_policy_selection	*selection;
+	unsigned int				count;
+	u16					reqpartid;
+	bool					retire;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -559,6 +566,8 @@ int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 void mpam_policy_disable(void);
+int mpam_change_policy_batch(const struct mpam_policy_binding *bindings,
+			     unsigned int count);
 struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
 					   const struct mpam_policy_control *controls,
 					   unsigned int count);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
