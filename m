Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5039606A327
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qpiG0vFI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hfuLLLlN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hehozeem
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WS4IlEkaDVQLy7dO6BXJ0yI94FRS60aVLeM/k/YJciA=; b=qpiG0vFIRBfxWIFEcuzK+noUIi
	BcayAAVV7KhuU5G6OVJDKqhJTr6RhTrzBFQEEfuLCZeL54kN0X0NJOV3HcHkPx3TpjXe8y8s+M4Ig
	wxSjLkm+ajoOWQWzqo1ZuQOOsoF2Jr6EGKDV2rO57PKj7/EsmNTvHUIc4Dy2WjjJt39B5d4gL/a8m
	hH7cYm+x8tEtk0V02L92+iAYQ5BHR4GP5a9IKK7IwUyTv8o4PCBLukZ7Y7hVABvxZTNyXbi7/VUPA
	0+MHpgok4NqLG0Ntu8qOVpPYNEBduaOxbGARByDq/5TKayDUQybyQwS4ay1ADDTjAYROcE7Q8W7ik
	kHO4WI2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrB7-00000002yXC-06Rw;
	Mon, 30 Nov 2026 02:31:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAq-00000002yFA-45Cs
	for linux-riscv@bombadil.infradead.org;
	Mon, 30 Nov 2026 02:31:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=98mX8tQthje6lmBMBHIuMjxTEpASIrao6Vhzf4YXTPg=; b=hfuLLLlNCqdFbQv4wauHX7MV0N
	yHQbHMc18i6vCxSp49HvisSAMOBeNLruqkqJBTXjBxXqlsmJ8y79HhgwRY1qaWUcompaKv0Z+tvIM
	d13aCRBCBB/Y0V1eRLehdGT3SzWpQgWe+L+fZ4/w5UwQicVzWP76yya6bME3pJpdP4XrunWUwWg1m
	cQK6KT+m/Zw9D8AkDXGneYU9iyYFFI7VhQV8REGZWj4A50nbkpRMkWuCHRsv7NXQE3hBK8acr6J40
	s9yytoG1peAxVnhfQj+O7IgZyA7OhcaQUerIl+anP/NGejMpSVHw4iG/rgju/rsA+dleel2SvLwkp
	VxD09UOg==;
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAl-00000009PaM-47HL
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:23 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so1802998a12.2
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005877; x=1796610677; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=98mX8tQthje6lmBMBHIuMjxTEpASIrao6Vhzf4YXTPg=;
        b=hehozeemMaHWsC51IaCzTxpi510NtMqT12RJO6sgGpZw3/sQr8SqlUfAigLgkQmHbX
         rg/Xv6QRh3hefjmobrxNJc4DEHX3WlQr5/Hjb3PkgbWePQ8p2zNTH9gxpqvrkJpNkakl
         oCtCDFxiZL5lwkf21FA7Odw6g4iw4NxHUooBj3ke8dmQaKTacWfv4cfYpZ6SqB1sUKOQ
         YjG1zzBn1Zi5d3yceNr3W25dmaUVAVQEfk7qMtQ9ol8ppcz8qmXQB5f/ALz+FpF/k6vV
         +g3MSc/d06tvzN6ECtwfiIp8jYLX+T6DEMMtRvVJxLLTa5fxWiZoQpU2CQmHP9FJBTAd
         2viA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005877; x=1796610677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=98mX8tQthje6lmBMBHIuMjxTEpASIrao6Vhzf4YXTPg=;
        b=1to6rijL0xaWRlVpFIMRiCIbVMajw4/Ie6mf2ieWPkeQiJcdz8jnGPqcdSu6sEzJtI
         taXo5hWAOigNZtqKWhO1w5heaHnl23WCuQaz4dOzT0zzRt3cpJwD1OBXJ3hR/3EEnpp8
         D3EsE776oBPEuxaRNrayLFErEmEl93Io0UQCcEeLyG0UfG6A3SWmP1IHyFeMLxR6lHcK
         uf9uw1Xi68U1qISrIeHL9csKpuYv6+PU7J7eEikeRDPFw+fHoZN142Bg0k6D7fb2dnWa
         TgirgGn/cIuAs60AsHF/pGLGH/9enIcXzLUGqoPwjjG9CoX6FhtvfBcSr0MYt2Le+2dS
         gTRQ==
X-Forwarded-Encrypted: i=1; AL+hErHlalNyRFTluevENaD4vxo8XG45BDNc/mpfSfIrBAbL0v42ggnL5rQ852EZhNEMwk2eQJvNWPYAwQ6jWA==@lists.infradead.org
X-Gm-Message-State: APuU4Z90TShG4XA6aic6swW9IXxJhHcxoCK5HoRJhAv81c0k+ds+ilIT
	Q3IzmyxtNyXCZYpFHo7cP1sJGI/kNf5rx2/DnkMv5ofvSH/4LxDrUywm1lisBISjeFo=
X-Gm-Gg: AZFdTZcLYnpguF098C3nCnuQxkfyFTIKG/XM+RSPCCnpcEHkEvwlfyPzPV1cHYsh0z1
	/vuuZiFfxPUe2mcp0+RUrR00oMjxgoprvfHqnMTAFstQHN72aZ9G8vNCjY+XbyVjBEKluo7r+a3
	qZsJZnBi4azQUNY3nr7ZuFPnSI7kOrX2h9C3HHDWobyFbTQ+t6uxcfnhXp105RDSBgEQpX586DE
	b1/XhRdvsPMbFWHN6f7xyPCgBsacQc8Qzahs15qF+dH+53RstKxTUyUxnmW7PzacY0gARLIS+OX
	ODHRzUrjz8NSvDCgw18Y3fmaCevG2AY2qX5m3wd9avTzdBcX0ZL8TG04BkLZ537ju4fG0z+sT5B
	es+lIyQ0t0X8D6s4diCodlqW4HufR7V83fr/5Ml7Y4sHLBGOUhOnP35Eak9HeggkjfD10nRyRwW
	uvcIW8AToRzv2RZXUFoGDXJQPpngSfKzBYF8qByTEwC3pSXi+MzbCI0yrT6bQfiSl8wqMyTlOAB
	4yX4Wk6uFa5dt+R5D+rWgRzrAEktpDkUETJ2x9CDt4YtG7sNXBJp62vNvrSqQ8HOoVkaA65bS7B
	G8a+6nO4z36TYd6ZQ+8c6mTaHNv/qZyzN2wJ9G0QSQ+g3nzBJgY2oDUrdkj7sCj3RCJc/w==
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr30857034a91.5.1796005876719;
        Sun, 29 Nov 2026 18:31:16 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:16 -0800 (PST)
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
Subject: [RFC PATCH 08/13] arm_mpam: Apply PARTID narrowing to resctrl control groups
Date: Mon, 30 Nov 2026 10:29:24 +0800
Message-Id: <20261130022929.71748-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023120_307778_3D2AFF9B 
X-CRM114-Status: GOOD (  20.35  )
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

For a component using PARTID narrowing, creating a group does not
require a private entry. Its logical PARTID initially selects the root
entry. A schemata write allocates entries on the affected MSCs, programs
the group policy and maps the logical PARTID to those entries, including
for same-value writes.

Initialize the root entry before installing the default mappings.
Direct-index components still initialize group entries at creation, so
ID reuse cannot expose an old policy when other components use
narrowing. Abort reservations on every affected component even if
cleanup fails on one of them, and restore entry configuration before
restoring mappings during recovery.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 180 ++++++++++++++++++++----
 drivers/resctrl/mpam_internal.h |   2 +
 drivers/resctrl/mpam_resctrl.c  | 241 ++++++++++++++++++++++++++++++--
 3 files changed, 384 insertions(+), 39 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index f2abb69914959..d0b8f4c3f0c2c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -154,6 +154,9 @@ u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
 static DEFINE_MUTEX(partid_map_lock);
+static bool partid_narrowing_enabled;
+static bool partid_mapping_failed;
+static void mpam_fail_partid_mapping(void);
 
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
@@ -2116,6 +2119,31 @@ static int mpam_save_mbwu_state(void *arg)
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
 /*
  * Called via smp_call_on_cpu() to prevent migration, while still being
  * pre-emptible. Caller must hold mpam_srcu.
@@ -2125,6 +2153,7 @@ static int mpam_reset_ris(void *arg)
 	u16 partid_max;
 	struct mpam_config reset_cfg = {};
 	struct mpam_msc_ris *ris = arg;
+	struct mpam_msc *msc = ris->vmsc->msc;
 	int ret;
 
 	if (ris->in_reset_state)
@@ -2134,7 +2163,16 @@ static int mpam_reset_ris(void *arg)
 	partid_max = mpam_partid_max;
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
-		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
+		if (!msc->partid_to_intpartid) {
+			ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
+			if (ret)
+				return ret;
+			continue;
+		}
+
+		if (!test_bit(partid, msc->partid_has_entry))
+			continue;
+		ret = mpam_reprogram_ris_mapped_partid(ris, partid, &reset_cfg);
 		if (ret)
 			return ret;
 	}
@@ -2194,6 +2232,7 @@ static int __write_internal_config(void *arg)
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
 	bool reset;
+	int ret = 0;
 	struct mpam_config *cfg;
 	struct mpam_msc_ris *ris;
 	struct mpam_write_config_arg arg;
@@ -2208,7 +2247,9 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
-			mpam_touch_msc(msc, &mpam_reset_ris, ris);
+			ret = mpam_touch_msc(msc, &mpam_reset_ris, ris);
+			if (ret)
+				goto out_unlock;
 			ris->in_reset_state = true;
 			continue;
 		}
@@ -2217,19 +2258,48 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.ris = ris;
 		reset = true;
 		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+			if (msc->partid_to_intpartid &&
+			    !test_bit(partid, msc->partid_has_entry))
+				continue;
+
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
 
 			arg.partid = partid;
-			mpam_touch_msc(msc, __write_config, &arg);
+			if (msc->partid_to_intpartid)
+				ret = mpam_touch_msc(msc, __write_internal_config, &arg);
+			else
+				ret = mpam_touch_msc(msc, __write_config, &arg);
+			if (ret)
+				goto out_unlock;
 		}
 		ris->in_reset_state = reset;
 
 		if (mpam_has_feature(mpam_feat_msmon_mbwu, &ris->props))
 			mpam_touch_msc(msc, &mpam_restore_mbwu_state, ris);
 	}
+
+	if (msc->partid_to_intpartid) {
+		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+			struct mpam_partid_map_arg map_arg = {
+				.msc = msc,
+				.partid = partid,
+				.intpartid = msc->partid_to_intpartid[0],
+			};
+
+			if (test_bit(partid, msc->partid_has_entry))
+				map_arg.intpartid =
+					msc->partid_to_intpartid[partid];
+			ret = mpam_touch_msc(msc, __mpam_set_partid_map, &map_arg);
+			if (ret)
+				goto out_unlock;
+		}
+	}
+out_unlock:
 	mutex_unlock(&msc->cfg_lock);
+	if (ret)
+		mpam_fail_partid_mapping();
 }
 
 static int mpam_enable_msc_ecr(void *_msc)
@@ -2887,6 +2957,23 @@ bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 	return comp->uses_partid_narrowing;
 }
 
+bool mpam_has_partid_narrowing(void)
+{
+	return partid_narrowing_enabled;
+}
+
+bool mpam_partid_mapping_failed(void)
+{
+	return READ_ONCE(partid_mapping_failed);
+}
+
+static void mpam_fail_partid_mapping(void)
+{
+	WRITE_ONCE(partid_mapping_failed, true);
+	mpam_disable_reason = "Failed to restore MPAM controller state.";
+	schedule_work(&mpam_broken_work);
+}
+
 static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
 						u16 logical_partid)
 {
@@ -3014,31 +3101,6 @@ int mpam_prepare_partid_entries(struct mpam_component *comp,
 	return 0;
 }
 
-struct mpam_partid_map_arg {
-	struct mpam_msc		*msc;
-	u16			partid;
-	u16			intpartid;
-};
-
-static int __mpam_set_partid_map(void *_arg)
-{
-	struct mpam_partid_map_arg *arg = _arg;
-	struct mpam_msc *msc = arg->msc;
-	u32 partsel;
-	int ret;
-
-	guard(mutex)(&msc->part_sel_lock);
-
-	/* MPAMCFG_INTPARTID is selected by PARTID, but not by RIS. */
-	partsel = FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, arg->partid);
-	ret = __mpam_part_sel_raw(partsel, msc);
-	if (ret)
-		return ret;
-
-	return mpam_write_partsel_reg(msc, INTPARTID,
-				MPAMCFG_INTPARTID_INTERNAL | arg->intpartid);
-}
-
 static int mpam_set_msc_partid_map(struct mpam_msc *msc, u16 logical_partid,
 				   u16 intpartid)
 {
@@ -3078,7 +3140,9 @@ static int mpam_configure_msc_partid(struct mpam_msc *msc, u16 logical_partid,
 			.partid = logical_partid,
 		};
 
-		mpam_copy_partid_config(&comp->cfg[logical_partid], &comp->cfg[root_partid]);
+		if (logical_partid != root_partid)
+			mpam_copy_partid_config(&comp->cfg[logical_partid],
+						&comp->cfg[root_partid]);
 
 		ret = mpam_touch_msc(msc, __write_internal_config, &arg);
 		if (ret)
@@ -3239,11 +3303,15 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
-		list_for_each_entry(comp, &class->components, class_list)
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->uses_partid_narrowing =
 				mpam_component_all_mscs_narrow(comp);
+		}
 	}
 
 	/* An MSC has one mapping table, including when components share it. */
@@ -3261,6 +3329,50 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 			}
 		}
 	} while (changed);
+
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_narrowing_enabled |= comp->uses_partid_narrowing;
+	}
+}
+
+static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
+{
+	u32 partid;
+	int ret;
+
+	if (!msc->partid_to_intpartid)
+		return 0;
+
+	ret = mpam_configure_msc_partid(msc, 0, 0);
+	if (ret)
+		return ret;
+
+	for (partid = 0; partid <= mpam_partid_max; partid++) {
+		u16 intpartid = msc->partid_to_intpartid[0];
+
+		ret = mpam_set_msc_partid_map(msc, partid, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int mpam_init_partid_mappings(void)
+{
+	struct mpam_msc *msc;
+
+	guard(srcu)(&mpam_srcu);
+	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		int ret = mpam_init_msc_partid_mappings(msc);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
 }
 
 /*
@@ -3703,6 +3815,8 @@ static void mpam_enable_once(void)
 		}
 	} while (0);
 	mutex_unlock(&mpam_list_lock);
+	if (!err)
+		err = mpam_init_partid_mappings();
 	cpus_read_unlock();
 
 	if (!err) {
@@ -3918,7 +4032,11 @@ int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
 					 srcu_read_lock_held(&mpam_srcu)) {
 			arg.ris = ris;
-			ret = mpam_touch_msc(msc, __write_config, &arg);
+			if (comp->uses_partid_narrowing)
+				ret = mpam_touch_msc(msc,
+						     __write_internal_config, &arg);
+			else
+				ret = mpam_touch_msc(msc, __write_config, &arg);
 			if (ret)
 				return ret;
 			ris->in_reset_state = false;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 6055cf52972a5..d0c501ab94aae 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -522,6 +522,8 @@ int mpam_reset_class_locked(struct mpam_class *class);
 int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
+bool mpam_has_partid_narrowing(void);
+bool mpam_partid_mapping_failed(void);
 bool mpam_component_has_partid_entries(struct mpam_component *comp,
 				       u16 logical_partid);
 int mpam_prepare_partid_entries(struct mpam_component *comp,
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 72b4f2b2e4b6e..528159a48da4b 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -206,6 +206,8 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		pr_warn("CDP not supported\n");
 		return -EOPNOTSUPP;
 	}
+	if (enable && mpam_has_partid_narrowing())
+		return -EOPNOTSUPP;
 
 	if (enable)
 		pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");
@@ -1401,6 +1403,10 @@ u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 		type = CDP_DATA;
 
 	partid = resctrl_get_config_index(closid, type);
+	if (mpam_component_uses_partid_narrowing(dom->ctrl_comp) &&
+	    !mpam_component_has_partid_entries(dom->ctrl_comp, partid))
+		partid = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+						  type);
 	cfg = &dom->ctrl_comp->cfg[partid];
 
 	switch (r->rid) {
@@ -1436,7 +1442,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type t, u32 cfg_val)
 {
 	int err;
-	u32 partid;
+	u32 partid, root_partid;
 	struct mpam_config cfg;
 	struct mpam_props *cprops;
 	struct mpam_resctrl_res *res;
@@ -1460,6 +1466,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 		t = CDP_DATA;
 
 	partid = resctrl_get_config_index(closid, t);
+	root_partid = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, t);
 	if (!r->alloc_capable || partid >= resctrl_arch_get_num_closid(r)) {
 		pr_debug("Not alloc capable or computed PARTID out of range\n");
 		return -EINVAL;
@@ -1469,7 +1476,11 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	 * Copy the current config to avoid clearing other resources when the
 	 * same component is exposed multiple times through resctrl.
 	 */
-	cfg = dom->ctrl_comp->cfg[partid];
+	if (mpam_component_uses_partid_narrowing(dom->ctrl_comp) &&
+	    !mpam_component_has_partid_entries(dom->ctrl_comp, partid))
+		cfg = dom->ctrl_comp->cfg[root_partid];
+	else
+		cfg = dom->ctrl_comp->cfg[partid];
 
 	switch (r->rid) {
 	case RDT_RESOURCE_L2:
@@ -1505,7 +1516,8 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
 }
 
-static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id,
+					  bool group_init)
 {
 	int err;
 	struct rdt_ctrl_domain *d;
@@ -1515,8 +1527,17 @@ static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 
 	if (!mpam_is_enabled())
 		return -EINVAL;
+	if (mpam_partid_mapping_failed())
+		return -EIO;
 
 	list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list) {
+		struct mpam_resctrl_dom *dom;
+
+		dom = container_of(d, struct mpam_resctrl_dom,
+				   resctrl_ctrl_dom);
+		if (group_init && id &&
+		    mpam_component_uses_partid_narrowing(dom->ctrl_comp))
+			continue;
 		for (enum resctrl_conf_type t = 0; t < CDP_NUM_TYPES; t++) {
 			struct resctrl_staged_config *cfg = &d->staged_config[t];
 
@@ -1535,36 +1556,240 @@ static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 
 int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
 {
-	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id, true);
 }
 
 int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
 {
-	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id, false);
 }
 
 int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 {
-	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+	if (mpam_has_partid_narrowing())
+		return -EOPNOTSUPP;
+
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id, false);
+}
+
+static bool mpam_domain_has_staged_config(struct rdt_ctrl_domain *d)
+{
+	enum resctrl_conf_type type;
+
+	for (type = 0; type < CDP_NUM_TYPES; type++) {
+		if (d->staged_config[type].have_new_ctrl)
+			return true;
+	}
+
+	return false;
+}
+
+static int mpam_prepare_ctrl_partids(struct rdt_resource *r,
+				     u32 logical_ctrl_id)
+{
+	struct rdt_ctrl_domain *d;
+
+	list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list) {
+		struct mpam_resctrl_dom *dom;
+		u16 partids[CDP_NUM_TYPES];
+		u16 root_partids[CDP_NUM_TYPES];
+		size_t i, nr_partids = 0;
+		enum resctrl_conf_type type;
+		int ret;
+
+		if (!mpam_domain_has_staged_config(d))
+			continue;
+		dom = container_of(d, struct mpam_resctrl_dom,
+				   resctrl_ctrl_dom);
+		if (!mpam_component_uses_partid_narrowing(dom->ctrl_comp))
+			continue;
+
+		if (mpam_resctrl_hide_cdp(r->rid)) {
+			partids[nr_partids] =
+				resctrl_get_config_index(logical_ctrl_id, CDP_CODE);
+			root_partids[nr_partids++] =
+				resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+							 CDP_CODE);
+			partids[nr_partids] =
+				resctrl_get_config_index(logical_ctrl_id, CDP_DATA);
+			root_partids[nr_partids++] =
+				resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+							 CDP_DATA);
+		} else {
+			for (type = 0; type < CDP_NUM_TYPES; type++) {
+				if (!d->staged_config[type].have_new_ctrl)
+					continue;
+				partids[nr_partids] =
+					resctrl_get_config_index(logical_ctrl_id, type);
+				root_partids[nr_partids++] =
+					resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+								 type);
+			}
+		}
+
+		ret = mpam_prepare_partid_entries(dom->ctrl_comp, partids, nr_partids);
+		if (ret)
+			return ret;
+		for (i = 0; i < nr_partids; i++) {
+			ret = mpam_configure_pending_partid(dom->ctrl_comp,
+							    partids[i],
+							    root_partids[i]);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+enum mpam_partid_op {
+	MPAM_PARTID_COMMIT,
+	MPAM_PARTID_FINISH,
+	MPAM_PARTID_ABORT,
+	MPAM_PARTID_RELEASE,
+};
+
+static int mpam_component_partid_op(struct mpam_component *comp, u32 logical_ctrl_id,
+				    enum mpam_partid_op op)
+{
+	u16 partids[CDP_NUM_TYPES];
+	u16 root_partids[CDP_NUM_TYPES];
+	size_t i, nr_partids = 0;
+	int error = 0;
+
+	if (!mpam_component_uses_partid_narrowing(comp))
+		return 0;
+
+	if (cdp_enabled) {
+		partids[nr_partids++] =
+			resctrl_get_config_index(logical_ctrl_id, CDP_CODE);
+		root_partids[0] =
+			resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+						 CDP_CODE);
+		partids[nr_partids++] =
+			resctrl_get_config_index(logical_ctrl_id, CDP_DATA);
+		root_partids[1] =
+			resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+						 CDP_DATA);
+	} else {
+		partids[nr_partids++] = logical_ctrl_id;
+		root_partids[0] = RESCTRL_RESERVED_CLOSID;
+	}
+
+	for (i = 0; i < nr_partids; i++) {
+		int ret;
+
+		switch (op) {
+		case MPAM_PARTID_COMMIT:
+			ret = mpam_commit_partid(comp, partids[i]);
+			break;
+		case MPAM_PARTID_FINISH:
+			mpam_finish_partid(comp, partids[i]);
+			ret = 0;
+			break;
+		case MPAM_PARTID_ABORT:
+			ret = mpam_abort_partid(comp, partids[i],
+						root_partids[i]);
+			break;
+		case MPAM_PARTID_RELEASE:
+			ret = mpam_release_partid(comp, partids[i],
+						  root_partids[i]);
+			break;
+		default:
+			return -EINVAL;
+		}
+		if (ret) {
+			if (op != MPAM_PARTID_ABORT)
+				return ret;
+			if (!error)
+				error = ret;
+		}
+	}
+
+	return error;
+}
+
+static int mpam_all_components_partid_op(u32 logical_ctrl_id,
+					 enum mpam_partid_op op)
+{
+	struct mpam_resctrl_res *res;
+	enum resctrl_res_level rid;
+	int error = 0;
+
+	for_each_mpam_resctrl_control(res, rid) {
+		struct mpam_component *comp;
+		int ret;
+
+		if (!res->class || !res->resctrl_res.alloc_capable)
+			continue;
+		list_for_each_entry(comp, &res->class->components, class_list) {
+			ret = mpam_component_partid_op(comp, logical_ctrl_id, op);
+			if (ret) {
+				if (op != MPAM_PARTID_ABORT)
+					return ret;
+				if (!error)
+					error = ret;
+			}
+		}
+	}
+
+	return error;
 }
 
 int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
 {
+	struct mpam_resctrl_res *res;
+	enum resctrl_res_level rid;
+	int ret;
+
+	if (mpam_partid_mapping_failed())
+		return -EIO;
+	if (!logical_ctrl_id)
+		return 0;
+
+	for_each_mpam_resctrl_control(res, rid) {
+		struct rdt_resource *r = &res->resctrl_res;
+
+		if (!r->alloc_capable)
+			continue;
+		ret = mpam_prepare_ctrl_partids(r, logical_ctrl_id);
+		if (ret)
+			goto abort;
+	}
+
 	return 0;
+
+abort:
+	if (mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_ABORT))
+		pr_warn("Failed to abort partially prepared CLOSID %u\n",
+			logical_ctrl_id);
+	return ret;
 }
 
 int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
 {
-	return 0;
+	int ret;
+
+	ret = mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_COMMIT);
+	if (ret)
+		return ret;
+
+	return mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_FINISH);
 }
 
 void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
+	int ret;
+
+	ret = mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_ABORT);
+	if (ret)
+		pr_warn("Failed to abort CLOSID %u mapping: %d\n", logical_ctrl_id,
+			ret);
 }
 
 int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
 {
-	return 0;
+	return mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_RELEASE);
 }
 
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
