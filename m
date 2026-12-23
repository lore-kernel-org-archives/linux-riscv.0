Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B14D606A336
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZWF0zNLC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Mu2RyJET
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=npSljV9v6/UXn9gqGrHClx6DX7UDBQpZAjWDb+wknrM=; b=ZWF0zNLC+AyGQp4cZhQfMrE5UO
	aQ6IZ57k7LonIUCO0sALDFP61MuiQzvDZLKtsUxOk+YGz7t7VyP27bxhh3awG1P7lRs1li2gTiEQY
	7nkUFP2GhiAghGVicB+yPRVbjkaWBjfMchS7bH2xqRWVvgccmXfNGvYKpEDYE88+M2v9CSaSSB1s6
	ZC53LwzVxhDkBmriWbdrRvkX1v43TZi3FJ1QsHPaUliYk+VJVZ5gKIyjsbnIN7oKYnfguVbH2uv+S
	2NMDEjBJJSQV//J4a6oFy8pQR16QkshT4OSa2hDfWXqiEOHAbPZTxuY6PHrQSo4l//lIhUW5tFQJ6
	pAxB4o8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE5-0000000CCe4-1i77;
	Wed, 23 Dec 2026 03:41:17 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCd-0000000CALV-17aF
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:39:50 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso952959b3a.2
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997187; x=1798601987; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=Mu2RyJETeczETEda0slib1zMMp/Yg86JFY78L6GRXWyBTBwfg6xnjb4j1e+fWzEnWA
         Kjr30R92RuzNGriE4pqpquOFPj98hLEZmDXCA2mRscNWF0+EVkGQ/jiOFUpR63ukbD0I
         5YD/Fzlnreivrd8ZV7mANG+k3KN2BpbJgU27GZBm7VEzVdfDIAPeVZyJN+u0xDdZmdMc
         NpyRcS7RgcCS20BlaihhOwrlwiSzPCjVLzAUoIxxXvGTeE5lWobCuY7pUWRyB0frxcZj
         Bn74/cE43+nAqUeM0m5sN6WiBB9hU8CzQV/Vejwcy3ZtnIW5kOMhoGBbFHv9Gmh7BPX1
         ME8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997187; x=1798601987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=N7oa68Hcl0mlGmUX6nW/ZzNsT1+LMFpJKVx7zTK4N8HW4p7QMc8xFBdXlt9ciIMTKH
         fX51mGr5OY50Gqj3CPkruh0FrI+EOq4gM7UFwKNR3G1o74LQ4tg0T/GMHLr1nplY/SnI
         SL8KYhoYmQ0mIsq8GpUKjcU9fBE7pqJM5njDUtGcdzJORBW5nTo8XDZiFFbpmdOR4jU8
         fZ3fzM5VTgIo79o5+ayalRYKTr/hwLDRBeKpgpehHTKED/txQPaoAW7SRk7SiUvB16ed
         yUV+vEE8Ranh88cByckpJwXchJ0JYlzuIm+HbCGq622EYY3d3KuOHGi8gBhQkSLuzv81
         4Bfw==
X-Forwarded-Encrypted: i=1; AL+hErEpt4vRpNx8ZlPpeLvnRwG1C8A8ED8agis4VDdhIvFXHfRfswpJwSv3tPLsEImSnu6W13kzt2jgsFY+Tg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGslWaNWWblh9EM67FwJnr1m3grevVlXLSe1vvgPWL3UcohZYZu
	fHnC3Uyj8l9cdcsLrmsWVqGdehiPu7xN3o4eh4ivf4U4zh4lFABxkvIjZTq/waNZrU8=
X-Gm-Gg: AZFdTZenv/WxX6pN4+6w/djhOT8l2SdpkLiQ4BTd/vKDLqrh9JZ6yJKuFDW1kVwD4ZR
	wTA8iHT0JQ4vWmKDMBjnZYArer8bk/hbdbztiA26LgkV48xRx4P7ShC0Gm/AybP+JbzP9BfnUzc
	ZJP+GrX0BqrPsWqzNSlOWQti1hK8OMo+rZ6tpEm97pxp+m/vzCiIle7KxyFXVvhLCDFfpWtiE/Z
	/LBsPpYvB/RTBEFHqlzu9+0APIdMlnPZyHlBssRCaytOZBywmOo+sQ/UQWAVPXkiHoTehDU8+b2
	Te3TKqPuHsloqif1rKUIrjRKbsyp+4vpXvkyoj6kek/UXZ/oZuDaeFumutPg1f/+SRIL6PaGtSt
	6FKktdafD5Tqlv5zp801qf8g36TNam7agZgmg/P+Ssrkj6JTEUzvBiY/kJyWaZ5y6Ebc0P1o9Pl
	ekp0y/LwfHn/x/ogXo54eJ5a4ecEo7Ys7Mfuf/uuPO0tRbNK+gkZIWmQPCNUSbyWQDO9ewsyErJ
	ns8B8ADXs/MDQPbxZTNYdAMk6gruDpb/jj116ZMKo5zwYL/kyvocaKKMRNznOfnet3l60oMgtGL
	iz1GTIL+RBgXmFGH+LstHDBTRpsgfSNJciiWWEZdV7UUYR64Nzof2h26NHfvvOvpUN+fgcR2oOv
	1NvFXio2jNtjY
X-Received: by 2002:a05:6a00:178b:b0:8e1:af82:d3b3 with SMTP id d2e1a72fcca58-8f274dca1b5mr3987804b3a.23.1797997186545;
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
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
Subject: [RFC PATCH v2 01/25] resctrl: Prepare CLOSID selection for policy groups
Date: Wed, 23 Dec 2026 11:38:56 +0800
Message-Id: <20261223033920.69380-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193948_091089_9FC9A048 
X-CRM114-Status: GOOD (  15.35  )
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

Policy groups can use request IDs beyond the ordinary CLOSID range. On
systems where RMIDs depend on CLOSID, selection must account for dirty
RMIDs across the wider range before those IDs can be used.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h |  2 +-
 fs/resctrl/monitor.c  | 28 ++++++++++++++++++++--------
 fs/resctrl/rdtgroup.c |  2 +-
 3 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277de..3228fabd9 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -417,7 +417,7 @@ bool closid_allocated(unsigned int closid);
 
 bool closid_alloc_fixed(u32 closid);
 
-int resctrl_find_cleanest_closid(void);
+int resctrl_find_cleanest_closid(u32 first, u32 limit);
 
 void *rdt_kn_parent_priv(struct kernfs_node *kn);
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464c..6cd5303ac 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -232,6 +232,8 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  * resctrl_find_cleanest_closid() - Find a CLOSID where all the associated
  *                                  RMID are clean, or the CLOSID that has
  *                                  the most clean RMID.
+ * @first: First CLOSID to consider, wrapping around to zero.
+ * @limit: Exclusive CLOSID limit for this allocation.
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
@@ -242,31 +244,32 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * Return: Free CLOSID on success, < 0 on failure.
  */
-int resctrl_find_cleanest_closid(void)
+int resctrl_find_cleanest_closid(u32 first, u32 limit)
 {
 	u32 cleanest_closid = ~0;
-	int i = 0;
+	u32 i;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 
 	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
 		return -EIO;
 
-	for (i = 0; i < closids_supported(); i++) {
+	for (i = 0; i < limit; i++) {
+		u32 closid = (first + i) % limit;
 		int num_dirty;
 
-		if (closid_allocated(i))
+		if (closid_allocated(closid))
 			continue;
 
-		num_dirty = closid_num_dirty_rmid[i];
+		num_dirty = closid_num_dirty_rmid[closid];
 		if (num_dirty == 0)
-			return i;
+			return closid;
 
 		if (cleanest_closid == ~0)
-			cleanest_closid = i;
+			cleanest_closid = closid;
 
 		if (num_dirty < closid_num_dirty_rmid[cleanest_closid])
-			cleanest_closid = i;
+			cleanest_closid = closid;
 	}
 
 	if (cleanest_closid == ~0)
@@ -1876,8 +1879,17 @@ static int closid_num_dirty_rmid_alloc(struct rdt_resource *r)
 {
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
 		u32 num_closid = resctrl_arch_get_num_closid(r);
+		u32 idx_limit, last_closid, last_rmid;
 		u32 *tmp;
 
+		/* Include request IDs that can have RMIDs in a policy mount. */
+		idx_limit = resctrl_arch_system_num_rmid_idx();
+		if (idx_limit) {
+			resctrl_arch_rmid_idx_decode(idx_limit - 1, &last_closid,
+						     &last_rmid);
+			num_closid = max(num_closid, last_closid + 1);
+		}
+
 		/* For ARM memory ordering access to closid_num_dirty_rmid */
 		mutex_lock(&rdtgroup_mutex);
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507..ca8828fe5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -192,7 +192,7 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid();
+		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
