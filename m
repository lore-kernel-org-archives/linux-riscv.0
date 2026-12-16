Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB45606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhXnhoRZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eIyop4rD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=mF+ShxsNBqoorcP8G7f6dslsG1wWVzGoqz0cmIJKm1Q=; b=FhXnhoRZ3n01BDTh8MhHDhq2Yl
	RLJT7+c4afxZWhbnf+qpaDijds3Ad35ltd2gZGwuo6HCFw+1o2ym2/pHwEVXdhhfUdOrdWWoudc9K
	P4mV73SZfb7ftz7cAFELmLPKgjZJlqwM54eN/VHcKHxnLzmyM9I6yOPmGfzNeVqadsZgn+ttWtbVB
	MKQ9NVAh1L9M64Ipet2rTUotXbP1tyX+tJCc5PsPBWP5r2fJGJkG2/5DJdvtc2lYRgUgaICUpN132
	Qr00mBba+0yXhPeis4aYgZm/WT+DFI9+9salLp/Z9tDUUEEtdLDoapmPWBU6fPR++Sm5MFQ+Keru5
	wkjbYGFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdl-0000000CVvb-2FGK;
	Wed, 16 Dec 2026 05:33:25 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdH-0000000CVGb-1Lml
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:33:01 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-382af5cfc58so3770535eec.0
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399174; x=1798003974; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
        b=eIyop4rD1Em0VUo6eYqAq+s9CpF3FCCsqMRq4x/8MbhCN1ik74x6mRwgU2LKofExFB
         EBKUHcrZ8oZ0inPHBtc8hWwD6Np99pPFA1aA41tdVivKRlN9JALuuaZWqa+2zDz+MpQz
         45FBkSDT/gmPkIV2YcP5WoHH9RGBBa5XPNndcaB7tblo5VyIz763Wvu2dTPPEnKZw4MG
         8+pzNRvqYTpvZZpcwV7K+VFlpA6wMH9cCMoaotZD7H4UgKVe2eqR99tbArUqZ1Ah7X5s
         XQHlIr5ROY6okynoFsFJZmwcNcm2jElpACynUYXP/P64IaK/8cvTnhoUdxvjnzMI7pCb
         JM0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399174; x=1798003974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
        b=qL2Pv59hIuiza/NhoPz1X8037Zgt8NWQ7tjwTVl+98tQ5Qv/kPa29xZL+wR+/wE9dI
         T6orPOzZdBDHyDPDrzu7esazMvqtwJsm1g4KimIteX1cjC3JaknYEsLl7g0wKIAA6zA9
         cyvwvlxJSafFQ298HM6htGRMdumoMSD4+KWfwLL1fPpw8vVGJO38mgVZDT/uBwH8mvG4
         +HnBReodI8TbXnfXauQokWUSzoouJQKfnSRK3hQzR84YTLqJKKoLPc3JpK1Mt6q1myEe
         H/qk5AegMiemvqXusZtgaAWzKCzdYCGHUiGDHfoSGNFZC3yHByum1AY7m4Cvn3QwdK4C
         r3Tw==
X-Forwarded-Encrypted: i=1; AL+hErEzoFJCTL6Y96H0exNw0ncKkaYFQD68h5Xooal4dOKidDOMg147iJ475VMx5gooVtAtexFanRwIfEG7Vg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHirC7eZFNXVR/4STXR7Ahyqk9HMKNfKMXmuoeGwNojHiu11rXN
	7YcHkxAmBM8nKUEd4rl211He/fNQAtqycg4KsdYvndZCIEgvXRwOBx1PXePoiOldx+QH8kcWvKo
	pqdHjbOLbgA==
X-Received: from dyblf38.prod.google.com ([2002:a05:7301:a26:b0:38a:5ab5:64ed])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d96:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-38a546e49ffmr2218867eec.26.1797399173593; Tue, 15
 Dec 2026 21:32:53 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:21 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-10-irogers@google.com>
Subject: [RFC PATCH v5 09/16] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_213255_433177_00CBE594 
X-CRM114-Status: GOOD (  11.73  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
