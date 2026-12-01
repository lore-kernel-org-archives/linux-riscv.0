Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22C5606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v79USu63;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=hsGplcew
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A7c9cH41UToG86Dt4OIaW2b+m+2VLWRDjkrvzQltveI=; b=v79USu63NR/EWRecwcjgKDQL/t
	hEatZu9242mT9+pK8LV1uhukmeXceyaXEIN5AFQZQPBw8SmWJxS9SehUi+skG2+TAl1f5UIDWodCm
	CHVEO0NkhCy0twyugZUEH57sAfd4LGkFX+lT1Ka2zoUGCb969IaNsaFnZr7PAiLaT34dlQq8rmmGe
	l35UP7IpL8GCiAPHeffs5FYIJ/uckg1MNdrAup9dfSf6NyiR+4CiBRIdDWsIpOkFVZmZEKL2BR2RD
	K0qirRCYcFkhP34HRJxBPdsJI/SgEl8P4KU/aC1XvvGTz01mqJp5XqrkNJ7XpZLjnwljI5vOt9hPv
	IXZIxAkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK8-000000092Il-0CNk;
	Tue, 01 Dec 2026 18:11:28 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK4-000000092Gs-3rbU
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:11:26 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 3EFD720D4CB6;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 10CF520D4CBF;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 10CF520D4CBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148683;
	bh=N1VuToZSpr5AA3t0V00awSc+r0gqNy8evb/WjtAX35E=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=hsGplcew4YuIpkqFeg2X5k3u11WPBT2n13ahEnM2/g2PhngOe0OTFpwmBSUphZNUs
	 PYNo2vvFrw/U8sO6FnAwzPkupzpNmkEJcdMPzui/2uhBgtEw5Q6AU2vBSQjoMdXup1
	 avANge+9fOAryis3VnxKFqNMMCJ0zT0U1zIwScu6Lfhmn2qWmRHI0bKZu+xT2jzo9L
	 lhR1f82+H7ETMuOGSvO+GC+iA5HB06JOZbOcOdG+Frn6RUNsvwEepzxWCdWtHwqVed
	 2nhhVez54fmln/M0JIhRHcNQvNa0Bt+3bwW3GOnxKbng2tqFMys/W3VrTArEzzDVdA
	 Qd8bGxl9EA5Mg==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 5asIUqZCFXuo; Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 3D47820D4CBD;
	Tue,  1 Dec 2026 19:11:22 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Radim Krcmar <rkrcmar@qti.qualcomm.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	Aurelien Jarno <aurelien@aurel32.net>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/4] riscv: hwprobe: Expose RVA23U64 base behavior
Date: Tue,  1 Dec 2026 19:10:46 +0100
Message-ID: <20261201181104.1436476-4-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
References: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101125_424140_3EFCF584 
X-CRM114-Status: UNSURE (   4.07  )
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

SGkgR3VvZG9uZywKClRlc3RlZCB2MTAgb24gYSBCYW5hbmEgUGkgQlBJLUYzIChTcGFjZW1pVCBL
MSwgUlZBMjIgd2l0aCBWKSwgdjcuNC1yYzU6Ci9wcm9jL2NwdWluZm8gc2hvd3MgImlzYSBiYXNl
czogcnY2NGltYSIgYW5kIGh3cHJvYmUgQkFTRV9CRUhBVklPUgpyZXR1cm5zIElNQSBvbmx5LCB3
aXRob3V0IFJWQTIzVTY0LCBhcyBleHBlY3RlZCBmb3IgdGhpcyBTb0MuIFRoZSByaXNjdgpod3By
b2JlIHNlbGZ0ZXN0cyBwYXNzLgpUZXN0aW5nIGRvbmUgd2l0aCB0aGUgaGVscCBvZiBDbGF1ZGUg
KEFJIGFzc2lzdGFudCkuCgpUZXN0ZWQtYnk6IEZyw6lkw6lyaWMgTWFow6kgPGZyZWRlcmljLm1h
aGVAY2lyYWQuZnI+ICMgQlBJLUYzCgpGcsOpZMOpcmljCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgt
cmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
