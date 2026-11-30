Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FCF606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 15:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1gDcMi4E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	In-Reply-To:Date:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	References:List-Unsubscribe-Post:List-Owner;
	bh=4VRUj/fCKXDZxlUrrokFWnK1ouB4JpUdyzWzjuDfToE=; b=1gDcMi4EMrmCDmBXmTKu1QIGEX
	8p2xwkJf0CKl94FR0gDXGxSuxORE3+9AMMdPRc5ALAKVkn3GnN7ErCnI5hTdCUKihE9S3TmShOn/j
	fYLI/CanYubB/hKi7nG1uPQnPre7/QewExPMKcHUHSOfk+6m6Os2eXR8T1vRqhOng2vVYwYS7JGHn
	D/5j2BJnWiY830bHgIrGgZj/WuCBd4eZrE+ZmSRjrKjxcfzpngREenZCihfuYTKXeUF0rRzQIatUQ
	vh+P6tmybgKewv8dtdZ+jPGlDPzI+bWgMbusW4qct6IOV6bNs1Mk5vYA62WxTIZpbgKc/sdS1Ik7b
	c9SJOwMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3GV-0000000522u-0sX8;
	Mon, 30 Nov 2026 15:26:03 +0000
Received: from mail-oi1-f197.google.com ([209.85.167.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3GR-00000005227-0rxX
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 15:26:01 +0000
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-574ae6cc614so9103034b6e.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 07:25:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052358; x=1796657158;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d6w8CiJ0mk3BsaNeuCmoWgTzyYSmplJ/b6KODG6TB+U=;
        b=KXw7LsMPK6qAEzCBLjb13hkLzPO24/K1HA5gCjPDj+XJQPWYuyLSCDL1j6pR+mIlyI
         s6p76VCXLoTz9k+TMk4OsFKrWP1ewL93zz6jeN5snSuPr9jRaMlHgnaS3lGsvTarp34u
         aceWgGdgzGEWTAfdureBVkhR6SolFf8zYX/sHReDZeIaiZ/ueDbqIQ28qBPLGT1EODyn
         5k6JWUZXbsPdkoeiXPPIDEcCG3pOu0/z+2J6jWpqO0saKY7v40AsfI5eRbffgdW3jDvC
         DGXsBoB0l40tCjaD7lUgN4FSiTUkSYua2eJuDJFeASw6EI9t7uF4tyWrH6eVLIYnNARq
         dhvQ==
X-Forwarded-Encrypted: i=1; AL+hErGLgC1DPg4VBcTd1w4fiJjiYcWGjeBaHkL9d26iWh6CUO93oE72Lrg53C2T0p2VCck88R/u4m0uFFlySA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8sAmbsdcJYhxwdLeX61vC8dM7vgrXTzMGJ4G+oeon9IA+u9kQ7
	MO8IR3teijQFUu7Ha5RTVYVj6+3nhzbXGM5adz/eB/KCpOLc3+O6+bXpzTBcIkQLmuEuKYx/Fb0
	BmVnb5tMBsaPI7onIepF/WllEe/ZF6nDB7sxPvMCx6x3hTsPXclfIMCKHuCg=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:179b:b0:495:ca1b:7865 with SMTP id
 5614622812f47-5797bb9e23cmr27556406b6e.11.1796052357952; Mon, 30 Nov 2026
 07:25:57 -0800 (PST)
Date: Mon, 30 Nov 2026 07:25:57 -0800
In-Reply-To: <20261125061523.1540234-1-irogers@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d9585.3ba11d86.1c9c77.0011.GAE@google.com>
Subject: [syzbot ci] Re: unwind: Minimal DWARF CFI unwinding for user and
 kernel space
From: syzbot ci <syzbot+ci03d055af6dd4e81e@syzkaller.appspotmail.com>
To: acme@kernel.org, alex@ghiti.fr, andrii@kernel.org, aou@eecs.berkeley.edu, 
	ardb@kernel.org, ast@kernel.org, bp@alien8.de, bpf@vger.kernel.org, 
	catalin.marinas@arm.com, daniel@iogearbox.net, dave.hansen@linux.intel.com, 
	dylanbhatch@google.com, indu.bhagat@oracle.com, irogers@google.com, 
	jpoimboe@kernel.org, jremus@linux.ibm.com, kvmarm@lists.linux.dev, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-efi@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-trace-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	mark.rutland@arm.com, maz@kernel.org, mhiramat@kernel.org, mingo@redhat.com, 
	namhyung@kernel.org, nathan@kernel.org, nsc@kernel.org, ojeda@kernel.org, 
	oupton@kernel.org, palmer@dabbelt.com, peterz@infradead.org, pjw@kernel.org, 
	rostedt@goodmis.org, rust-for-linux@vger.kernel.org, shuah@kernel.org, 
	tglx@kernel.org, will@kernel.org, wnliu@google.com, x86@kernel.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_072559_321119_0FCF3AAC 
X-CRM114-Status: UNSURE (   6.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot ci has tested the following series

[v2] unwind: Minimal DWARF CFI unwinding for user and kernel space
https://lore.kernel.org/all/20261125061523.1540234-1-irogers@google.com
* [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
* [RFC PATCH v2 02/30] unwind: Add KUnit tests for Minimal DWARF CFI interpreter
* [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI user-space unwinding
* [RFC PATCH v2 04/30] x86: unwind_user: Support Minimal DWARF CFI user unwinding
* [RFC PATCH v2 05/30] scripts: Add min_eh_frame build-time .eh_frame minifier
* [RFC PATCH v2 06/30] kbuild: Wire up CONFIG_UNWINDER_DWARF_CFI_MINIFY object pass
* [RFC PATCH v2 07/30] objtool/ibt: Ignore .eh_frame relocations during ENDBR validation
* [RFC PATCH v2 08/30] vmlinux.lds.h: Allow architectures to emit custom RO_DATA sections
* [RFC PATCH v2 09/30] efi/libstub: Disable unwind tables in x86 and RISC-V EFI stubs
* [RFC PATCH v2 10/30] tracing: Skip internal ftrace frames under CONFIG_UNWINDER_DWARF_CFI
* [RFC PATCH v2 11/30] x86: Add DWARF CFI annotations to entry, ftrace, frame, and rethook
* [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 13/30] lib/Kconfig.debug: Allow LATENCYTOP and fault-injection filter with DWARF CFI
* [RFC PATCH v2 14/30] arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
* [RFC PATCH v2 15/30] arm64: Add DWARF CFI annotations to entry, ftrace, EFI, BPF, and KASAN
* [RFC PATCH v2 16/30] arm64/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 17/30] riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
* [RFC PATCH v2 18/30] riscv: Add DWARF CFI annotations to entry, ftrace, rethook, and BPF JIT
* [RFC PATCH v2 19/30] riscv/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 20/30] selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test
* [RFC PATCH v2 21/30] scripts: Add eh_frame_min.py .eh_frame coverage and size analyzer
* [RFC PATCH v2 22/30] tools headers: Add linux/kmsan-checks.h copy from the kernel sources
* [RFC PATCH v2 23/30] tools headers: Add linux/nospec.h copy from the kernel sources
* [RFC PATCH v2 24/30] tools headers: Add linux/unwind_dwarf_cfi.h copy from the kernel sources
* [RFC PATCH v2 25/30] tools include: Add linux/uaccess.h stub for userspace tools
* [RFC PATCH v2 26/30] tools/unwind: Add standalone libLLVM Minimal DWARF CFI verifier
* [RFC PATCH v2 27/30] tools/unwind: Add multi-arch symbolic instruction lifters for verify_cfi
* [RFC PATCH v2 28/30] tools/unwind: Add CFG instruction abstract execution oracle to verify_cfi
* [RFC PATCH v2 29/30] tools/unwind: Add x86-64 ORC cross-check oracle to verify_cfi
* [RFC PATCH v2 30/30] MAINTAINERS: Add DWARF CFI stack unwinding entry

and found the following issue:
BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinstr

Full report is available here:
https://ci.syzbot.org/series/21f90faa-adfc-458d-898d-a34f6ecd4fbe

***

BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinstr

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/67a74083-5801-4aec-a6a2-681c945a93bd/config

check_preemption_disabled: 878 callbacks suppressed
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pud_alloc+0x3a/0x460
 handle_mm_fault+0x203b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pud_alloc+0x3a/0x460
 handle_mm_fault+0x203b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pmd_alloc+0x3a/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pmd_alloc+0x3a/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __pmd_alloc+0xc1/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __pmd_alloc+0xc1/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0xbe/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0xbe/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0x109/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0x109/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
