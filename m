Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42933606A6A6
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 14:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qfNyQzTr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=mCTjwCg0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CH/aV3b/th+soJ7OkjGm8TV0FNR3QlSh94nLzCBX2k8=; b=qfNyQzTr/oac8XUAZ5Cz0dvi2A
	fMbogPHcBgfeuYvPwpHB9pdBVQ3kqzgM7eckIfqfpDOUX/w8Vw02F5h45D8wuT4JnBi2Dzo8HnBx5
	o5OnJIlTKIGRlqQnnWV6LPFHJ7uSeXmhHRVKlwyu73IxSdmyzDFthi06bRaX7A1t/DWNs52inp8tx
	6Wt318wNvs4xypENFZlt7nG8BC8P0sto2s6ZEW1q3ZRKwgxZcXLRqbj9AD71EJ8dbl5Zo0rO10p5x
	L5abqG5aUciOlE8WAIPID2NaeWeZqycMMzwDtMB/9KwjSVG0R43oNxRa5FGbMciShx0XIQkAfGAYx
	85eWgnBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZWv-00000005wun-3nom;
	Mon, 07 Dec 2026 14:17:25 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZWr-00000005wta-464K
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 14:17:24 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 5FE3520D7CD5;
	Mon,  7 Dec 2026 15:17:20 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 439F120D7CD6;
	Mon,  7 Dec 2026 15:17:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 439F120D7CD6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796653040;
	bh=As3Qg6hor23UO/N5O2YdG4z2VBG22rp64MeHdsD2on4=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=mCTjwCg0GbIsKsZYl1nAyFFsr6s+lSd9N0oD6bjFn9Yz7lN/abfhrsMzTq9+K5zgZ
	 ZBbsRD5zRVry7I1vhDncKcAJygPLKQN1kXSkrm/oFfH9mLOg6LjenXxuhZ6NjzBb72
	 lvzTk+DDeRqr0i4utkTVM8YS2qY6p8A+nGzsNvc/ylvL4TO4/gVtorMnKotwDotTX+
	 VtqpDtWSc30SjR3vGRMDcuUw+RsnzZf99j5ez4TcJnIR3lV0B+ZAgpqFeF1ZBZFTJ6
	 9DdWzqMyn9WknKPIXGJig6djUjVezz3hjpxzJXxLQKfZIyxzdYfV1adljSFqp2BnCT
	 +L8vL3g+l5G+g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 1gEFq-a2G_Pr; Mon,  7 Dec 2026 15:17:20 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 935D620D7CCF;
	Mon,  7 Dec 2026 15:17:19 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Ze Huang <ze.huang@oss.qualcomm.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Sergey Matyukevich <geomatsi@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
Date: Mon,  7 Dec 2026 15:17:04 +0100
Message-ID: <20261207141706.415962-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061722_985489_6126FAC5 
X-CRM114-Status: UNSURE (   3.53  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWmUsCgpUZXN0ZWQgb24gYSBCYW5hbmEgUGkgQlBJLUYzIChTcGFjZW1pVCBLMSwgVkxFTiAy
NTYpLCB2Ny40LXJjNjoKdmFsaWRhdGVfdl9wdHJhY2UgcGFzcyAxNCwgc2tpcCA2LCBmYWlsIDAu
ClRlc3RpbmcgZG9uZSB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSAoQUkgYXNzaXN0YW50KS4KClRl
c3RlZC1ieTogRnLDqWTDqXJpYyBNYWjDqSA8ZnJlZGVyaWMubWFoZUBjaXJhZC5mcj4gIyBCUEkt
RjMKCkZyw6lkw6lyaWMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cmlzY3YK
