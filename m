Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718F1606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 11:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hpe1tgeK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=IgobHf4X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WgHXfPxjf0I9bu7tvHhHvuOTuoZuQf87WXKqXQnm3h8=; b=hpe1tgeKR0BwErbZ3Eb7ukxkkZ
	uahK1F+m5YMJwZe8DOuP5IqBQ6nq6P8gadtGiJdQrQifOyLJM2s/0XsqHy6OnfghDXx7lsAqppdDd
	fGakZ700f3A6LSwMR2Ld0oNrukzpgMLi/4SFsLg9QwF2FFxqvtnYpSh9wBcETvK0TzmxExU+XDVIZ
	/i5emz5020T5xch14bGAMvjmDrhqsSV6x8RVhbYEkeHV4FL5dOqvN0ZNeaF6B/m7HfUCKyxhqZt1P
	HKmvtGnT1ngDLTtHNoBEMmYmcQnh4czAvqKZCE/3hgCgxa7ZU4lDUeohDBSmicKEPPRes6XlMHcXu
	/BHUjcCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyxa-00000000a1b-2UAN;
	Fri, 11 Dec 2026 11:38:46 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyxW-00000000a17-1de8
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 11:38:44 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id CFDB020B9919;
	Fri, 11 Dec 2026 12:38:35 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id A6D3520B88FA;
	Fri, 11 Dec 2026 12:38:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr A6D3520B88FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796989115;
	bh=VMvqULgg9UaJ8qf6A4TMZsLtNb9rZwrcqpSmgepbjp4=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=IgobHf4XARgeCE0wWXgYJDOSFyI3tW75QJ5ne9MkknCg1ZlnXHjv+bfXMiyR4dViC
	 SE4iD2GW6XuDCbrEDmsinr4q3fpbaI1om660D+VlrpgoeiOPUTlaCYEnaDeV7lIihg
	 dvSzr4cpvirbaqE/GkXcbqumJIJSNjhxHq5/llPndPeA9nSnGYcnStLyLpo8ZZlTHl
	 fdTP5E52wMgplr/GQdSiGmdTquQFAlZkwpKCxKiH+XKKikiLpr28JrY0U+zjkLh4Xc
	 mfki8J8spMbMiuy8l21BKfcRF2bfROUzPcOI5DoOkaDZ6o748rdXgJQaa9Nhsq4VTF
	 yJVu0OKgbtzdA==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id gCdwGBfPQfVf; Fri, 11 Dec 2026 12:38:35 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 8681A20B9919;
	Fri, 11 Dec 2026 12:38:34 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alex Elder <elder@riscstar.com>,
	Encrow Thorne <encrow.thorne@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	linux-pci@vger.kernel.org,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jingoo Han <jingoohan1@gmail.com>
Subject: Re: [PATCH] PCI: spacemit-k1: Request the Gen2 speed change once the link is up
Date: Fri, 11 Dec 2026 12:38:00 +0100
Message-ID: <20261211113814.808548-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210001915.GA1695643@bhelgaas>
References: <20261117085508.83388-1-frederic.mahe@cirad.fr> <20261210001915.GA1695643@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_033842_888791_93B4AD89 
X-CRM114-Status: GOOD (  10.75  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMDY6MTk6MTVQTSAtMDYwMCwgQmpvcm4gSGVsZ2FhcyB3
cm90ZToKPiBJdCBzZWVtcyBzb3J0IG9mIHdlaXJkIHRoYXQgdGhlIERXQyBjb3JlIGRvZXMgdGhp
cyBpbgo+IGR3X3BjaWVfc2V0dXBfcmMoKSwgd2hpY2ggaGFwcGVucyBiZWZvcmUgZHdfcGNpZV9z
dGFydF9saW5rKCkuCj4gSSBkb24ndCBoYXZlIGFueSBEV0MgaW50ZXJuYWwga25vd2xlZGdlLCBi
dXQgSSBjb3VsZCBiZWxpZXZlIHRoYXQKPiB3aGF0ZXZlciBTUEVFRF9DSEFOR0UgZG9lcywgbWF5
YmUgaXQgZG9lc24ndCB3b3JrIGJlZm9yZSB0aGUgbGluayBpcwo+IHVwLgoKSSBjaGVja2VkIHRo
aXMgb24gSzEgKHdpdGhvdXQgdGhlIHBhdGNoLCB3cml0aW5nIHRoZSBiaXQgYnkgaGFuZCBhbmQK
cG9sbGluZyB0aGUgTFRTU00gc3RhdGUgaW4gUExfREVCVUcwKToKCi0gV3JpdHRlbiBiZWZvcmUg
TFRTU01fRU4sIGFzIGR3X3BjaWVfc2V0dXBfcmMoKSBkb2VzLCB0aGUgYml0IHJlYWRzCiAgYmFj
ayBhcyAxIHVudGlsIHRoZSBMVFNTTSBpcyBlbmFibGVkLiBJdCBpcyB0aGVuIGNsZWFyZWQgYXMg
c29vbiBhcwogIHRoZSBMVFNTTSBsZWF2ZXMgUHJlLkRldGVjdC5RdWlldCwgYW5kIHRoZSBsaW5r
IHRyYWlucyBhdCAyLjUgR1Qvcy4KLSBXcml0dGVuIHJpZ2h0IGFmdGVyIExUU1NNX0VOIChzdGls
bCBpbiBEZXRlY3QsIGxpbmsgbm90IHVwKSwgdGhlIGJpdAogIGlzIGtlcHQsIGFuZCB0aGUgZmly
c3QgdHJhaW5pbmcgZW5kcyBhdCA1IEdUL3MuCgpTbyBvbiBLMSB0aGUgbGluayBkb2Vzbid0IG5l
ZWQgdG8gYmUgdXA6IHRoZSByZXF1ZXN0IGp1c3QgaGFzIHRvIGNvbWUKYWZ0ZXIgdGhlIExUU1NN
IGlzIHN0YXJ0ZWQuCgpGcsOpZMOpcmljCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJpc2N2Cg==
