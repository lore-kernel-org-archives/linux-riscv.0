Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB32606A6B4
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ahQwiJ21;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDhrq+v5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=zoJOhLx148LsdxlDDHZRAPsKPLJ5XZ/91Ai61TJ1Ga8=; b=ahQwiJ21e+1OrLk85covYUVxtl
	WLJ0VuOZyTIIAiQwrVca+blQNz93x+Kkf+p82Nbpz/D/sJA55354nF9gpIxk0RnEBP8vju9alX78N
	52zwNFn92J4QjOT3ae15fS0A8P4qYLAxnLG7VighhdZ0iNLXSzx1QeLiG3Z6xpK3TdJ5g6/TKn3wG
	rIUQWNKyj4aeN1yQeP8dgctVcACid7s6mR45xaeU672zh8YR4UuZpFI+M+Flp6sCrjlfu2IRCPGxG
	8WQcL3H9acF0DTjSOkhq7MWeuFEiuDnUJ1cxAzHU1Ov7QFJiXp36UznPLZm45YV1/YetSgODq/EmN
	ayY+xtNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAod-00000008XMT-0Mlg;
	Mon, 14 Dec 2026 18:30:27 +0000
Received: from mail-oa1-x45.google.com ([2001:4860:4864:20::45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAob-00000008XJM-02VZ
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:26 +0000
Received: by mail-oa1-x45.google.com with SMTP id 586e51a60fabf-4aaa152fbecso3742618fac.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273023; x=1797877823; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
        b=LDhrq+v5D6I2XxPoua1OFci/a5Q9oLem4VVete2754eurvFryB6ewmS72xU9zCuL8k
         jaLhnWL97JK8DarRPL8ZcfeQ9NdSlDhHXZcUCPcS8n7EQmQn4sCZQzAHecUuaAN1H+Zp
         0cOtOtD7LgCSBWybE+ulkCy4zVOQuE9yoBdjsZSrWiKSVASvjUi0g6ObD9KjjABe5p6U
         bAtJNxJXeIBy2qlIQHD19ralwiLsIXIe7wkMWWuwc9TeYmWI5rGuqJjHYzwWR4ChkG6a
         JQ4cR0yNbnHBz/ejtKrUey48k6GcZlObr0Of59dtoR5VAkhBiih8Vf1pIZhRHHg1QDLJ
         MdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273023; x=1797877823;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
        b=CSfNsqFAbAXZNlWersLVOWAhCNUaXmGgqySoMH8209CxKNVYwgGB3h6nTEyRFykv0f
         gsuuNKs5qjFbNZfprZGwBZ9gPbVnXTKHhSnrCiILkIPmu67QdE1R3IlnRpf2inn+SOAc
         0m0QhxqIciRHLCQtG7epzki3oAz1koKK//ES3MyVP7deX2VFbX4GDp0IZwUgv/zQBZA4
         uRDDK8gA2FMMVNyB0IMZNOVZGD79aMF49MXK6GMFlEJ5bX7tVHyrTaMCD+i61zQ9yH9f
         CgRv9FVHqnxX0LCSxIqIuMjKmtWG53IjvyU4IP/fCWzAS10OMXlk8NwKYZVk58SjNGFo
         xSWw==
X-Forwarded-Encrypted: i=1; AL+hErGhStoKYx7WIAIGUCqVCvKSiwToN8bR+o3+a1Ad3Zr8LvNWbRiIxiB2lc8Ie3ncFTH6RBMmcN32ifRbMA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/+EP+da+Xwhj2raBqR4pXg6GYy9gjRKSO4iiEjjEo83CFwkCxp
	ouWQRXWisbSG99ieOfIAvdpezgPji9VOL7hwranzPHJUfVYegnMZa8gt2i//GadpzjZYndey/9C
	xhNF8d9g0ys30oA==
X-Received: from ilbdw17-n2.prod.google.com ([2002:a05:6e02:4111:20b0:54e:a7dd:848b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c89:b0:71a:de26:e950 with SMTP id 006d021491bc7-71c623628a1mr7146273eaf.14.1797273022540;
 Mon, 14 Dec 2026 10:30:22 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:24 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-6-dmatlack@google.com>
Subject: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's binaries
 with the Makefile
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
X-CRM114-CacheID: sfid-20261214_103025_065415_0690D2CF 
X-CRM114-Status: GOOD (  10.28  )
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

Build the test binary and the init process for vmtest.sh's initrds with
the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
separate compiler invocations in vmtest.sh. The build output goes into
the workspace, and is removed first, since a workspace given with -w may
be reused for another architecture.

This leaves a single description of how the tests are built, so that
any kexec test added to the Makefile can also be run with vmtest.sh,
including tests built from multiple source files. init is now built
with the Makefile's CFLAGS rather than stripped and optimized for size,
which doesn't matter for the initrd.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 36 +++++++++-----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 6cbee44cd27e..8d465f969f8b 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -139,29 +139,25 @@ function mkinitrd() {
 	local build_dir=$1
 	local kernel_path=$2
 	local test_name=$3
-
-	# Compile the test binary and the init process
-	"$CROSS_COMPILE"gcc -static -O2 -nostdinc -nostdlib \
-		-I "$headers_dir/include" \
-		-I "$kernel_dir/tools/include/nolibc" \
-		-I "$test_dir/lib/include" \
-		-o "$workspace_dir/test_binary" \
-		"$test_dir/$test_name.c" "$test_dir/lib/lu_utils.c"
-
-	"$CROSS_COMPILE"gcc -s -static -Os -nostdinc -nostdlib		\
-			-fno-asynchronous-unwind-tables -fno-ident	\
-			-fno-stack-protector				\
-			-I "$headers_dir/include"			\
-			-I "$kernel_dir/tools/include/nolibc"		\
-			-o "$workspace_dir/init" "$test_dir/init.c"
+	local make_cmd=$4
+	local output="$workspace_dir/build"
+	local init="$output/init"
+	local test_binary="$output/$test_name"
+
+	# Build the test binary and the init process, from scratch since the
+	# workspace may have been used for another architecture
+	rm -rf "$output"
+	mkdir -p "$output"
+	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
+		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
-file /init $workspace_dir/init 0755 0 0
-file /test_binary $workspace_dir/test_binary 0755 0 0
+file /init $init 0755 0 0
+file /test_binary $test_binary 0755 0 0
 EOF
 
 	# Generate inner_initrd.cpio
@@ -172,9 +168,9 @@ dir /dev 0755 0 0
 dir /proc 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
-file /init $workspace_dir/init 0755 0 0
+file /init $init 0755 0 0
 file /kernel $kernel_path 0644 0 0
-file /test_binary $workspace_dir/test_binary 0755 0 0
+file /test_binary $test_binary 0755 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
 
@@ -268,7 +264,7 @@ function main() {
 	build_kernel "$build_dir" "$make_cmd_build" "$KERNEL_IMAGE" "$target"
 
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
-	mkinitrd "$build_dir" "$final_kernel" "$test_name"
+	mkinitrd "$build_dir" "$final_kernel" "$test_name" "$make_cmd"
 
 	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
 	ktap_test_pass "$test_name succeeded"
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
