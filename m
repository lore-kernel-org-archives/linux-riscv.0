Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85926606A330
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u5jg7WiC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hW21y+pR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PsZ4rEoyRiQFvvV3zMY3bbrsX2M7ohRb6MFFR228zcY=; b=u5jg7WiCMfqqrOEJuKfb5aQLn3
	4HMhxgXJuP9+EpYfGsZWci3nknBokF84/J7VvEzLfMknoUipj+muIMSKgRqaU9zZ1D5dujW3RvfRh
	mkjPK81l+RIiU2MSJaF8vi35Dd5gIYHLSxMdkEV6L4VIZMKaKSKp7Ur3q+DgzdqQCjYCdxGo2fGCF
	wzbhwy1rF381/ixIXSSIar3inNvSQWFZZzZbGO29B1RkelkJg2m4ot1PwGVf2ET+eGGpaX1LnFbL8
	7ct77w2xdw2RWvJrksDrcK32wg9gOi905LKbwO507yurK/AAEFGMiy/PDv91xFD9XqaejCLiigCUR
	wjPj7KFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAF-00000002xcI-0Hpx;
	Mon, 30 Nov 2026 02:30:47 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrA0-00000002xRf-3Ggj
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:35 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cd69954c755so7118065a12.3
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005832; x=1796610632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=hW21y+pRsfsDV/6i/V+n3bcVTXoDbj720fB74VXK1Lc2K9PPs8Uh1hmJyHoqyHeiJV
         l7ujQ1+JlxhoX55+FVhrZsHuxiF8TJFLYm1hkfd6y6QzhRk09xPitnrWHQb81SJK+nYl
         c90VjrJJC9F5ek39CO6C4xPqI929K9XSBCNmUnjQQMuNXlHurpFYB3jqqCEuX6DG8bPT
         2QuVaAphjQVTywM43hIyBAkirdAnDsr7FGKLRF/Ff/IoY6zTw3Gy8AE1GKCz5oqKzQBb
         M/vpDaa6tdHoXW0CNkt+XRXkT7PV3WfpU9bbDUNTxcW5DcEPadZ/HYd61sh/fpqja1Q/
         V3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005832; x=1796610632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=h+4qgZCl996Rx3AAfVz1UY+2nP6/634gOhX1EECfRAQ9TPcVrXIkG90pgKL7IuMlr4
         bQK29/n2kA8BoqP3Af4AOD1jouLhDtd09Wn9tL9erYsvKdp+U8z8hmSW8rudX9Z3AGw6
         qpFFRrkEiwR798/n8CFayu9uc5dDSumJskwwxzgMfjmYaZmRb57FlrmPpUXuAIexrY1e
         wxh5CB2OJMBnM3ldH2SBGugiFtxSkAaVuRLo613w0pIil7pFT+iL/ekJ8vxRMFMI5xXW
         5lmUGF8YnbA5ww4PC65QHhcTL0H5mV1s50jmDhwoUjGui7mZBEBZ2QCbjqyByfE1LrKj
         6KPA==
X-Forwarded-Encrypted: i=1; AL+hErGdc/9Km1/VgiWb3vBok9MD13M9y1KS485hwkwrbvjTDM5DgVkFL3MAHw+b3aJxCAUnJFRVy9AlePR8yQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9O1ycp5LYK45dKYMG2sbQiAlEsp0ysPtbLP86McyxoW5wgPyh0
	KtRtv9HrZikDzX9j5zJSRwe1s3bm1iGk0KvMd4UXgvhO8PvmQNoh79rZRgtvbCc0urM=
X-Gm-Gg: AZFdTZfN18txMPCFOzy+S5516bV1J0rpTuYa/4Q1G1S0iqdwyPwBC4NyM6jDFQPrxTG
	9dWE8Y7iytJNQECa6IbDST0pa8Tz/L5qMhtzD173j2GxlgIy+bv3iF8/NAo4XirNU3F4VzZHZXF
	/azhwNZ8xSnHa72JHna6mYgKyVYUWG7/jOLoQ4TCqDOnKKxywUHE0tAV9zQu3WtRXN664f2IWXT
	tSzx1mY+lO6FFrY+ZkOOnD/QPoNEundR5rT4hD8yMc4jdfqCoIFlk9ZHUmBNP4AHVsoOVHFA1Et
	NxQoScLx7s6fK7FDVRrBmZseg649kJrT2M13XkDFJkAVCKqfWqSgrlOIcFl/9m24bitqRydkVRq
	DUPLHabjQdaDQ/+6mGytEcabZJdboB8Lyqofy2SNNLSel+rKqc9MpGNzqcLZZRaewTARoXM6fB5
	fsX24FGSLV6T4XG+QHw4kQefg/FcDXCGSqC9AdjFYpzw8nhxofNry0B53fNlbzIuqcbSs/bXxxK
	/JdUieWk0nlQNQ1na1xPhgrl4HsDWwm8m+iEEsqyZqki7MG2ibpIoOd73IfrAMsV30SRhlVpPNb
	T1iL7a2mEUVcWHqXDY6OD7aHJIzLWL/BoTYK/JyoIxZXt/J+qW2Eawjoz9c08CcdYBqj
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34025499a91.11.1796005831567;
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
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
Subject: [RFC PATCH 03/13] resctrl: Add a release hook before logical control ID reuse
Date: Mon, 30 Nov 2026 10:29:19 +0800
Message-Id: <20261130022929.71748-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183034_307756_00B3B759 
X-CRM114-Status: GOOD (  15.22  )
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

A logical control ID may be reused after its group is removed, but any
remaining controller mapping would make the new group select the old
policy. Add a release hook after tasks and CPUs leave the group and
before the logical ID is freed. If release fails, keep the group and ID
for retry; apply the same rule to failed group creation by quarantining
an ID whose entries cannot be released.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c |  5 +++++
 drivers/resctrl/mpam_resctrl.c            |  5 +++++
 fs/resctrl/rdtgroup.c                     | 16 ++++++++++++++--
 include/linux/resctrl.h                   |  3 +++
 4 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index f6ecbf10ca700..4635069df6174 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -118,6 +118,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 9d34b1c214d32..72b4f2b2e4b6e 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1562,6 +1562,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index caa9fe68308e5..30dfdc1edbf00 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4125,7 +4125,11 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 out_rmid_free:
 	mkdir_rdt_prepare_rmid_free(rdtgrp);
 out_closid_free:
-	closid_free(closid);
+	if (resctrl_arch_release_ctrl_entries(closid))
+		rdt_last_cmd_printf("Control ID %u quarantined after failed creation\n",
+				    closid);
+	else
+		closid_free(closid);
 out_common_fail:
 	mkdir_rdt_prepare_clean(rdtgrp);
 out_unlock:
@@ -4209,7 +4213,7 @@ static int rdtgroup_ctrl_remove(struct rdtgroup *rdtgrp)
 static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 {
 	u32 closid, rmid;
-	int cpu;
+	int cpu, ret;
 
 	/* Give any tasks back to the default group */
 	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);
@@ -4231,6 +4235,14 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	cpumask_or(tmpmask, tmpmask, &rdtgrp->cpu_mask);
 	update_closid_rmid(tmpmask, NULL);
 
+	ret = resctrl_arch_release_ctrl_entries(rdtgrp->closid);
+	cpumask_clear(&rdtgrp->cpu_mask);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to release control ID %u: %d\n",
+				    rdtgrp->closid, ret);
+		return ret;
+	}
+
 	rdtgroup_unassign_cntrs(rdtgrp);
 
 	free_rmid(rdtgrp->closid, rdtgrp->mon.rmid);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index db6558a8f47eb..495acf2f83ce6 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -424,6 +424,9 @@ int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
 
 void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
 
+/* Retire entries before ID reuse; partial cleanup must be retryable. */
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
