Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774BA606A68F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ae+t+skw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P31stlk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j2jfrVnXB615NGs4OQJMYTYqr1UtfrlwtoJNl/o2ltA=; b=ae+t+skwQg9DAKffp5Vb+uWSLW
	ygkvdePpDlGvc5Yttm96xuEJJEkXcpbtn8m9rmzwYgwfqBiSD/SGv450EKy1JKRg2RZUdmZpe1n7y
	WWPC1Tx1FuDCVaGlPF0uELgbOGxFUEEy4XKSWLpobS9lAn8231OoMRwwX/iEyOXdbbNwTjGMeMyeD
	ak2/JIaEzFlVszVhWQFAtQJJyXHA0wV9szT4bRMPriZ4SO8BymZFbqdtM1i2IFKfWp9YFdEZ/Bpyz
	Fa5g9wjQsl/tCI2zjLhqwnfcAR7k8qqGXGX/xSSqSVQBuG9t5rkFOL78+1CCQJ3bNCBJHTBnqjO1B
	lnbj31wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxA-00000008bO5-13VD;
	Mon, 14 Dec 2026 18:39:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAx4-00000008bFo-2cbQ;
	Mon, 14 Dec 2026 18:39:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD9FB6135B;
	Mon, 14 Dec 2026 18:39:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FD71F01568;
	Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273549;
	bh=mObAVQ2Arny2yyGFw/X9jaLGbIFWRkJIx2FDFHdxNME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P31stlk+Hji6r0WZylGLTgMvD83GhXze8LDKw3nj5NZfI1vJ4rqThHPfM5oh3bXeb
	 kDkUC065akXV/upJB8pX48qL3hJeIhIkFmPt8/whEC1dq4AsOXw6JK+LPaegG17n/9
	 8wmCWrWwLXvTNZf9Bo4J0lxTuqKxtxwlE7jUwCdaKW/D9jy7vewyQXAi+3qzQjep/U
	 b2A4yUxSeyUwuSk1Kc9eqhXOHypHD3Jt/k2IGqG2eNFiQzBmR9MslrmzUBi/mhJ4Ui
	 44apzD0DQY5EPFhNOb51oA5DjydB1VOnS7kqnl102Yp4NNIZtX3F1y52UNV150bAFS
	 FF3PK7/yNpmiQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:16 +0100
Subject: [PATCH RFC 03/10] arm64: uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-3-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=711; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xm26giZi6WB0G3pLrq+J09zVAlJ0uC/sffZURLDenxY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDet4U9FyjJkRcVMgkdeMNzGUrqfytGUJDapn
 CMZwS0eKaSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3rQAKCRCOsFbVPuyx
 LT/rD/9XjdkAMkH5jlJh47Znv+P8Sg40ecozNsUOuhNraWvdvEwxWmVn1RlHh7owS1U8Lfs7091
 6W25m/DldWrAFc1OrQ0ezZL4ht8JuhpGlpzNBj2CQjBykl+ZJdEq6oyhx2PBKXcn4YSW8dCn1f6
 DHGrUr9A52PndvlIyR5LgNG2DF6y7xaHvFKx/6P8eexSv5ZhSOIPHNvTEh7txhfXr5M3f0IR+RL
 6uLygcyR1Hua+L13lToY7/3X8/ddHEARaQeU9HZ5dMQogVyAo+GKBEGTh4+zRPsx55GZ3sz8+Ib
 2HR/S28PrX8emU1lCUwooQ2mkGrx/XcdDVI4txb5MHuxNuV0QhTcMpCuVy+XSqmWsqSx4Jl2FRW
 UwjOE9gnTeUi8aX+XK27v0Pk21LAS9tGQcYf8GbFgIWLdrv9++tgNIgIY5SVylEGxe8YYZ5G7JN
 1/3Zn4vWd3T+CExLq9clGgeFOIIyw+lRXt7ZIGGN5GmgjWdOTIQ83xhIu0JbQluw7wAYtHA0YOd
 Eu7nJGOI32kpZLlWYdZdkZQkpD9OiYKdXmnq7vTQzvLVCDt5xsOxZTG28U+ewd3nBMsRPYIUWup
 7kEHEs3VjAq3XOnJOBuI/oEycgEuzAuK7dPYcbUemoXon9oeCd8LHf722hThMq3piGMxXWX959w
 HaVF4LVJKd/Sn2w==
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

Call might_fault() in user_access_begin() so that lockdep sees the user
accesses that are done with the unsafe accessors.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/arm64/include/asm/uaccess.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..9f5472dd7e0c 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -415,6 +415,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
+	might_fault();
 	uaccess_ttbr0_enable();
 	return 1;
 }

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
