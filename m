Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2304B606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 06:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgVKdL0l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ESbeXsKc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kjZAvbED0kp6qJArY82y6rP7o14ScjpGXQQNxRVnOWI=; b=RgVKdL0lIdz7/Le+1YNJRz1lDS
	POiovjiuontob3ZWIDySRBFf9VVgSDV7jcsbQ6cLc8aTaWvq5t6727UmCfe8vkmEOg3zR3w64rapN
	uEJlR0QSuBqBcEoXohUCnyx9RgZmHVovLkklpnrfZZUJsiiMEsIqUPprdqVIPjAemgA1X4aZAcmcZ
	9SLvZPfA7M0az5SNbkCqu9EHHTjUSlugxsD8h8xmQOilNL6ITQtdhwy15NrHWQCFWNGm1EIgCrgW8
	Wkn5QwgCZlyEc+E9ZDRe9QQRMUt0Lv0L60FffDIlLZW16SUt3v3e/poFDiU6K2PBh88/rNeFMJYaW
	r+syGrZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGz1-00000006mhR-2ThJ;
	Tue, 01 Dec 2026 06:04:56 +0000
Received: from smtpbgeu2.qq.com ([18.194.254.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGyj-00000006mbG-0WOR
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 06:04:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796105056;
	bh=5hoT0tawANfYNRlTToDt4wHxRnNxhy8CE3SjaWoNWYM=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=ESbeXsKcT5YpgZ5UdQ8BpW9BCGoLP+gPVig2Wh63wUyRjI1kFxHqv+749lfE14Z8F
	 XYwmiKFthYJw3q/VHoCUNh8cfpqaD1IPv3P7WyFlhReK34fkUfJ3XleBXhNk0b+NSl
	 ZnOLoifeL0hMh0oIiZDqj0RUmkXMCFTLC9fEFukM=
X-QQ-mid: zesmtpgz7t1796104937t7887791a
X-QQ-Originating-IP: HY6AGjaOpRgxUV1wLcG6UUuiVVDG9QaIzRCT/AWY5YQ=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:02:13 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16934920113742173125
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:38 +0000
Subject: [PATCH v4 5/5] MAINTAINERS: Add entry for SpacemiT timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-spacemit-soc-timer-v4-5-738bd5a1f8ec@linux.spacemit.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=HBXEoPOHmDtFT3VPUP7j1kRQRFp1AgaVrioeO5rId9Q=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8SceNWfziFHedj3/+NKK58+qDVaEPpom8tuSv5S9T+
 hpgtUmto5SFQYyLQVZMkaX7Ac+2Ap8o2wKBQl+YOaxMIEMYuDgFYCLJxxn+2Vck3uGdfeX2Wt0y
 wfszN1ckXIrec0io8hDDK65FD4zvzmJk6LW6Yi0T3inhxhvMuYdhocOUvx+kj23/Wp6dbMmx8HY
 JLwA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NMmJpeSXIGQN2+STAnMsYH5y2AWRjm6chjQ8Nlg6EHREwh1oMT5iGJzs
	Dc56SRC/Rt884E32PLosGBbNHHmDXYil2FY00X2kyw2fwcKectr47P1BeAMa9rXWEEnGnSD
	I5WkFlIUCYG4y4RPW+65Q80PwB/i8DD/UzVBsRtoL3jW0z3SKthWZOVuyCb6OlUcoblHa8b
	NaePr00jzIK5zFUhe3KVxLgDA0E27uPZz8mJZM1Dc9bDWCoAKyYQvLGbyVbTL8aJLs/UhF7
	YptE9W1D60LcfH7vCUYvoXWC5kaq3VuJrHII+21zGfnC39AQ1ycNF90HxwRhkUv1N/MYhF0
	+XM75sJ6RVtx2XIxBbj57QAXXbOCroBASSKOmrgKSikZwTD7qkXfonIJZz+0MHR+lLu5SId
	hL810QcK4UlNx4XgiL0ENON03AJ/UjBgURzDT+ugTMgzl9K+dTa+CCW+bfTtSQ5BMFgd0kH
	jZNyvCGFmXB4Fln2H/l2qvpp6wyvxS0mkGKAs3LpnvGuVoeTPDYK2LZP797UMQTkKcN/QsI
	IGkg/jghyo6XTaObrK+oHQa1q4rQmMrc9SGAPXsf5I3UTzPEoruvDxWmS9Kyu4Svrrjty7Z
	VlywZkmqq35ifSbm/smWpdnzrDMCNepfdYSLdsvT77hgXfHnyTnxDxoIG1XFTDpw39TVWs4
	H5g9y4j8zTmXOyd1ZBvuPh4aY6JsKqp+Da806YH9bMBUJ1DlscwFJf5NxgjXOZBH783BnhA
	se2jbx7cmUsSzb2k5H2IiMkrVnHfQang8TG7eVE5gXqcgNy5WmJIbh2je6OzNJCTKk3E6mk
	ankcwCjr5nI4Zt20sFMBr+GJfaz5a2fvQLlRMBPbIM3fO01T4moPEn2JKH9IpvNUoUO8v5k
	2NYip856Ax1mJR2SqG3pVwgsSl0kOywfb6kSx6tffgmwX8m2rkEzaVQH9R18+cEQAS6KDEL
	rAznvfnfVE99RdNaGz7tXtgWXCHPXTmn5k5kSCZT534lP2Zp4woTuOqjDY9Ux9IX71LeIuV
	nZtbg1Dx5pouk6hWizu5iiz9mU6iF4HBnjcPNConKX6RmYXZNH1CKe5nty/D+c/Vqsjov05
	+81Lqfa9A3pITXCJ2qMJ1m/FTD/DD/sd/Td9M3Jj7VQ
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_220440_874333_513DC38F 
X-CRM114-Status: UNSURE (   7.38  )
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

QWRkIGEgbWFpbnRhaW5lciBlbnRyeSBmb3IgdGhlIFNwYWNlbWlUIEsxL0szIHRpbWVyIGJpbmRp
bmcgYW5kCmNsb2Nrc291cmNlIGRyaXZlci4KClRlc3RlZC1ieTogRnLDqWTDqXJpYyBNYWjDqSA8
ZnJlZGVyaWMubWFoZUBjaXJhZC5mcj4gIyBCUEktRjMKUmV2aWV3ZWQtYnk6IElrZXIgUGVkcm9z
YSA8aWtlcnBlZHJvc2FtQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEFuYW5kIE1vb24gPGxpbnV4
LmFtb29uQGdtYWlsLmNvbT4KVGVzdGVkLWJ5OiBBbmFuZCBNb29uIDxsaW51eC5hbW9vbkBnbWFp
bC5jb20+ClNpZ25lZC1vZmYtYnk6IFRyb3kgTWl0Y2hlbGwgPHRyb3kubWl0Y2hlbGxAbGludXgu
c3BhY2VtaXQuY29tPgotLS0KIE1BSU5UQUlORVJTIHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9NQUlOVEFJTkVSUyBiL01BSU5UQUlORVJT
CmluZGV4IDkzYWJiYjMxNTA2NS4uZTYwN2U5Y2IwN2EwIDEwMDY0NAotLS0gYS9NQUlOVEFJTkVS
UworKysgYi9NQUlOVEFJTkVSUwpAQCAtMjYzNzIsNiArMjYzNzIsMTIgQEAgUzoJTWFpbnRhaW5l
ZAogRjoJZHJpdmVycy9yZXNldC9zcGFjZW1pdC8KIEY6CWluY2x1ZGUvZHQtYmluZGluZ3MvcmVz
ZXQvc3BhY2VtaXQsazMtcmVzZXRzLmgKIAorU1BBQ0VNSVQgVElNRVIgRFJJVkVSCitNOglUcm95
IE1pdGNoZWxsIDx0cm95Lm1pdGNoZWxsQGxpbnV4LnNwYWNlbWl0LmNvbT4KK1M6CU1haW50YWlu
ZWQKK0Y6CURvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy90aW1lci9zcGFjZW1pdCxr
MS10aW1lci55YW1sCitGOglkcml2ZXJzL2Nsb2Nrc291cmNlL3RpbWVyLXNwYWNlbWl0LmMKKwog
U1BBTklTSCBET0NVTUVOVEFUSU9OCiBNOglDYXJsb3MgQmlsYmFvIDxjYXJsb3MuYmlsYmFvQGtl
cm5lbC5vcmc+CiBSOglBdmFkaHV0IE5haWsgPGF2YWRodXQubmFpa0BhbWQuY29tPgoKLS0gCjIu
NTYuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
