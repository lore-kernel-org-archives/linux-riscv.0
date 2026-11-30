Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C39606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmgetIxC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bAOeRQ31
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FR4oE8pHN+ixoa7Td9RU35MSWWKgove0okZeLkpwe78=; b=lmgetIxCY2529nblHTS/w7UrL9
	DO3ywuso8Q+9prPVtIS1/WLNkW0ahC3Q2wj2KjIDP0nwNM/LQpdMBdyzSc0OfBrWFO7bZP60KJIB1
	7lARWzk9gCoY8X+FbeLNebvoBoo7QaDYbmdkFWTFJO+VG3LQ9AC0rLNht5rrA5JdZotOp5qEFSTnb
	fsmn3Kc88IB0ha8Cr4Fxl/eRthTCxAVSOPusvb8yZovrAvox6slb7slLuPhQX+vNLJsJWswj6hthk
	+c6Pll9pGkyeJ6ch/zlfDWjYU91gSUl44EOfFtidDjCedNqK9tNhgdfNFdQ/HBruZWOeSeZNKaMmM
	cYAY1scQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9x-00000002xPT-3raP;
	Mon, 30 Nov 2026 02:30:29 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9r-00000002xKH-3PV4
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:26 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso4023765a91.2
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005823; x=1796610623; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=bAOeRQ31BZWuvawClEpIRWFK5IsqgTQT4MUA7oKrhX9lKa/fC8MRPIvUpQKPaN9b7q
         jEo7khh2G0dbNGMfYAYEkZmpangbx2JCwUNd372N1ado0YL3lN2EMsq4xl1+HiHQeWpZ
         3KhCdRxtFI/EED2by7nwHdIzIHtzepwQprWIzI0l1ohRpoisJHv/IV/bamOiUklNi194
         ij6fyX0oLwbYvl69ealRyaJ6Akaoof5hzvusoKK30tpJTCPn+XoP43pLBzP8hRyUtNif
         9DnJe8MrSrLGo2iYSlw+8MLPWnDbip6FU9E+GQIEcsbj01PTeGIRGavzHSTz1hbhZSZ5
         PH6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005823; x=1796610623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=juAt/dKVjtOZoYCkBCvfjZGFfzRYW+YHaJFeXwaYnH/Idfbo+73BKNqoe2gFrXkJdJ
         D1y9fDMD3dXw+3FW27VeHMvv1vXH26w1m9QIEh/U+5ToODEjKk5zacwgHlAmTzV6P+4L
         NaQBvjliQlsFvvNLhhOSLwKhN/M+K3gBTA5pMulxVh9jnBve+RWrkRggXXMvibE6Mlfs
         UqvVpLbtjDYoa7PsFtMtdrX6LdObtNTQycCsQuZeaXUJCajnc9GmxP6+OB7qby96JA4P
         J+aTOQ+e0JYAXTzM78kZD+6p7eVYZQmrm2ZwbolqWJ8N8JkkTbpcY2HosYnLfDlHniJQ
         bTzw==
X-Forwarded-Encrypted: i=1; AL+hErFNBZ4UVwI/YHyculpqiUQj6WkL+wqe0TK3XRf2K3f/r7dRFwLT6CwpGsi4Ry3v+ZSg8DMvB98cuujSjg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+RAbzyE9a8CYTHHFO+NXNHMlEjxdedtJlvrvrNsypLh5pk1n5E
	lB68nceTafbPod2c1r6q8ujLsNZE/8C/FZoN72DC/16s8vl/nF5s+Xpi9CDKXJL4vPM=
X-Gm-Gg: AZFdTZcAQkNYPaML/3mSOKZT0+EPB007a1GecJDOgwnnJRj0ObcEkNAZcO5f3R0rUgF
	+3S2Gj6HeycWkwEAAAD9Apr59Lvz24yRw56A0w6G17PG4vC9U3Bm2hqj5+/bMWq8LKMQzXNuZ3o
	RY1YbNoEaQK5AgI380ZH6kJKVBjPTDhMD7ZGeySwfx+4f0uw/aj0Uafs5hziUwP3rQHoBNFppBO
	ObNeq/R3g9gAs5iOaqgTiLSJISYKNX8Rl+LCbQcbQSmX6WgA2YyllscPnHwpE7f0vmbqzdCyR3H
	zz+x6kmFDQsKPIcxi1g4fhHy+C6ibR7tnkRzhsYPZI4bzl7AQfNPATR7qX7lDuO/kmKmirpVILu
	KPlDuOj+qOstdUW3cuyfgPspV9sN31etSvwN9gkUhyQvevdS7fh7h8iUswQF/DcQFRQX9W+Gqvd
	LQtOcSQH4LyC+AHqLairmb8ekAcYE0ET7SWPtI2YHaXtGcTMx11b0NUuC45nL7Lq4eLEKAw8Be4
	xla9sF4PJCRPliT4IUC8i9qOckvyUA7oyDgn6zLewAd4SOOLeo/OK/3AgCnVBj3s8Z4iNw4Y7cW
	v7h6xh+hqF+3QkZ2X7QwpobG2D//dno1aevCDBE4b+okmrY5mOkLibtObOiQd7NBwESr
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr33004433a91.48.1796005822396;
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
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
Subject: [RFC PATCH 02/13] resctrl: Add prepare, commit and abort hooks for control updates
Date: Mon, 30 Nov 2026 10:29:18 +0800
Message-Id: <20261130022929.71748-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183023_869604_F06D1DDC 
X-CRM114-Status: GOOD (  11.40  )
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

A schemata write may update several controllers, and allocating entries
while each controller is programmed can leave a partial update if a
later allocation fails. Add prepare, commit and abort hooks so mapping
backends can reserve all required entries before programming policies,
publish mappings after the updates succeed, and discard reservations on
failure. Identity backends use no-op hooks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 14 +++++++++++++
 drivers/resctrl/mpam_resctrl.c            | 14 +++++++++++++
 fs/resctrl/ctrlmondata.c                  | 24 +++++++++++++++++++++--
 include/linux/resctrl.h                   |  7 +++++++
 4 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 1c2b20f623a37..f6ecbf10ca700 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -104,6 +104,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 2cb098eaf22a1..9d34b1c214d32 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1548,6 +1548,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index eb3248350254b..4e95f5ded87cb 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -349,6 +349,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			goto out_clear_staged;
 	}
 
+	ret = resctrl_arch_prepare_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to prepare control update: %d\n", ret);
+		goto out_clear_staged;
+	}
+
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		r = s->res;
 
@@ -360,8 +366,17 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			continue;
 
 		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
-		if (ret)
-			goto out_clear_staged;
+		if (ret) {
+			rdt_last_cmd_printf("Failed to update resource %s: %d\n",
+					    r->name, ret);
+			goto out_abort_update;
+		}
+	}
+
+	ret = resctrl_arch_commit_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to commit control update: %d\n", ret);
+		goto out_abort_update;
 	}
 
 	if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
@@ -374,6 +389,11 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		ret = rdtgroup_pseudo_lock_create(rdtgrp);
 	}
 
+	goto out_clear_staged;
+
+out_abort_update:
+	resctrl_arch_abort_ctrl_update(rdtgrp->closid);
+
 out_clear_staged:
 	rdt_staged_configs_clear();
 out_unlock:
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index a5e3e4b3fd836..db6558a8f47eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -417,6 +417,13 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
 
 int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
+/* Failed prepare unwinds its reservations; later failures call abort. */
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id);
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
