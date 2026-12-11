Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC89606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 01:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NXJQqsyb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYcOzpCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u4Ssl0xDz5OK99l5mLjC6IMvae73OJXWH+qV9Y3n8Tw=; b=NXJQqsybyc9nodmpkWvD09SpNn
	tJhLGCdZYcZgPolEwTczSJRoybx4AbYze0HkgRtQgSr6YId3/4YQ6YXW9Zvlfkog0Lc6PScB6reKQ
	jt8J1/Y07KBAZig9m6XWcdK9byxa+1BXn9k/AzpZGGqcJglwtBswJBGgrM2wlI09xaL6LxyZ+6swy
	vgZ6BK4AkHu9OwWMjegse6lJLVE1D4LGZ2IfVB8uoAHoBvplnQAjqgnaXcK2BCchWrtHy6UGWjofd
	33ln8t3JoeUTgIQ22fX26Xi3emMFbngYCbvsF5ZhCXrt/hJFg6pOUkIiOcqNYrFFBWhfuBQ9/1pRL
	rGwj/KZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpqz-0000000H426-3ii7;
	Fri, 11 Dec 2026 01:55:21 +0000
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpqx-0000000H41W-3bLe
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 01:55:21 +0000
Received: by mail-qk1-x733.google.com with SMTP id af79cd13be357-93f3c616c84so13533185a.1
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 17:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954118; x=1797558918; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=IYcOzpCVIhN+cqJtHFutUNK/iGvu33LWnupN0rKogNbs6r2PIn9aJWpAEupn41aaZ1
         Ioi/5yPwa7R8JbkaeMk9Je6+PVIKwcCuuIHbTUx/Q1SeIgF4oqOyunTp+wSeSFQsRWR7
         CMIK0YuSjYmUjzKdrQCvjlvj/lbTi8hjMDX04sROachqPr8UMZDKcNocNStu3K+ycxr3
         6te/Rv6j2sNp+RF1DFSYGVYgrg4CuiZObUSQbYo69EUk8JcmHsWe6GWyqLVrqfZwVf++
         ezP7JyrgG6hO8sLbV/Cit0hVe819QHZ762oQPdJIywHIeQEaEonVqWwsjqQq9+M/eoX3
         U5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954118; x=1797558918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=hZhsaa3POGXfyeDfLRxL1SvqTUFhndudBIjhWAO0pxztqGTRxb93pUC7MZX098D08J
         F0VuOdqAG2bnJehPiZKuDVm1a+rf6d3kvaz13+XV6V4vYaQeyKg2RlEIhxNCVYjG99Ca
         WZkcokkCMW2IX7I02IpdIQns3QN8z39Ehlzy2dvJtS0bnfkLn+8uuL42xZBjqg/mLjCU
         UbtRXGk0pXNSZM5kgycRNeJxJN0QVepd42oxjDiNQDIxZGzb/MS6KJ2zrvHUTkT32tsE
         dSprhlmwohlLcD+E1vba0WMSzW1KFyyCzopAha0Jtak9X5gsz+z9Tow2U7OgCoek46ee
         7sQw==
X-Forwarded-Encrypted: i=1; AL+hErHu+OAtyOqNPbn3xd9zPCdyJo1iM/OjyQqyJs80jNA8qUcwB6YgCSPi4yncr1ETSe3RxErywqQ1UmJlVA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+JbM/1IFHLrCEjUIJ+rwAkFzLi/51+UnTCgep/RViU6wCrPbjb
	UKZJx0V49v+OPhOZsyfTYiXaDLWcy9cfynLDt+5QHIDA3yLObH9/15Ur
X-Gm-Gg: AZFdTZdthvy/Mx8K1dRCV/Yagov4y+/pCZiyVjTSDy5eCFa9S0G1+yyFOIv8sazkWwb
	XTiXJ4bZ/EX6EdKBNEGtMCNVGmmT5YBb9ne5nW0sAdBYr5bzbuy5sbAUvXkpWEZSzMz+YYl7BNU
	cjBE0jqb600t/cQw5rG6obqg2kEmEmpMcT0bWsD5M9w+f8OXtwlJY7+nLQq5u0gO6HFVZaUng3N
	K1eOrsvpkSLyjJ8L6NCiOX4W5fFd2AvYggU542LfLladP2+1+nILP0hjtGpRroYBfafTepxqmsY
	SyZnM0ho+Ce3VIhXNq+2bSmKBR+68Tu7/tXTUZ4aWKWa6Ju0l+FjbevnBKUcUHl154KkXcR6uua
	v6IKa+JhOlc40g/baTt4lmOQb6eCFeB5jc+NxVflSWD45kleM5ZMZoIVMCpj3ZXBSnnc7+t7JjM
	cx1mgWVWsriakFwfTgMdFFiUkxqxyzeJPViwo5S5+E6Dw9o0smv1+UUHnDx9MikQibph/EKDRXD
	QSm3Z/gghCfLHQwXWMiwKClYSMLGQV0ge1LyMU22/L0oKBqQDhoxFY0g1aysMQcwkZyuPr0iIFq
	ARY9ni97oA5nF+ck/mZfqArx0Jxu6qQvQKUNtOFDzK5jZke2jrf69vleokRSBYCJBMP606m4odu
	McZX7oo4u0kcy3ZehqqIZAPPU3fTZicQFrE7gQPhs9Cva7Ac0I+rabBQ=
X-Received: by 2002:a05:620a:1720:b0:944:6d8:9c52 with SMTP id af79cd13be357-94ae6db111emr159348585a.57.1796954118545;
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 1/2] llist: add __llist_add_local()
Date: Thu, 10 Dec 2026 17:55:01 -0800
Message-Id: <20261211015502.55084-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175519_908502_85A99634 
X-CRM114-Status: GOOD (  15.92  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_local(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.  This orders the two stores for code that
interrupts the writer on the same CPU.  It is not a memory barrier and
does nothing for readers on other CPUs.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
