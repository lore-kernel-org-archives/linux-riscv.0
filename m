Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E3B606A6B7
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 10:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WsEGKmxd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=q1ZzbDlf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Px2H7nWl4xegbVAH8u/4xy7GbTcKfGjlyRfTX63jOno=; b=WsEGKmxdLbxGkcOmF9QUhNbcR+
	GI23QfBH1+NYaLNgzAW9YzjVxioSQ45vCPl2QvhpkdmiKPEHuV+rcTcZEY5b7K2y9EowfDE6twYvd
	/frFo8PqywLd8B9xgEol3TcQgbJmYSgWamo5VttPRSTgMrYk8ScS8IX1hQQAt23MRv8YqT1MbDayC
	qPf+7+d51AJe9OMdEkRc1Q/MnUl9aSGiufkEtolYjWNZk/+hWSLyelf5QWbheEi0JUcuDNCnel5ut
	LzWj0ZZ+3EMTMUz4yxNyCipXk7pHEfTB/tEHNrK2HPqDEhclv/fwwyDdvKk1QoUlLdo0VzYqsz+RK
	wMGggzvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayz-0000000ETUg-33mW;
	Thu, 10 Dec 2026 10:02:37 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayy-0000000ETRS-0spm
	for linux-riscv@bombadil.infradead.org;
	Thu, 10 Dec 2026 10:02:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=K237APiw3c4vecOs962QwKIGs/pwi9svDT3dkXKBsdg=; b=q1ZzbDlfwPVu59pGAzc9FmTQGw
	sW95nyHirUL/dTSlwW/kc83IkUZWiD+zaFfbmlQAXSDeVxMJZIIwLkIYSnTIDOWswVas7AWr1Ww5E
	Cgj9j9oluVrqiWI3JOFD7Fcik/Yp3EQeFjcOz6bd2YsVJVJQ1zsT+KNVm1uiTGNYwzdutSLmwSNT9
	sSe8eLVLTC7fEsQJRK3FiPiUVzyS/e8NZFxcG1GUEBal7z3RP3zGPvHwwmDT5gRrACTH7SWMgug1t
	tHNEf/bPTviWziRbI2HWJCLqlyr1iHiu8q0zhkTv95na6vLGwZHSjmMlrrvZyTyXm8TENr1LJaTHX
	jXHwHqUw==;
Received: from atcsqr.andestech.com ([220.128.198.184])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayr-00000003u53-1zEa
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 10:02:35 +0000
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fg8065785
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:41 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:41 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Mina Hui-Min Chou <minachou@andestech.com>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 15/16] riscv: errata: andes: probe errata through an errata list
Date: Thu, 10 Dec 2026 18:00:07 +0800
Message-ID: <20261210100008.3628967-16-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100008.3628967-1-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BAA0fg8065785
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100229_994953_DE4BF91E 
X-CRM114-Status: GOOD (  14.70  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mina Hui-Min Chou <minachou@andestech.com>

Probe the Andes errata through an errata list, as other vendors do, so
that more errata can be added easily.

As the erratum is no longer only about IOCP, rename ERRATA_ANDES_NO_IOCP
to ERRATA_ANDES_CACHE and name its check function after it.

No functional change intended.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/errata/andes/errata.c             | 65 +++++++++++++++++---
 arch/riscv/include/asm/errata_list_vendors.h |  2 +-
 2 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index 9840a0de9a33..777e8c111c6e 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -40,23 +40,28 @@ static long ax45mp_iocp_sw_workaround(void)
 	return ret.error ? 0 : ret.value;
 }
 
-static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigned long impid)
+struct errata_info_t {
+	char name[32];
+	bool (*check_func)(unsigned long arch_id, unsigned long impid);
+};
+
+static bool errata_cache_check_func(unsigned long arch_id, unsigned long impid)
 {
-	static bool done;
+	static bool done, needed;
 
 	if (!IS_ENABLED(CONFIG_ERRATA_ANDES_CMO))
-		return;
+		return false;
 
 	if (done)
-		return;
+		return needed;
 
 	done = true;
 
 	if (arch_id == ANDES_AX45MP_MARCHID && impid == ANDES_AX45MP_MIMPID) {
 		if (!ax45mp_iocp_sw_workaround())
-			return;
+			return false;
 	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
-		return;
+		return false;
 	}
 
 	/*
@@ -65,16 +70,58 @@ static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigne
 	 */
 	andes_set_cctl_cmo_needed();
 	riscv_noncoherent_supported();
+	needed = true;
+
+	return true;
+}
+
+static struct errata_info_t errata_list[ERRATA_ANDES_NUMBER] = {
+	{
+		.name = "cache",
+		.check_func = errata_cache_check_func
+	},
+};
+
+static u32 __init_or_module andes_errata_probe(unsigned long archid,
+					       unsigned long impid)
+{
+	u32 cpu_req_errata = 0;
+	int idx;
+
+	for (idx = 0; idx < ERRATA_ANDES_NUMBER; idx++)
+		if (errata_list[idx].check_func(archid, impid))
+			cpu_req_errata |= (1U << idx);
+
+	return cpu_req_errata;
 }
 
 void __init_or_module andes_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
 					      unsigned long archid, unsigned long impid,
 					      unsigned int stage)
 {
+	struct alt_entry *alt;
+	u32 cpu_req_errata;
+	u32 tmp;
+
 	BUILD_BUG_ON(ERRATA_ANDES_NUMBER >= RISCV_VENDOR_EXT_ALTERNATIVES_BASE);
 
-	if (stage == RISCV_ALTERNATIVES_BOOT)
-		errata_probe_iocp(stage, archid, impid);
+	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
+		return;
 
-	/* we have nothing to patch here ATM so just return back */
+	cpu_req_errata = andes_errata_probe(archid, impid);
+
+	for (alt = begin; alt < end; alt++) {
+		if (alt->vendor_id != ANDES_VENDOR_ID)
+			continue;
+		if (alt->patch_id >= ERRATA_ANDES_NUMBER)
+			continue;
+
+		tmp = (1U << alt->patch_id);
+		if (cpu_req_errata & tmp) {
+			mutex_lock(&text_mutex);
+			patch_text_nosync(ALT_OLD_PTR(alt), ALT_ALT_PTR(alt),
+					  alt->alt_len);
+			mutex_unlock(&text_mutex);
+		}
+	}
 }
diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/include/asm/errata_list_vendors.h
index 02b5ab0d23a8..d2fbef69f421 100644
--- a/arch/riscv/include/asm/errata_list_vendors.h
+++ b/arch/riscv/include/asm/errata_list_vendors.h
@@ -4,7 +4,7 @@
 #define ASM_ERRATA_LIST_VENDORS_H
 
 #ifdef CONFIG_ERRATA_ANDES
-#define	ERRATA_ANDES_NO_IOCP 0
+#define	ERRATA_ANDES_CACHE 0
 #define	ERRATA_ANDES_NUMBER 1
 #endif
 
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
