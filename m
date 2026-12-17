Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01896606A33B
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DOxLPQGY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d2x4JUEk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=C8r0K1mVTCo41abGoO+1uo8Nrewv3eKUOuR6OeMa6IY=; b=DOxLPQGYfhpaBkbbX7PUXgpAMj
	V8yrTbxxL4NZdoh7O+FPALDzV9aVrJaVCMo+vaemTs0CY0/z6J6UpU9GR5nRgq5/I6y4Ezd6KpAGQ
	/VSNeLss5xABDuurgN6i6SV/OvwjWBC5sOJFGwZLpublcDlnY63Fp47iWYYv46WYtVQxg0AFGmwcZ
	sYd6zDXtakmHUgBjNlQ4FUwb0nHiX6sb73NIRMyVWoAs3KYEquD+Q6y237g729DYFWlRZ7/EFC2zV
	luktK7X4+gpEVX6yjA1vSQeK/8nxuwRUDiRzNI1ar0mFfYhHWrqwkYUwJcyNcKv7aiG8cXIP4k+uD
	WSluqtOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kr-0000000FmPK-1KQ1;
	Thu, 17 Dec 2026 05:47:25 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kp-0000000FmLm-1UNh
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:24 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1128962eec.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486442; x=1798091242; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=d2x4JUEk9VqdEiBnU8n645W8sdoOCrhJbXnNdaVuGjQb++K9IdHHY0kxol8Ki1bA4v
         0RhXJDPKhL+b07Ht/Oe0+xWkHvw+PNPhK8dMszWJS14XDsmsbnhE1n/wwv9zs1lkgoET
         Iszj8tggAY9QTWqPPcA3ctyTGq5NoMxhVWANb6sAR/syB0doyADE3dNOPBCXP37yRDWI
         nfnv/oex1EFnlq16m+Zeipa7hVr5X0mWgogQge3aBqTclzsKVSyVBiBMyf6Pjsfhqequ
         p+OHaVmtiEuwjelyW1gTDcymPpBNWb67Be9avSFO3chp9NIbXWSFcz73MzJUkttrnwy0
         L50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486442; x=1798091242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=m8A7sc2A9bZjDdO1IeOzmlvNoLFbChVDmTDuVVgJQJx2GOoTH2dPLvq2w0PeTyh6RN
         6qfnUAHx1ZXVMtF0JN5u42lg8XWk132FknB258sHE+I0Xy97S66/EqJ7UxqRqSMlLpGQ
         sonhjHWvII8AYSS9T57Nxgy+oW0uMT1K3YXr7wlvkKpcdX4ApKk01bxEkr2GFJPBtKa0
         xhXwz04WXY5NVLdwL4Bsx2G9tkZVmtJXVBby4ekk1uQZTc6htLzLR3tZui+2goslnW1X
         KIYL7PKwjv6WWOdyliiOrdyPj3umhZW2uYvqRSVRJPKd6FAh9W8QtkFOKcZbQigpWq89
         7W9w==
X-Forwarded-Encrypted: i=1; AL+hErFL0mKgPIYdVk207w2OIbxOGwOkyY8hUymkM6Lie1DX92LVymtGn8jBXVyXxMZyWqMkTcL0IO1d8+Ch9g==@lists.infradead.org
X-Gm-Message-State: AB4q+uH0UQ6vgQV1RMmpTXu3ybliRjhczzRZ/vnHOFRWbSDu8inb765O
	oxEqI8klF61umd+sniH6yfl2Li7Cs+cnNPGmNlhDLDxqlqIh0Xqiq8F/FzzUM/ePkA6SzhuBpRT
	lA8n1nEr6ow==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a2c5:b0:38a:45de:f6d6
 with SMTP id 5a478bee46e88-38a725f2b25mr916684eec.19.1797486441743; Wed, 16
 Dec 2026 21:47:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:24 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-10-irogers@google.com>
Subject: [RFC PATCH v6 09/15] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_214723_410554_718ADA40 
X-CRM114-Status: GOOD (  10.63  )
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

_parse_objcopy_command() lists the value-less objcopy options so the
tokenizer does not consume the following positional argument as their
value. -g (--strip-debug) is missing, so for

  objcopy -g vdso.so.dbg vdso.so

vdso.so.dbg is taken as the value of -g and vdso.so is reported as the
input. CmdFile.get_dependencies() then drops vdso.so as a self-cycle,
silently omitting vdso.so.dbg and the vDSO sources from the SBOM.

The same already happens for arch/arc/lib/Makefile, which strips
libgcc.a with --strip-debug.

Add -g and --strip-debug to the flag options and cover both spellings in
the savedcmd parser tests. The s390 vDSO strip rule switches from -S to
-g in a following patch so that function symbols are kept in vdso.so.

Fixes: a1a248adf1b0 ("scripts/sbom: add command parsers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../savedcmd_parser/command_parser_registry.py         |  5 ++++-
 scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py   | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
index a48040b2c13c..82ca0f6d91f7 100644
--- a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
+++ b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
@@ -82,7 +82,10 @@ def _parse_compound_command(command: str) -> list[PathStr]:
 
 
 def _parse_objcopy_command(command: str) -> list[PathStr]:
-    command_parts = tokenize_single_command(command, flag_options=["-S", "-w"])
+    # Value-less options must be listed, otherwise the tokenizer consumes the
+    # following positional (the input file) as their value. -g/--strip-debug
+    # are used by e.g. the s390 vDSO strip rule.
+    command_parts = tokenize_single_command(command, flag_options=["-S", "-w", "-g", "--strip-debug"])
     positionals = [part.value for part in command_parts if isinstance(part, Positional)]
     # expect positionals to be ['objcopy', input_file] or ['objcopy', input_file, output_file]
     return [positionals[1]]
diff --git a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
index 93787a1cd156..1b0b4371209c 100644
--- a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
+++ b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
@@ -234,6 +234,16 @@ class TestSavedCmdParser(unittest.TestCase):
         expected = "vmlinux.unstripped"
         self._assert_parsing(cmd, expected)
 
+    def test_objcopy_strip_debug(self):
+        cmd = "objcopy -g arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
+    def test_objcopy_strip_debug_long(self):
+        cmd = "objcopy --strip-debug arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
     # strip command tests
     def test_strip(self):
         cmd = "strip --strip-debug -o drivers/firmware/efi/libstub/mem.stub.o drivers/firmware/efi/libstub/mem.o"
-- 
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
