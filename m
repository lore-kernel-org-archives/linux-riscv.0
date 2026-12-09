Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE2C606A336
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 06:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V+CMvGQ/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YITvgnbX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GC/bATyxZRaTA7Dsy6XmCBkh2Lvvd4KF07b2ddkQtB8=; b=V+CMvGQ/4GklDpnT1TE3/rkotf
	PJhj6FLGsEF36rUplDVk+wGFTuxOuDAYB1bAMDHNITGhIEJoH0Ap9ZT4S/WvQhvYR1KMkB43FG2t8
	VWCKI7msPQZxdHdNk/gm0KyDd/bv9Vt6kW2IA235jQobglUGwvm7mNjJX6KE5ZOA3S3w9kGIlMA/G
	BTOTtsD2nPMcXHg5JsCQ76c3G8W+Y5HVQ+tNHOfsm8Y2Rr6dHI/A9nRaBJAPTu3cg9HeAJ5zMJPIT
	7sF6IczDrWV5K6fOcr9sQSXX5maB8fKqTm1lQVO0PxUVSgmIIUqxtfdK4/4xPMEIu3Tf9G3CBBwp5
	+16fT12Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAwK-0000000AwMv-187O;
	Wed, 09 Dec 2026 06:14:08 +0000
Received: from smtpbgbr2.qq.com ([54.207.22.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAvp-0000000AwEp-1NlN
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:13:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796791;
	bh=yRcvuVXWN3PygZxPmf3RysNd/BjqiBlwGpVn/bvwSqU=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=YITvgnbX44SvdkQHpO0vxRwGJy/0NMg1T4x1CZb3k5UPadg94q84Uo3S4Ue6jY8Hw
	 YfEfHyYC6Ckj6UbDx+PCobGAaJwHanQ+QOd87WcnfOlWLfH1MHMJewxCC1bCBm6Ipj
	 RXX9yhmYS5HAAj0Lpqtx79J3IrNKTD1KJfF6JkUk=
X-QQ-mid: esmtpgz12t1796796784t173731e2
X-QQ-Originating-IP: IvS1EWh5ASFrfFK/wuidwe2vDkPrfFjJGHHslQvQMgg=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:13:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16055686995512977754
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:47 +0000
Subject: [PATCH v6 3/5] riscv: dts: spacemit: Add the K1 APB timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-spacemit-soc-timer-v6-3-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1525;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=HN0SZ1xhrNfuLss9rehl48gEkBQ6DlYUt6bNyLF1vVI=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH2O38LPnyLwsKNt920/BQ1ijkjtRZMPchuSfyy7G/
 Y0PbwjuKGVhEONikBVTZOl+wLOtwCfKtkCg0BdmDisTyBAGLk4BmEgII8NfmWuqfDYfPFqTa/23
 1O3eqt/RIrN19qJPt701lWSu+GRdYWT4nKTLp7eqx+9TxO38u8JZ0zerss24zPPZtXa23onpZ26
 yAwA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OJxrSQW+uqfyIJAoQcjufFKfAMMlOXiKKmkQbGML/lJ1R3KIJjiIdd5Z
	9aGiadjMIW8xIzUyiRQ9kDAV818qJGu1WFwPF4Yt4MhKkr3YPMO1J7wXs4Mq1e5iJpGdL/+
	TZ7J6YKYavYSRtVy/5liAAGDT1dCWkpllqXAUHmwpJqji2WOXOw0Ak+QvxqMt1AhqDkfR8n
	ODagmOyvOqJsCiVJ+Wtr0LS7eL8zEr9vLb54oLAYbLeQmH7LhquIT3miSRX2npuDzUIwWDE
	YxhZ0ZgJznmt1hvauXzVbkMV7LBA8sJ7bQIiwqk6RViIWTwK8fbzOhiu4aNUTQRjWys/Gyk
	v8FUuic06ABjhoxjMgHJHm2ThaAqHZpEOw2eSqZmOZbPq/7i2eENKtCPGyCEXm8XnWhT4aT
	xvKbMyEUA2VG/mdtfcye6ULiD7IRGGPzcuNvWPMLt8NVJDRGSr7MU1tM1q42NLj75C8OuSp
	cwKws1Uj7RnXSPI68x5+jv3frEFuAdUj0jMhuwknwyfiExx0zswPp2GVoFEFWGEUqTm3VNo
	XUmldbmgB7oejy3eriiMeThQ1Sh5BFpMWhzvIwpBoO8olulb1Or6bElx/xGNPJyfx0Ej6yI
	EH354IRXBguYn4D4YXd3LIUirmNs40H+5HbCLAbFWjjB1zKnovgPKB8Fqyare+hcc5TjQoi
	RHhB+qCl+XATQ6ab3LfaVBgpBm4lWJxxF3ZNPTj7JDm2GswDxeaSmbpvv83SuJ7wK9MOiTf
	2B33zU1InK0xxKh3IXrwm2yLnqacOC0Kc9sCREPXgVWxql0g7Cn6LKeYn+y23v8oUn23ACf
	8Iffoar40gm+BsYLnsM7Q8Jw6LazcwsbU8y5IeOpRPW9+rXGI4ZvNN82pDUeUmTvxp6zZNG
	NeAJzRmyG6/3HXENYOalqLUVVfElduw3XLG+GS2AwFOck4KbeUbFFwJdgu+bYVrahVspi7U
	fWpJGdudO+PVielp2DJai5yvy9davVDx3X5i6lGP1XW0DwGV+4opZG8+v/+/uVoCN1rlSzp
	JbGisBSRDYdQrnhLNCNRfDgdlwIiuupZVcT/CSC8vLJ7ZOAhW0SpEhFxwGtwMy5V4xM6btI
	vdwC5X9T+98
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_221350_017200_80984D4F 
X-CRM114-Status: UNSURE (   8.29  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVzY3JpYmUgdGhlIGZpcnN0IEFQQiB0aW1lciBibG9jaywgc2VsZWN0IGNvdW50ZXIgMCBhbmQg
d2lyZSB0aGF0CmNvdW50ZXIncyBpbnRlcnJ1cHQgc28gdGhlIGJsb2NrIGNhbiBwcm92aWRlIGEg
c2hhcmVkIGNsb2NrZXZlbnQuCkNvbm5lY3QgaXRzIGZ1bmN0aW9uYWwgYW5kIGJ1cyBjbG9ja3Mg
YW5kIHJlc2V0LCBhbmQgc2VsZWN0IHRoZQpvc2NpbGxhdG9yLWRlcml2ZWQgMSBNSHogaW5wdXQg
Zm9yIGEgc3RhYmxlIGNvdW50ZXIgcmF0ZSBpbmRlcGVuZGVudCBvZgp0aGUgUExMcy4KClRlc3Rl
ZC1ieTogRnLDqWTDqXJpYyBNYWjDqSA8ZnJlZGVyaWMubWFoZUBjaXJhZC5mcj4gIyBCUEktRjMK
UmV2aWV3ZWQtYnk6IElrZXIgUGVkcm9zYSA8aWtlcnBlZHJvc2FtQGdtYWlsLmNvbT4KUmV2aWV3
ZWQtYnk6IEFuYW5kIE1vb24gPGxpbnV4LmFtb29uQGdtYWlsLmNvbT4KVGVzdGVkLWJ5OiBBbmFu
ZCBNb29uIDxsaW51eC5hbW9vbkBnbWFpbC5jb20+ClNpZ25lZC1vZmYtYnk6IFRyb3kgTWl0Y2hl
bGwgPHRyb3kubWl0Y2hlbGxAbGludXguc3BhY2VtaXQuY29tPgotLS0KIGFyY2gvcmlzY3YvYm9v
dC9kdHMvc3BhY2VtaXQvazEuZHRzaSB8IDEzICsrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCAxMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFj
ZW1pdC9rMS5kdHNpIGIvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS5kdHNpCmluZGV4
IDU0MmJmYzBkMTlmNS4uZjhiZWU3NDkwYmIwIDEwMDY0NAotLS0gYS9hcmNoL3Jpc2N2L2Jvb3Qv
ZHRzL3NwYWNlbWl0L2sxLmR0c2kKKysrIGIvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9r
MS5kdHNpCkBAIC01ODMsNiArNTgzLDE5IEBAIGkyYzU6IGkyY0BkNDAxMzgwMCB7CiAJCQlzdGF0
dXMgPSAiZGlzYWJsZWQiOwogCQl9OwogCisJCXRpbWVyMDogdGltZXJAZDQwMTQwMDAgeworCQkJ
Y29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMS10aW1lciI7CisJCQlyZWcgPSA8MHgwIDB4ZDQwMTQw
MDAgMHgwIDB4MTAwPjsKKwkJCWNsb2NrcyA9IDwmc3lzY29uX2FwYmMgQ0xLX1RJTUVSUzE+LAor
CQkJCSA8JnN5c2Nvbl9hcGJjIENMS19USU1FUlMxX0JVUz47CisJCQljbG9jay1uYW1lcyA9ICJm
dW5jIiwgImJ1cyI7CisJCQlzcGFjZW1pdCxjb3VudGVyID0gPDA+OworCQkJYXNzaWduZWQtY2xv
Y2tzID0gPCZzeXNjb25fYXBiYyBDTEtfVElNRVJTMT47CisJCQlhc3NpZ25lZC1jbG9jay1yYXRl
cyA9IDwxMDAwMDAwPjsKKwkJCWludGVycnVwdHMgPSA8MjM+OworCQkJcmVzZXRzID0gPCZzeXNj
b25fYXBiYyBSRVNFVF9USU1FUlMxPjsKKwkJfTsKKwogCQlzeXNjb25fYXBiYzogc3lzdGVtLWNv
bnRyb2xsZXJAZDQwMTUwMDAgewogCQkJY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMS1zeXNjb24t
YXBiYyI7CiAJCQlyZWcgPSA8MHgwIDB4ZDQwMTUwMDAgMHgwIDB4MTAwMD47CgotLSAKMi41Ni4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
