Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F529606A32E
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n9oeyKSZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Vw0TeNNS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nb6zZEc4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=8J9IvcF4myiU9LfCjmGIc9zsJNCcmQTA+VNWdATlNOY=; b=n9oeyKSZ828SAUj2/9PYVmGPBF
	IA/YkNBLvioS5tz3Q43mDnA/tQ/4OFKTITFVqvplLl8Bu6EC+P9ZE9qW5GQ3h4QPRWvC2BbEygMMk
	tHahHBE//nijOoZDsrzTxsJtCRdapYjVxpkplYxZWb0WBV7V540WlLwPGt7pVC7MvkXv9fdy6MR8X
	imjNj0WWybRWBeYczR0qfocom4QLqEq/xVgg1WqUj0HVM3zqgQKMwWluhYmt7uFK+NxboZiXG/HZH
	JTZYf00zCix85A69xHv/lfaVzoZ8RSS5NXfb24vmGO5hMTa6IoZOaV+H+VjaPKUEn0wSuIdJGQ9CE
	n20Rh6NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAow-00000008Xsa-0vH5;
	Mon, 14 Dec 2026 18:30:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAos-00000008Xlk-45IL
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 18:30:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=; b=Vw0TeNNSN8HS5+XdCRqFrg1zj6
	NawvyRe/ZaoirD4S2KAL0dhzvFzNPEe9QkcQVkfcpimTQJRGFNFmrxrZrn8QHFsb7JsrRN8EUizHF
	HHn5MK37IMm/N/ksVl6nwpm74Y95OswCY2gOcmDaYr9DDhvjeXl32e/B2eBHrBewQ80ouTRi37e5G
	aBwwCrQdddX605gioN6sqwnj51qSXZzseHwMMln3IqG0tR1W/aV2hGT6rZwe5oXoxHENfoFURTirO
	1LDbDda/GBoggkRuTUvcXPszMiUqTYF8LHRhdYEdU97q/5GXl7FGzKXdSR3U4OqHmCstQVfg0DlHV
	VaV+GlGQ==;
Received: from mail-oo1-xc45.google.com ([2607:f8b0:4864:20::c45])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoq-00000004wfw-0Msa
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:41 +0000
Received: by mail-oo1-xc45.google.com with SMTP id 006d021491bc7-71ad7f06ab4so3594444eaf.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273037; x=1797877837; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
        b=nb6zZEc4YlAnnNdvCnUQcLOxWw2wf2moS9o0r/pQaq6aTLSG+2Zl7/iEDusFZWnnhF
         pjFqoPOc8puNjOqwkeuqdg1/TuYCwXRvOxsHYJFxG/Txb+8sUEfE1rLnIerOYmXM6U2p
         S/bDeMPJKK9bo0Vk7nK27vOp9pONT12K1g81uLPMXE/CsPVOjTznVcx9ZjnxNYfQTX0D
         MVO1PeRGjpsCP8gC3m833fHBfIK78Eg2plOeMjhC6MT2M8A93ldJUJbeFjZWHDk0B2/7
         Si3F5jYkADzuARmXvSJe2gZzOLw66MJXSH3sS7heKGIoD6kV9gAukAlrPXsQinpWPPhu
         6clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273037; x=1797877837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
        b=LDACmvo92KcZUPuWdItUVEsmSvqd8GdlW3btw4k4e5d1wz120kP2bf0Td6Jv9XytF9
         HwIy5NyB7lf+tkBditRTgGnZBonPC2wItFe0QyoCwpQdTxyUm+VvtqPqJ9KQ6QKZbOsN
         Dy+4AQaEDqFbh/MZBjjZ+87YzGpxmz9iaq5OcDj3zvVdFg8HLTMBjaeLsosC3xck86OB
         lZ9+acpYZ6OUJa+IowiUA3gEqtK/kI7/5GGPoshEXPZZmX5oN5qAlqTyJMP7QqWWTNzC
         L+wTCLBY5MIOb5nskbA4wKGJV+My5pLsAf1Cj21GmU8Gkkp/kryr97KFUH2AFFQTrYWa
         yswA==
X-Forwarded-Encrypted: i=1; AL+hErGbasgv/8q/YonyojMFNxD2gtrw06w62BoZ746J+IGwFue1U2EpOcS9mt7kpa+7jiv2LmtyCDU4LOCE8w==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Z8V1a8sCKi44iI3mWrtoJPLbZ6D/67gYToqLt3OF+s1FVDnf4
	yxDFzT31gDvWr3zVik7XM0HOZNfZeGrJozCYC8wZqo7pDuv30Okvvlohw9hidbdORQcX0MXw3/p
	g5U1igrMqWgH2WQ==
X-Received: from ioid3.prod.google.com ([2002:a05:6602:1843:b0:9c7:5697:9ad7])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:60f:b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71c623a62f2mr7243699eaf.46.1797273036993;
 Mon, 14 Dec 2026 10:30:36 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:36 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-18-dmatlack@google.com>
Subject: [PATCH v2 17/18] selftests/liveupdate: pci: Test ARI Forwarding with pci=noari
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
X-CRM114-CacheID: sfid-20261214_183039_984350_ABF34D72 
X-CRM114-Status: GOOD (  21.25  )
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

Add a PCI Live Update test that boots the first kernel with pci=noari,
so that it leaves ARI Forwarding disabled on the root ports. IGB
implements ARI, so the next kernel would normally enable ARI Forwarding
on the root ports above the IGB endpoints, but it must leave it alone
on the root port above the preserved endpoint.

Add a -x option to the test so that it can also check that the next
kernel does enable ARI Forwarding on the root port above the control
endpoint, i.e. that the root port above the preserved endpoint would
have changed too if the next kernel didn't adopt its setting. Test
definitions pass it with pci_vmtest_expect_control_changes().

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/luo_pci_test.c   | 34 ++++++++++++++++++-
 .../selftests/liveupdate/pci/noari.vmtest.sh  | 13 +++++++
 .../liveupdate/pci/pci_vmtest_lib.sh          |  7 ++++
 3 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/noari.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index acbc8b3ba816..56cf7ac228e8 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -10,6 +10,9 @@
  *   -p <path>        Endpoint to preserve.
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
+ *   -x <reg>[,...]   Optional. Registers that must change across the Live
+ *                    Update on bridges above the control endpoint: "ari" for
+ *                    ARI Forwarding Enable.
  *   -m <bdf>         Optional. Device whose config space is written to mark
  *                    the phases of the test in a QEMU trace of config writes.
  *
@@ -95,6 +98,7 @@ static int nr_before;
 static const char *opt_preserve = "";
 static const char *opt_control = "";
 static const char *opt_marker = "";
+static const char *opt_control_changes = "";
 
 /* strcspn(), which nolibc lacks. */
 static size_t span_until(const char *s, const char *reject)
@@ -112,7 +116,7 @@ static int parse_args(int argc, char *argv[])
 	int stage = 1;
 	int opt;
 
-	while ((opt = getopt(argc, argv, "s:p:c:m:")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:c:x:m:")) != -1) {
 		switch (opt) {
 		case 's':
 			stage = atoi(optarg);
@@ -123,6 +127,9 @@ static int parse_args(int argc, char *argv[])
 		case 'c':
 			opt_control = optarg;
 			break;
+		case 'x':
+			opt_control_changes = optarg;
+			break;
 		case 'm':
 			opt_marker = optarg;
 			break;
@@ -527,6 +534,24 @@ static uint16_t get_status(int fd, const char *bdf)
 
 static int nr_failures;
 
+/* Whether @reg is listed in -x. */
+static bool control_changes(const char *reg)
+{
+	const char *p = opt_control_changes;
+	size_t len;
+
+	while (*p) {
+		len = span_until(p, ",");
+		if (len == strlen(reg) && !strncmp(p, reg, len))
+			return true;
+		p += len;
+		if (*p == ',')
+			p++;
+	}
+
+	return false;
+}
+
 #define check(cond, fmt, ...) do {						\
 	if (!(cond)) {								\
 		ksft_print_msg("FAIL: " fmt "\n", ##__VA_ARGS__);		\
@@ -567,6 +592,13 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("ari")) {
+				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
+				check(!dev->pcie ||
+				      ((now.devctl2 ^ dev->devctl2) & PCI_EXP_DEVCTL2_ARI),
+				      "%s: ARI Forwarding Enable did not change (DEVCTL2 0x%04x)",
+				      dev->bdf, now.devctl2);
+			}
 			continue;
 		}
 
diff --git a/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
new file mode 100644
index 000000000000..e2ad9c8ff440
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Disable ARI in the first kernel only. IGB implements ARI, so the next kernel
+# enables ARI Forwarding on the root port above the control endpoint, but must
+# adopt it (i.e. leave it disabled) on the root port above the preserved
+# endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_root_port
+
+pci_vmtest_expect_control_changes ari
+TEST_CMDLINE_STAGE1="pci=noari"
diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index 923b5118438b..7c31f71fe045 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -82,6 +82,13 @@ function pci_vmtest_bind_control_endpoint() {
 	TEST_ARGS+=(-c "$1")
 }
 
+# pci_vmtest_expect_control_changes <reg>[,<reg>...]
+#   Check that <reg> changes across the Live Update on the bridges above the
+#   control endpoint. See -x in luo_pci_test.c for the registers.
+function pci_vmtest_expect_control_changes() {
+	TEST_ARGS+=(-x "$1")
+}
+
 # pci_vmtest_preserve_below_root_port
 #   Preserve an endpoint below a root port, next to a control endpoint below
 #   another root port.
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
