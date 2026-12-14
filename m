Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A42606A32F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rXiLDQK3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZxgL341e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=VyLgyENQNtCqtYK509cY6o0d2GdamsoWKGHGT1RMGik=; b=rXiLDQK3JfFw+iH/a4u/CsvGmO
	KZoNZOynxHV8BhD1bcN1D3rBBdkrhiZMIYUI4//PxhgxZSLO4yJN+jbrVFo8oSsOhsxiwbUFcNc4l
	NMMOuwWB5jwjVwzwz8PY0+gLTNx+gkGzmslnHWHS1+VdljU8HOgKmYJwccgM0fDk2XAWjeRTibuYD
	m5u/RkrDGa8Y4+6szhFvB9Slt4nbLIDYsom8cv+2En73mJuKDd4TpmiDangfXroSknUgUxC/LzfRh
	5WvarOhehkL4ZmssFlNL1K6Mz+PWrKlK/WX+tc7KtygOmwOcKb74ox7C8QOv9IABu6J+9pMV9ixJq
	M+SfzOkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoq-00000008Xh8-1Grp;
	Mon, 14 Dec 2026 18:30:40 +0000
Received: from mail-oo1-xc46.google.com ([2607:f8b0:4864:20::c46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAok-00000008XW9-0ZZB
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:37 +0000
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-7150e6da54bso4238572eaf.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273032; x=1797877832; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=ZxgL341e22/2OpU802VTzu/5dKz64qoNgjMVGst+o9192s78tt2+Tt7uneFjQtMje4
         TRa05ih9REujB14drOWPDKF0zawGvKr2qrD3rUPWs5gPlpjBT6wkn1HYnDbD8EXdJMwJ
         45QGbzPqueA2A6XyeJh1M8pJFPgnylZLrm43zWr/K+09lcgHzQz5RqhJHPXC+6Npr+tc
         +f7v7Yi8ke8DlNgbMOUSVhb0S8+rySnz1AJJpwoAR2FSDBQizESu4fPifx088GCdztcx
         S/DIVU/Pz7Vg4kkJnDY6lp4INulMaI1VSOC5zLWIqkhZIfJbHWU6dWwKMJMulTlkFA0p
         mPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273032; x=1797877832;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=QJiLOUiyv/VLWE3DPwoL9C5XquIWr6p+gfMby0yXtWmegl86UwCKrOyQGpy+qTVOiz
         UrgO9KBnftRJXAIsiaMvCmAE4KkFb19jDcSK14Rzc0G5BJ6i3AnBseneZQ54rg4gnfdI
         oyT+0f1fAqoMs4eFP7dIT0WUXcQo+KfjLGxPzUjyg7jOmDGl8s9K/ZmS3M+5MZ4/waAT
         yAVH9AsHbIj3yfIMNKxMnpv1W1HQcKcVRvGr/gkzwZSMoMqkD9VyK/wksZW/YHPPXWFp
         Wj9Yqe+6hNr2GGpXQXRuXwbaQR6ksTfTm4kj2afRC8joHTOaGATYTkt6LqnbE7aG2ErR
         A/tg==
X-Forwarded-Encrypted: i=1; AL+hErEmLQ4K9ykdSiNpQ7718a4v57/5+e0vgM2OevxLO8ACxN7MHllF9eJGidOLCOMnIgAA54R65TvnXamSew==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bHLcXRGB37nrD7x85M4pwZyCkSbarQ/oLw/c1kktL3bySJHCX
	KPTHtVqZaTGJSB+gvK0xf9fOJD36+ubOefRvblKeQGrr1LYfrbb69rNjpkmh1Rts1Zt+cOCiwJw
	h8mTNpt2+a7lJNA==
X-Received: from jaav5-n2.prod.google.com ([2002:a05:6639:1c5:20b0:622:97d:f535])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr6095754eaf.55.1797273032232;
 Mon, 14 Dec 2026 10:30:32 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:32 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-14-dmatlack@google.com>
Subject: [PATCH v2 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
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
X-CRM114-CacheID: sfid-20261214_103034_200857_22FB757D 
X-CRM114-Status: GOOD (  11.35  )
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

Add a PCI Live Update test that preserves an endpoint on the root bus,
i.e. with no bridges above it, next to a control endpoint on the root
bus.

QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
the same bus as the IGB itself, so the two endpoints are placed at
devices 2 and 4 to keep their VFs' routing IDs from overlapping.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..ed6e3ff14b5c
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint on the root bus, i.e. with no bridges above it.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+# QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on the same
+# bus, i.e. devices 18-19 for the IGB at device 2 and 20-21 for device 4.
+pci_vmtest_add_igb igb1 pcie.0 0x2
+pci_vmtest_add_igb igb2 pcie.0 0x4
+
+pci_vmtest_preserve_endpoint 0000:00:02.0
+pci_vmtest_bind_control_endpoint 0000:00:04.0
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
