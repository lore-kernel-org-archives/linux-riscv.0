Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F63606EE6C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=15od9JBG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P/+0aLAh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=gL7biSa50m+I183W4qEG8vUFDwattExl47pxByYEUzA=; b=15od9JBGSNRwA6fEIrJ6xw6L1I
	h6jAj+l8kT6e4qoMVxJDlfDG8GO++Va8dyUm5lI3RoCNi274x3htbkbGmt6JesmIF+mIO/TwV8/jm
	THtGLwB/NHLr0M3NF72LwJZ8fAhn1f6VoWS6lZ8bDQwjUj23WPw/qeeoa8FHq37QfvPeRNJEW/fE5
	AnvcsBDW96qhBuq04Fv9oYjhqCND8MZ6XjSxDnnYI1uE8GJx4tubn/m6bohKVv7AAyE2Uzx0CfXDC
	aljdmljgh93hzl7nXlUXpNzSNclPy1ElINHni1ve/oR01qNNtEqd89DHuCTQ1mu8rMl/xE5oNoI+j
	fglgiFzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAog-00000008XRd-2KCr;
	Mon, 14 Dec 2026 18:30:30 +0000
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAod-00000008XLh-0fvi
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:28 +0000
Received: by mail-oi1-x247.google.com with SMTP id 5614622812f47-4cc89e86e9eso5861824b6e.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273025; x=1797877825; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=P/+0aLAhcIEn6VFd4copo0UCiBHJcLdpGR9cUkHC4F3F+JuTvCm5mho3Y+glpG38N4
         mJHYuaFr+2MOl4sp/5evrN6sSTt0OvxqBFFzWOTPEqxb+4h6pOwrb/4zTVWj3Y+ZJQn5
         UkXc9lANroYoMSaPf0RO646rmc1Cve506oP06n+n+SIsBlriIiEppKT1QH3mM4u+SLN0
         9FiCFK15LIhvRztoc6TWG0ZP1HNOoXOZYYrm6eF4V9oZ0/rjCsX0o2DoMyS6wIcZnXNZ
         PG+AO1QqSHUrSPu1b6Ib207Dhew4QxTEsYoozjn//A/pWiFRTdXzRLIjHGgZctRDs9aV
         cSdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273025; x=1797877825;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=KXJnZAAvb4OeFxISCWiR3uLy8CA1qp2Tk1g4geAtt9xgaydRJKIqkHFaIbREcVIDhg
         iffQo6qYxuTvvavMdHE6dUSVbkPtbWRhOpoc0zdgn4sy0+JG1uTntr50gKGosKWC6Izh
         ufYwGpvynUl7M/bm6EZ+dBNmdewPwbXRm69sCkmjUuYea8hH0Ts1qC8ffI8IgMOeoXa6
         npbUpoZSrBmwXhqarIAk/FR2n9RLgcFljLcLYtbRI1p8naklBauir9wR8h7XbYMi1pfX
         A4xdA7yjkofTseY76+UcmYjARkI5ZZERQOzy8QzCL6cCJRIPlb/Z52FZZifnA29/rocX
         y/Og==
X-Forwarded-Encrypted: i=1; AL+hErHElJ4FlttdhThnE11EZIz/pg1kGEWbh+5x++tMzeQgp9MFnWVzeOoV6dcQ9W/ldLnPsuDX138lGd7tBw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/uLkjqQl1clPTDqeW3tkzi27lMkAJFTk6TwkkLhj6/G+aC4au3
	ETwGjPK14tOkOlUV3QP65Tig/6N08DJfJ4fOu6EXs1SVDZi+iaQuvIEivj7ZEMJmQ9VS5zM1mdT
	BkfHRxR1fDgQ4/A==
X-Received: from iofz11-n1.prod.google.com ([2002:a05:6602:850b:10b0:9ca:bcca:dd8b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr7025128eaf.63.1797273024978;
 Mon, 14 Dec 2026 10:30:24 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:26 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-8-dmatlack@google.com>
Subject: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in vmtest.sh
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
X-CRM114-CacheID: sfid-20261214_103027_254156_D53C7A6F 
X-CRM114-Status: GOOD (  11.17  )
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

Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
and places the listed modules at the root of both kernels' initrds,
where the test binary can load them.

The modules are built with MO= so that their build output goes into the
workspace rather than the source tree. The kernel's own modules are
built too, since external modules need Module.symvers.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 02c16b3ecf38..3d7be794be6e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -21,10 +21,13 @@ KEEP_WORKSPACE=0
 #   TEST_BINARY          Test binary to run, as named in the Makefile
 #                        (default: the test name)
 #   TEST_ARGS            Arguments for the test binary in both stages
+#   TEST_MODULES         Kernel modules to place at /<module>.ko in the
+#                        initrd, built from the Makefile's TEST_GEN_MODS_DIR
 #   TEST_QEMU_ARGS       Extra QEMU arguments
 #   TEST_TIMEOUT         Timeout for the QEMU run
 #   test_check()         Host-side check, run after the test passes in the VM
 TEST_ARGS=()
+TEST_MODULES=()
 TEST_QEMU_ARGS=()
 TEST_TIMEOUT="30s"
 
@@ -152,6 +155,11 @@ function build_kernel() {
 
 	$make_cmd "$kimage"
 	$make_cmd headers_install INSTALL_HDR_PATH="$headers_dir"
+
+	# External modules need Module.symvers
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd modules
+	fi
 }
 
 function mkinitrd() {
@@ -161,6 +169,8 @@ function mkinitrd() {
 	local output="$workspace_dir/build"
 	local init="$output/init"
 	local test_binary="$output/$TEST_BINARY"
+	local extra_files="$workspace_dir/cpio_list_extra"
+	local module ko
 
 	# Build the test binary and the init process, from scratch since the
 	# workspace may have been used for another architecture
@@ -169,6 +179,18 @@ function mkinitrd() {
 	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
 		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
+	# Build the test modules against the test kernel, and place the ones
+	# the test needs in both initrds
+	: > "$extra_files"
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd -C "$test_dir" KDIR="$build_dir" MO="$output/modules" gen_mods_dir
+	fi
+	for module in "${TEST_MODULES[@]}"; do
+		ko="$output/modules/$module.ko"
+		[ -f "$ko" ] || fail "Module $module was not built"
+		echo "file /$module.ko $ko 0644 0 0" >> "$extra_files"
+	done
+
 	# init passes these to the test binary in both stages
 	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"
 
@@ -181,6 +203,7 @@ file /init $init 0755 0 0
 file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list_inner"
 
 	# Generate inner_initrd.cpio
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list_inner" > "$workspace_dir/inner_initrd.cpio"
@@ -196,6 +219,7 @@ file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list"
 
 	# Generate the final initrd
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
