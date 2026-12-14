Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B14606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lbHjjHIo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UfQy9+nU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n9vbarjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=g39f/eYCUaFUqKWRVBjUeAW6LB/mSUE4MISto5tVFcI=; b=lbHjjHIolJCG8kpt1tkS2TSMBG
	1FApdxzIY+TG6/MBxW5Cs0mn0RLZ3I4YjG4ldPf0hG/jW7Zk59e/WVnQ630Jrh5eMNk3xaPcjvriZ
	9bpJAoaAyuDsMX9zRymUWRJ1uwwSXQ7ujtjUmSHtZ0RIJ7e5KpQYKB3qQSYAL4u88jW3rq9pib6Mj
	0p9pFypTrLN0PzZoRwrtMeD1fIrDWGeHEm8yREubgiKAWxI9/K7js/Ix2hRME9czoCcoej3UeD441
	4m9CqmeReOZ5MFheCrV5+O76+qAtikEgFMShO4fXOdc4B21oIhhOIa/szbqA78ptNCPZoX+wjLWE+
	yf4NS07g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAov-00000008XsE-42ru;
	Mon, 14 Dec 2026 18:30:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAor-00000008Xhz-1ufd
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 18:30:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=; b=UfQy9+nUd0Z7Qiwv6fWAgFbY9C
	SGngBXLIlmKfgPHCll/K9dfOVUm2sqsYAUXjq6Lngu8/mPbwqb14Q2g+Xi/eLA5XuIBrqoJVFNiC9
	Wwju4CxR56usASKnCadefsq5JWyGWHYWBAjkQsUGfDQKw//g07IzBs2wLSpn3Bmli/xf5ftAcrj1z
	Ct81jY8ZbT2QRF0YvJygxfxXQo/gQtTYUYPus5PLjXzY4T7E5DtT5St809iqF8ec5Umlcw6scbY88
	vtqiYvaPjLnobKgCHk2IqIg/ji4bKKpZKgiFgyGijyar/L97BFHkVmU1RZpZitk5HdSYbxzQ9zO8y
	G79Fi1gA==;
Received: from mail-oo1-f70.google.com ([209.85.161.70])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoo-00000004wfM-3JjP
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:40 +0000
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-702a3e438dbso2949196eaf.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273036; x=1797877836; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=n9vbarjP4pyZRQXMDB6pNzdy0YfGuC4BddRa3DuCtQ0lyAxrvfbncQzwZEw6A9DcBg
         J7gIOmuqFrQ5kZkYqj+OfFQZ/Y8QfTRJZSNDiRtxWugDJwWoH+JL/UFXbbd9ZSkcwAXB
         JHr5ys0s3aR7lCzVVfNIwG3+wr8g+1O0M2g3rML8EDdl5oXgq4JHT1HYyvT6VaQ/JNpu
         kkXZ0cGLDra2ORs24uqIcYiGIYtYS66ZQ/kv8jRoGuCUIatiuaU2+IbzJCu+kew6AUXt
         0MfNQRvPz2TsiGU49BuD1+ObuEv50onCmghG4v0l9joEK6pY2LKSUHa6mX4TUM6lMftB
         6joQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273036; x=1797877836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=CAhZIAtMFsDjGVc14wkBSc6X3pRbNBInRCVRwVCC+N6bVPTj88ZtITKswN3pkRCKbb
         2R82znYq2fVWJUoibTptfb3Pl/fwQTXJn3+4U5xGfekpURh60MX1uHq6dV2BtqdKD96N
         VNEuZ4RJP8m7zmpGe6Jam7frJXt7WLxGkd2rF6uQDQ/EA5qODDSfyMQm9Q1U7jxWY5U9
         jljMR2ezVHoO0Ps+ecuVnVFOFHQbFpZiznZBPjvBRuFA0j0Ql5gEXujKgAKgaWTAp1QF
         jrWyc9KJmC6ZiPi67+x6U5gxqohNjcvt9kO4CTb2cngoIen6ZbwcP9HMRpFGnjA2DTSw
         E7vg==
X-Forwarded-Encrypted: i=1; AL+hErG8ba4mc1Wq+sop6Z4b7e/QfPSN+/I6nf2h/TkWimjIXa9OcyEnXWbNE7g7wszoIVwrmecu595bKQhb+w==@lists.infradead.org
X-Gm-Message-State: APuU4Z9VT5kao8IHCJc1ujjW5FISoVcsseGbGNg0F0vAigz4YnRoQbjN
	zgooFfXhDYf37ZpxP5W+fHq0JQstlboE3X0aXo/FmWeSoXDSMAtGKuExoOUoMolCUlTsuSeFEAw
	db9cv7fjQHEIwFA==
X-Received: from ilbdx10-n1.prod.google.com ([2002:a05:6e02:420a:10b0:51e:1b8:eceb])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:205:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-71c5f9f1058mr6897630eaf.10.1797273035788;
 Mon, 14 Dec 2026 10:30:35 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:35 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-17-dmatlack@google.com>
Subject: [PATCH v2 16/18] selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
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
X-CRM114-CacheID: sfid-20261214_183038_683717_58A4C73A 
X-CRM114-Status: GOOD (  13.23  )
X-Spam-Score: -7.6 (-------)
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

Add a PCI Live Update test that boots the next kernel with
pci=hpbussize=16, which makes it reserve extra bus numbers below
hotplug bridges, such as QEMU's PCIe ports.

A next kernel that reassigns bus numbers with the same settings as the
first kernel may produce the same numbers again, which the checks in the
next kernel can't tell apart from keeping them. With hpbussize=16 the
reassigned numbers differ. The test uses the switch topology.

On x86, also pass pci=assign-busses so that the next kernel reassigns
bus numbers. The generic host bridge driver used on arm64 and riscv64
always does.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/hpbussize.vmtest.sh          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
new file mode 100644
index 000000000000..dc2af8247720
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to reserve extra bus numbers below hotplug bridges, which
+# would change the bus numbers of bridges above a preserved endpoint if they
+# were reassigned.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
+
+# The generic host bridge driver used on arm64 and riscv64 reassigns all bus
+# numbers, but x86 must be asked to.
+if [[ "$arch" == "x86" ]]; then
+	TEST_CMDLINE_STAGE2="pci=assign-busses,hpbussize=16"
+else
+	TEST_CMDLINE_STAGE2="pci=hpbussize=16"
+fi
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
