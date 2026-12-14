Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722FD606A686
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 17:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A/w+rCnz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=UVl5Vc+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pgxirnLaSsnPnaC/lxl2bpwDW4lTgK9Nwg/k4UcFenw=; b=A/w+rCnzv8yHQPFPfsmzD2Yc1d
	VtHYDKehLnku95yXSO8ni4UeV7JFIle/i/YvLD5YBEzaxLGSFD+yQmoNeWpi1R82+RnQaq0TnMTJW
	OsQfypMxBLih9sM1AUkX43BLW8ayIFHavEBa5y2ouGoaEznbv1/u4jmeQoWQwF8ecTedwkwaSfHvd
	ch5BseA6fJ3FgE3ih6/1tJDwFFYSJ3E/jTUjd4W0XHaO/7V7lPmbYE/UuPJbJUZYA5wod3zLsQGuV
	0OqWfI01sScJdkB8cSx4gTi88XiNv82WzzKVokaKCD+V9SD9lquqxmvk4tdajotNMOxKWrYRemZeg
	XA6ek3rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9fV-00000008Lu9-2ZCU;
	Mon, 14 Dec 2026 17:16:57 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9fR-00000008Lse-2Okm
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 17:16:55 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id DD08E20EE025;
	Mon, 14 Dec 2026 18:16:46 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id B5AAA20D17DD;
	Mon, 14 Dec 2026 18:16:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr B5AAA20D17DD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1797268606;
	bh=9F0ajlCpeoFmlIzAshtdBXN4AhGbhBPntIVT/y7cUy4=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=UVl5Vc+b3DgTWG15A2FX1CJjlj4/CLmoAsLUH1NjtddPIMEOEs7on3Wdswr4DTgor
	 rYEV1/+mLIVXoMIzwtlDc7d7ZG9NFLFDF9AHJYksyTDAjRFUzbHJZS/2g2NrcpOsN9
	 /VEIthi4MJa5AhqR03kXpMQ0JQrZ/pq9j/4iXrHT/kgiEnnZv7E0zEKgDTph6AJgQe
	 47cY1LTZ7eXTRAzr96zi8//MW2zDNB4CjRnspDVfnDlQEQc5lg8sUWsMW5ub4RFyq8
	 o9mYV8ULyVu/cz6lCXE5HLjWoHf0Eweb/B0Mxc1xUQIkLMwVfkNFaqrokq7utIHBYA
	 1T+ov7fO2Gfpw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id WyeYYuMMKLbF; Mon, 14 Dec 2026 18:16:46 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id CF5C620EE025;
	Mon, 14 Dec 2026 18:16:45 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Thomas Gleixner <tglx@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Radu Rendec <radu@rendec.net>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	chengyang.chou@mediatek.com
Subject: Re: [PATCH] irqchip/sifive-plic: Restore enables on CPU online
Date: Mon, 14 Dec 2026 18:16:24 +0100
Message-ID: <20261214171626.1220690-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213024434.51840-1-cheng-yang.chou@linux.dev>
References: <20261213024434.51840-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_091654_078175_561EE7EF 
X-CRM114-Status: UNSURE (   7.46  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTA6NDQ6MjhBTSArMDgwMCwgQ2hlbmctWWFuZyBDaG91
IHdyb3RlOgo+IEkgZG9uJ3QgaGF2ZSBhbnkgUklTQy1WIGhhcmR3YXJlLCBzbyB0aGlzIGhhcyBv
bmx5IGJlZW4gdGVzdGVkIG9uIFFFTVUuCgpUZXN0ZWQgb24gYSBCYW5hbmEgUGkgQlBJLUYzIChT
cGFjZW1pVCBLMSwgb25lIFBMSUMsIHZlbmRvciBPcGVuU0JJKSwKdjcuNC1yYzYuIFRoZSBLMSBo
YXMgYSBzaW5nbGUgUExJQywgc28gdGhlIGJ1ZyBpdHNlbGYgY2FuJ3QgdHJpZ2dlcgp0aGVyZTsg
dGhpcyBpcyBhIHJlZ3Jlc3Npb24gdGVzdCBvbiByZWFsIGhhcmR3YXJlLgoKV2l0aCBldGgwIGFu
ZCBtbWMwIHBpbm5lZCB0byBlYWNoIG9mIGNwdTEtNyBpbiB0dXJuOiBvZmZsaW5lIHRoZSBDUFUs
CmRvIEkvTywgb25saW5lIGl0LCBwaW4gdGhlIElSUXMgYmFjaywgZG8gSS9PIGFnYWluICgxMCBy
b3VuZHMpLiBUaGUKSVJRcyByZWFjaCB0aGUgcmUtb25saW5lZCBDUFUgZXZlcnkgdGltZSwgTlZN
ZSBrZWVwcyB3b3JraW5nLCBhbmQgdGhlcmUKYXJlIG5vIG5ldyBtZXNzYWdlcyBpbiBkbWVzZy4g
U2FtZSByZXN1bHQgd2l0aG91dCB0aGUgcGF0Y2guCgpUZXN0ZWQtYnk6IEZyw6lkw6lyaWMgTWFo
w6kgPGZyZWRlcmljLm1haGVAY2lyYWQuZnI+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJpc2N2Cg==
