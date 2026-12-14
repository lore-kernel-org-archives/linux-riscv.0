Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BB0606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kaZexxpu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bug08enB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=P7QtikGtHH8bPAzT2mbPJeLCRfVw4lmm8RiD4u7OMos=; b=kaZexxpuTYfot6EV91mPKdgZqD
	mpMr2lbVVeXROxxWw/x9lKloSqnGAMRIax2k2xguUqyc+EG2GOlypgqN2SJ5FYHku5NMyo9b7Sqy+
	g1Fel8vUvSljvlcg7hL2KxBcAcjDXmbLr+5Cw5+g+zevjbiTF59CRpUKEYL0l1z4sRWvE5qCc1Ulf
	P6QmVNWWTYdqxhJwTwNFrdgxu1mkdZnuisNJRf0WryY31IsqIBsayV96zhG+zhDowg22kw0NfI0K2
	mw5gIy5NQoMPpzhho5V9OJUXQbCPSaxaUBbMN1JnJXUpSCOxqAgYlUkDaaRCUJ9gIG4d4A4+SNEeq
	MlAcwtUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAws-00000008b7z-2kp6;
	Mon, 14 Dec 2026 18:38:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAwr-00000008b7H-1gYZ;
	Mon, 14 Dec 2026 18:38:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ADBE760E15;
	Mon, 14 Dec 2026 18:38:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821B01F00936;
	Mon, 14 Dec 2026 18:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273536;
	bh=U6T5d5WegADc8pcoV1EsM3531d0yE/TN1HWIiy1hX4g=;
	h=From:Subject:Date:To:Cc;
	b=Bug08enBIDnNfS/7NUFZ+gIBLKJ0d0RgM7x9vU6RGUEIjf1zW2sYBu1n0oFXVle0F
	 qI1D8EvkEokalJhVaQmeOSZB6ma5EBs4nhbqNIg2ZaADv9cNtOy0fRQuHYw3gqf0zj
	 Yg/fohlDeFAUgQzd6CisCRkCliWald7Q6j54STe5/9N32pll1Kzr51z995zMRojF8J
	 uRGALzcYDaFPNimNw8ogdSttqBWxrqSo4+DeBYZRvJs6D/Ak0u6S3NjBWhul7dXls0
	 Zs5G6a60PVah6V7JMLSB99bIiHhVq8TqMHPasb+v19p3ThvBQ/9AP3RqOTV6DTDq69
	 QS0PvrdH+GsiQ==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Date: Mon, 14 Dec 2026 19:38:13 +0100
Message-Id: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3MwQrCMBAE0F8pe3ZDE0XBq+AH9Coeks3WxpakJ
 K0Kpf9uoj3OMPMWSBwdJzhXC0R+ueSCz0HuKqBO+wejszmDqtVRKnnAd4g9DoF6yyP60Op5mHB
 vTopMTVYqA/k6Rm7d58feoLle4P4v02yeTFMBy8zoxGii9tSVqtBio8VGi7KBdf0CBHb42KkAA
 AA=
X-Change-ID: 20261214-work-lockdep-nofault-3b72cb0cd12b
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5552; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lISwbvhQm8vVw0E+vDFLSSehofV9MYEV6X/S0yJgIcg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeoXROGg2fW7e1OUojRVP/6A9L2jzbVDHX5o
 nP2tc8LD7uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qAAKCRCOsFbVPuyx
 LUVoEACTCzMuU+TSs5Vmnj0eOxaRZRUTX9m0NEznDJwV8r/89Qheqtbx4EKxhEvRpjl53L59DIN
 MDQgDOSHRiN2x3ZfJrkrhNt3SGPOm6559EH7nenGbj0F5RqqEzrDWJXCvacWywE9eNeV/vFECcz
 Z96zySDgB8gU1+RhSO/IhHD2Yj/N8qLkr6AktHJsw++TQy1zv3vAU+g5CPKKdUcR9VOJuUUPOBf
 Nvi30ckF+an7Q4s7tk/fzBHqMq7CeSCCd7btoQaD/ZYPc7jTetcof2w67sDpL6IP16+JkftGMmF
 fTpO6fz94QUYbHWv6akFu1AI8sY4TQpq6Fkes0oRFWzQQ1fTsAhvEP9RmE52+n/+iiPm3XoPVa0
 s/KSVYLwquUaPgG1zR7F6jd7u/AQj2EZxv76wo0EZZxMPEXs1lAVVHyX95xHabVG4sAXgwfwQbS
 GQSTYfOUqX9bgnWaisQCKgLuebO+vt4CeDi6h0CRSUmf3zO6WtxapO3z02rCKn+DKHyPeDZfJIZ
 5jDio+0oMC9KhtsFNZwvMllImtxVRRl5x+GRxwpH9Vo4GJu5wCnEuX11WoVKEKwynp3El9BqSk4
 ytFm/SWVIR0lRUH/Hist1tr2iNGeIki+PdGClKfgoKC7dEZK60XmAT+rouaiOSTbj2Ish6bptOX
 280eAvbRqJYRY9w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

I'm not attached to how we solve this. This was the most obvious
approach to me but I'm not a lockdep expert. So guidance welcome.

A page fault on user memory can take arbitrary amounts of time. If the
memory is backed by a FUSE filesystem or registered with userfaultfd the
fault only returns when userspace wants it to. A dead NFS server does
the same. A lock that's held across such a fault is held just as long
and everyone who needs it is blocked.

We've fixed the same bug over and over by moving the copy outside of
the lock:

- commit 5820f140edef ("userns: move user access out of the mutex")
- commit 0da74120c534 ("selinux: move user accesses in selinuxfs out of
  locked regions")
- commit a3fdd924d88c ("net/smc: fix sleep-inside-lock in
  __smc_setsockopt() causing local DoS")

The list really goes on. vfs-7.5.procfs and the recent getdents series
deal with the same bug class.

Currently we have to go and remember which locks must never be held
across a page fault and nothing notices when we don't. So let's teach
lockdep about it.

I want to mark a bunch of locks that way that simply should never ever
be taken across page faults. And we have seen that bug over and over.
I want to add infrastructure to start enforcing this. For the VFS it is
especially crucial but there's other kernel consumers as well.

might_fault() already takes mmap_lock for lockdep and the wait types
make sure that a mutex isn't taken under a spinlock. So add a wait type
for page faults above LD_WAIT_SLEEP. Taking mmap_lock needs it and
sleeping locks still allow it while they're held. A lock that's marked
with lockdep_set_nofault() doesn't:

	mutex_init(&foo->lock);
	lockdep_set_nofault(&foo->lock);

Other sleeping locks can still be taken while it's held. But if
mmap_lock is taken or might_fault() is called lockdep reports an
invalid wait context:

	[ BUG: Invalid wait context ]
	foo/123 is trying to lock:
	(&mm->mmap_lock){++++}-{5:5}, at: __might_fault+0x3f/0x90
	locks held by foo/123: 1
	 #0: (&foo->lock){+.+.}-{4:4}, at: foo_write+0x42/0x100

Lockdep doesn't see all page faults though:

(1) The unsafe user access helpers don't call might_fault() on x86,
    arm64 and riscv. So user accesses between user_access_begin() and
    user_access_end() are invisible to lockdep. powerpc already does
    this. Do the same everywhere else.

(2) A page fault in kernel mode takes mmap_lock with
    mmap_read_trylock() and lockdep skips its checks for that. So call
    might_lock_read() first.

Both are compiled out unless PROVE_LOCKING or DEBUG_ATOMIC_SLEEP is
set.

This also marks namespace_sem. It's a single lock for the whole system.
Every mount operation takes it and so does anything that walks the
mount tree: mount(), umount(), move_mount(), pivot_root(),
unshare(CLONE_NEWNS), statmount(), listmount() and /proc/<pid>/mount*.
A page fault while it's held would block all of them. statmount() and
listmount() copy to userspace after they dropped it (cf. commit
cb54ef4f050e ("fs: don't copy to userspace under namespace semaphore"))
and seq_read_iter() copies after ->stop(). So let lockdep enforce that.

I'd like to mark exec_update_lock next. We really shouldn't take any
page fault while holding it. exec takes it for writing while it
switches the mm and the credentials. Most of /proc/<pid>/,
perf_event_open(), kcmp(), pidfd_getfd(), process_vm_readv() and
friends take it for reading. A page fault while it's held stalls exec
of that process and, once exec waits for it, everyone who looks at the
process. It was added in the first place because cred_guard_mutex was
held over waits for userspace, page faults included (cf. commit
eea9673250db ("exec: Add exec_update_mutex to replace
cred_guard_mutex")).

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (10):
      uaccess: add might_fault() to user_access_begin()
      x86/uaccess: add might_fault() to user_access_begin()
      arm64: uaccess: add might_fault() to user_access_begin()
      riscv/uaccess: add might_fault() to user_access_begin()
      mm: tell lockdep about page faults in kernel mode
      lockdep: add a wait type for page faults
      lockdep: add lockdep_set_nofault()
      mm: give mmap_lock the page fault wait type
      lockdep/selftests: test the page fault wait type
      namespace: don't allow page faults under namespace_sem

 arch/arm64/include/asm/uaccess.h  |   1 +
 arch/riscv/include/asm/uaccess.h  |   1 +
 arch/x86/include/asm/uaccess.h    |   1 +
 arch/x86/include/asm/uaccess_64.h |   1 +
 fs/namespace.c                    |   2 +
 include/linux/lockdep.h           |  33 ++++++++
 include/linux/lockdep_types.h     |   1 +
 include/linux/mutex.h             |   3 +-
 include/linux/rtmutex.h           |   3 +-
 include/linux/rwsem.h             |   3 +-
 include/linux/uaccess.h           |   9 ++-
 include/linux/ww_mutex.h          |   5 +-
 kernel/fork.c                     |   2 +
 kernel/locking/lockdep.c          |  32 ++++++++
 kernel/locking/mutex.c            |   3 +-
 kernel/locking/rtmutex_api.c      |   6 +-
 kernel/locking/rwsem.c            |   6 +-
 lib/locking-selftest.c            | 162 ++++++++++++++++++++++++++++++++++++++
 mm/mmap_lock.c                    |   4 +
 19 files changed, 267 insertions(+), 11 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-work-lockdep-nofault-3b72cb0cd12b


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
