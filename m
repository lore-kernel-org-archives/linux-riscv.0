Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D5B606A326
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 14:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LMZ/KLe6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=hgBR3t6W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5PDzti/Vz/NlkopNvqAnXVmbWUZyuHT8TpberLm5q64=; b=LMZ/KLe62uj2lim0XO6dPJJA4n
	+rrLDRnNxrB0C3FGSIS3ylLtJJ4NWxqaPIpZv4/2wo1o2Q1fCZl4r0+Y8IbTkXOpzpFPRHbchw38d
	jKLCSvQuDrIouuc9lTU6bC/kBzfRVobCxVRgmWefgniX4AfenwyWGBfmLe3iuOYRAT5lN4Z0nn2jG
	5BoYva3S/k6IGzozqHdMdAgfivJsq1V8gK++bC+jXhbv9yxRMRJk07bLmA/Krp83ELb9K/refNLDF
	eydH0KhCLD/uerD0cRelovMMqI4XPBbRZMHR7r9GZMjKjX672GcDdsCUvsCEnBgFewbmfCDxEAYrA
	Z8g7Wfiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZWC-00000005wm7-3EX9;
	Mon, 07 Dec 2026 14:16:40 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZW9-00000005wk6-04Sq
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 14:16:39 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 1C9AE20D7CCF;
	Mon,  7 Dec 2026 15:16:30 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id ED36120D7CD2;
	Mon,  7 Dec 2026 15:16:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr ED36120D7CD2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796652990;
	bh=vtj71DRnJryXMO//1dmOucCO7XauUz/o5AtgDvS7jFA=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=hgBR3t6WQhARGZ3krhSaSiT0KJ76TwCNXEYU4ojgmPEQgS9pu/CdcHleArt8htb0H
	 tZVZSEXiTCovzY0XMzi+2rOziomuTp80gn/yVXJNcy6R55qTcSXMELayS0D4Ocvry8
	 7/SFUkK7n5IGrMScUxtMVALOUP2C/1RL++31ZBB2jmIzTuH/PNADXAZT61Thrgicvy
	 oz7L5DeH5Z6L3EREKoVRB+4L8s88L6vx6C48QyM9oMb0lS1X5S7KPXPpAj64YzcwxH
	 6M5dmPE9+xCbPmIksCBPrOnNIeBwRKaUnQHbxOZfwsx3vO9DJDvf4iBWP78F5j8al9
	 lAsdLSuKC7NrQ==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id QL_nli0Hs1ns; Mon,  7 Dec 2026 15:16:29 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 6D25020D7CCF;
	Mon,  7 Dec 2026 15:16:29 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Ananth Jasty <ananth@openrv64.org>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 1/1] riscv: fix FP state corruption during sigreturn
Date: Mon,  7 Dec 2026 15:16:04 +0100
Message-ID: <20261207141605.415834-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-riscv-sigreturn-fp-state-1-5ccd3a25d31e@openrv64.org>
References: <20261203-riscv-sigreturn-fp-state-0-5ccd3a25d31e@openrv64.org> <20261203-riscv-sigreturn-fp-state-1-5ccd3a25d31e@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061637_505894_BBBD84D1 
X-CRM114-Status: UNSURE (   3.52  )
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

SGkgQW5hbnRoLAoKUmVwcm9kdWNlZCBvbiByZWFsIGhhcmR3YXJlOiBCYW5hbmEgUGkgQlBJLUYz
IChTcGFjZW1pVCBLMSwgOCBjb3JlcywKUFJFRU1QVCkuIFRlc3Q6IDMyIHRocmVhZHMgaG9sZCBm
MC1mMzEgKyBmcm0gaW5zaWRlIG9uZSBhc20gbG9vcCwgYQpwZXItdGhyZWFkIHRpbWVyIHNpZ25h
bCBldmVyeSA1MCB1cyBzZXRzIGFsbCBmIHJlZ3MgdG8gYSBtYXJrZXIsCjYwMCBzIHdpdGggZGlz
ayBsb2FkOgoKICB2Ny40LXJjNiB3aXRob3V0IHRoZSBwYXRjaDogMTIyNSBjb3JydXB0ZWQgbG9v
cHMgLyA5My44TSBzaWduYWxzCiAgdjcuNC1yYzYgd2l0aCB0aGUgcGF0Y2g6ICAgICAgIDAgY29y
cnVwdGVkIGxvb3BzIC8gOTQuOE0gc2lnbmFscwoKKEFybWJpYW4gNi4xODogNDM1MSBjb3JydXB0
ZWQuKSBUaGUgYmFkIHJlZ2lzdGVycyBob2xkIHRoZSBoYW5kbGVyJ3MKbWFya2VyLCBvZnRlbiBv
bmx5IGEgcHJlZml4IG9mIHRoZW0gKDgtMjEgcmVncyksIGFzIHlvdSBkZXNjcmliZS4KcmlzY3Yg
a3NlbGZ0ZXN0cyAoc2lncmV0dXJuLCB2ZWN0b3IpIHBhc3Mgd2l0aCB0aGUgcGF0Y2guClRlc3Rp
bmcgZG9uZSB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSAoQUkgYXNzaXN0YW50KS4KClRlc3RlZC1i
eTogRnLDqWTDqXJpYyBNYWjDqSA8ZnJlZGVyaWMubWFoZUBjaXJhZC5mcj4gIyBCUEktRjMKCkZy
w6lkw6lyaWMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
