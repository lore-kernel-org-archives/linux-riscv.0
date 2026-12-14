Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF27606A324
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DH2jIKpy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TS1E9zSa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=YXnCOkRf80Sv5isStzqIafT0cnUyY/p09DOskI98GjU=; b=DH2jIKpyc9Aq3lQniiS/2H2iCQ
	8rfjxpSzCqxOJqloniEOw1utWZArlff3fm7MHGjeKkbKn5eekxbegfTywPhy7wkb8GHQGWhw9Oow+
	CnpbpvtgPI8EN5JMCN4FrgoEVMaa/FTgkVTNRzlzqrMkclv1Giz40NwIpdgXSxAEhNcMJnE+iSqWb
	9790ahHKG+ckpq+1UQ06J84SSZZAFc2XcPoFjBpTyMIr9Z/RZSW0d1qLwYIwqxycZkw19uJ1ARjR5
	IAihI/BAE+vtbEwAWwGckArLLBgT4lkDlXZVuBQlpMjSEt+HwWzhGSfZr0iiaQ7SEQ8Uae8Y2tE9/
	hQscmjYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAow-00000008Xtc-3KRH;
	Mon, 14 Dec 2026 18:30:46 +0000
Received: from mail-oo1-f69.google.com ([209.85.161.69])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoq-00000008Xeo-0NLM
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:44 +0000
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be386bb06so7872864eaf.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273038; x=1797877838; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
        b=TS1E9zSaNqZCOtfgebqUi9JdK13Qdh/mSbAUtnJ2N7BhjX8zr90y0xBOmDXiYiilMT
         GY1/OdlLbg1Hcraz4kYYz8eDTS5Q4lllK2C3cDjTiaORxzdDGrBkkuT1Cwe3rDH4Ohsc
         PhYqdyJHkyfYp72tWQplSoUwnXH2yHJICl7gObiAhKRba6jNdPzIHss/VYHSrH0DHj86
         QV+Do+yMh19ljbFbfDy/r/x6zoudEtMu86odypcBs/jO6MbhGaasmrxSHw5ypN7dYDRp
         J74+HaSDTeA9H+3RGAVIL7ITOiu4AsME0XSChL8MII/eQPm/EEF5bC9dUOsDh+wbUqGL
         5i2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273038; x=1797877838;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
        b=zrNRQnuKO4smNXou2YqJZySnE1xJpeM3nhI91eoowAaRDDiGZmA03HvUEsWLAo30zP
         e1oidbXRaR/DNhcMZORoFIqHoIaVRwf0+Uz4v/RA88KKuKDe8lQhIOItYAkHh6Twzkc+
         6/hTt+gn85pd9dk+rqH4aSMHSEcZkuE51do/qwgp1BmHMAMZOeSxmvkY5+5Spr16Tz2O
         hRIuTWKc5UadOuKv0ZgSgi1xmvY14GGQtZS1DFLhsfpLfq3rKs6gf4RmEakPT2dFNpIm
         QL4DLrA9uWDAPWc2IHVviuWLkP1IogxXfdwZrrfAStAzkNp8laWd30G5o7Mx5gAP2kUF
         yX0w==
X-Forwarded-Encrypted: i=1; AL+hErFClaRRZNv9R80OEjBXYOwtIRuTuvs75QJ4uEZksNb12ajCxWJ1aAHbBW8sck97ScEyxVyasSvv26JWSA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+9USXd0VXgQRP4N6dIM5/IxXcbV0to6yNXLK5L/VFdvtXqb92Q
	VGK7Y7G3ZkAKcWfHVJmMp0fIFtnl1qe6ak3D53HMZl0BRv/24KAdWA961uuCbCkRoRprsdeL0HJ
	eBwt188Tg3NvEJQ==
X-Received: from jaox8.prod.google.com ([2002:a05:6638:108:b0:621:cf09:7a23])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:160f:b0:71a:f5b7:e0ce with SMTP id 006d021491bc7-71c5fb50e0bmr7315532eaf.24.1797273038128;
 Mon, 14 Dec 2026 10:30:38 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:37 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-19-dmatlack@google.com>
Subject: [PATCH v2 18/18] selftests/liveupdate: pci: Test ACS with pci=config_acs
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_103040_207596_4DEC6B8C 
X-CRM114-Status: GOOD (  14.25  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a PCI Live Update test that configures different ACS controls in
each kernel with pci=config_acs=. The next kernel must keep the ACS
controls of the root port above the preserved endpoint, and apply its
own to the root port above the control endpoint, which the test checks
with pci_vmtest_expect_control_changes acs.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../testing/selftests/liveupdate/pci/acs.vmtest.sh | 14 ++++++++++++++
 .../selftests/liveupdate/pci/luo_pci_test.c        | 10 ++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/acs.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh b/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
new file mode 100644
index 000000000000..be11f49e18a1
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Configure different ACS controls in each kernel. The next kernel must adopt
+# the ACS controls of bridges above a preserved endpoint, and apply its own to
+# the root port above the control endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_root_port
+
+# Bits, from most to least significant: DT EC UF CR RR TB SV
+pci_vmtest_expect_control_changes acs
+TEST_CMDLINE_STAGE1="pci=config_acs=xx11101@pci:0:0"
+TEST_CMDLINE_STAGE2="pci=config_acs=xx00000@pci:0:0"
diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index 56cf7ac228e8..2aaccacb54f0 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -11,8 +11,8 @@
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
  *   -x <reg>[,...]   Optional. Registers that must change across the Live
- *                    Update on bridges above the control endpoint: "ari" for
- *                    ARI Forwarding Enable.
+ *                    Update on bridges above the control endpoint: "acs" for
+ *                    the ACS controls, "ari" for ARI Forwarding Enable.
  *   -m <bdf>         Optional. Device whose config space is written to mark
  *                    the phases of the test in a QEMU trace of config writes.
  *
@@ -592,6 +592,12 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("acs")) {
+				check(dev->acs, "%s: No ACS capability", dev->bdf);
+				check(!dev->acs || now.acs_ctrl != dev->acs_ctrl,
+				      "%s: ACS controls did not change (0x%04x)",
+				      dev->bdf, now.acs_ctrl);
+			}
 			if (dev->bridge && control_changes("ari")) {
 				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
 				check(!dev->pcie ||
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
