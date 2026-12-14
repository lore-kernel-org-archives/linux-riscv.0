Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA83606A321
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vp/T6qCM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PT1+G5uz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=adgC1Um2Sy/cmg933kgTl5+8kMVeqCqRz40hZcclpKg=; b=vp/T6qCMXUqHwmUhh5KFGayeNm
	VsX1elLpeiLt+l01H0iGLb/8dg2g2bvbRYG8KFu8hKDc5aSfvRYMO3nyeLdTVms8TuHOeqpGPyn27
	kLtqeaYAtd8FHqIm/Aoik5nbSRmAN+0GUYyDz0oWL2yJd5bBWgImB9Dt35hvC5ofwK+qdNFT8sm6p
	QeMukLiWvi5uxA3VYiqZIqMB/2NYahP07oXQ2vRMG7jmBw1p6hBcLVMoXkjH7Wt1M2HzqJCFwy/nx
	rq+7is9LdHlREqHvLT5vktSRmJ2GEPA/IuhtBNy/nHSStfeQnYyjnUPnMxU2x3TbwlR89R+LwbaVL
	aBu+PYKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxS-00000008bsZ-2lGz;
	Mon, 14 Dec 2026 18:39:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxH-00000008bY7-2GyC;
	Mon, 14 Dec 2026 18:39:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4911C4571A;
	Mon, 14 Dec 2026 18:39:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4E21F01567;
	Mon, 14 Dec 2026 18:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273563;
	bh=g8UdEhP+jDdyAxJwEVABex0gQV2xt6tBpwIcmMIsMUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PT1+G5uz2jshCxBQjem1jWREKnkzbTgu9FFtPmKippQceMAZKr3mUOWDvs+5EjYU5
	 xqc7ZGj/q7VyPZO3sBTOy0mBWCNq++slg052qk7gwBzwQLPFeWlKo5+S3bs94dUJ9E
	 x8/Y5maplyD8FWbbM/28gzf63RXe1LG65f+1lJ4sp46ZdG1/oFzPDBlRP0aI9Y+TI0
	 abJhfDXDtQaH5Ex7dkui2YYdmLGpqmb/vbz+h3bsJS3P1edgK6NS3LvHZNUZPByrlD
	 DsNlkSaAQn643wqff9FEQB63mn9wiuV9GJly81hhXuyzrOHl4QInK9vexZmpkjrHdu
	 JKLfdE6FsgS7w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:19 +0100
Subject: [PATCH RFC 06/10] lockdep: add a wait type for page faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-6-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6859; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zTJw2Ldp8X8opD5AuEieR9BG1yt1n2A5iUg6I/y5nm4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeyGuOMh/ois+da4bGiOtn2HF4zpsDwBicNy
 lgJajmjaIOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3sgAKCRCOsFbVPuyx
 LcNYD/98vdlt2UEKCku7KBb130nxrPunnILK3pDZKkcBPGizNK6CO7+XX58WJI0TRYun8Iab+bH
 Xfv1sCZ4vIyGgsy5bF8mRnks1BnFG9vDi5rFNijoAdiC+M+of7vaVeuoF5R2IhK+z/0o8MEtaso
 +mayKYcx55A1/Isws54tUjuiE0HwNE+WnxQ9nDBOiT7MWSyNzwEak/pSqerij1k+v06mUO84iKb
 w5A09gI/blNTHL51RHTe7LIPNiwKiucmLnxvwGLhk313tWtGA5IgCfSw0BXl/fsVLCVRE9EFp/9
 7fjcwgv+9sMO4mxaM2wdWPjxl7Pho/Wxbj02u4TXTv+zIXJQiriHKOCAsAYxMND5bhKfx8467BD
 eJFWSuKxKYyVv0wMcaSO9oef4BM18z345JYy9xXyO8qdc62qWHZJitqrLf/TRrwR6uWZDHZ29bV
 W/yTOt3wFDtWcPanXhklUe0KcYQJP8LzH7lAaEwlRchbo7K3FWwzebmkMeShHnWStjk8EdZ9aIA
 5kxrpI/A4kuwDUhMM/LlO1qeNfkm7G4jDJa6JHIcKbWVjI2aqxKUtx41gfQJOJY7j7nO6AnMHbJ
 cDN+OV9qZ7YLD1MSNF28k4HRaJkO90DoOGPITj9M7vZeTNF80eexaSaKCynhUrWgvvheJUGtmWh
 R+ExbnMwZITrFdw==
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

The wait types tell lockdep what may be waited for while a lock is
held: nothing, a spinning lock, a lock that sleeps on PREEMPT_RT or a
sleeping lock. A page fault doesn't fit in. It may sleep but it may
also wait for userspace for as long as userspace wants it to, e.g.,
when the memory is backed by a FUSE filesystem or registered with
userfaultfd. A lock that a lot of other tasks need shouldn't be held
for that long.

Add LD_WAIT_FAULT above LD_WAIT_SLEEP. Mutexes, rwsems and rtmutexes
can be taken wherever sleeping is allowed and they allow page faults
while they are held. That's what they do today so nothing changes for
them apart from the wait types that lockdep prints: a mutex is {4:5}
now and was {4:4}.

A sleeping lock whose inner wait type stays at LD_WAIT_SLEEP doesn't
allow page faults while it is held. No lock is set up like that yet
and nothing needs LD_WAIT_FAULT to be taken yet. The only wait type
override with LD_WAIT_SLEEP is tick_freeze_map and that runs with irqs
disabled so it must not fault anyway.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/lockdep_types.h | 1 +
 include/linux/mutex.h         | 3 ++-
 include/linux/rtmutex.h       | 3 ++-
 include/linux/rwsem.h         | 3 ++-
 include/linux/ww_mutex.h      | 5 +++--
 kernel/locking/mutex.c        | 3 ++-
 kernel/locking/rtmutex_api.c  | 6 ++++--
 kernel/locking/rwsem.c        | 6 ++++--
 8 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/include/linux/lockdep_types.h b/include/linux/lockdep_types.h
index 55c4b152fedf..2f4a09a4d8f6 100644
--- a/include/linux/lockdep_types.h
+++ b/include/linux/lockdep_types.h
@@ -26,6 +26,7 @@ enum lockdep_wait_type {
 	LD_WAIT_CONFIG = LD_WAIT_SPIN,
 #endif
 	LD_WAIT_SLEEP,		/* sleeping locks, mutex_t etc.. */
+	LD_WAIT_FAULT,		/* user page faults, mmap_lock */
 
 	LD_WAIT_MAX,		/* must be last */
 };
diff --git a/include/linux/mutex.h b/include/linux/mutex.h
index 734048c02f4f..bb50110cf360 100644
--- a/include/linux/mutex.h
+++ b/include/linux/mutex.h
@@ -28,7 +28,8 @@ struct device;
 # define __DEP_MAP_MUTEX_INITIALIZER(lockname)			\
 		, .dep_map = {					\
 			.name = #lockname,			\
-			.wait_type_inner = LD_WAIT_SLEEP,	\
+			.wait_type_inner = LD_WAIT_FAULT,	\
+			.wait_type_outer = LD_WAIT_SLEEP,	\
 		}
 #else
 # define __DEP_MAP_MUTEX_INITIALIZER(lockname)
diff --git a/include/linux/rtmutex.h b/include/linux/rtmutex.h
index 9e1f012f89db..2e918789c190 100644
--- a/include/linux/rtmutex.h
+++ b/include/linux/rtmutex.h
@@ -92,7 +92,8 @@ do { \
 #define __DEP_MAP_RT_MUTEX_INITIALIZER(mutexname)	\
 	.dep_map = {					\
 		.name = #mutexname,			\
-		.wait_type_inner = LD_WAIT_SLEEP,	\
+		.wait_type_inner = LD_WAIT_FAULT,	\
+		.wait_type_outer = LD_WAIT_SLEEP,	\
 	}
 #else
 #define __DEP_MAP_RT_MUTEX_INITIALIZER(mutexname)
diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5f81..7fd73590034b 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -21,7 +21,8 @@
 # define __RWSEM_DEP_MAP_INIT(lockname)			\
 	.dep_map = {					\
 		.name = #lockname,			\
-		.wait_type_inner = LD_WAIT_SLEEP,	\
+		.wait_type_inner = LD_WAIT_FAULT,	\
+		.wait_type_outer = LD_WAIT_SLEEP,	\
 	},
 #else
 # define __RWSEM_DEP_MAP_INIT(lockname)
diff --git a/include/linux/ww_mutex.h b/include/linux/ww_mutex.h
index 0c95ead5a297..f28d1d9cdd52 100644
--- a/include/linux/ww_mutex.h
+++ b/include/linux/ww_mutex.h
@@ -158,8 +158,9 @@ static inline void ww_acquire_init(struct ww_acquire_ctx *ctx,
 	debug_check_no_locks_freed((void *)ctx, sizeof(*ctx));
 	lockdep_init_map(&ctx->dep_map, ww_class->acquire_name,
 			 &ww_class->acquire_key, 0);
-	lockdep_init_map_wait(&ctx->first_lock_dep_map, ww_class->mutex_name,
-			      &ww_class->mutex_key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&ctx->first_lock_dep_map, ww_class->mutex_name,
+			       &ww_class->mutex_key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 	mutex_acquire(&ctx->dep_map, 0, 0, _RET_IP_);
 	mutex_acquire_nest(&ctx->first_lock_dep_map, 0, 0, &ctx->dep_map, _RET_IP_);
 #endif
diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee95..767d31a3a8c0 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -182,7 +182,8 @@ void mutex_init_lockdep(struct mutex *lock, const char *name, struct lock_class_
 	 * Make sure we are not reinitializing a held lock:
 	 */
 	debug_check_no_locks_freed((void *)lock, sizeof(*lock));
-	lockdep_init_map_wait(&lock->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&lock->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 }
 EXPORT_SYMBOL(mutex_init_lockdep);
 #endif /* !CONFIG_DEBUG_LOCK_ALLOC */
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..a78f1d990d72 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -257,7 +257,8 @@ void __sched __rt_mutex_init(struct rt_mutex *lock, const char *name,
 {
 	debug_check_no_locks_freed((void *)lock, sizeof(*lock));
 	__rt_mutex_base_init(&lock->rtmutex);
-	lockdep_init_map_wait(&lock->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&lock->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 }
 EXPORT_SYMBOL_GPL(__rt_mutex_init);
 
@@ -571,7 +572,8 @@ static __always_inline int __mutex_lock_common(struct mutex *lock,
 void mutex_rt_init_lockdep(struct mutex *mutex, const char *name, struct lock_class_key *key)
 {
 	__mutex_rt_init_generic(mutex);
-	lockdep_init_map_wait(&mutex->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&mutex->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 }
 EXPORT_SYMBOL(mutex_rt_init_lockdep);
 
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..3fcd8fedf144 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -314,7 +314,8 @@ void __init_rwsem(struct rw_semaphore *sem, const char *name,
 	 * Make sure we are not reinitializing a held semaphore:
 	 */
 	debug_check_no_locks_freed((void *)sem, sizeof(*sem));
-	lockdep_init_map_wait(&sem->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&sem->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 #endif
 #ifdef CONFIG_DEBUG_RWSEMS
 	sem->magic = sem;
@@ -1492,7 +1493,8 @@ void __init_rwsem(struct rw_semaphore *sem, const char *name,
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 	debug_check_no_locks_freed((void *)sem, sizeof(*sem));
-	lockdep_init_map_wait(&sem->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&sem->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 #endif
 }
 EXPORT_SYMBOL(__init_rwsem);

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
