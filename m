Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479C3606A336
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hVN4mjPs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=iXHpCWJL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gGt3V6Ft
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HkOwgPPhFEE5viww/WvjpugZkdwEnN5Khyq4Oq6RKcM=; b=hVN4mjPsUH6EEWTThdcBO5hp6V
	ZSYhviNh7f0mMFxTiB++PAbl6FdZHrzHrP+L7bbzqpH/D6pIjUlwBmsUlMgkvijj7iOONqD+bvsft
	9JuB30FrqIzDJsVXd3mxhKEWvTEPCyASx8rTn6x//K6s3C2sxjKhDIw2dez7ucuqckpl+q/dKmIoT
	jXsIn3f/FcNnsqkGKsQuY5glJyeFWFnmow8ds9nQjsJrYaWIQFKd/gZ5NgDFZi3XMCzacRAUudduR
	KVLC8JPAtgyO7h6PCLlkv78eI6C0r4rwu4StucFBVMDj5VGuIG21xVZdeRBREpOGolkTqV3VhXJgS
	5lJAESYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFl-0000000CEcB-2755;
	Wed, 23 Dec 2026 03:43:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE6-0000000CCX6-15Rv
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=; b=iXHpCWJLHWqfRTfld+gHXm48Qj
	W/Xxt95XiLiiTj55zMnwsjchOZ2POiytbnMbAQ4Uf5+7MmwZmSekxd0cq2DN3h2qiPkWkX1Dj765e
	vbcraQDwgS7EKTQvQtIZQ9EQdWQ4DB3F+delMt03z8lVcSy72VrOoX5QEsFoz9NpFsJf0QCMeAkmv
	2OY1V6v8AmMCYPSucxayCHMk5Z11yk3Wxu2s5idQRencY9S33jPV6CQm1sQOazM6lhLP7PFGUpsU3
	czPQXW1BXI1gi/NYrTVWGHOQ5cs9HH/YladQzBferd5VXaGyF4xhTm85B4krUIQhQjgFrB8hWDVuL
	wVzt7Xsg==;
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDr-00000007559-45ZO
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:12 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1216097b3a.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997261; x=1798602061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=gGt3V6FtnguWHC+iZ+MIdQLv82X3yOUfh45jUf3wAZjlBV02lLPJ0ndMFl5rNDpMJJ
         R56uZLb6UIUFtW+ZOFnuLA+O/VGQpgF1vUPRivGSc9pO8zaywV/3+/CO23LKxQ++lAmj
         fzC43MIn3re/jqqy+6aX2q6zQCm+nyvt2nUJIQKyml+KcZlG1Dvh0BvJsX6RDPIGpon1
         NrXMmnvw3+aV4o85EM3o9RnmHuIuIVjFiAscb9ZSUU5FFUO7Er3PipVcyi/4doq9d/Ee
         9ZyekFP/u3G6Zf/fuJRXqoI2xeDtyoXdSfvLnzGBoeGjGfPf0Sl016K4FJLUXijjK/Jb
         VIvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997261; x=1798602061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=B7FRv+unBw/00V7CnHuuIzONnd97bGdisA80girZ0X7nquIYMMkr8ex28bAfieyFLs
         nEnrRdRqDM8pX9Wb84LgkWyjxR7ZkbpQVOTOm+bPkqzVDQgPg8XX59Vi8RLbnEDlciEF
         CQCp0OR5QE+e/AsJyl25oNp6uihmnUk/fqSu8FiVwxmUnFkc+AEYAoXRsRR38k+8nb/j
         O0tmmrzz2WKDF71wgkjxnx155nDyXdTmso+B47xBOVf3PFMoCvbinYQGNqnUcyvGJAWh
         5pD8HjV4dxP/bXdGcn992yjN1vgsfLL0kubwB2l8f/6+isUnNuAAvt2d/2+BR76R8wk0
         zYCA==
X-Forwarded-Encrypted: i=1; AL+hErHdbJbMLFKYwMB1QL9+WmwdFVV3eg1TBgtWIIaDzDsYsrIp/Zbs03690NWUL3Qss1IIKoOofshA30OycQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGeGZ23eVih3wqF0xXL4JeusuUz8yPv9BHu08Yz13+IENfhRZxA
	N4BXuZhF4kHncS0vqh1Z068ONh1iRaHGEw+OvdCoaVoy7oznUeLzHZ39Htt/irlUgtw=
X-Gm-Gg: AZFdTZcZAbjejWTyoVifH4NH1O8bXfUTzJTKPxYGMsp1BOHNCb458vByfpiZu2laqG+
	LzR1qqpsBF//N19vtCXxCAQbXev6mYyP47KYzzZyrxFDlGU92rHyFu9BMooCHyDcP5XVNO8+bF4
	BlM2HOS5ac821PEnqtfeMG+0duqCplxu/BVGoFLVncExMZ13u9k/OyxEjIcot8GGyLeiBG9Fzvp
	TVIYArKXNfn4f1qChFAH12KhI9dZaYqBPWbcfvOG/bWnR+R7QRDLMaysotw1r8cBOUQogHwQJzk
	JCwHwBIELITxM2QdvFiWYOglnciRUA2JZ9HGT516cvku1mCLzEWBEEl71wAOzAmF6xJwdjkxsA+
	C3IDqZXJsWu49IYBv5HqgFsQA9SdptVAyRKo3ASqepMZjMHKsoW8b7u5NEVLJtD/2g+xhQElLZi
	856fQa/0Nu7Mee8vp/SAAm3I/Em+RfaueX3O4nNMZIcaGK9n1DpvO64rbdayvX0PYfnGUhuyyh5
	hEwKoaLAPoz2pA4AVZGWBTQYVvw+MbqdIscnWfbBakZFoumVTWJgFwkfqyQjUXoQy0rP1er/lpy
	3lOJdT31YonLChPvtB2hT1yfvB+K5j8BUzJZxvTSKiCYPnPdnbxt1gr7dVowVheHGgDYABgfTvS
	6umL0rQ0JjpG0
X-Received: by 2002:a05:6a00:18aa:b0:8f0:77d2:1bca with SMTP id d2e1a72fcca58-8f274dca1e1mr3786573b3a.23.1797997261441;
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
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
Subject: [RFC PATCH v2 09/25] arm_mpam: Build policy scopes for shared PARTID mapping tables
Date: Wed, 23 Dec 2026 11:39:04 +0800
Message-Id: <20261223033920.69380-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034104_067014_9A01A0FC 
X-CRM114-Status: GOOD (  11.73  )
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

A request mapping on an MSC applies to all its narrowing RISs.
Components linked by these mappings need a common internal index across
their MSCs, so manage them as one policy scope.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 48 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  3 +++
 2 files changed, 51 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 6daf19914..c94dfcc98 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2873,6 +2873,53 @@ static void mpam_enable_merge_features(struct list_head *all_classes_list)
 	}
 }
 
+static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp)
+{
+	while (comp->partid_scope != comp)
+		comp = comp->partid_scope;
+
+	return comp;
+}
+
+/*
+ * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
+ * component uses more than one MSC, its mapping must agree in all of them.
+ * The resulting scope can therefore span more than one component and MSC.
+ */
+static void mpam_build_partid_scopes(struct list_head *classes,
+				     struct list_head *mscs)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	struct mpam_msc *msc;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = comp;
+
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		struct mpam_component *scope = NULL;
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			comp = mpam_partid_scope_root(ris->vmsc->comp);
+			if (scope)
+				comp->partid_scope = scope;
+			else
+				scope = comp;
+		}
+	}
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = mpam_partid_scope_root(comp);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3217,6 +3264,7 @@ static void mpam_enable_once(struct work_struct *work)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index c0f5f849a..53de5d3ba 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -377,6 +377,9 @@ struct mpam_component {
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
 
+	/* Representative of components coupled by PARTID narrowing. */
+	struct mpam_component	*partid_scope;
+
 	cpumask_t		affinity;
 
 	/*
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
