Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA434606A32E
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MHyg60Op;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Csq82v2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k0wKkGRDpvUOmEdIM49HsKU2BUhG1RzL0hbTYfecYDE=; b=MHyg60OpRAwQmAIRfT/GnqxBbv
	ZfNwE4NqFFeM/74ruxk9uXjiR1ZOhl/x7uIEXuEVyhPLxbEN3w0E7JrE2eRV9DN7dsv0lbqmTLbdI
	9TeGRM5zbC9oBOPyl2Ms9cHeImBtPAwwqQVs+oBs20jKI5/d+57YIbk91NQr5PBANzy9stvtOT68h
	LE/cPQGsYI8oGDaDoaO/5k+artVJ2nXHLlnBzWjs8sKP0XRvFLB+8CF5cs1q1a42De8cFIWvhfzci
	mWVj6BhTJW8jWEGXGu2eOs3Z+PBfV9CtYumZsi++rIENJrYU1gzfdlcKnLj7XE3dclgzbVD+Z0Pj7
	XeE60ENw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrBM-00000002yni-0Pzp;
	Mon, 30 Nov 2026 02:31:56 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAt-00000002yHl-06Cc
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:31 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so402167a91.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005886; x=1796610686; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=Csq82v2E25Wy/lwE/IjpmFyV+NhPIUWxqsOUGi7Uau5ifUWvrLcnyRbUMSvrCr+W31
         LxzY4wq6ucf3OFgF/ajlstGEzrEZxeyNrsgcaXOoITD3w2Y/sps4c27/588zlvPWWRe1
         6jwzdSVxA+eSWPUgPA4vHCo61H9yZwT4ZPbubblUNflL7prIli2xbr5h79i970wDSEC6
         RzZFtiEtNo+gzeMJEuqOpqcntgF7xUr3GNCXu4WxzXvKk2vbUo5Eb3Jrj1EnvXbPUy/L
         YUTCOXYMXaLwaxt9csY3BbNcQQQUNhtz/yow2w0mfEl+az7YGEg46A7ac/vXHrl0BxQO
         KlNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005886; x=1796610686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=zVR8vZ1PsaCdcOgOzmO7+tfn7Qos9vbnzOFC6jqCZQR3PayQ3X1sHjlMMQT7OpwrpJ
         qqCVXmEdmGdxQvRCHhb4fqBUvQR/EYKClmJpLntBiLusBHZIgKgs1t1JH5TP3cFI0H0K
         xgNkcMe0KO7RBV1JCLuldlvddy9QEjaJ/Hd52K3ODWm5jZ4xZPFK8eLf485QCYWuEX5e
         LpDQSL1aR/Y3tYvbzi11/XrjQpdcimChGQs8dreI2bwY6YqYU+EEHcFeNmgusxWw5NPV
         nVgbu4583mOCHeTMg8Ds9pyA2vQKQ/eC/p0RTfWnmBwR7xt8gnpk4O6HU/ksoTe4Nz8s
         r+hA==
X-Forwarded-Encrypted: i=1; AL+hErHuMvfdKGsHg/EayJPtc0EMh+PecDfGDEANRrYrBVuIWdKsFjZYcyEpRV/Lco2pz6AxsslsqlWoIkhziw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8LNt11bIZgu+iTktsqhEQtApxt+GgWv8f+vJEHepaMDOopa34q
	Q6juuajYVV8dRrVnsacDIaFktEcnFsGKm8YGUWt3LZy/DHFeQlpPcAwzqaRgOEETilQ=
X-Gm-Gg: AZFdTZe44GTpaqbOq9qoIuh3lejQxHB8ZgjPTe9L20bJMXpPmCu6SJ9dB8mesrbaGxZ
	8prQGdbQLDI3fgnqNLSY58z7exASp/o+mXUdg0+qZA9UkQANc/RpOFWibOpgoZBz8wctOuP9ADX
	gdsfbBJ9RNGi1MKwSLd68f+iJeMcjDzgGuJT0NkXfP91hGkofNlmqLN+7PZZW3pvtkPojDFH5Fe
	Ods9lNRghuwMjsIWr2wgewaNW5WZU6q12RaYgDO6kDYz0zN/GcKk00mOTeIfVCOgjE7BtWYW/cs
	5kfJptx6XuU3dNUrblQ55TvfPBdVoQV867XYpU2QKgwE48QhwvHBuuN3ba01PqosWrBFWHq/uZq
	JFFx1UN9bP9+HFCafPMm+pRuSyjQ6D12Ge/OsjvmTkirxdv9X3yTGtrrrZWOji87VIzdSeWUvUY
	ZIlLgc70xJZ4B9db/IluxRaBAB6wbdKx3Z5eGcnZQdDp1fm7O4kJD4L8JP4D/yv3owvFGfYAblu
	DmjBvdZVdCxhLjNXh0PNQ474wVlUnVCR6c2XSyey00VOfrsVD6zlNtkR69o8GfHnJRQfoZO/M2/
	sXdsWNhzKwK+qGVEQfKSVZcobs7BMshgUEVEMqac/Yb8Z2a5mku99/2STRgaKdmBJ3cgPprFY5U
	USp1LHq8AIcrCoQ==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31686562a91.32.1796005885831;
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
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
Subject: [RFC PATCH 09/13] arm_mpam: Separate request and internal PARTID limits
Date: Mon, 30 Nov 2026 10:29:25 +0800
Message-Id: <20261130022929.71748-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183128_005207_10DCAA9A 
X-CRM114-Status: GOOD (  14.59  )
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
has internal configuration entries. Treat the request and internal
PARTID limits separately: use the full request PARTID range for
components using narrowing, while direct-index components remain limited
by their internal entry count because the request PARTID directly
selects the configuration entry.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 46 ++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index d0b8f4c3f0c2c..4925b61be162c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1149,8 +1149,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 					  nrwidr) + 1;
 		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min_t(u32, msc->partid_max,
-					msc->nr_intpartids - 1);
 	}
 
 	return 0;
@@ -2952,6 +2950,24 @@ static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
 	return found;
 }
 
+static u16 mpam_component_safe_partid_max(struct mpam_component *comp,
+					  u16 partid_max)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (comp->uses_partid_narrowing)
+		return partid_max;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (msc->nr_intpartids)
+			partid_max = min_t(u32, partid_max, msc->nr_intpartids - 1);
+	}
+
+	return partid_max;
+}
+
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 {
 	return comp->uses_partid_narrowing;
@@ -3300,9 +3316,12 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 {
 	struct mpam_component *comp;
 	struct mpam_class *class;
+	u16 partid_max;
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	guard(spinlock)(&partid_max_lock);
+	partid_max = mpam_partid_max;
 	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
@@ -3334,6 +3353,16 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 		list_for_each_entry(comp, &class->components, class_list)
 			partid_narrowing_enabled |= comp->uses_partid_narrowing;
 	}
+
+	list_for_each_entry(class, classes, classes_list) {
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_max = mpam_component_safe_partid_max(comp,
+								    partid_max);
+	}
+
+	mpam_partid_max = partid_max;
 }
 
 static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
@@ -3783,14 +3812,6 @@ static void mpam_enable_once(void)
 {
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3802,6 +3823,11 @@ static void mpam_enable_once(void)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_enable_set_partid_narrowing(&mpam_classes);
 
+		/* All request and internal PARTID limits are now known. */
+		spin_lock(&partid_max_lock);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
