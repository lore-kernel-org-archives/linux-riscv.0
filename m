Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E76606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=161lpCJU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=lmKM449z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yKcW6w/xvXBlUcrPRQXbwjawwMUWVf0JUCaHnCN+JbE=; b=161lpCJUpgCyKpPG15MyAG9JBX
	oDY8GPesBBU4MgNJPYCPMREwFxoW460hYGVmLWIjNdGuq41yWuisB4g4t0VbmdV6jU2rIRUcX4/nb
	z64Y2iq6D4sW1yJeVGLzZlXvCTqoCqL2xdAZg/PuU5diU07ye0K17X1r5GN3DVPdwPnBhN2mVVqC/
	GrpvCg58ONh6b1/hqGdwHq2+BqRP/cYzVMOK3ipZhUionKf/f1fBY0CINxRc5x3b/A60z5LdD9pZl
	S/WHmpuGycZyqpwWTzXiNcdu6mPm1r3XNJpBgUvZ8PSbx14tIujB4/cblg24+LzobKPF9bk05MRAu
	3a0Igs6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK7-000000092Ig-3wuA;
	Tue, 01 Dec 2026 18:11:27 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK3-000000092GQ-3uMF
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:11:25 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 5A2CB20D4CBC;
	Tue,  1 Dec 2026 19:11:22 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 37E2820D4CB6;
	Tue,  1 Dec 2026 19:11:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 37E2820D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148682;
	bh=temTQ4AtEgdHrzxWoKWX/z3YnTKySKi8uudCBKZ7nQs=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=lmKM449zuRAYsK2+CLmUtaX1t7FVz1tC/+7XO/pAg4SEM4eaXG0l/OtUj3v0HjirQ
	 3o+vXyPHQ0PBcv4Cm+jugFdvRPab33QT3/PYq04uZYvznifWcYO5KNKG17ZLP1476h
	 zKLF0SE7GGwxVx7462Zs14zntQvXDMvn+eOSPOCoUH05EWHL4HDpa3nNnhXuYgzrm+
	 OB/UfIaFTPYJkg4QzPmHkcmZRvmr3hqVfwbm0q0XTXx0HjBK+xo/AeLIUcO3Bj8XiT
	 yYDCS9EdmzuDHfgyXud7Fb6YuILt4PugZz3LdSRH4Ql8De+tFW9yP7SM+e5M97Phj+
	 Aj7Sn/zgvDPnw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id Ho70RKmtko0S; Tue,  1 Dec 2026 19:11:22 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 9E83020D4CBC;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Shuah Khan <shuah@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] selftests: riscv: Check that hwprobe clears the value of unknown keys
Date: Tue,  1 Dec 2026 19:10:45 +0100
Message-ID: <20261201181104.1436476-3-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130225324.1375872-1-christian.sagstetter@gmail.com>
References: <20261130225324.1375872-1-christian.sagstetter@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101124_118677_3F00D9BD 
X-CRM114-Status: UNSURE (   3.47  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2hyaXN0aWFuLAoKVGVzdGVkIG9uIGEgQmFuYW5hIFBpIEJQSS1GMyAoU3BhY2VtaVQgSzEp
LCB2Ny40LXJjNTogdGhlIHRlc3QgcGFzc2VzLgpUZXN0aW5nIGRvbmUgd2l0aCB0aGUgaGVscCBv
ZiBDbGF1ZGUgKEFJIGFzc2lzdGFudCkuCgpUZXN0ZWQtYnk6IEZyw6lkw6lyaWMgTWFow6kgPGZy
ZWRlcmljLm1haGVAY2lyYWQuZnI+ICMgQlBJLUYzCgpGcsOpZMOpcmljCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
