Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81EC606A32C
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 02:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nt8e52AE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=dLYmIyNg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cbDJIaKY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=4kqGkebTNs9WRt9E/ZhT4nX6ZThuGElCV2UZX5n0IM8=; b=nt8e52AEEeCCtYb5cL0HHRiSi+
	UxHowWEYPqwzr1p/znMTh/b6G45yec+l90g2aOHQV3HtkhyJQTCfU0CdnvZdZHb2/9ZVI83/ClpCp
	b7Jd2d6AYOORvAVXi+hf3EpR0/ALwoXIql9gqjTBsWFiLKMFWnjd3udZeXY3lzKbTdcWaa53MCqej
	DR6CxxHV0v9OkTxjlQZ2NeQBa3/b9kVIHTWefxbef+g4JJgS7ND05RVWYbVyZPm7la1AqLzyDjaFQ
	MDfHzol1CAXnxhuOUEjlNF+KcHQTwSRMZ7KM/q2hGlorOCtmUG7RSbj+SijCcM3G05rwk2ZulBlUv
	o0HZH9Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaFy-00000009yhY-3gCs;
	Wed, 02 Dec 2026 02:39:42 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaFx-00000009yde-0sW2
	for linux-riscv@bombadil.infradead.org;
	Wed, 02 Dec 2026 02:39:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=; b=dLYmIyNg5Awh4gh6I5IC4Wmhyf
	9ybykHoZ1BmETwYjcB6xRHlxZLo0mvcTFpEu6Gt5aibpw/BSyhqu/zi7/g6/0iW2kceSYpq2SMVDg
	DMLAAOQsLCaLltvKTjaa89swzP+muW1ncV83oR0/csy6v6QNvVYsGMqJAkKxe18nczatZSfvaKbEf
	YvFzZa9xAlAUocMtI7GEy8ZMBn4nharbJwE3zRsZmv8ABpseUNptLwV5sCIZtP1DItwb3arQlg44D
	8Ue6Dx0oV/ZYM6PD3qnBHnPN4Z67wbWnipmtQiQp8hnFdOCVGSxnOtWCKL63PwwwT+u7iIpJA0Wuo
	GoDGwiBQ==;
Received: from mail-pf1-x445.google.com ([2607:f8b0:4864:20::445])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaFt-00000000XJE-3HN3
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 02:39:40 +0000
Received: by mail-pf1-x445.google.com with SMTP id d2e1a72fcca58-89e05d31e54so8897893b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 18:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179175; x=1796783975; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
        b=cbDJIaKY38Qn+gKshkempwVUWCF3MR4OnJC1uJanY15tqdjzYLVm85x7AfaZ56PM8X
         98tEGAd7aRP8AGqbjdoisZi6IgtbrvWY80/W739ZWS5BMrFTGGgWGEM4AW8n5k46ZQNO
         uSjjxasmi2MVkb8jvJkfu9gyd1CPGVVn9Kqq5cugeEB2pggym5vq7IgVl6Q5GKc+78BI
         gkSvptj/szQ3aGXuBGxfwBLqWxVD5jxptkNuPKXkOFR7Q1+nrpbERtJy8Wg6FRlhduQ0
         uthhVL/jC0gf5bRI+19nvVHPWtmGTcHWLvDLYi5spkrux/48UMclfkhor0q9KHJ0FrtU
         5nVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179175; x=1796783975;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
        b=NuXn0A/S1Iu6F6YTj1HgsZIHWvhGQY3/pmImxgFXEW/1M0j7EKQG8lDFs4WaYZD5pQ
         maQYTbPoGWT0pXdXDW33cFTxayTPe2jGKBRgoHdWvdf1yucz1C+iWp+T+XM6h4ZMqTKV
         /pJ8J6uLJ7jxnz9XO/8n1kNNv7ROZ13qMFcBiwgfZWbmA/LYuyJecBv5EgXcMCB3JIxg
         2DfFvk7j2rGPQ7L/aW+ltkcImHl+zD0VpLiZBD5bxtbY1rxQeAY8DNtktpViqKXDYaEk
         YDt0PCN68yeTkvq0KFGyTWsw34X9HRU37dLnq3OmbbPtYYmgH6/ZpET21rASYVO1OJfS
         itfg==
X-Forwarded-Encrypted: i=1; AL+hErEhawucXcbXchi9Sg+leuFIw006nM762+QaTCZOxF90ZFW+MS8ygQNarBTgPhizivcbdw8TVcZ4bNtFZw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Z127Lc2BiF/txqwzZCc2JTyQpnBuGNCS3BtfxjKgDz2iKSE6C
	qVX4B5AA6mnj7+Ec2CDe8rbP6ExACuCM2luE7sGHxp5VJsPZMR/HXpMQKJDt5RqiuaoL17Nr5w6
	XdBNLyCEryu7HXvp4CKux9Q==
X-Received: from pfgs41.prod.google.com ([2002:a05:6a00:17a9:b0:888:e7c7:5580])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:32a0:b0:3e2:90da:9594 with SMTP id adf61e73a8af0-4014a37929emr39892245637.9.1796179174354;
 Tue, 01 Dec 2026 18:39:34 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:13 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-7-jthoughton@google.com>
Subject: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing helpers
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023937_952475_AC320056 
X-CRM114-Status: GOOD (  20.63  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF tracing programs run in whatever context the function, tracepoint
or event they are attached to happens to run in, including kernel
threads and tasks that have already gone through exit_mm(). There is no
user memory to access there, so the helpers that access the current
task's user memory without faulting should simply fail:
bpf_probe_read_user{,_str}(), bpf_probe_write_user(),
bpf_probe_read_user{,_str}_dynptr(), and the user string arguments
("%s" or "%pus") of the bpf_bprintf_prepare() users, e.g.
bpf_trace_printk() and bpf_snprintf().

They currently call the user nofault helpers regardless. Without an mm,
those don't reliably fail: the user half of the address space belongs
to whatever mm happens to be lazily loaded, if any, so the program may
read another task's memory. (On x86, copy_from_user_nofault() already
refuses this, as nmi_uaccess_okay() returns false when current->mm is
not the loaded mm, but strncpy_from_user_nofault() doesn't.)

Check for a NULL current->mm in these helpers, and fail as if the access
had faulted. bpf_probe_write_user() already refuses to run in kernel
threads and exiting tasks; also refuse it without an mm, which covers
PID 1 and usermode helpers before they exec, as these don't have
PF_KTHREAD set.

A NULL mm here isn't a kernel bug, as the program doesn't choose the
context it runs in, so this also keeps these helpers from triggering the
warning that a later patch in this series adds to the uaccess helpers.

These helpers have read user memory without checking for an mm since
they were added: bpf_probe_read_user{,_str}() in
commit 6ae08ae3dea2 ("bpf: Add probe_read_{user, kernel} and
probe_read_{user, kernel}_str helpers"), the user string arguments of
bpf_trace_printk() (since moved to bpf_bprintf_prepare()) in
commit b2a5212fb634 ("bpf: Restrict bpf_trace_printk()'s %s usage and
add %pks, %pus specifier"), and the user dynptr kfuncs in
commit a498ee7576de ("bpf: Implement dynptr copy kfuncs").
bpf_probe_write_user() only became reachable without an mm with
commit 753550eb0ce1 ("fork: Explicitly set PF_KTHREAD"), which stopped
init and usermode helpers from inheriting PF_KTHREAD.

Fixes: 6ae08ae3dea2 ("bpf: Add probe_read_{user, kernel} and probe_read_{user, kernel}_str helpers")
Fixes: b2a5212fb634 ("bpf: Restrict bpf_trace_printk()'s %s usage and add %pks, %pus specifier")
Fixes: 753550eb0ce1 ("fork: Explicitly set PF_KTHREAD")
Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/bpf/helpers.c     | 17 +++++++++++++++--
 kernel/trace/bpf_trace.c | 24 +++++++++++++++++++++---
 2 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 35f59fe203d8..64973cb04736 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -784,6 +784,19 @@ const struct bpf_func_proto bpf_this_cpu_ptr_proto = {
 	.arg1_type	= ARG_PTR_TO_PERCPU_BTF_ID,
 };
 
+static int bpf_trace_copy_user_string(char *buf, void __user *user_ptr,
+				      size_t bufsz)
+{
+	/*
+	 * BPF programs may run in any context, including kernel threads and
+	 * exiting tasks, which have no user memory to read. That's not a
+	 * kernel bug, so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		return -EFAULT;
+	return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+}
+
 static int bpf_trace_copy_string(char *buf, void *unsafe_ptr, char fmt_ptype,
 		size_t bufsz)
 {
@@ -795,13 +808,13 @@ static int bpf_trace_copy_string(char *buf, void *unsafe_ptr, char fmt_ptype,
 	case 's':
 #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
 		if ((unsigned long)unsafe_ptr < TASK_SIZE)
-			return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+			return bpf_trace_copy_user_string(buf, user_ptr, bufsz);
 		fallthrough;
 #endif
 	case 'k':
 		return strncpy_from_kernel_nofault(buf, unsafe_ptr, bufsz);
 	case 'u':
-		return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+		return bpf_trace_copy_user_string(buf, user_ptr, bufsz);
 	}
 
 	return -EINVAL;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 0279169a37af..f073d3c7e016 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -204,7 +204,15 @@ bpf_probe_read_user_common(void *dst, u32 size, const void __user *unsafe_ptr)
 {
 	int ret;
 
-	ret = copy_from_user_nofault(dst, unsafe_ptr, size);
+	/*
+	 * Tracing programs may run in any context, including kernel threads
+	 * and exiting tasks, which have no user memory to read. That's not a
+	 * kernel bug, so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
 	if (unlikely(ret < 0))
 		memset(dst, 0, size);
 	return ret;
@@ -241,7 +249,11 @@ bpf_probe_read_user_str_common(void *dst, u32 size,
 	 * and keys a hash map with it, then semantically identical strings can
 	 * occupy multiple entries in the map.
 	 */
-	ret = strncpy_from_user_nofault(dst, unsafe_ptr, size);
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user_nofault(dst, unsafe_ptr, size);
 	if (unlikely(ret < 0))
 		memset(dst, 0, size);
 	return ret;
@@ -368,7 +380,7 @@ BPF_CALL_3(bpf_probe_write_user, void __user *, unsafe_ptr, const void *, src,
 	 * required to prevent the use of temporary mm.
 	 */
 
-	if (unlikely(in_interrupt() ||
+	if (unlikely(in_interrupt() || !current->mm ||
 		     current->flags & (PF_KTHREAD | PF_EXITING)))
 		return -EPERM;
 	if (unlikely(!nmi_uaccess_okay()))
@@ -3585,6 +3597,9 @@ static __always_inline int __bpf_dynptr_copy(const struct bpf_dynptr *dptr, u64
 static __always_inline int copy_user_data_nofault(void *dst, const void *unsafe_src,
 						  u32 size, struct task_struct *tsk)
 {
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return copy_from_user_nofault(dst, (const void __user *)unsafe_src, size);
 }
 
@@ -3617,6 +3632,9 @@ static __always_inline int copy_kernel_data_nofault(void *dst, const void *unsaf
 static __always_inline int copy_user_str_nofault(void *dst, const void *unsafe_src,
 						 u32 size, struct task_struct *tsk)
 {
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return strncpy_from_user_nofault(dst, (const void __user *)unsafe_src, size);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
