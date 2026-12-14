Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68CE606A6A9
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2J+yvsdn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PGbZRidi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qJkMNX0X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=iFlWhE9PK0Ff72Zw+CsmfXfqzy6x1/HMbJWYQH9u1M8=; b=2J+yvsdnJpuI65ak0Pw5ZnLjbi
	ml03upyqxFiQ65AvKIQVAt9+BbKJfj4ve3pKc8L0d59eMkMvWTamuPh+C3jg2emGapypJ+qVnG+Ux
	rbgz/8cVn8rAfTUmO8UJPkHOx+yK5ffng+cxB2fU6jfwtqJI4Z/mWVyNIldaydxc6FFuAbk/dBmXC
	y0EOwAUL7kXlD+W29vpByTDKzy7N3bO5rhWnpAYSQcdr+SU0yzr7amny959RwRnJCK8LreeOKC0q8
	xqb83svOIUJ7GhTKJeBI227PsGp2Bt1CeZxeJ5/40qT2FdV6SYgupcTDljtWSBa2OKfVwNBubwI7z
	LDIihCFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAor-00000008Xjn-2BXW;
	Mon, 14 Dec 2026 18:30:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoo-00000008XdH-39Ru
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 18:30:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=; b=PGbZRidirYvFN5kxaQAkuKBiUe
	Km4MUHnGZdf6lh9AgxuSkXYyDtjj/nOovyYL+/8LoMqyg9A++1Bb/GsMpdwAkzAmWadzME6S1fJfo
	G5y67ZbhETUyaexYhXJkGiMvnqSENGFuMfICDEKuAQurNwtXlD7wDt7cJ10wzrEx3ltIxINIKotPT
	Jgdooz2ShwkZFf7B4CWbLOtNgeTZfSZEwwB22Ma5tXPde+/8AWnbHAvJDWsMvIKuaiKcbslKHk+VH
	VfBHSWsLEIqjRKbdTBF/Or2VbLXjVVrU/QJhWjkXDltMo5uatwld9dejuJPzZLu0Ks+zJprwpvNOr
	7ASCjAXA==;
Received: from mail-ot1-x347.google.com ([2607:f8b0:4864:20::347])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAom-00000004wdj-139p
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:37 +0000
Received: by mail-ot1-x347.google.com with SMTP id 46e09a7af769-851f720d7afso2737230a34.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273034; x=1797877834; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
        b=qJkMNX0XG+BHotrkJzf76tqsQ124I2ezznT7z/F8qJFn4HrGlueN/bpK7+H1olxYA3
         XDsKfhKc+EOMibEe4AG/G2B9bvh0UWEN8wycX9VKO0JUGsFiTrE7FakMEFgJDVC6ir/r
         j4k+oJOCpDyeLxdZXGP7WBOFrWW0cMCvsMQyIvsFEjIQGbr9ehceB0gRUORzvQ6BM+2+
         nMbazWLC0/oCceXD2fx/45CdkpKJYgLoPH/zGxRSdqCOPfBzxoOzea9MZ8d/3g6tH4+Q
         EgrGPRrfrY/nhwlYBQRN3Ei8KqgcTnhL9SyPzqG3KxjLLAwjd916g3ijdkpeM1lG6U2t
         1ekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273034; x=1797877834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
        b=1aEIB8wN1Q2tbNT+gt6nKdeP8kgntQh1R/yM0IQGPPRtGArg82dksFN9YbSMItZPPC
         mptrmrSKhXMTrL4uHeQ5PBvTxpPzvNpj66cxmDbHDxAN6gkRJAy0FNBAamc0nn4R/37z
         99xOkdzuyYZhrn/5YsUXd0E9pj7BCgdmcz9s19RVHa4Dr+3fVJsg/LhEsoMIbOV5aAkI
         dg9LARoqfsJbLIre7BQjIlz+SSy7EPd9+c3Z6BXifp7/uJVy31ngQiFf/1nL+mNL3pje
         Y4E1Q0PDuSqg9eNnDnNvMG6c/URuohlOH1zhCuoaGJU3dQq151TY0GFbr0tgjTnUe/Pk
         r4eA==
X-Forwarded-Encrypted: i=1; AL+hErEj2hmCIjxUrF9vu5PvRCiMVkJTmFo92Fbk65sqIoICiITBi/Z4E5NagtSdkDo01l+i5utxnLjG+NlidA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8kVMadE/LgiBSlHx98kzhNGOJ+cm7CerRGfzI4uNKq0DwTc+2T
	Os/A7fBXsubEgUdglDKa35BJJ8di9XBbfUwf/nB7zQq610JE6vccKhOSxUN1RgXBkPpDm+F9LYJ
	gswTAu7Z1/0MDjg==
X-Received: from ilop12.prod.google.com ([2002:a05:6e02:144c:b0:524:772:9afe])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:198d:b0:71b:1c49:5f22 with SMTP id 006d021491bc7-71c623975a2mr6686383eaf.42.1797273033457;
 Mon, 14 Dec 2026 10:30:33 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:33 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-15-dmatlack@google.com>
Subject: [PATCH v2 14/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a switch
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
X-CRM114-CacheID: sfid-20261214_183036_195479_15A89E0A 
X-CRM114-Status: GOOD (  14.53  )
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

Add a PCI Live Update test that preserves an endpoint below a PCIe
switch, next to a control endpoint below another downstream port of the
same switch. The root port and the switch's upstream port are shared
between the preserved and the control endpoint, and so must be
preserved.

Add pci_vmtest_add_switch() to build switches, and
pci_vmtest_preserve_below_switch() to set up this test's topology, which
later tests reuse.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/pci_vmtest_lib.sh          | 29 +++++++++++++++++++
 .../selftests/liveupdate/pci/switch.vmtest.sh |  8 +++++
 2 files changed, 37 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/switch.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index ea373852d683..923b5118438b 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -47,6 +47,22 @@ function pci_vmtest_add_root_port() {
 	TEST_QEMU_ARGS+=(-device "pcie-root-port,id=$1,bus=pcie.0,addr=$2,chassis=$PCI_CHASSIS")
 }
 
+# pci_vmtest_add_switch <id> <bus> <downstream_id>...
+#   Add a switch below <bus>, with one downstream port per <downstream_id>. The
+#   downstream ports are devices 0, 1, ... on the switch's internal bus.
+function pci_vmtest_add_switch() {
+	local id=$1 bus=$2 i=0 dsp
+	shift 2
+
+	TEST_QEMU_ARGS+=(-device "x3130-upstream,id=$id,bus=$bus,addr=0")
+	for dsp in "$@"; do
+		PCI_CHASSIS=$((PCI_CHASSIS + 1))
+		TEST_QEMU_ARGS+=(-device
+			"xio3130-downstream,id=$dsp,bus=$id,addr=$i,chassis=$PCI_CHASSIS,slot=0")
+		i=$((i + 1))
+	done
+}
+
 # pci_vmtest_add_igb <id> <bus> [<addr>]
 #   Add an IGB endpoint at device <addr> (default 0) on <bus>.
 function pci_vmtest_add_igb() {
@@ -79,6 +95,19 @@ function pci_vmtest_preserve_below_root_port() {
 	pci_vmtest_bind_control_endpoint 0000:00:03.0/00.0
 }
 
+# pci_vmtest_preserve_below_switch
+#   Preserve an endpoint below a switch, next to a control endpoint below
+#   another downstream port of the same switch.
+function pci_vmtest_preserve_below_switch() {
+	pci_vmtest_add_root_port rp1 0x2
+	pci_vmtest_add_switch sw1 rp1 dsp1 dsp2
+	pci_vmtest_add_igb igb1 dsp1
+	pci_vmtest_add_igb igb2 dsp2
+
+	pci_vmtest_preserve_endpoint 0000:00:02.0/00.0/00.0/00.0
+	pci_vmtest_bind_control_endpoint 0000:00:02.0/00.0/01.0/00.0
+}
+
 function test_check() {
 	python3 "$test_dir/pci/check_cfg_trace.py" \
 		--serial "$workspace_dir/qemu.serial" --trace "$PCI_TRACE"
diff --git a/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
new file mode 100644
index 000000000000..9f070b0b2b31
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint below a switch, next to a control endpoint below another
+# downstream port of the same switch.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
