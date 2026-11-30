Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B096606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pspwDTrT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UVCxXQmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mDPqaInBwYrjsvKQAt5aw/f1pv7HFNjS7a22ZpLgOkY=; b=pspwDTrTHoGB66crztC+nMaNQ2
	vK2UA8izZEgeZCQCjJSKyJccx/7tHWZK2+26Hw0LIXisk0gm7j9JFiqIl4OXR7SMlk2dVKaHDkpkf
	1pfrh5gxRYXjN2VVBaFnrLD0swFCpgr6ipurB5vhcB7EUeBDErzmtSw5ZFOH19weJU/TtnhL9R6WL
	oCBLJt7OGYtrwRsym+srr0g0KR3t6VvuSUlBssq8+gKrEzm/A+UF0IYmWfUJ5xskit4UuKbNa5ghx
	G+MWixmwXdVdiU0iHdDnmLpg3JRaHXwc6kFkdJXpm7mVscyT+V21o1Xnv64m3RRUVlBLmkUbKm9ZM
	FCfskTbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAh-00000002y4t-2FUh;
	Mon, 30 Nov 2026 02:31:15 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAR-00000002xl7-1Tc2
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:01 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so1802869a12.2
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005858; x=1796610658; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
        b=UVCxXQmIkrXrGlhmk9pw3TSYlNSMIxauVGaQvE8WE1Kp6t/v5mYUbPd8US/bbaTmF8
         8isd8rdaNMey6Cf914Oh1rEz6kcRXNktnsh8ElMHib/7NvsezSZu7rZ09kY0mu0yPTxf
         aRX0VEex7xUK+HawCVUjoH6DqJHrZxwjpmq2RVwuRXWKxKZAhW2gFAs4zYd02K8uKWzc
         weLKKVp724BW64uyTWry3fFgI8K4retlCgD4EhZrUu8CdhahI9amMHEEEEYdUveBPZpp
         Tx8hVGzXVA/4Yf90IK5+Pa55R05S9DEEqFL/APNiUdCTkG7vUCVqen7Pca1wJk5r/0se
         AKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005858; x=1796610658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
        b=H5FzWw7KjUeY/hJFTPhR8+AEZabyaB+XZODMr3YDf9jbApyxruMpB8YgC9kcbfb7AD
         T41fNQzxdvSWTOT6JmClA19NQfr3OEFvT94EV3w6N0+NO0/iir1Mi4Js/VWF1jGIeNAQ
         2FoGSRWBQu1nY/mr7qY6BgVZDNUp3RdA5kjn4+qx9qsDdKeRPCWVAo6C20h++/nrMNvO
         8jHDv82XRFoS8fES2oNCnKvd7xqANedDFyMnBIwwWccZ9SSk90tQhFBGp6cZ5mheG6/r
         feQ7dO3RP6BGSVHd1qXk1Kcb9frHf7dAok5xdNRogLTyDlSfDeYQ91CnGQBbRqASA7AP
         u2KA==
X-Forwarded-Encrypted: i=1; AL+hErGEdvGKIkmMAMJY4scrY0Q3NEzppBxVBdRkahhm4HI9ZIOfThncwzVJezrq6marQ0CpSRVnbDXwNnLLkQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/NmP9FAQA/PShdDhs/6Y3l/YrnhqfqX7o/DylQ6O3Qd6UQwtc6
	2aC4I2FZvHXY9jKpfIkgdpZBIY50AURoGbJawtds2prEWGpfJa7QKaUNum4fiVNH/ZI=
X-Gm-Gg: AZFdTZf/+6V4geOuqKS8OV2GNypM7kYrl9XYV0oUczb0ISjsmu73kbBTxbLoij5TUq0
	N9g/pA4rNKT+ggO7n7Lg+SQQRnHdemp7ynQ5MpqLRIx5SknCnzq3tTqBowjCuc9ssipPQbPzym9
	ijqK4cqUBWXPp9iGWaticAf13F5F35XkQz6MzvEkISyPSvBV+IoLs9fqXH68ti20G6xE/oYpcvC
	Jw9C7zYHLMloQSYvxenLSkOva8El0gODqlNfz2U+6TKap1e8XPyTQY+Tqe2wolFpZs/sH9BZQzp
	zoxTrMBIz5Eotv6SSHeEz7jWbSGhND9wv9x/SdMlvzem8W1Mg/VaE9B8Bj9/Me87+VXKTOsFn24
	IzfAo3PsmmvxA9M0MRfgb5qWSAgJqlJAIBWazK3iiQqvbOhtVorqwEvDDML9BXkH77ZsXYWsrYo
	C1xDhDy5ntbOb8A+rgdFqBhO3d9v3zhDDjzYLgMe3yaZekjlL06rKK8BKYTh+nXuNcW7WlkEqbK
	flwjuJhSF9mvQ2pLYsX76DDlMkgOlNZZUYcg06Rso8j7KYNSgtCne2vVDJvldjyIBn0qn5tO7b3
	pAejucEUP70qpdXp/plHQ3Pi4gnV8NiJ5KDj0H5hoAKctSzsdsES5eMXMF3MTEL+sZDJ
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr25456739a91.58.1796005858157;
        Sun, 29 Nov 2026 18:30:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:57 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 06/13] arm_mpam: Add an internal PARTID allocator
Date: Mon, 30 Nov 2026 10:29:22 +0800
Message-Id: <20261130022929.71748-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183059_422857_1E8EA2F4 
X-CRM114-Status: GOOD (  17.52  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PARTID narrowing allows an MSC to accept more request PARTIDs than it
has internal configuration entries. A logical PARTID only needs its own
internal PARTID when it requires a private policy, and different MSCs
may choose different internal PARTIDs for the same logical PARTID.

Allocate internal PARTIDs at MSC scope because all RIS in an MSC share
one mapping table. Reserve internal PARTID 0 for the root policy and
check every MSC serving a component before making any reservation, so
running out of entries cannot leave a partial allocation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 176 +++++++++++++++++++++++++++++++-
 drivers/resctrl/mpam_internal.h |   9 +-
 2 files changed, 181 insertions(+), 4 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 7cf4f4eece192..b4ee5a0354bfa 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -153,6 +153,7 @@ u16 mpam_partid_max;
 u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
+static DEFINE_MUTEX(partid_map_lock);
 
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
@@ -2853,6 +2854,132 @@ bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 	return comp->uses_partid_narrowing;
 }
 
+static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
+						u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (!comp->uses_partid_narrowing || logical_partid == 0)
+		return true;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		if (!test_bit(logical_partid, vmsc->msc->partid_has_entry))
+			return false;
+
+	return true;
+}
+
+bool mpam_component_has_partid_entries(struct mpam_component *comp,
+				       u16 logical_partid)
+{
+	guard(mutex)(&partid_map_lock);
+
+	return __mpam_component_has_partid_entries(comp, logical_partid);
+}
+
+static bool mpam_partid_seen(const u16 *logical_partids, size_t nr_partids,
+			     u16 logical_partid)
+{
+	size_t i;
+
+	for (i = 0; i < nr_partids; i++) {
+		if (logical_partids[i] == logical_partid)
+			return true;
+	}
+
+	return false;
+}
+
+static unsigned int mpam_count_new_partid_entries(struct mpam_msc *msc,
+						  const u16 *logical_partids,
+						  size_t nr_partids)
+{
+	unsigned int needed = 0;
+	size_t i;
+
+	for (i = 0; i < nr_partids; i++) {
+		u16 logical_partid = logical_partids[i];
+
+		if (!logical_partid ||
+		    test_bit(logical_partid, msc->partid_has_entry) ||
+		    mpam_partid_seen(logical_partids, i, logical_partid))
+			continue;
+		needed++;
+	}
+
+	return needed;
+}
+
+static int mpam_preflight_partid_entries(struct mpam_component *comp,
+					 const u16 *logical_partids,
+					 size_t nr_partids)
+{
+	struct mpam_vmsc *vmsc;
+
+	lockdep_assert_held(&partid_map_lock);
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+		unsigned int free, needed;
+
+		needed = mpam_count_new_partid_entries(msc, logical_partids,
+						       nr_partids);
+		free = msc->nr_intpartids -
+			bitmap_weight(msc->intpartid_allocated,
+				      msc->nr_intpartids);
+		if (free < needed)
+			return -ENOSPC;
+	}
+
+	return 0;
+}
+
+static void mpam_allocate_partid_entries(struct mpam_component *comp,
+					 const u16 *logical_partids,
+					 size_t nr_partids)
+{
+	struct mpam_vmsc *vmsc;
+	size_t i;
+
+	lockdep_assert_held(&partid_map_lock);
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		for (i = 0; i < nr_partids; i++) {
+			u16 logical_partid = logical_partids[i];
+			u16 intpartid;
+
+			if (!logical_partid ||
+			    test_bit(logical_partid, msc->partid_has_entry))
+				continue;
+			intpartid = find_next_zero_bit(msc->intpartid_allocated,
+						       msc->nr_intpartids, 1);
+			__set_bit(intpartid, msc->intpartid_allocated);
+			msc->partid_to_intpartid[logical_partid] = intpartid;
+			__set_bit(logical_partid, msc->partid_has_entry);
+		}
+	}
+}
+
+int mpam_prepare_partid_entries(struct mpam_component *comp,
+				const u16 *logical_partids, size_t nr_partids)
+{
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+
+	if (!comp->uses_partid_narrowing)
+		return 0;
+
+	ret = mpam_preflight_partid_entries(comp, logical_partids, nr_partids);
+	if (ret)
+		return ret;
+	mpam_allocate_partid_entries(comp, logical_partids, nr_partids);
+
+	return 0;
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3186,6 +3313,42 @@ static void mpam_reset_component_cfg(struct mpam_component *comp)
 	}
 }
 
+static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
+{
+	struct device *dev = &msc->pdev->dev;
+	size_t nr_partids = mpam_partid_max + 1;
+	unsigned long *intpartids, *entries;
+
+	u16 *map;
+
+	if (msc->partid_to_intpartid)
+		return 0;
+
+	map = devm_kcalloc(dev, nr_partids, sizeof(*map), GFP_KERNEL);
+	if (!map)
+		return -ENOMEM;
+	intpartids = devm_bitmap_zalloc(dev, msc->nr_intpartids, GFP_KERNEL);
+	if (!intpartids)
+		goto out_free_map;
+	entries = devm_bitmap_zalloc(dev, nr_partids, GFP_KERNEL);
+	if (!entries)
+		goto out_free_intpartids;
+
+	__set_bit(0, intpartids);
+	__set_bit(0, entries);
+	msc->partid_to_intpartid = map;
+	msc->intpartid_allocated = intpartids;
+	msc->partid_has_entry = entries;
+
+	return 0;
+
+out_free_intpartids:
+	devm_kfree(dev, intpartids);
+out_free_map:
+	devm_kfree(dev, map);
+	return -ENOMEM;
+}
+
 static int __allocate_component_cfg(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3212,10 +3375,17 @@ static int __allocate_component_cfg(struct mpam_component *comp)
 		struct mpam_msc_ris *ris;
 		struct msmon_mbwu_state *mbwu_state;
 
-		if (!vmsc->props.num_mbwu_mon)
-			continue;
-
 		msc = vmsc->msc;
+
+		if (comp->uses_partid_narrowing) {
+			int ret = mpam_alloc_msc_partid_state(msc);
+
+			if (ret) {
+				__destroy_component_cfg(comp);
+				return ret;
+			}
+		}
+
 		list_for_each_entry(ris, &vmsc->ris, vmsc_list) {
 			if (!ris->props.num_mbwu_mon)
 				continue;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 25744cefe43f3..f45a129689301 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -95,6 +95,9 @@ struct mpam_msc {
 	bool			probed;
 	u16			partid_max;
 	u32			nr_intpartids;
+	u16			*partid_to_intpartid;
+	unsigned long		*intpartid_allocated;
+	unsigned long		*partid_has_entry;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
@@ -514,9 +517,13 @@ void mpam_fb_disable_mpam(int err, int mpam_fb_err);
 /* Reset all the RIS in a class under cpus_read_lock() */
 int mpam_reset_class_locked(struct mpam_class *class);
 
-int mpam_apply_config(struct mpam_component *comp, u16 partid,
+int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
+bool mpam_component_has_partid_entries(struct mpam_component *comp,
+				       u16 logical_partid);
+int mpam_prepare_partid_entries(struct mpam_component *comp,
+				const u16 *logical_partids, size_t nr_partids);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
