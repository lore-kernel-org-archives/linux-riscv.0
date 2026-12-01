Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5330606A322
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fz88RGEC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=In0DGKr4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MiwyPRM+azGi2LPwCvK99a0TkMGhTX//0K9P7AqcFa4=; b=Fz88RGECtK+o+hNH0LUPutYHi8
	ooMVDDqH+OMVW4FKlIZ8SCN9zfZb5gT+GP/CwPPkTS8N0oRgDtS3cEghmia76nFv882yHoip7Sx+G
	v5BGLzdTIYyOkJtZJ4cV9YRxbjOsBMZWFwSW5AyABINgAnem4CBsGc+qhg0WhM3GN3nq0qXSK0uJl
	l0c1T2GxtrMeg1ZceoNy9hxTrvkr6SYxbVtEN7U2yfCtDsRyg59Y0BbYqluudELCXeIqaooU8cavR
	3ah3DHv4q0AF+0bFRF4rRh4qYwSjGwnBrkJDuGRZOXLTctAtmbXswL5fxAOaoMzFp09j2P5938TI4
	p8IDqgbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSJP-000000092AS-2EBn;
	Tue, 01 Dec 2026 18:10:43 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSJL-0000000929I-1Qer
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:10:41 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id DAA8A20D4CB1;
	Tue,  1 Dec 2026 19:10:32 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id BACE220D4CB6;
	Tue,  1 Dec 2026 19:10:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr BACE220D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148632;
	bh=Yfw8ccmDR17Cf/Xk/0rkTwdVDA5oUOn35KLYh406xe8=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=In0DGKr4lt2D4HXB1ugHizN0YaevCYwF/kzwqao83EXY//NCIPukTpZrILai9FNUj
	 4GIp+Ia2DpOBwTqs4QL6hMnLTJ9cX3gVlqLqpLgpdcbgZC5+/vBOsD5RDMHYeyZFbj
	 KOHBXT7zvVmMbXBwmKKA9oAb6C0X4EEJ5vmYvMEd3BryNlmPgTzVMNFvyWURPTA763
	 j7P+D7xSxYVdFZdoY8D5BJpWwMU/ERMCmcxogYpUOWaZAvEMdfjMgCBsCD/ptov0Xs
	 TlhCp0L2dpBmMnBx0Z2OPBVd4mWndnYLzNZ34FK0x64ZyLPKsjMyuU6AaktWVK2vuK
	 tuuDK7i+CLrsw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id dm0j1UrT7ww9; Tue,  1 Dec 2026 19:10:32 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id AC40220D4CB1;
	Tue,  1 Dec 2026 19:10:31 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Anand Moon <linux.amoon@gmail.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	=?UTF-8?q?Radim=20Kr=C4=8Dm=C3=A1=C5=99?= <rkrcmar@ventanamicro.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Alex Elder <elder@riscstar.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-pm@vger.kernel.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 3/3] power: reset: Remove SpacemiT P1 reboot driver
Date: Tue,  1 Dec 2026 19:10:00 +0100
Message-ID: <20261201181002.1436387-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118104935.1716-3-linux.amoon@gmail.com>
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-3-linux.amoon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101039_832600_8E46AFC6 
X-CRM114-Status: UNSURE (   5.67  )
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

SGkgQW5hbmQsCgpUZXN0ZWQgdjIgb24gYSBCYW5hbmEgUGkgQlBJLUYzLCB2Ny40LXJjNSwgd2l0
aCBpdHMgdmVuZG9yIE9wZW5TQkkKKHYxLjAuMywgU0JJIDEuMCwgbm8gU1JTVCBleHRlbnNpb24p
LiBXaXRoIGFsbCB0aHJlZSBwYXRjaGVzLCByZWJvb3QKaGFuZ3MgYWZ0ZXIgInJlYm9vdDogUmVz
dGFydGluZyBzeXN0ZW0iIGFuZCB0aGUgYm9hcmQgbmVlZHMgYSBwb3dlcgpjeWNsZTogMi8zIGhh
cyBub3RoaW5nIHRvIHJlZ2lzdGVyIGFuZCAzLzMgcmVtb3ZlZCB0aGUgb25seSByZXN0YXJ0Cmhh
bmRsZXIuIFNvLCBhcyBBdXJlbGllbiBzYWlkLCB0aGUgUDEgZHJpdmVyIGlzIHN0aWxsIG5lZWRl
ZCBhcyBhCmZhbGxiYWNrIG9uIGJvYXJkcyB3aXRoIHRoaXMgZmlybXdhcmUuCgpXaXRoIDEvMyBh
bmQgMi8zIG9ubHksIHJlYm9vdCB3b3JrcyAoMy8zKS4gRWFjaCByZWJvb3Qgc3RpbGwgd2FybnMK
IlZvbHVudGFyeSBjb250ZXh0IHN3aXRjaCB3aXRoaW4gUkNVIHJlYWQtc2lkZSBjcml0aWNhbCBz
ZWN0aW9uIiBmcm9tCnNwYWNlbWl0X3AxX3Jlc3RhcnRfaGFuZGxlcigpOyB0aGF0IG9uZSBpcyBm
aXhlZCBieSBUcm95J3MgInJpc2N2OgpkaXNhYmxlIGxvY2FsIGludGVycnVwdHMgYW5kIHN0b3Ag
b3RoZXIgQ1BVcyBiZWZvcmUgcmVib290L3NodXRkb3duIgp2NSwgYW5kIHdpdGggaXQgYWRkZWQg
My8zIHJlYm9vdHMgYXJlIGNsZWFuLiBUaGUgYnVzIHJlc2V0IHBhdGggY2hhbmdlZApieSAxLzMg
d2FzIG5vdCBoaXQgKG5vIHN0dWNrIGJ1cykuClRlc3RpbmcgZG9uZSB3aXRoIHRoZSBoZWxwIG9m
IENsYXVkZSAoQUkgYXNzaXN0YW50KS4KCkZvciAxLzMgYW5kIDIvMzoKVGVzdGVkLWJ5OiBGcsOp
ZMOpcmljIE1haMOpIDxmcmVkZXJpYy5tYWhlQGNpcmFkLmZyPiAjIEJQSS1GMwoKRnLDqWTDqXJp
YwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
