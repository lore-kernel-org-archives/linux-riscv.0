Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234E7606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Aotbw6A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=SMiAOa8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rPr+4So0nVs9zeY/nGS0U5ynC/DCWXTHwxosZjQ9oBs=; b=1Aotbw6ABtTh7b0NRhhBazGAYo
	JpH8AplQLDC+QVnrVDgq48wVq7qces9Jlg6vGprqPa2/764Wjw/dwo3zglLPmUWj5Pr407ZGGK/ET
	GiV7d3mtzqIb5on8+fop92CXQ5ClDKTxaD5qtp5bskkyvitBz2knxRtx35YIRQ4RRsdpMcep5gEJb
	eQipJ5r/jyygwiJ/+wngf47+8UX0TsBwbIgeM+cs70MpBliEGbGBiAnNpgB5AT3TWq00bDPcyOKrL
	89pc+1ts/uUDaFtDDlPwM8pGhqU1sTkiFvh0+W/mXNBOcCotLkwD2g94fUXaV3xHEFHNodA7R2IZc
	mxXy8Eyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK5-000000092Hg-39By;
	Tue, 01 Dec 2026 18:11:25 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK2-000000092GF-2q3g
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:11:23 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 0415F20D4CB1;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id D0E5620D4CB6;
	Tue,  1 Dec 2026 19:11:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr D0E5620D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148680;
	bh=tdb/dpl3nenqCwpe26HgkKBHRE/q/HzKrh8SoMGigE0=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=SMiAOa8kZzoiEz5kONvHWw5PabCrRoAn1FOfUFiflwrH1jBQ/F/vUqd2/IN0rOlY/
	 4jiqmYY1WA17VCsDT+wI0tC16u9sOri3enCX4H1LNNquz6ecCgsoJcLLjVL/nf/g7h
	 sCZ4jvRzI1y+IPw0tBdV3VzBfa4e34L78Wh/ZSO47SsOrh8Bi5sEqHs8yL3qv1+Co/
	 uz71+LIYFmWs3E0dWkalEjgtMTdYORVoVQn8+P3WeMHGQ2RPGgZA7R67rN5MJcif8t
	 Q6a5tuk2szveY59R942vy03VQUdfOhfQUK8YbnYUe3biSQ+taatQP8eNUOpsBosfKK
	 5bPobg8IfpqqA==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id VeH-diTzsugz; Tue,  1 Dec 2026 19:11:20 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 1AD7320D4CB1;
	Tue,  1 Dec 2026 19:11:20 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Oleg Nesterov <oleg@redhat.com>,
	Andy Chiu <andybnac@gmail.com>,
	Eric Biggers <ebiggers@google.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH v1] riscv: fix missed update on an interrupted RMW of regs->status
Date: Tue,  1 Dec 2026 19:10:43 +0100
Message-ID: <20261201181104.1436476-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130220217.2422005-1-tchiu@tenstorrent.com>
References: <20261130220217.2422005-1-tchiu@tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101122_868295_45DC06D8 
X-CRM114-Status: UNSURE (   3.50  )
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

SGkgQW5keSwKClRlc3RlZCBvbiBhIEJhbmFuYSBQaSBCUEktRjMgKFNwYWNlbWlUIEsxLCBWTEVO
IDI1NiksIHY3LjQtcmM1LiBUaGUKcmlzY3Yga3NlbGZ0ZXN0cyBwYXNzIChleGNlcHQgcG9pbnRl
cl9tYXNraW5nOiBubyBTc25wbSBvbiBLMSkuIEEgc3RyZXNzCnRlc3Qgd2l0aCA4IHRocmVhZHMg
aG9sZGluZyBGUCBhbmQgdmVjdG9yIHZhbHVlcyBhY3Jvc3Mgc3lzY2FsbHMgd2hpbGUKYSAyMDAg
dXMgU0lHQUxSTSBoYW5kbGVyIGNsb2JiZXJzIGYvdiByZWdpc3RlcnMsIHVuZGVyIGRpc2sgbG9h
ZCwgcmFuCjYwMCBzICgyLjFNIHNpZ25hbHMpIHdpdGggbm8gY29ycnVwdGlvbi4gVGhlIG5ldyBz
dGF0dXMudnMvZnMgbGluZSBpbgpzaG93X3JlZ3MgbG9va3MgZmluZS4KVGVzdGluZyBkb25lIHdp
dGggdGhlIGhlbHAgb2YgQ2xhdWRlIChBSSBhc3Npc3RhbnQpLgoKVGVzdGVkLWJ5OiBGcsOpZMOp
cmljIE1haMOpIDxmcmVkZXJpYy5tYWhlQGNpcmFkLmZyPiAjIEJQSS1GMwoKRnLDqWTDqXJpYwoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
