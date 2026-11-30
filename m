Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E297606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=11gi5/bw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aP4kEOIE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Sx3rXwoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YEnn/UhOM15vq8Hjx6QGkbTWGS7eN8T2AD8eQe7FmCk=; b=11gi5/bwTEtQaWzsF4mdKOvOnr
	VQuvJi9ZHM5F91TNi8O1pblHpZGkkRXs/rjKUQ/rQBaUxaESr1O+D+2CqCB8nzQ5yd6s+WdNBZ65L
	/heANVXiyWvVqp6tml+Xmu9dc2+maajyFGNLk3QpOSjW05SOmzRGj+KqqprZQLVAd3nN234DObDS8
	SbyFTiqi6s4Tn9ll7EAwD0dWUIJZhbViBxZvrEYwfsvWN/WVsRFAiHp7r/w5k2SQGWQ1g2Aa9UFRx
	YHVp+QYuh3Wc6/ict/+Z6bYybr0n4wKVi6CFMqhlapNsyV9Tb/ZXgPD36VcwKaK+inxIcOPExY9bg
	ydU9eSRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAu-00000002yKs-3Z55;
	Mon, 30 Nov 2026 02:31:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAh-00000002y3U-035o
	for linux-riscv@bombadil.infradead.org;
	Mon, 30 Nov 2026 02:31:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=GoLB7WP/auK31D9VTaCT+Yqz5geery33b95BEsW/NTI=; b=aP4kEOIEGYWU1os+4wRZbL4v/I
	GHdgYwEiLGXgPupKCrAjioipYUucYQLvdbwOZbGi/rvxE7S4dHCPbyn4cm3KFKTOTGKdlhB3pn8NI
	t7Sl99ktCgjW2SO/GFyCKWIWKB9Up7IlMwdA7YHkxgmJElKRKtBSDlpAMBzSMN3AE5PhleuETYs97
	6HR04n+qE/I8vG3i6XBgBgTP8FU+4n8WyG6XZ+HsYkqHoapTILuE+mPfH+i7z9wEaZaV+AXVcOfcv
	Ss0n+8FbGlErayvT/kEEfVf3PhHtAUSvSU0cBC2PXnCWOn/83NwaUYjHostphb8KXYRplRQ4ASfcv
	WOexQJLw==;
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAc-00000009PYh-13Hl
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:12 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so2291483a91.3
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005868; x=1796610668; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GoLB7WP/auK31D9VTaCT+Yqz5geery33b95BEsW/NTI=;
        b=Sx3rXwoNBKXQ1dpu/ATjB9jUwZnsEt6Ud/jtBbbfdLJ8t7Q7dlupi62thwwUJcNNQt
         Y/pvUBFAhS/6WUyVsMJNUuNVdojhr9aDhLwNKBoT+E3hlnsr7QwV2s3GDZp3DrziZrIM
         8PD+xt9S8ExXOo0AY11g8ISFOnmc6ICSMHTGUQPrWUQIao0l+LOcOMVJjLxiZADS/BNP
         06u0fSDGN95kY/DM5eyg2S/VVh6dPcbQPDOQkZOtPawNP64gN8P4ko1Q9VdVqiiSsHkM
         lzcQLRfoh0L5ykDuL7Y5bnTMv3Z7La0BW/r8y7kNrW8GltY7UtoofTMhaAHIjY8D7Zhm
         xw3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005868; x=1796610668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GoLB7WP/auK31D9VTaCT+Yqz5geery33b95BEsW/NTI=;
        b=mIVO+xpjTFeHXnKU8+pzImpu1S2qNcPzMblvi3CTzn+wNHO1aagwcJY5ha4nrJrww7
         THuISY8pQEu/ej1f+ek1v9ioM+doDZ5B2nvBJtGeMfm/ANwnnUhEDtCM/BHUMVo6FBLH
         ltK5ySwQ0ZEMdOUPZ9zs2h2TSiPNC48DfjxwxhMxlE/mBWtUKhcoamXsP9LeBxpH0fd6
         VCD2QAtsxYbhpMcXMeHYobF1PjXOaDeF/b4I/jhaWvOcDVuuBgziWukzNcUEGr1W9PZo
         sWQSaMMnt3noH+rzNXR++bPhgbK696pUPYETieOF8WECu9MznhNDQ9HMhVIPC9tqSgMR
         AsDg==
X-Forwarded-Encrypted: i=1; AL+hErH3XzViGwy8VqAeJzjaewvj3nWnuIUuDtB4TFr0feKmY0G0z1mv5wKJscGGpL3R1PFfuqw+txKlpG/RZA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+10IkbJGInAzKD8mMQtSX7zvt1Ba8OrBOEfprKbT8nzZK6J4KF
	hXembtemtDBWrA2EOUV8T3Hy/TDrbRcXvqL/tjCi1Jiq7DtITz00zF7gUm1Aq5IooQ4=
X-Gm-Gg: AZFdTZeHkwvEgdw0BHRkYuD+R+J2+9iV/NZmZuj2nEDi9gCXqxxFubhvbn1oQFrPmad
	BPU5OKWDu+57uLslbd0ToV6q2uvbqn82fHmqV9O6gBGtu2t7e5yTxouS5aiZnVBffnxk7cLv9VI
	rEmnsp+ZbJqVqpFr5sfYNe7IJkpNtDZIl/tcWDuLCy/RUX70OlrAGT6z8zwJ9oRjf2tKWVZP9HO
	U8DVbuA3Ze4Oc8bA3k8d0FrsY3UrCDDtiTL/ECMum9Q8WvyKsBvGvrJWj+dB8xwB5apGc62x1+r
	xvhhdmM/EbNTiFKr7Y8pN2IlKp2ZFPUo/b1GVAVuN/ijR+gAoawb9VtS84DyxiOhiD7druMDCx9
	StwkDXv6SzuNew4xrojDu2VHOO58R1nmHNeqLMEIwUiF7RKKl+WBsNU6485kg9Pwx3J6VXIK0m7
	vrx2hGMF5iRFa/EpP6oXeR0LyaQx/qop+JKEFGrHZGR17yW1vs9P9hBZIu7CWrSr2JwVZ5U4nUU
	Ttz4ZRTwt6FbRf6lG7QCb1gY7oZxc2iWHPIFMuJ8kC89ptS6S8tj6nsRKAF0TzK8PETKUL++81b
	//hFSAmERqFwPhAkcmudn9/K0qlOFSeiZJb3PiKl3cGzFOcAxTiljoFG8AmZYBn4BnGZ
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr32975288a91.32.1796005867656;
        Sun, 29 Nov 2026 18:31:07 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:06 -0800 (PST)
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
Subject: [RFC PATCH 07/13] arm_mpam: Add request-to-internal PARTID mapping
Date: Mon, 30 Nov 2026 10:29:23 +0800
Message-Id: <20261130022929.71748-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023111_251275_506EC332 
X-CRM114-Status: GOOD (  20.34  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PARTID narrowing separates the request PARTID carried by a request from
the internal PARTID containing its policy. A newly allocated internal
entry must be configured on every RIS in the MSC before requests are
mapped to it, otherwise requests may observe an uninitialized or partial
policy.

Add the mapping lifecycle for allocated internal PARTIDs. Publish the
request-to-internal mapping only after configuration succeeds, map the
request PARTID back to the root entry before releasing an entry, and
keep new allocations pending until all MSC updates complete so a failure
can undo mappings that were already published.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 262 ++++++++++++++++++++++++++++++--
 drivers/resctrl/mpam_internal.h |  10 ++
 2 files changed, 261 insertions(+), 11 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index b4ee5a0354bfa..f2abb69914959 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1838,31 +1838,43 @@ static u16 mpam_wa_t241_calc_min_from_max(struct mpam_props *props,
 }
 
 /* Called via IPI. Call while holding an SRCU reference */
-static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
-				     struct mpam_config *cfg)
+static int __mpam_reprogram_ris_partid(struct mpam_msc_ris *ris,
+				       u16 logical_partid,
+				       struct mpam_config *cfg,
+				       bool use_internal)
 {
 	u16 cmax = MPAMCFG_CMAX_CMAX;
 	struct mpam_msc *msc = ris->vmsc->msc;
 	struct mpam_props *rprops = &ris->props;
+	u16 intpartid = logical_partid;
 	int ret;
 
 	guard(mutex)(&msc->part_sel_lock);
-	ret = __mpam_part_sel(ris->ris_idx, partid, msc);
-	if (ret)
-		return ret;
+	if (use_internal) {
+		if (!test_bit(logical_partid, msc->partid_has_entry))
+			return -EINVAL;
+		intpartid = msc->partid_to_intpartid[logical_partid];
+		ret = __mpam_intpart_sel(ris->ris_idx, intpartid, msc);
+		if (ret)
+			return ret;
+	} else {
+		ret = __mpam_part_sel(ris->ris_idx, logical_partid, msc);
+		if (ret)
+			return ret;
+	}
 
-	if (mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
+	if (!use_internal && mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
 		/* Update the intpartid mapping */
 		ret = mpam_write_partsel_reg(msc, INTPARTID,
-					     MPAMCFG_INTPARTID_INTERNAL | partid);
+					     MPAMCFG_INTPARTID_INTERNAL | logical_partid);
 		if (ret)
 			return ret;
 
 		/*
-		 * Then switch to the 'internal' partid to update the
+		 * Then switch to the 'internal' logical_partid to update the
 		 * configuration.
 		 */
-		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
+		ret = __mpam_intpart_sel(ris->ris_idx, logical_partid, msc);
 		if (ret)
 			return ret;
 	}
@@ -1972,11 +1984,24 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 			return ret;
 	}
 
-	mpam_quirk_post_config_change(ris, partid, cfg);
+	mpam_quirk_post_config_change(ris, intpartid, cfg);
 
 	return 0;
 }
 
+static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
+				     struct mpam_config *cfg)
+{
+	return __mpam_reprogram_ris_partid(ris, partid, cfg, false);
+}
+
+static int mpam_reprogram_ris_mapped_partid(struct mpam_msc_ris *ris,
+					    u16 logical_partid,
+					    struct mpam_config *cfg)
+{
+	return __mpam_reprogram_ris_partid(ris, logical_partid, cfg, true);
+}
+
 /* Call with msc cfg_lock held */
 static int mpam_restore_mbwu_state(void *_ris)
 {
@@ -2158,6 +2183,14 @@ static int __write_config(void *arg)
 					 &c->comp->cfg[c->partid]);
 }
 
+static int __write_internal_config(void *arg)
+{
+	struct mpam_write_config_arg *c = arg;
+
+	return mpam_reprogram_ris_mapped_partid(c->ris, c->partid,
+					    &c->comp->cfg[c->partid]);
+}
+
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
 	bool reset;
@@ -2958,6 +2991,7 @@ static void mpam_allocate_partid_entries(struct mpam_component *comp,
 			__set_bit(intpartid, msc->intpartid_allocated);
 			msc->partid_to_intpartid[logical_partid] = intpartid;
 			__set_bit(logical_partid, msc->partid_has_entry);
+			__set_bit(logical_partid, msc->partid_pending);
 		}
 	}
 }
@@ -2980,6 +3014,205 @@ int mpam_prepare_partid_entries(struct mpam_component *comp,
 	return 0;
 }
 
+struct mpam_partid_map_arg {
+	struct mpam_msc		*msc;
+	u16			partid;
+	u16			intpartid;
+};
+
+static int __mpam_set_partid_map(void *_arg)
+{
+	struct mpam_partid_map_arg *arg = _arg;
+	struct mpam_msc *msc = arg->msc;
+	u32 partsel;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+
+	/* MPAMCFG_INTPARTID is selected by PARTID, but not by RIS. */
+	partsel = FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, arg->partid);
+	ret = __mpam_part_sel_raw(partsel, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_partsel_reg(msc, INTPARTID,
+				MPAMCFG_INTPARTID_INTERNAL | arg->intpartid);
+}
+
+static int mpam_set_msc_partid_map(struct mpam_msc *msc, u16 logical_partid,
+				   u16 intpartid)
+{
+	struct mpam_partid_map_arg arg = {
+		.msc = msc,
+		.partid = logical_partid,
+		.intpartid = intpartid,
+	};
+
+	guard(mutex)(&msc->cfg_lock);
+
+	return mpam_touch_msc(msc, __mpam_set_partid_map, &arg);
+}
+
+static void mpam_copy_partid_config(struct mpam_config *dst,
+				    const struct mpam_config *src)
+{
+	bitmap_copy(dst->features, src->features, MPAM_FEATURE_LAST);
+	dst->cpbm = src->cpbm;
+	dst->mbw_pbm = src->mbw_pbm;
+	dst->mbw_max = src->mbw_max;
+}
+
+static int mpam_configure_msc_partid(struct mpam_msc *msc, u16 logical_partid,
+				     u16 root_partid)
+{
+	struct mpam_msc_ris *ris;
+	int ret;
+
+	guard(mutex)(&msc->cfg_lock);
+	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_component *comp = ris->vmsc->comp;
+		struct mpam_write_config_arg arg = {
+			.ris = ris,
+			.comp = comp,
+			.partid = logical_partid,
+		};
+
+		mpam_copy_partid_config(&comp->cfg[logical_partid], &comp->cfg[root_partid]);
+
+		ret = mpam_touch_msc(msc, __write_internal_config, &arg);
+		if (ret)
+			return ret;
+		ris->in_reset_state = false;
+	}
+
+	return 0;
+}
+
+int mpam_configure_pending_partid(struct mpam_component *comp,
+				  u16 logical_partid, u16 root_partid)
+{
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+	guard(srcu)(&mpam_srcu);
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return 0;
+	if (!__mpam_component_has_partid_entries(comp, logical_partid))
+		return -EINVAL;
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (!test_bit(logical_partid, msc->partid_pending))
+			continue;
+		ret = mpam_configure_msc_partid(msc, logical_partid, root_partid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+int mpam_commit_partid(struct mpam_component *comp, u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+	guard(srcu)(&mpam_srcu);
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return 0;
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+		u16 intpartid;
+
+		if (!test_bit(logical_partid, msc->partid_pending))
+			continue;
+		intpartid = msc->partid_to_intpartid[logical_partid];
+		ret = mpam_set_msc_partid_map(msc, logical_partid, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+void mpam_finish_partid(struct mpam_component *comp, u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+
+	guard(mutex)(&partid_map_lock);
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		__clear_bit(logical_partid, vmsc->msc->partid_pending);
+}
+
+static int __mpam_unmap_partid(struct mpam_component *comp, u16 logical_partid,
+			       u16 root_partid, bool pending_only)
+{
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return 0;
+
+	guard(mutex)(&partid_map_lock);
+	guard(srcu)(&mpam_srcu);
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+		u16 intpartid;
+
+		if (!test_bit(logical_partid, msc->partid_has_entry) ||
+		    (pending_only && !test_bit(logical_partid, msc->partid_pending)))
+			continue;
+		intpartid = msc->partid_to_intpartid[root_partid];
+		ret = mpam_set_msc_partid_map(msc, logical_partid, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+		u16 intpartid;
+
+		if (!test_bit(logical_partid, msc->partid_has_entry) ||
+		    (pending_only && !test_bit(logical_partid, msc->partid_pending)))
+			continue;
+		intpartid = msc->partid_to_intpartid[logical_partid];
+		msc->partid_to_intpartid[logical_partid] =
+			msc->partid_to_intpartid[root_partid];
+		__clear_bit(logical_partid, msc->partid_pending);
+		__clear_bit(logical_partid, msc->partid_has_entry);
+		__clear_bit(intpartid, msc->intpartid_allocated);
+	}
+
+	return 0;
+}
+
+int mpam_abort_partid(struct mpam_component *comp, u16 logical_partid,
+		      u16 root_partid)
+{
+	return __mpam_unmap_partid(comp, logical_partid, root_partid, true);
+}
+
+int mpam_release_partid(struct mpam_component *comp, u16 logical_partid,
+			u16 root_partid)
+{
+	return __mpam_unmap_partid(comp, logical_partid, root_partid, false);
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3318,7 +3551,7 @@ static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
 	struct device *dev = &msc->pdev->dev;
 	size_t nr_partids = mpam_partid_max + 1;
 	unsigned long *intpartids, *entries;
-
+	unsigned long *pending;
 	u16 *map;
 
 	if (msc->partid_to_intpartid)
@@ -3334,14 +3567,21 @@ static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
 	if (!entries)
 		goto out_free_intpartids;
 
+	pending = devm_bitmap_zalloc(dev, nr_partids, GFP_KERNEL);
+	if (!pending)
+		goto out_free_entries;
+
 	__set_bit(0, intpartids);
 	__set_bit(0, entries);
 	msc->partid_to_intpartid = map;
 	msc->intpartid_allocated = intpartids;
 	msc->partid_has_entry = entries;
+	msc->partid_pending = pending;
 
 	return 0;
 
+out_free_entries:
+	devm_kfree(dev, entries);
 out_free_intpartids:
 	devm_kfree(dev, intpartids);
 out_free_map:
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f45a129689301..6055cf52972a5 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -98,6 +98,8 @@ struct mpam_msc {
 	u16			*partid_to_intpartid;
 	unsigned long		*intpartid_allocated;
 	unsigned long		*partid_has_entry;
+	/* New reservations stay pending until the entire update finishes. */
+	unsigned long		*partid_pending;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
@@ -524,6 +526,14 @@ bool mpam_component_has_partid_entries(struct mpam_component *comp,
 				       u16 logical_partid);
 int mpam_prepare_partid_entries(struct mpam_component *comp,
 				const u16 *logical_partids, size_t nr_partids);
+int mpam_configure_pending_partid(struct mpam_component *comp,
+				  u16 logical_partid, u16 root_partid);
+int mpam_commit_partid(struct mpam_component *comp, u16 logical_partid);
+void mpam_finish_partid(struct mpam_component *comp, u16 logical_partid);
+int mpam_abort_partid(struct mpam_component *comp, u16 logical_partid,
+		      u16 root_partid);
+int mpam_release_partid(struct mpam_component *comp, u16 logical_partid,
+			u16 root_partid);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
