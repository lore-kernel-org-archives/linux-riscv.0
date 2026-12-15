Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E315A606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 07:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=APy6FU3h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=T++uAg6Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0xGaYeTuJaa6hBLPqrL2baauV/j/AH0GYEO19XXzQeo=; b=APy6FU3hv1TV6FDdsbb9vrH8+g
	6yNuFCZBwI6eIORtqVosVWmBkV4eWEWRl9J1pwtsFRgTbvPHTk+rmH9y/7QX7Cy31W1wNWk9jkyPU
	F1PheepaCLwLAdrlHm3i3y9ml1vaCFhkQstrqSMEvb9gQVLwvQjBZTThucxhXR30yO7exaxxQgGIH
	KmBA6owSlLiYEIMjzsyoO/BrEdU79SdRZJJgRJrfDyk2Zo35HiuMn8JYmXdBegOtQkut9Xs1hAHSc
	OcYavl0cLMm4OaKvEHzFvohQo3T7BYHHWcwOui4ToYYbF7hldbiZNaN8FDF8tGjIoXN23BoWpJQb0
	PCBliTJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMgB-00000009luC-0lc9;
	Tue, 15 Dec 2026 07:10:31 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMg8-00000009ltl-0IGs
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 07:10:29 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id DD83A20D17EB;
	Tue, 15 Dec 2026 08:10:24 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id B6B7F20D4CB7;
	Tue, 15 Dec 2026 08:10:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr B6B7F20D4CB7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1797318624;
	bh=kpNLWwDLIVMUvlxTyO9GA6bzJCCaLbycAEERSb0RNPs=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=T++uAg6Z6CffKTrckKyCcDVv2RH24r9BjHSr0geo9qxomqVAbAJDcbiRAiyLk7FyV
	 zpKnR7AeeY6Xe9vNYq5cxaC3NnSEzxYbeydMLrQAkOGoKZvYf1/oZf3SwBcaykBuTC
	 Ws70tmIAtjKrv6bfG23T+IaxamWsvbb/nBzF2Og7uvoiFVGD5xsIZRFeiwRcqOb2a1
	 OfBxN7MiYewsQzyZR6IiAWNzDlyRnItYqpyRHa1nZNYYcusUvEan4AXDMDbvaD8nMg
	 2Vv1fSmqtFkVw5cuRaf40q5qoyQhJq7ZQX5GVKHIusXeF/oMafFKh2p6z51KsgWaKr
	 FujaptyidLLHw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id Ogd6j9NY3kxL; Tue, 15 Dec 2026 08:10:24 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 0A66620D17EB;
	Tue, 15 Dec 2026 08:10:23 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Tue, 15 Dec 2026 08:09:59 +0100
Message-ID: <20261215071001.1281091-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214095908.40719-1-varadi@v-m.hu>
References: <20261214095908.40719-1-varadi@v-m.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_231028_251396_4BD1161C 
X-CRM114-Status: UNSURE (   7.29  )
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMTA6NTk6MDhBTSArMDEwMCwgSW1yZSBWw6FyYWRpIHdy
b3RlOgo+IC0gSGFzIGFueW9uZSBzZWVuIHRoaXMgb24gb3RoZXIgSzEgYm9hcmRzIChCUEktRjMs
IEp1cGl0ZXIsIE11c2UgUGkpPwoKTm90IG9uIGEgQmFuYW5hIFBpIEJQSS1GMyAoMTYgR0IpIHNv
IGZhci4gTWFpbmxpbmUgdjcuNC1yYzYgd2l0aCB0aGUKU3BhY2VtaVQgZHQtZm9yLW5leHQgRFQg
KHNhbWUgazEtb3BwLmR0c2ksIGNwdS1zdXBwbHkgPSBidWNrMSksIHZlbmRvcgpPcGVuU0JJIChT
QkkgaW1wbGVtZW50YXRpb24gdmVyc2lvbiAweDEwMDAzLCBsaWtlIHlvdXJzKSwgY3B1ZnJlcS1k
dCwKeW91ciAiY2h1cm4iIGxvYWQ6CgotIHNjaGVkdXRpbCwgNjAgbWluOiB+OTQ1ayB0cmFuc2l0
aW9ucyAoYm90aCBjbHVzdGVycyksIG5vIGZhdWx0Ci0gdXNlcnNwYWNlIGdvdmVybm9yLCByYW5k
b20gT1BQIG9uIGJvdGggY2x1c3RlcnMgaW4gYSB0aWdodCBsb29wCiAgKH4yNDAgY2hhbmdlcy9z
KSwgMzAgbWluOiB+MjAwayB0cmFuc2l0aW9ucywgbm8gZmF1bHQKLSBzY2hlZHV0aWwgKyBjaHVy
biBzdGFydGVkIDMxIHMgYWZ0ZXIgYm9vdDogNSBtaW4gY2xlYW4KICAob25lIGJvb3Qgb25seSwg
bm90IGEgYm9vdCBzZXJpZXMpCi0gc2NoZWR1dGlsICsgY2h1cm4sIDEyIGg6IH4xMC41TSB0cmFu
c2l0aW9ucywgbm8gZmF1bHQsIG5vdGhpbmcgb24KICB0aGUgc2VyaWFsIGNvbnNvbGUKCmJ1Y2sx
IGZvbGxvd3MgdGhlIGZhc3RlciBjbHVzdGVyIGFzIGV4cGVjdGVkOiAwLjk1IFYgdXAgdG8gMTIy
OC44IE1IeiwKMS4wNSBWIHdoZW4gZWl0aGVyIGNsdXN0ZXIgaXMgYXQgMS42IEdIei4KClNvIGVp
dGhlciBpdCBkb2Vzbid0IGhhcHBlbiBvbiB0aGlzIGJvYXJkLCBvciBpdCBuZWVkcyBtb3JlIHRp
bWUgb3IKc29tZXRoaW5nIGluIHlvdXIgc2V0dXAgKHRoZSBBcm1iaWFuIDcuMy41IHBhdGNoZXMs
IDQgR0IgUkFNLCB0aGUKYm9hcmQncyBQTUlDL2J1Y2sxIGJlaGF2aW91cikuIEkgY2FuIHJ1biBz
b21ldGhpbmcgZWxzZSBvbiB0aGUgQlBJLUYzCmlmIGl0IGhlbHBzLgoKRnLDqWTDqXJpYwoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
