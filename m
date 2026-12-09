Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6290606A338
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 15:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zPieop1p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=Kk5tqtj/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wp6pi5VjgyoyVU6C4+fsOZhavU3qQyelQtC7zA5QdYg=; b=zPieop1pbL3R6IbauOMZxH8sey
	NMeCTjRKFaZkQr0qwwxjVf9UVLfEHOS+tyW1wUtkdEzIC4MVXQ3jMzpehWdKouQmzpOCIgfoHqufY
	z+gXBVn/0cRjbddIQB+TTd923RLOHGu7UaOD1z1bCsSTOctdQvw3ltMDMAK7LL4w2tBRzYkqUCrTc
	OQd7Yge6vn+B3yD6wJwRpsTgpModVb6o8xAjUbxs59vngzb6nlC4spSeVYSmzMmgve9sipCG/P2jd
	d/zZbDkO7XMfFAR5IXEXXYuu8KL/D6FSnXp3CmxC/kvMK4g8tIv3+gbjKmqqrLDOg6jNXd0E45P87
	ep4z3skQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJwt-0000000CVXo-3SnO;
	Wed, 09 Dec 2026 15:51:19 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJwq-0000000CVVv-1VYe
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 15:51:18 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id AE67820D176B;
	Wed,  9 Dec 2026 16:51:09 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 867FD20D1777;
	Wed,  9 Dec 2026 16:51:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 867FD20D1777
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796831469;
	bh=JAYMqsKYYAmLMpCuPtz/UMZPzWPsI+CCAx09WW7AFnU=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=Kk5tqtj/jF7REh2DaQCuS6/zrecAQ/3J8X/dvtQPargRblIq5+gM+NPa9W74EAx+i
	 MMDeHfXGC7z66Ouf5aevQKlT9rPkJzWbnsQJ7COfxSpe3dpsbdz9BKGwEmGRaoqxy2
	 eK/eOIsr4S/u6jQlo2OejHy/DbxYKgE4rEeZkhVP22pMAZGRzpcG/aDDMHoPMWp1bR
	 irDjHU59EW9z7wq/UC9CApccSsifeYnKUVMYH0M9UJb2FnWJHp6+C0gRo6wOmsq9c8
	 IjestKXO84t1ZrdT8nzBld6B1mcLALqj8r53nFoZyReRoJU/lmavfTAF2sDNSQdu0Z
	 WKF5NW8DRxHOg==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id D0CLNT9ercQh; Wed,  9 Dec 2026 16:51:09 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 775CB20D176B;
	Wed,  9 Dec 2026 16:51:08 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Iker Pedrosa <ikerpedrosam@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v6 0/5] Add SpacemiT K1/K3 SoC timer support
Date: Wed,  9 Dec 2026 16:50:45 +0100
Message-ID: <20261209155047.615921-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075116_841275_1E1108AE 
X-CRM114-Status: UNSURE (   4.32  )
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

SGkgVHJveSwKClRlc3RlZCB2NiBvbiBhIEJhbmFuYSBQaSBCUEktRjMgKHY3LjQtcmM2KTogZDQw
MTQwMDAudGltZXIgcHJvYmVzIHdpdGgKc3BhY2VtaXQsY291bnRlciA9IDwwPiBhbmQgYmVjb21l
cyB0aGUgYnJvYWRjYXN0IGRldmljZSAob25lc2hvdCwKMSBNSHopLCB3aXRoIG5vIG5ldyB3YXJu
aW5ncy4gQ1BVIGhvdHBsdWcgY3ljbGVzIGFyZSBjbGVhbi4gVz0xIGJ1aWxkLApkdF9iaW5kaW5n
X2NoZWNrIGFuZCBkdGJzX2NoZWNrIGFyZSBjbGVhbi4gQXMgYmVmb3JlLCBpdHMgSVJRIGNvdW50
CnN0YXlzIGF0IDAsIHNpbmNlIG1haW5saW5lIEsxIGhhcyBubyBpZGxlIHN0YXRlIHRoYXQgc3Rv
cHMgdGhlIGxvY2FsCnRpbWVyIHlldC4KVGVzdGluZyBkb25lIHdpdGggdGhlIGhlbHAgb2YgQ2xh
dWRlIChBSSBhc3Npc3RhbnQpLgoKVGVzdGVkLWJ5OiBGcsOpZMOpcmljIE1haMOpIDxmcmVkZXJp
Yy5tYWhlQGNpcmFkLmZyPiAjIEJQSS1GMwoKRnLDqWTDqXJpYwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
