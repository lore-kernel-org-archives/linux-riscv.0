Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FAC60A6F61
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yaGsYFYV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aLp6GRgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kD8alzSY3YLiRaYCpWshv0nF6ao4cmBJQXSyQK5Pyw8=; b=yaGsYFYVr1U/Q7WU+6nSvimbpn
	yVoczoAqzt3tR0lExLRhfPeRhForgTgJwx/9parpkuoAJScDUsq5KrQZ0ks2cR0yeiVf73K193dEB
	hhIljBLYvAiyiNb2Ii9OZPQE+DXUtxOtfaLsig7JlZZ3ce4Z4ji9Zpjk3JK4DS1EOiNLJpMCV7g+l
	my9zc2MCTym49WSISiUcFgm/icdYnwePyIb6pv61pvFErt1vZNOH3lV7Ws2kbdjnsazExflayb6AF
	bMtBsY2fiWgD/JEUY/I9QdSu6YWi6kyA9RQJ0SloiieThdtQ+Nke+1yX6S7dyZ95bYfFY7fCvf5qq
	RrO0JZ+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoc-00000008XMP-4108;
	Mon, 14 Dec 2026 18:30:26 +0000
Received: from mail-ot1-x346.google.com ([2607:f8b0:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoZ-00000008XIP-1KWK
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:25 +0000
Received: by mail-ot1-x346.google.com with SMTP id 46e09a7af769-847e2926d94so5722774a34.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273021; x=1797877821; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=aLp6GRgdvAETZGGkDQVeI3fW2RdERGS4l4FNHEuFJw2mj8gmlQQQbth+v4JeNgWQOq
         EutV1qrOOEe28OCv8ImkvPF3w59G2zlb+tT2eY4ucOpy9fYWsQdw8+F4Ib+qe4OaOJLP
         1q2uGiALPbUfyluZzmbsH3HW9CAplwhBVEqHTU2gvU5JhSMMVZwjf+jixQJzP2M/cPbF
         aFEjoKa8aYpNo3Bl0chxMalnn7UzrgzRldLrJhmzbRY3grARowWU39OT8ua45G9OD/yO
         Efu9fbXswXffxPf1dAerlM0LyMQMvqfREG0GlsTqYLsNAZ+XeSQ8TuXPjKwV1Z3GJg/Y
         Wzxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273021; x=1797877821;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=rZjp0/2788CUK8edrl1MdsmhJ/Gw+eKbdA6+KgP20Ns7yHHAk0K6OO2pB0ux0T+KKQ
         DO6NZP5tI1i9FK1pUn+WWSWlICk05RTtaK8qyagb+eNL/VsN+4IfGSebJXwzwkaHq3pg
         aFb9Jwx7zqpiVhNqbH4FUPdAVbphwxqo/CJEMjz3Y8zPHOlLX5BKIcLQcL5lKNuQEgqu
         tJIe3748+iWoIJm1KElY+PsfQEhUpOEiXQoBnP1LadM5878VED1dmsw5whKyuUrf/s5A
         zP7O3A7JX5K92zj2DEzZVhxOf1PPtdxHhDHqApCf4ylMn8aj+517wp15lTJ3434KqSYd
         xTBQ==
X-Forwarded-Encrypted: i=1; AL+hErExOD/4DYoXajqZ2pGhXS9XihWjDgyevwzN54eW/apJlXm0HQWb6tIINNLedl9CACOO1ZlOnpCcn876aQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8c1Wm2AbKbVOjzkLH4SGJ/2IIuqWPhZlwVaTgctfa6z1ahc2XU
	vBQZGIK3arWJ+/Ang+KhwDJqDM8gIDP08kQ9BaXNYq9afxcW9HY5Ddimb0/fyCOlTyDnSFocwZq
	+mUseyPCCJTQUAg==
X-Received: from japv23.prod.google.com ([2002:a02:cbb7:0:b0:60b:77aa:12a3])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3084:b0:71a:cf47:2b68 with SMTP id 006d021491bc7-71c5fb50e51mr6688955eaf.20.1797273021396;
 Mon, 14 Dec 2026 10:30:21 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:23 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-5-dmatlack@google.com>
Subject: [PATCH v2 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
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
X-CRM114-CacheID: sfid-20261214_103023_362109_2EC8ED9C 
X-CRM114-Status: GOOD (  14.82  )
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

Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
the tests that run across kexec, and the init process that runs them in
vmtest.sh's VMs, as static binaries against nolibc.

vmtest.sh builds these binaries with its own compiler invocations
today, and this mode will let it use the Makefile instead. The
liveupdate test is not built in this mode since it uses the kselftest
harness, which requires libc. make clean removes the binaries of both
modes.

Build with -fno-stack-protector in this mode, since nolibc does not set
up the thread pointer that the stack protector reads its canary from.
With compilers that enable the stack protector by default, e.g. on
Ubuntu, the binaries would otherwise crash.

Fix two warnings in init.c that show up now that it is built with -Wall:
an unused variable, and status possibly being used uninitialized if
waitpid() fails.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
 tools/testing/selftests/liveupdate/init.c   |  4 ++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 31517a07f531..98982cd236a4 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+# With NOLIBC=1, build the tests that run across kexec, and the init process
+# that runs them, as static binaries against nolibc. vmtest.sh uses this to
+# build the initrds for its VMs.
+ifeq ($(NOLIBC),)
 TEST_GEN_PROGS += liveupdate
+else
+TEST_GEN_FILES += init
+endif
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
@@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
 include ../lib.mk
 include lib/libliveupdate.mk
 
+ifneq ($(NOLIBC),)
+CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
+# nolibc does not set up the thread pointer that the stack protector
+# reads its canary from.
+CFLAGS += -fno-stack-protector
+endif
 CFLAGS += $(KHDR_INCLUDES)
 CFLAGS += -Wall -O2 -Wno-unused-function
 CFLAGS += -MD
@@ -31,4 +44,7 @@ $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLI
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
+# Clean up the binaries of both modes regardless of NOLIBC.
+EXTRA_CLEAN += $(OUTPUT)/liveupdate $(OUTPUT)/liveupdate.o $(OUTPUT)/liveupdate.d
+EXTRA_CLEAN += $(OUTPUT)/init $(OUTPUT)/init.d
 EXTRA_CLEAN += $(TEST_DEP_FILES)
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..824c9da2facf 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -115,7 +115,8 @@ static int run_test(int stage)
 		_exit(1);
 	}
 
-	waitpid(pid, &status, 0);
+	if (waitpid(pid, &status, 0) < 0)
+		return -1;
 
 	return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 0 : -1;
 }
@@ -144,7 +145,6 @@ static int get_current_stage(void)
 int main(int argc, char *argv[])
 {
 	int current_stage;
-	int err;
 
 	if (mount_filesystems())
 		goto err_reboot;
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
