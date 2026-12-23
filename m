Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EB0606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zo9gQ5j2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RHnr5Dde;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dxjJWDxB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vV2icA/C6Hphvu8aYpb4LVxYTUeqLTrL7FTH9eu4mk0=; b=zo9gQ5j2YhFa0za9KWFIWUqqLe
	jvpZwwusn/vdybUCS8lj1Y2mJi5WRuZELACkegkCeZaCzk5OfK5MW4vmytu650VO7YpgWe2EoW4Qh
	iA0RXAKCKSHZCGfU2U244UvhvOqfF0wKj03wUhj6TyBmgZCL1Ijb32wVDgG+p4xH2cqXhwqVE61cn
	halqnhimMVIGGnNqvH4yPIzSM/PFERieqF54EGLnxc6Nwdpc+P8Xqq5dOnZ5yCHiu4IbkHrcDO21O
	NYib4CzXcsWrly3EiaeQ2TgSfje2108E6VvlHUK5H60d3b4541Sqm+lV1VeW/V8AKKGC5nUmfBOc2
	A8MBCHKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE6-0000000CCgq-2nuE;
	Wed, 23 Dec 2026 03:41:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD4-0000000CB0v-1InC
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:40:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=; b=RHnr5DdebAC2C4ratpHAJB+sD4
	lSOTZaRnL23bYaLDVf5rvnkAQoYWkdIGAtKxpThPe1JGSTcy33nJ4eX+kyJEhY8UkUhJQFjQls6VH
	BvoUsSOQWpZD1vl4infnvHKoz7EOSFqyu1YxGnhE1GUQHO8vYnxXtip4Qdjfti7w1IAqdVQL7d5Zm
	HXYe2yyG7dmFuPl3ystY0TecVqjhofyFsuIo0bwFBM9LxUIRRbL3YFSTJ1hI3oFYk/Q/mAbT8xgAl
	sQQnYfFVCoLCz6rJAyob3Q2QvofPr2PJQmTe8d1qbGeJbED/VcQxefugQLm7wofTijVhLwDNfU0o+
	L9b+Zk1g==;
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCw-0000000BsOA-0WzD
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:08 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so984205b3a.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997204; x=1798602004; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=dxjJWDxBewALefYcDVMYwlOoOYNreDZ1PPqEUbHnm08OihbQaU6NDkVeMBPwE5cUlk
         h/zIcHdo+bA9p7/uu2d+RIcJ0YbDuazptNn7LuWB6U+KvEToxoS0qS9aM+OURJzmQzCz
         In1q8RQvEPjOWGoHza7PyyeLGwvk0H3GfMhp28G6ladXSgwe2N67yjYWdNoQr8XIErMi
         YGP7cBdeFfim32kxIVcLW64t2tjeHuGT4YJhOAmLT/ssdAhk4wkyPlMqHwIUYRAm42JS
         qbtDX4ADuX2MtXtJx7n+KpVrFKM39iqWFCrPR++zPuWIDVb/6pwOysjuXb51GIMlOPEj
         oq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997204; x=1798602004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=odYZvHtEs95SybclsuTr/rIRyXlG/BXpJZLqPYDIOMg9kR+HiqdSYPKEr6q5t/KZoD
         xSQ8GL+i4W4y7ZCQEanwhGmRJYdLzRpgmuC4c0U7wBvyx2umcC9XsyCHm7hgyX+4wAXY
         n2ondmolEGuZ+KXI8aGSJza5FB7oqQ00x9VuenQvRHWRsUtQO6OVuIp8KqucT+mYEkrP
         ICGnEGGkBFlcxntvxjnmh55FcqM//ch2fJTfeG27pU2LIlPj1z+VfHmGn7YngWAQfgel
         vRLaD2EunwCOWGUVZJLPab8UpU6v6gEVfB7ApKwI2Del2iNhFKWvtYeDL5tntRvxbs32
         fnEg==
X-Forwarded-Encrypted: i=1; AL+hErFXjthPwZkxEF0CurQmtbaOg5CAX/NDFjsoWvTILtx/cU3qVBR2fVCb6NkW19CcvoJwIuMBrEQaeBg6cA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGOr8CJgo28nPRb4LbcXJ5S7O7ddDNx8C+HEZzs5WVzTubXsA9s
	VIWCl47Bckn7jR2zVN/LGohf4M7TZZb6isM4ZMLXUh2OIA5QpTWOyQ/mxjayz/1giHY=
X-Gm-Gg: AZFdTZc0fr7mKq7gdQ7/lM5ia568Xznj+dMoRgZyDl1ukdAj/d39a3poMrP39MjUJwo
	mHCuct5sv9FZXD9B1vPL6WeWBq1HuySrDUh5KhN8tyBI9f+AyO3XZ8YwNQcYXIuCVsbq4TtRx/h
	RMoe5ElpQ09twOCiJefYOD6xWa0TxxmxHfN1mZxgilaa8MmDj9GYxWcFC+oKC5lpZ5hDo1Jqtpa
	FSZmeAp38sVAnybQcNla7fp8UQrssYkPQj1uNKA5//SC1G4/eQrzxQR0O0ks1wv3sIQOPO/0oo0
	67/u6iaAcdGp57TQmk51FQwez/vTrUYlLLMVNogdDGeSQLQeOSi1wMzKolQRGJ6vO8I5CHZ1paq
	mdq8WWE3RPKZhu46+GJujVUIB2IV+YUVqovTavqSFOseNmwqne7TlZaSeLJweI1Q0NHABL7/HWU
	SYuvJIlsPKFdw1kO5AUwnqRssyojtUm8FFE4bGQqnyI9PckZBgirv/S0l5fgo+2lg1nxlY7p6aj
	gCw6HnmxTrH4GGOS+mY4HPGSMz30p7mF6bp4M9X7jv0zNQzRuI8PUDMiHEkQMsz/PTYSWEZKgNL
	B8LpOGGQ2f3jGNI7mgTypl3/0VrmY2gX0fXxn8LOqD9Rdaocukd2/OOgaKELma0sJNX3ZR+3feD
	w0CctrObTdVNpDjRHFJ8SMPB/susKkxlg8CY=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr3790759b3a.58.1797997204072;
        Tue, 22 Dec 2026 19:40:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:03 -0800 (PST)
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
Subject: [RFC PATCH v2 03/25] resctrl: Extend the CLOSID range for policy groups
Date: Wed, 23 Dec 2026 11:38:58 +0800
Message-Id: <20261223033920.69380-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034006_720261_811623FD 
X-CRM114-Status: GOOD (  13.99  )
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

Hardware with ID mapping can distinguish more requests than it has
allocation entries. Let policy groups prefer those extra IDs so ordinary
groups have more room in the range they can use.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/rdtgroup.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index d7653e70e..7d515443e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -146,16 +146,18 @@ static bool resctrl_is_mbm_enabled(void)
 static unsigned long *closid_free_map;
 
 static int closid_free_map_len;
+static u32 closid_legacy_limit;
 
 int closids_supported(void)
 {
 	return closid_free_map_len;
 }
 
-static int closid_init(void)
+static int closid_init(u32 policy_count)
 {
 	struct resctrl_schema *s;
 	u32 rdt_min_closid = ~0;
+	u32 request_count;
 
 	/* Monitor only platforms still call closid_init() */
 	if (list_empty(&resctrl_schema_all))
@@ -165,14 +167,16 @@ static int closid_init(void)
 	list_for_each_entry(s, &resctrl_schema_all, list)
 		rdt_min_closid = min(rdt_min_closid, s->num_closid);
 
-	closid_free_map = bitmap_alloc(rdt_min_closid, GFP_KERNEL);
+	request_count = max(rdt_min_closid, policy_count);
+	closid_free_map = bitmap_alloc(request_count, GFP_KERNEL);
 	if (!closid_free_map)
 		return -ENOMEM;
-	bitmap_fill(closid_free_map, rdt_min_closid);
+	bitmap_fill(closid_free_map, request_count);
 
 	/* RESCTRL_RESERVED_CLOSID is always reserved for the default group */
 	__clear_bit(RESCTRL_RESERVED_CLOSID, closid_free_map);
-	closid_free_map_len = rdt_min_closid;
+	closid_legacy_limit = rdt_min_closid;
+	closid_free_map_len = request_count;
 
 	return 0;
 }
@@ -183,8 +187,10 @@ static void closid_exit(void)
 	closid_free_map = NULL;
 }
 
-static int closid_alloc(void)
+static int closid_alloc(bool managed)
 {
+	u32 first = managed ? closid_legacy_limit : 0;
+	u32 limit = managed ? closid_free_map_len : closid_legacy_limit;
 	int cleanest_closid;
 	u32 closid;
 
@@ -192,14 +198,17 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
+		cleanest_closid = resctrl_find_cleanest_closid(first, limit);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
 	} else {
-		closid = find_first_bit(closid_free_map, closid_free_map_len);
-		if (closid == closid_free_map_len)
-			return -ENOSPC;
+		closid = find_next_bit(closid_free_map, limit, first);
+		if (closid == limit) {
+			closid = find_first_bit(closid_free_map, first);
+			if (closid == first)
+				return -ENOSPC;
+		}
 	}
 	__clear_bit(closid, closid_free_map);
 
@@ -3202,7 +3211,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init();
+	ret = closid_init(0);
 	if (ret)
 		goto out_schemata_free;
 
@@ -4082,7 +4091,7 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 		return ret;
 
 	kn = rdtgrp->kn;
-	ret = closid_alloc();
+	ret = closid_alloc(false);
 	if (ret < 0) {
 		rdt_last_cmd_puts("Out of CLOSIDs\n");
 		goto out_common_fail;
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
