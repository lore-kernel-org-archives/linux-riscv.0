Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D41606A334
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 06:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+KUSwXn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YAA0KzQV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3rJbJaQcXHDJEoBcigviTD8jXkP+Yooowu40sIiovLI=; b=S+KUSwXn2zHKAkH/XdtGZRRxAm
	TrOIej65vuaRAo2owyQeFZJSanFOH18aiLvaso0Tgdvn36Wp65/ipNihRWZVSGdymv9ZT/ZDZi3/K
	yPK5RzY5vd/VTqNAH/16rkOEXEV0aOey1R/UZYeU/s+NVjeh9zEywgLf/vrJapOecU3oSWP2uaVzX
	+sSR9yXqwgXg+IFC62KL5YSilbw1/cWYCjZsFAWSJiRJZJ6wASusxyktvyJtI2LelmvdCbW31lQ+q
	r/xUNqivTq+bVGtYPiYgQSJD6E2ND2xOZXWmhjXDjHDsNN5cg40R0WPzPyS+J8vEWLL6olVOmOb8v
	jzcqef+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGxC-00000006lrV-0gsy;
	Tue, 01 Dec 2026 06:03:02 +0000
Received: from smtpbgeu2.qq.com ([18.194.254.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGx3-00000006lfz-02ge
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 06:03:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104940;
	bh=Udh0KePVPz2P+KEgRFK46HCNnvuPc04sotWantSTAnA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=YAA0KzQV1oyz1s+kBSdP9pTYSLj6JR+XP1RKxk7YSwTycC+6o+N/At3xhfh6PV4ur
	 znwW3E+/S7i+LTbtP6bzSt0/tXrSu9smyFgNFA7Vlud1nQcTWLDmqtvwJ5a8aDTe+7
	 ghO+IYw6ZDllTQbnwYiDMC0Ovps8DchFByrC7B1E=
X-QQ-mid: zesmtpgz7t1796104932taca65fbb
X-QQ-Originating-IP: MS52KnJRYmU0B3+3FFxARVnk3dWTMdr4pc0rKq72y9c=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:02:08 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4550521981940924734
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:37 +0000
Subject: [PATCH v4 4/5] riscv: dts: spacemit: Add the K3 APB timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-spacemit-soc-timer-v4-4-738bd5a1f8ec@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
In-Reply-To: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1594;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=7/IY874s/sYEZO78iYDi7Jrey4zx4KW/QQs4LHu1slo=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8ScdDrm1Z73n36MI5K7k1jhQam6f/vnmm63Dx8VOi7
 /42i/ts6ihlYRDjYpAVU2TpfsCzrcAnyrZAoNAXZg4rE8gQBi5OAZjI2zyGf6a/f3fY/xVLuscj
 oDZpTtnHRdPzNxo0Gs/IaHQ+1BGvz8zI8ONrXvFU5+nbfwtd3P2Pqc4tImHLAdWtQpFfnTLeN73
 35gQA
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: ObFHHlrAm4402bIyQrGT6st6w0fivSEd1nUyVWw5xW5f+yj6xOw1JSBo
	azlYVsYqAariFoo9B+PIRrSQ7aAA14vn0mgE6HyllUTc7dwxyol/Lc9h3bF4uOmQVWMHmPS
	LI0w71jA2sUxKK/ebDq8YIcBlJKS+il1q7vHIxYppflIZEyU00JSRL8jUlEuI1Jbg4JHA7D
	2aHjzVs/9ugO58G/iSZPsQQ84a57ypNy+mXC1pF+jI+5G81nkbuiKKQ/cYynq4Qp9Z36/6s
	Z0+fZwp4ee+SyunuuyTf6R1wfWb21wH6cAqmjGyzBqtkNacMCffh+0AFfxtZQBAsH4FycUG
	fn84l1L57HTK6JzzKTWDYxQFphySREtzLfF/COJ7n2oUSremzPaEFZr8SLcVCukqEP/TGpU
	2BqNEsoYJBN6Z4NLtjwMyqaH9E/o7sIYcLr9Hsu7Ss8Ucjh54fAXBGystdVyDQOKiivsMjM
	MLyfkbBT8JCGTDmx2Z5ZT3xaQwfwW0UY/Is4fnB2fOP/lHyKzBwYxh0hALSfgR/EkBQwTln
	TGl1tfpfKVFRJZ+AH5Ye9/LSOQYZ1Il77MKhC0p3y2P20/qq41a0xRtauP/Wc1SGOkdi1Xc
	L5qgLyY1gHP4crQqXwIPI3vJbzfkAnT+40afCXH6E2rBtnCo0594b+DJG8AOCAhx7j4eQ5f
	YmJlGiOiY5xZzKymhvTZBmxkvogMThrep7HRffibYynDqZjNvPlwzR0FefkWaqRndLsx83+
	KAFu/G6GoCGI4i5gqGwTwfMbvsHLbWj3oesb5uHU2g4TJ/3NsMexCcgfokxtqv0U4BFjbhk
	C3sjIS/r/IlcD/w1m5zjXywoYxcyNYUi0R4BAMxaiq0IWpTHuT4byAy5zagDhryLnCIDceB
	hF4q8mCMwPBZI9gPibDERCt3yVY+9UqizJ19dmx3UPFpjbKBLPssc6gXZDjVWtRLitlppVs
	sfIRQXzh7Ms5vJGFbGuTl4K+gAH1KG3hYKtCOnFBVt+Nex77EfjgrWHUWQ1PHRzfRkw6q4V
	8AYObsCFyTFJeKjq2RTHIRUhvcPAFx+NnMmpzjs+sRYZKxoaIy5QhaARj1ZMyjnwx9CeLHR
	gjjMw9RbzaOmk8yG8YA4dA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_220253_592991_6FC744AA 
X-CRM114-Status: UNSURE (   6.90  )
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
Cc: devicetree@vger.kernel.org, =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVzY3JpYmUgdGhlIEFQQiB0aW1lciBhdCAweGQ0MDE2MDAwIGFuZCBpdHMgY291bnRlciAwIGlu
dGVycnVwdCBzbyBpdCBjYW4KcHJvdmlkZSBhIHNoYXJlZCBjbG9ja2V2ZW50LiBTZWxlY3QgdGhl
IG9zY2lsbGF0b3ItZGVyaXZlZCAxIE1IeiBpbnB1dAphbmQgY29ubmVjdCB0aGUgZnVuY3Rpb25h
bCBjbG9jaywgYnVzIGNsb2NrIGFuZCByZXNldC4KClRoZSByZWdpc3RlciBpbnRlcmZhY2UgaXMg
Y29tcGF0aWJsZSB3aXRoIEsxLCBzbyB1c2UgdGhlIEsxIGZhbGxiYWNrCmZvbGxvd2luZyB0aGUg
SzMgY29tcGF0aWJsZS4KClRlc3RlZC1ieTogRnLDqWTDqXJpYyBNYWjDqSA8ZnJlZGVyaWMubWFo
ZUBjaXJhZC5mcj4gIyBCUEktRjMKUmV2aWV3ZWQtYnk6IElrZXIgUGVkcm9zYSA8aWtlcnBlZHJv
c2FtQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEFuYW5kIE1vb24gPGxpbnV4LmFtb29uQGdtYWls
LmNvbT4KVGVzdGVkLWJ5OiBBbmFuZCBNb29uIDxsaW51eC5hbW9vbkBnbWFpbC5jb20+ClNpZ25l
ZC1vZmYtYnk6IFRyb3kgTWl0Y2hlbGwgPHRyb3kubWl0Y2hlbGxAbGludXguc3BhY2VtaXQuY29t
PgotLS0KIGFyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazMuZHRzaSB8IDEyICsrKysrKysr
KysrKwogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9hcmNo
L3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2szLmR0c2kgYi9hcmNoL3Jpc2N2L2Jvb3QvZHRzL3Nw
YWNlbWl0L2szLmR0c2kKaW5kZXggZTg5ZDJjYzVjYThjLi43Yzc4ZmNlMGViZWMgMTAwNjQ0Ci0t
LSBhL2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazMuZHRzaQorKysgYi9hcmNoL3Jpc2N2
L2Jvb3QvZHRzL3NwYWNlbWl0L2szLmR0c2kKQEAgLTc3Nyw2ICs3NzcsMTggQEAgc3lzY29uX2Fw
YmM6IHN5c3RlbS1jb250cm9sbGVyQGQ0MDE1MDAwIHsKIAkJCSNyZXNldC1jZWxscyA9IDwxPjsK
IAkJfTsKIAorCQl0aW1lcjE6IHRpbWVyQGQ0MDE2MDAwIHsKKwkJCWNvbXBhdGlibGUgPSAic3Bh
Y2VtaXQsazMtdGltZXIiLCAic3BhY2VtaXQsazEtdGltZXIiOworCQkJcmVnID0gPDB4MCAweGQ0
MDE2MDAwIDB4MCAweDEwMD47CisJCQljbG9ja3MgPSA8JnN5c2Nvbl9hcGJjIENMS19BUEJDX1RJ
TUVSUzE+LAorCQkJCSA8JnN5c2Nvbl9hcGJjIENMS19BUEJDX1RJTUVSUzFfQlVTPjsKKwkJCWNs
b2NrLW5hbWVzID0gImZ1bmMiLCAiYnVzIjsKKwkJCWFzc2lnbmVkLWNsb2NrcyA9IDwmc3lzY29u
X2FwYmMgQ0xLX0FQQkNfVElNRVJTMT47CisJCQlhc3NpZ25lZC1jbG9jay1yYXRlcyA9IDwxMDAw
MDAwPjsKKwkJCWludGVycnVwdHMgPSA8MjYgSVJRX1RZUEVfTEVWRUxfSElHSD47CisJCQlyZXNl
dHMgPSA8JnN5c2Nvbl9hcGJjIFJFU0VUX0FQQkNfVElNRVJTMT47CisJCX07CisKIAkJdWFydDA6
IHNlcmlhbEBkNDAxNzAwMCB7CiAJCQljb21wYXRpYmxlID0gInNwYWNlbWl0LGszLXVhcnQiLCAi
aW50ZWwseHNjYWxlLXVhcnQiOwogCQkJcmVnID0gPDB4MCAweGQ0MDE3MDAwIDB4MCAweDEwMD47
CgotLSAKMi41Ni4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
aXNjdgo=
