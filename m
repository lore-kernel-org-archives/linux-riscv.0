Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560EE606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BV1g5Vd5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Moio3WQu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9JLW6BS1ZwYWX/LrHv93Jsp70SmW70qGrNw8NQeYeM4=; b=BV1g5Vd5uEJ42ZwoAPbfSpYWPi
	7lvJH3rci1ZoFMskI3+VfMProdELgSB7jkwLxcIt22wWGdT54idAvM9gKCxn9Q+j8321IV7KLfx4t
	KXkNPLmT710q5+R27bB3c+yY7XQ2hUg03/HjLotSRJokOxkH+WQFVkPtrM0Kg8Ux4sgIDphV0coWY
	rR9wyoiWBiWQdLPcrii4SKAmxP/dPfg8yGrJJ3+r2YALUBTQRkYP4SDaUMDxrx7RBmYstm/39AdqN
	kkUrHRCV0T/VQXfHTkd2ALXtra72VpmRJiYeJSySaLqhN2iaihaQwf4pj41YB1Irfj4sSl+xKtEyO
	YhZBXu1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxa-00000008c6L-1W4h;
	Mon, 14 Dec 2026 18:39:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxV-00000008bxQ-3xSV;
	Mon, 14 Dec 2026 18:39:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EC7A62376;
	Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB121F01569;
	Mon, 14 Dec 2026 18:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273577;
	bh=eoLgawF6+9TCKCq03cFe5BeOw9mayPIUGtHYhMgFFbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Moio3WQujCG5jqwZIQTiq7yMn6XQriRzMXZot31x2zC+yiAJ8YeoCFyWccNhLSrVs
	 nXH4FR4qtZXqwPPkugL2lOV+y4ekG+LUluMARSSOG3+zUIN5AtrdCAds0ADMn8tzzA
	 2jOPWYUx2ImWGDP4K5BpYauT/LIClBFbN+EZhyGIXJI1/Ql9ebx12IdwotlVSGmHTc
	 mEPdDtre4FiIIdvVm1CC+hXSqT/7V+oyaDc9/jbcc1eAMxUA3lVrMyLPg0z8sG5bO/
	 Q8ePJVMzIaeTJXVkY4HSIBPoFxRtpbLBKO1JW8L3vGSE1OQwA0vj67zQrI3IsetmG3
	 2z/dqXZc38EUQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:22 +0100
Subject: [PATCH RFC 09/10] lockdep/selftests: test the page fault wait type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-9-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5448; i=brauner@kernel.org;
 h=from:subject:message-id; bh=mwtuXjxR2cY1oCiXWDtyDKLXGNtECM4d4HsJul8SIZ4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe3YNw4lFI2uslZY91JYcgsWzQY/XwSYXwT/
 20/lJpZWGuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3twAKCRCOsFbVPuyx
 LQ+OD/4s2tRYmWp4ltPFuVulJktjtA6BJmVuLWDF6jAJ3c3HzeVR1V3rhPeYr5p2Qg57Eg4zy5y
 tt6VLWT0iOAuyQqvT/ZrVeLuYRJaq30YVbBxOfIHin9wcW5vWGL9mD/NL6KG+xTeR6wsiMgEjPv
 XPVKfo/jPIh32sn9jKMs8MPcb9IhSf2Qk3LZOZ7LrEDF+5+d4wcLl+iEqf9bo5ei8kdx2HOuGYl
 43/dr6AQmFhMXj2jT2+bObm1m3SYdbj6UWCEdZekZWdwnVlpq66QESJz064f5A7CZjE8QozOryj
 Hq+yhaZaAbeQcPhiasU1mxgCtZP4lJiWdvOA69+ANzIJLnXxahYI++cjydyr2HhKiVE1r9sL2mo
 9x+MbFlmsEL+HezqgSDz2Xozu3RO6Wy6c/j5pkJkYUCtTG95thye4o2eKL5wW+Bn3rriYWCk3UT
 QhqEEZtne9WtoCYuDiLzVWAh2uC1oycLwZKFSbUjok8/NpAULNqy7ezEUNtJnn2cXd5eH/jSU/h
 Vfh/Ho8vooo9AjrDnbvaQMhjQ1f1VQXK0LGzw/N2sCf45UtL7na7aZ62QAymVkFlN7IUJQExrpu
 UGqBwT+0kE01AK6fDE/SSe2ltWD7YrYk1hvAKRTl5/0fZ6y2ivdTJK4wuqkL0vhtS1ps7zQzEM8
 TAKRUMTxDuTppZw==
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

Make sure that a lock marked with lockdep_set_nofault() behaves like a
sleeping lock that doesn't allow page faults:

- it can be taken under a mutex but not under a spinlock
- a mutex and another marked lock can be taken under it
- a lock that needs LD_WAIT_FAULT can be taken under a mutex
- but not under the marked lock, not with another mutex in between and
  not when the marked lock was taken with a trylock
- a trylock of a lock that needs LD_WAIT_FAULT is fine
- marking a lock whose class is registered already works

An rwsem with LD_WAIT_FAULT stands in for mmap_lock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/locking-selftest.c | 162 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 162 insertions(+)

diff --git a/lib/locking-selftest.c b/lib/locking-selftest.c
index c3d976c801bb..a84b5b1a3dad 100644
--- a/lib/locking-selftest.c
+++ b/lib/locking-selftest.c
@@ -2643,6 +2643,166 @@ static void wait_context_tests(void)
 	pr_cont("\n");
 }
 
+/*
+ * A lock marked with lockdep_set_nofault() is a sleeping lock: it can be
+ * taken wherever a mutex can and other sleeping locks can be taken under it.
+ * A lock that needs LD_WAIT_FAULT can't. mutex_A is the marked lock, mutex_B
+ * is a plain mutex and rwsem_A stands in for mmap_lock. reset_locks() resets
+ * all three after each test.
+ */
+static void nofault_locks_init(void)
+{
+	lockdep_set_nofault(&mutex_A);
+	lockdep_set_wait_type(&rwsem_A, LD_WAIT_FAULT);
+}
+
+static void nofault_in_mutex(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_B);
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	mutex_unlock(&mutex_B);
+}
+
+static void mutex_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_in_nofault(void)
+{
+	nofault_locks_init();
+	lockdep_set_nofault(&mutex_B);
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_in_spinlock(void)
+{
+	nofault_locks_init();
+	spin_lock(&lock_A);
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	spin_unlock(&lock_A);
+}
+
+static void fault_in_mutex(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_B);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_B);
+}
+
+static void fault_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void fault_in_mutex_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void fault_in_trylocked_nofault(void)
+{
+	nofault_locks_init();
+	if (mutex_trylock(&mutex_A)) {
+		down_read(&rwsem_A);
+		up_read(&rwsem_A);
+		mutex_unlock(&mutex_A);
+	}
+}
+
+static void fault_trylock_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	if (down_read_trylock(&rwsem_A))
+		up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_after_use(void)
+{
+	lockdep_set_wait_type(&rwsem_A, LD_WAIT_FAULT);
+
+	/* Register the class before the lock is marked. */
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	lockdep_set_nofault(&mutex_A);
+
+	mutex_lock(&mutex_A);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_tests(void)
+{
+	printk("  --------------------------------------------------------------------------\n");
+	printk("  | page fault wait type tests |\n");
+	printk("  --------------------------------------------------------------------------\n");
+
+	print_testname("nofault mutex in mutex");
+	dotest(nofault_in_mutex, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("mutex in nofault mutex");
+	dotest(mutex_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("nofault mutex in nofault mutex");
+	dotest(nofault_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("nofault mutex in spinlock");
+	dotest(nofault_in_spinlock, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex");
+	dotest(fault_in_mutex, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in nofault mutex");
+	dotest(fault_in_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex in nofault mutex");
+	dotest(fault_in_mutex_in_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in trylocked nofault mutex");
+	dotest(fault_in_trylocked_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault trylock in nofault mutex");
+	dotest(fault_trylock_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex marked after use");
+	dotest(nofault_after_use, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+}
+
 static void local_lock_2(void)
 {
 	local_lock(&local_A);	/* IRQ-ON */
@@ -2950,6 +3110,8 @@ void locking_selftest(void)
 	if (IS_ENABLED(CONFIG_PROVE_RAW_LOCK_NESTING))
 		wait_context_tests();
 
+	nofault_tests();
+
 	local_lock_tests();
 
 	print_testname("hardirq_unsafe_softirq_safe");

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
