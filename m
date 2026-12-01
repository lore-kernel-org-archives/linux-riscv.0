Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738B9606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KuxKuNyq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=qoXC3uuQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tBJMPLjAmr2XX/g0pHhxFGc7XjaJy2JePdf26j1tifo=; b=KuxKuNyqGZ/+vk0WUNMLhFHrFn
	atmoj91o327KmzJ0/mXV7WVGnrdqVpTEjmYkCMug2Thk8US/aWD9jNW52Kb/tvm3zg7aG0ih3uXgl
	CbZrW1JLTxjpZEUuZ2Iby/H62dhX4yGhClhfycsZ20Kg+cZ4E5ZXv9ZR/qHd/DZg8De0960Hso9P6
	BItv/Q51hAd8+N/mTdbE9a6h+FCnJ7OAOeaFEjXnQSC3ixIE5Rmy4i4kViRB6CYlpJIrltTSh4KGg
	h6ho0fqNq6xKpUre4f93JhmQ5dvZKpDAmYup683gBCs9brsy0TmyLLxFAWF+sYq5JafUiMDDUNX/W
	qDhl2fEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK5-000000092Hv-3W94;
	Tue, 01 Dec 2026 18:11:25 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK3-000000092GN-1a1T
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:11:24 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id C451C20D4CBB;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 9C68B20D4CB6;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 9C68B20D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148681;
	bh=t/1Ic+3iFTwfejt6O4amO5kf489FVZ8JEN/iSpDMjs0=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=qoXC3uuQScIHWXHPLyGEa0ZS+IH4eSLZVIp72iwMT5VXKt/EUIXU6dwrDp4TIhAOb
	 QT3K6XGjaSnlSk6z9HlLR89ok62s0EM0qOkNmCnc8G9rfGQO2xn69mnEEWCMeESbMm
	 8ONjv67rDp5nmyTeUBLRWM4DeN8DQGzehjV3N2xvZhFRpbahevLp4IfGHGT7dyG+/j
	 bXwKJPVt/Hyn2iPo3Fcb7oVXWYaqqplL0nu6rLh4aohKzSB1mk9cyS83oiQjOVmueL
	 Pcv/5Bpuu7w0vDtDAb53MRLqsOA9yrXqlVTtmXL1jHqEzp2vpp877hCBeS5dk1hx/O
	 ETTeuB2l7gA3g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id MHPLkxxWT3Nn; Tue,  1 Dec 2026 19:11:21 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id D2CFC20D4CBB;
	Tue,  1 Dec 2026 19:11:20 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Liu Changjie <liucj1228@outlook.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	linux-can@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0 controller
Date: Tue,  1 Dec 2026 19:10:44 +0100
Message-ID: <20261201181104.1436476-2-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101123_568878_EB0BDF5F 
X-CRM114-Status: UNSURE (   4.82  )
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

SGkgTGl1LAoKVGVzdGVkIG9uIGEgQmFuYW5hIFBpIEJQSS1GMywgdjcuNC1yYzUgKHBhdGNoIDMg
bmVlZGVkIGEgc21hbGwgbWFudWFsCmZpeCB0byBhcHBseSB0aGVyZSksIHdpdGggY2FuMCBlbmFi
bGVkIGluIHRoZSBib2FyZCBEVC4gVGhlIGNvbnRyb2xsZXIKcHJvYmVzIGF0IDgwIE1IeiwgYW5k
IGluIGludGVybmFsIGxvb3BiYWNrIG1vZGUgMTAwLzEwMCBjbGFzc2ljIGZyYW1lcwooNTAwIGti
aXQvcykgYW5kIDEwMC8xMDAgQ0FOIEZEIGZyYW1lcyAoNjQgYnl0ZXMsIDEvNSBNYml0L3MpIGNv
bWUgYmFjawp3aXRoIG5vIGVycm9ycy4gTm8gdHJhbnNjZWl2ZXIgb24gbXkgc2lkZSwgc28gdGhl
IHBpbnMgYXJlIHVudGVzdGVkLgpXPTEsIGR0YnNfY2hlY2sgYW5kIGR0X2JpbmRpbmdfY2hlY2sg
YXJlIGNsZWFuLgpUZXN0aW5nIGRvbmUgd2l0aCB0aGUgaGVscCBvZiBDbGF1ZGUgKEFJIGFzc2lz
dGFudCkuCgpUZXN0ZWQtYnk6IEZyw6lkw6lyaWMgTWFow6kgPGZyZWRlcmljLm1haGVAY2lyYWQu
ZnI+ICMgQlBJLUYzCgpGcsOpZMOpcmljCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJpc2N2Cg==
