Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040F6606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dk5msjTh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EgXC1+c1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=baQi6FlQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Y9Oswm4VebSY0a1eATr+/HXRNw7c5wT1ezv1KMkCo0=; b=dk5msjThwHAkorl1Sh1o87UVxp
	uCH92Q9Flvb7DbC27cf1dqxjrn/jS1m8Id67o+XT5bPyjrcr3ULrMKq5fCzQeuwZ2h8GvmcK/pIEz
	t//WQhe1eUYgJVsJA5A3UoXW/HHZ4F0eX6LQRRE0hggDTeMVQeJEENvnk1WV1naKJLjF5BvU0Vzc4
	47f0duiNxWBEn2lr/NC7xI13FMFGQ8EtCnB9vZUHYTpdDyiZxcw0dRccccmRZsX2Eu9GC3KVdYQjg
	u0fm5SAwpc9MFw9ekrYNf8C1ETFnQEQ54pvs9K3v1Pzt2fmlYDb2EBkkDcFNz5L8Cw6ZyFFuSSMhR
	qv7eNepQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDH4-0000000CF2o-0aY7;
	Wed, 23 Dec 2026 03:44:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEL-0000000CD24-3DTd
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=; b=EgXC1+c1xOcWZ497b/NiTpZ01+
	FKszCWARZ8TYgnlK7IjPkwdJpy0uuCSlx20nFC5M1Ncd5PR5shu8zajK6OpKkXYEC+sPQB2xgEG+s
	gRidvsNQD/n6OF9r2dE0Ko0vw4Npes9Sk+Y8g2oj6Qkkeb5pSUz4NyCWlwnu23VQvUT9ewNxUPge1
	dzEMvtoSXJlbl6DcyWc9kdIVyZCBDmDg7d7up8lO27XAkEYShgtnlI3Ao2jQi5H+gCaSPY6WHa1F/
	zuomJ93YnSqyIB9k1+r/UsPWL5COR1FMj3zNcCM9TqkW7NyfieW8ZIfObf8Y9HJ9pCOHYdrivPV97
	4bBgypcw==;
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE2-0000000BsZD-0pjY
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:20 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8f22973cad1so713376b3a.2
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997271; x=1798602071; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=baQi6FlQqDNi1R3TQ2JFSszx3nyoD3DHMl5JPwvRo3uY+jOPSMFVsCEAHJ6xLEBYqX
         KA0np12M92Z7qeZolFX2ZvpvDmJMuCNadRQ+WukuOwG1fpzgqPvW1CDN7rwhG77hzBZE
         0+tzL4j/4ZpAwyeA9XpqQ7aKM91L8/mvLyyUG4AOmMSXu3axvt+37U18d3N9+QSwdTHp
         3u1LJogsaGYYuaF7yCHCc4kMEGh5JAXYvBsUgToZvfTrxnm3nkhISuGdHcXoyLIV+Nnw
         NZ9yQhfgAuPQxwpA5Fa+/8vT70D/e0cGrybV94ZCyS5ZWxWgwb2ERnwbT3AkVcs5Jiho
         ItbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997271; x=1798602071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=If8q9hasLdmHsY+9XpzkYHQqcpvqxayear1WU8Wm/W7H+PJrUGFFr0L5xI6576D8pj
         7a024FcJgal3aPB1QQUTx6IK1SRGhY8We/fMrFpbgNrJDYuHTQgqiEphXab7DtV+8lL/
         A8lhgKCakTrTViJE29etpjWOjK7CLxzJkLh+8MQ/Oiv1jV0gYDYyOPPpjDb1p1EtBAJx
         ZQ/lyYfJboFAaQcJ/yA2tN6YHWJ/tAbj3Y2dCtiTKNGVTqCE3NbbNlv0+/fGp/Rp1p9l
         j1hH9ZBrzMJx4MOgqaf3Y2ZsCOgaDRMhuS1DDfZh0qI3mv5XPK5mqvh97EeZdY1FxtuI
         DE6Q==
X-Forwarded-Encrypted: i=1; AL+hErH8xEHAu8z9UZx1GMALmZsEPN2NM9qZekVh39AckkRBv/QEGHghyMit6VRnqoQbmaqSrHIfcDB2yhKqKg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHtxf6Kb9pRK5axGsUfgjJ7unPoBbdle3eXaMa8kU6VaGR0E/6k
	Kw3nW1BvcXBGwvwr94L670tzrAF7XMzxxxZz+bGGyNZEMTmPlfn3+mM7WPPEIBfOykU=
X-Gm-Gg: AZFdTZeQ9ksw2wzztOY36kzh96XoLnWdoO7R486KSQnVtFdun8Nu1tMn9VNhjBmAm4C
	8qdlcvdmucf3sPKD9pVcn+uHHCpjoz4cnvAWPKC391Z5q5ps0b2b/U3amSbIwc614tqXdUhPUpr
	5zgBP/Yp+WlSQEbDWlWCBJRgwzVbDsuRfH5hvn9jkqa7IXa7jAJcyDQIS16zVGOCWCTYuwWPhix
	etP+Fo54PnUs7+fZoYrIVPaW6BoVcPRqgo+iRGTeX6VXgfuAyNkZQonXHCDIUktROpgZSlM37a8
	QbcBPE5kPf7Sa5I3QpIMcMsy1OBomOf6ipAmwqktWKkNfDJ/1woIWQUtokpiwlYuS8YbrCfDJVZ
	S38MmfsNXUOggJPeZGRyDEHRAWLP7z4Q1dHe5nusShczLrGIUm8Y9ue4ogOqpWob6+TAzC2V50P
	KkN7s7l5CKuob5T1Zd+LfvPxE5c429QrmxBq5bYxfFJ9gkNnN2Kkn5wa6JfFW5SVFx433/fM67t
	8xMxIa1OS3SosCHm64MNmGFP5vWXDxqdj8DW/qQEaIPzr/yHeBCxeFiyDFcnagNATjDnEtnyqdZ
	L9/vWc596vWU/To8O/zgkqE0I1FMVixHQUqFrhZp0iHPmFE2cLDNNvxTO8A6iThC9CTXyghVbNo
	h6uM2pHTSA/XB
X-Received: by 2002:a05:6a00:22c5:b0:8f2:3b60:ff71 with SMTP id d2e1a72fcca58-8f274d80b04mr3933177b3a.19.1797997270976;
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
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
Subject: [RFC PATCH v2 10/25] arm_mpam: Use the smallest internal PARTID count in each scope
Date: Wed, 23 Dec 2026 11:39:05 +0800
Message-Id: <20261223033920.69380-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034117_934281_67412F51 
X-CRM114-Status: GOOD (  14.05  )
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

MSCs in a scope can have different internal PARTID capacities. An entry
must exist on every member that uses it, so the smallest table sets the
usable range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 35 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 ++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index c94dfcc98..bf62b5cb2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2881,6 +2881,24 @@ static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp
 	return comp;
 }
 
+static void mpam_limit_partid_scope(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+
+	/*
+	 * The driver assigns one internal PARTID (physical) index across
+	 * all MSCs in the scope. Each member needs to support that index.
+	 * A direct-index or unprobed RIS in any member rules out policies
+	 * on this scope.
+	 */
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		list_for_each_entry(ris, &vmsc->ris, vmsc_list)
+			scope->scope_nr_intpartids =
+				min(scope->scope_nr_intpartids, ris->nr_intpartids);
+}
+
 /*
  * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
  * component uses more than one MSC, its mapping must agree in all of them.
@@ -2895,9 +2913,12 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 
 	lockdep_assert_held(&mpam_list_lock);
 
-	list_for_each_entry(class, classes, classes_list)
-		list_for_each_entry(comp, &class->components, class_list)
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->partid_scope = comp;
+			comp->scope_nr_intpartids = U32_MAX;
+		}
+	}
 
 	list_for_each_entry(msc, mscs, all_msc_list) {
 		struct mpam_component *scope = NULL;
@@ -2915,9 +2936,17 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		}
 	}
 
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			comp->partid_scope = mpam_partid_scope_root(comp);
+			mpam_limit_partid_scope(comp);
+		}
+	}
+
 	list_for_each_entry(class, classes, classes_list)
 		list_for_each_entry(comp, &class->components, class_list)
-			comp->partid_scope = mpam_partid_scope_root(comp);
+			if (comp->scope_nr_intpartids == U32_MAX)
+				comp->scope_nr_intpartids = 0;
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 53de5d3ba..8bfc67997 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,8 @@ struct mpam_component {
 
 	/* Representative of components coupled by PARTID narrowing. */
 	struct mpam_component	*partid_scope;
+	/* Valid on the scope representative. Zero if narrowing is unusable. */
+	u32			scope_nr_intpartids;
 
 	cpumask_t		affinity;
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
