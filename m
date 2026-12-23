Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BDF606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YH11Zu/b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GpIuNeTZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NPZQ9Zkm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+SkqiIaG8LpoYW6Wu/CAANmcgBk5Yon33CKWtG0AxY0=; b=YH11Zu/bPyavVO8B0AV0uWDL4U
	AMWrbzXkfbwSa1iKIPPOXiUQ5pSEgVy6e7NpMygs5Mo7G9QMaRkarwivMbdyy/ASCj8XRJkTYlgJh
	TC9Xl/LFkt40QsO15OEgUlGGgNNz9c6S2piOYJUaSU5dmOLD75pyk98WNCipmsqC82AqhC7wtIXXe
	4BTsxi8Zz5QsqqYpmdrJ/H0VrFqUaO3khdiqfNOn0bH3pwiMuXnx6Bz20BLG6iVoeertGkbhyqhk9
	5QFGgird8nQKLD7ICZgA4JRsUnK2ggQSzxhndFiPPL5UPUs/l4KBMTmkpdS3OW5mZlHjFtXdfbI+u
	jrf11Eww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDHP-0000000CFAr-3sIP;
	Wed, 23 Dec 2026 03:44:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDF3-0000000CDzV-3lsI
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:42:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=/EBMa3iQBwC7n/+ToRdBVCm0jaFrp5HWItrZkbT02Os=; b=GpIuNeTZ6gOrLvnrICS+gOR0OT
	Sv0RxB08o9eySJQpJxJ7skVf75Jfj7bK1KdJ+5VcZzgXuQ9fhIOgba04qIz8tVE4jCoHO2vsyUi9Q
	O/UlWLilPg0I2StYXwlOS1qaFY/LlIWrIJ+G7ZnNgrCntpKuWSynLbdyLkoo5DeRBgN5++MUZF75s
	qi9QMjfcVYJvwCcladgzjvnaOiWTkvZKc7xSB9uYxdenDSHYS+otyPzKaIxA6iHKrydSdu6ebwBkb
	782kHFjrnBIysNNJQmD3uG5JLYjXQaNdA2bSjlB289S+uZ4QBOTBTE9lUe1mjQpDBo5Ve9QzdyqEd
	Cd/21UMQ==;
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEw-0000000Bsj1-0uA8
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:13 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so738329a91.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997328; x=1798602128; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EBMa3iQBwC7n/+ToRdBVCm0jaFrp5HWItrZkbT02Os=;
        b=NPZQ9ZkmNAOFegthpRKw4HxPi8zGIwsoFz5VqikebpPxr6xlrmzDGR3CN+t3MvtWDi
         PViQ0Yn3S7yYXNoloWkJGhGQ8wwDaTXowxtkVhfcFQcUY42EEzljArLxV/jhe/EHSYsI
         vNieALsb5ggKu0alWihaj0eLfufA+B5KnzgnSyrvJG3+QoNHE32572xPqUPBv19ZBjFJ
         AFy4PbrLWfnLshaFaNV17GYL3qfnEd918+v2V42gT+h5tG+QfvUJwWhoZTpwY9AW3Gih
         Az42xzCWjququNPUt6QCKigAB1o22VWhVt25nWmvwYiIaOwlG83zSCfCAfP7Xjv8gfrS
         zJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997328; x=1798602128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EBMa3iQBwC7n/+ToRdBVCm0jaFrp5HWItrZkbT02Os=;
        b=XJ124eT2y87RC6dFjHKEyKnSNyTomDjery0iY+tH4RExOKV/x8UPUfDl5rY67800ZB
         d5RtWpzvofFk38DlboD488fHgnBbqP5DeAkST4R7sWVLh3tb6eFcCjW6EMwDaAWL687C
         BKEVR7S99ZBQwTL/x6CwbpQEOJKZL98oZ+qLLg83s3MsyOMUFTQ5e3un2uFazTfWNCJN
         6U+VfvfJe1vheeoU3u/VIk6t7fGh0IzJJ9UMaDi+DF08EVfNhrRp5uUxJ6BrGdTvLWVc
         3OBB+MC8gZCIX5OJkswQCL0X1g5dY/POgtGHy4DJHmuawb8PVHVjvNKj2zrNoCSV5i4m
         3RqA==
X-Forwarded-Encrypted: i=1; AL+hErFTy3CGVg+F68T1MTmhmq6vaHWXlaR6GRpu12s0hPl+/qmzlnu20ownVaX/ntKeuj4i0z0NBbOC2DgZdQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHpXC1eUWvHw8pON60h27C3yXbT4P+gUqwCKQ/DAFwgaoRRsbUi
	lZkMdpe0Q3zve5CUsLHxdZoOFS3OHNNAXojfMYREK8SODCaKbqFLGOUHPTPuDGUWYZGLwrSe79T
	LPfrqAPs=
X-Gm-Gg: AZFdTZdna7o8V+ZR4lMkYaZtrteO9n+OiNHd818jabfRaSGNi6ULLq/F2ZKmGYGeDBf
	plxs71TmWJzR3hzF5g9J9va0v+Jy4IQUVLivPBxJCHVlzl6WvF67SXHciebXmyeIoPrRZSBbzZv
	d+Q0t4Fbwgwzl3w9HQAydCTxNnV2XsOZM2+k696GK8wUp42FqN9svmnexrn0XGBMDprGSUlXcnc
	Fg5FWkbCzL2yraIJKThyfXWV5YOjFwCGNK/XSdqB7PRVDvQfWiiBFML/FiX2JpaiMiPJBEHdcWB
	KYcLxbWfFY5KvJGSO7WuPmngQxwOywM1bPkH5DHzaDEO3Jrr0S6mdkMKdzgdv3C1HaQ85nFUJ4c
	LDd2wO8PhJ26UE22qSGNcTWbna3Vkc8tMUzHg348JNH08fQ94BLXOKNRtu+M/cxFI5TuOddmCSZ
	1FnBtJ7cj99pF3JJy/Nr+cT+ip9Lng1dgp18KTd/7Dy4l5CBTIJJOEuAIuGDGn+kzVqnDRI/Pkb
	5EH735gu+a6sP1h1UidHVqGmmWmjnKlTd3+qKfZU7SpVF8RL/TtbbhJ6Wi0VF9Xv4OtSnkpG31j
	6psqOk+7TgpE04xEkoImV1BFvakvUd4DWJ33vwJ/Lj965dVO/5pdd/oxcAXFberBbbCZp6Hx8hS
	4PRPwlG+Onl3Z
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr3678974a91.37.1797997328116;
        Tue, 22 Dec 2026 19:42:08 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:07 -0800 (PST)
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
Subject: [RFC PATCH v2 16/25] arm_mpam: Reset and restore policy state on MSC hotplug
Date: Wed, 23 Dec 2026 11:39:11 +0800
Message-Id: <20261223033920.69380-17-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034210_824280_6EC610A6 
X-CRM114-Status: GOOD (  16.52  )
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

An MSC can lose allocation state while its CPUs are offline. Reset
policy entries and mappings when it goes offline and restore them on
return so requests use their intended allocation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 230 +++++++++++++++++++++++++++++++--
 1 file changed, 217 insertions(+), 13 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index e2d57a5c5..87f289d00 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2166,22 +2166,93 @@ static int mpam_save_mbwu_state(void *arg)
 	return 0;
 }
 
+static int mpam_reset_policy_map(struct mpam_msc_ris *ris, u16 reqpartid)
+{
+	struct mpam_msc *msc = ris->vmsc->msc;
+	u32 reg;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(ris->ris_idx, reqpartid, msc);
+	if (ret)
+		return ret;
+
+	ret = mpam_write_partsel_reg(msc, INTPARTID, MPAMCFG_INTPARTID_INTERNAL);
+	if (ret)
+		return ret;
+
+	ret = _mpam_read_partsel_reg(msc, MPAMCFG_INTPARTID, &reg);
+	if (ret)
+		return ret;
+
+	reg = FIELD_GET(MPAMCFG_INTPARTID_INTPARTID, reg);
+	return reg ? -EIO : 0;
+}
+
+static int mpam_reset_intpartid(struct mpam_msc_ris *ris, u16 intpartid)
+{
+	struct mpam_msc *msc = ris->vmsc->msc;
+	struct mpam_config reset_cfg = {};
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_intpart_sel(ris->ris_idx, intpartid, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_ris_config(ris, intpartid, &reset_cfg);
+}
+
+static int mpam_reset_policy_ranges(void *arg)
+{
+	struct mpam_msc_ris *ris = arg;
+	struct mpam_component *comp = ris->vmsc->comp;
+	u16 partid_max, policy_max;
+	int ret;
+
+	if (!mpam_has_feature(mpam_feat_partid_nrw, &ris->props))
+		return 0;
+	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids <= 1)
+		return 0;
+
+	spin_lock(&partid_max_lock);
+	partid_max = mpam_component_cfg_max(comp);
+	policy_max = mpam_policy_partid_max;
+	spin_unlock(&partid_max_lock);
+
+	for (u32 reqpartid = partid_max + 1; reqpartid <= policy_max;
+	     reqpartid++) {
+		ret = mpam_reset_policy_map(ris, reqpartid);
+		if (ret)
+			return ret;
+	}
+	for (u32 intpartid = partid_max + 1; intpartid < ris->nr_intpartids;
+	     intpartid++) {
+		ret = mpam_reset_intpartid(ris, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 /*
  * Called via smp_call_on_cpu() to prevent migration, while still being
  * pre-emptible. Caller must hold mpam_srcu.
  */
 static int mpam_reset_ris(void *arg)
 {
-	u16 partid_max;
-	struct mpam_config reset_cfg = {};
 	struct mpam_msc_ris *ris = arg;
+	struct mpam_component *comp = ris->vmsc->comp;
+	struct mpam_config reset_cfg = {};
+	u16 partid_max;
 	int ret;
 
 	if (ris->in_reset_state)
 		return 0;
 
 	spin_lock(&partid_max_lock);
-	partid_max = mpam_component_cfg_max(ris->vmsc->comp);
+	partid_max = mpam_component_cfg_max(comp);
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
 		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
@@ -2189,7 +2260,7 @@ static int mpam_reset_ris(void *arg)
 			return ret;
 	}
 
-	return 0;
+	return mpam_reset_policy_ranges(ris);
 }
 
 /*
@@ -2238,8 +2309,11 @@ static int __write_config(void *arg)
 					 &c->comp->cfg[c->partid]);
 }
 
+static bool mpam_replay_msc_policies(struct mpam_msc *msc);
+
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
+	bool policies;
 	bool reset;
 	struct mpam_config *cfg;
 	struct mpam_msc_ris *ris;
@@ -2251,17 +2325,20 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	 */
 	mpam_assert_partid_sizes_fixed();
 
+	policies = mpam_is_enabled() && mpam_replay_msc_policies(msc);
 	mutex_lock(&msc->cfg_lock);
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
 		u16 partid_max = mpam_component_cfg_max(ris->vmsc->comp);
 
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
-			mpam_touch_msc(msc, &mpam_reset_ris, ris);
-			ris->in_reset_state = true;
+			ris->in_reset_state = !mpam_touch_msc(msc, &mpam_reset_ris, ris);
 			continue;
 		}
 
+		if (policies && ris->nr_intpartids)
+			goto restore_monitors;
+
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
@@ -2271,10 +2348,12 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 				reset = false;
 
 			arg.partid = partid;
-			mpam_touch_msc(msc, __write_config, &arg);
+			if (mpam_touch_msc(msc, __write_config, &arg))
+				reset = false;
 		}
 		ris->in_reset_state = reset;
 
+restore_monitors:
 		if (mpam_has_feature(mpam_feat_msmon_mbwu, &ris->props))
 			mpam_touch_msc(msc, &mpam_restore_mbwu_state, ris);
 	}
@@ -3154,6 +3233,8 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 
 	guard(mutex)(&msc->cfg_lock);
 	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
+	if (!ret && write && msc->partid_ris)
+		msc->partid_ris->in_reset_state = false;
 	if (!ret && !write)
 		*intpartid = access.intpartid;
 
@@ -3890,13 +3971,28 @@ static int __mpam_write_policy_config(void *data)
 	return mpam_write_ris_config(ris, write->intpartid, write->cfg);
 }
 
-static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
-				    struct mpam_config *cfg)
+static int mpam_write_ris_policy(struct mpam_msc_ris *ris, u16 intpartid,
+				 struct mpam_config *cfg)
 {
 	struct mpam_write_policy_config write = {
+		.ris = ris,
 		.cfg = cfg,
 		.intpartid = intpartid,
 	};
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	lockdep_assert_held(&msc->cfg_lock);
+	ret = mpam_touch_msc(msc, __mpam_write_policy_config, &write);
+	if (!ret)
+		ris->in_reset_state = false;
+
+	return ret;
+}
+
+static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
+				    struct mpam_config *cfg)
+{
 	struct mpam_msc_ris *ris;
 	struct mpam_vmsc *vmsc;
 	int ret;
@@ -3911,18 +4007,126 @@ static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
 		guard(mutex)(&msc->cfg_lock);
 		list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
 					 srcu_read_lock_held(&mpam_srcu)) {
-			write.ris = ris;
-			ret = mpam_touch_msc(msc, __mpam_write_policy_config,
-					     &write);
+			ret = mpam_write_ris_policy(ris, intpartid, cfg);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int mpam_replay_policy_controls(struct mpam_msc_ris *ris)
+{
+	struct mpam_component *comp = ris->vmsc->comp;
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_config reset_cfg = {};
+	struct mpam_policy *policy;
+	unsigned long idx;
+	u16 legacy_max = mpam_legacy_partid_max();
+	int ret;
+
+	lockdep_assert_held(&scope->policy_lock);
+	for (u32 intpartid = 0; intpartid < ris->nr_intpartids; intpartid++) {
+		struct mpam_config *cfg = &reset_cfg;
+
+		if (xa_load(&scope->policies, intpartid))
+			continue;
+		if (intpartid <= legacy_max)
+			cfg = &comp->cfg[intpartid];
+		ret = mpam_write_ris_policy(ris, intpartid, cfg);
+		if (ret)
+			return ret;
+	}
+
+	xa_for_each(&scope->policies, idx, policy) {
+		struct mpam_policy_config *config;
+
+		list_for_each_entry(config, &policy->configs, list) {
+			if (config->comp != comp)
+				continue;
+
+			ret = mpam_write_ris_policy(ris, policy->intpartid,
+						    &config->cfg);
 			if (ret)
 				return ret;
-			ris->in_reset_state = false;
 		}
 	}
 
 	return 0;
 }
 
+static int mpam_replay_policy_bindings(struct mpam_msc *msc,
+				       struct mpam_component *scope,
+				       u16 reqpartid_max)
+{
+	u16 legacy_max = mpam_legacy_partid_max();
+	int ret;
+
+	lockdep_assert_held(&scope->policy_lock);
+
+	/* Unbound extended request IDs use the default entry. */
+	for (u32 reqpartid = 0; reqpartid <= reqpartid_max; reqpartid++) {
+		void *binding = xa_load(&scope->policy_bindings, reqpartid);
+		u16 target = reqpartid <= legacy_max ? reqpartid : 0;
+
+		if (binding) {
+			struct mpam_policy *policy = xa_is_value(binding) ? NULL : binding;
+
+			target = policy ? policy->intpartid : 0;
+		}
+		ret = mpam_access_policy_map(msc, reqpartid, &target, true);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static bool mpam_replay_msc_policies(struct mpam_msc *msc)
+{
+	struct mpam_component *scope;
+	struct mpam_msc_ris *ris;
+	int ret = 0;
+
+	if (!msc->partid_ris)
+		return false;
+
+	scope = msc->partid_ris->vmsc->comp->partid_scope;
+	if (scope->scope_nr_intpartids <= 1)
+		return false;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed) {
+		ret = -EIO;
+		goto fail;
+	}
+
+	/* Initialize the available entries even with no live policies. */
+	scoped_guard(mutex, &msc->cfg_lock) {
+		list_for_each_entry_srcu(ris, &msc->ris, msc_list,
+					 srcu_read_lock_held(&mpam_srcu)) {
+			if (!ris->nr_intpartids)
+				continue;
+
+			ret = mpam_replay_policy_controls(ris);
+			if (ret)
+				break;
+		}
+	}
+	if (!ret)
+		ret = mpam_replay_policy_bindings(msc, scope, mpam_policy_partid_max);
+	if (!ret)
+		return true;
+
+fail:
+	scope->policy_mapping_failed = true;
+	mpam_disable_reason = "Failed to replay MPAM policies";
+	mpam_disable_errno = ret;
+	schedule_work(&mpam_broken_work);
+	return true;
+}
+
 static int mpam_init_policy_configs(struct mpam_policy *policy,
 				    struct mpam_component *target,
 				    const struct mpam_config *cfg,
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
