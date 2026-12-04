Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95343606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 06:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4HqZ+nu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TUzqrw3p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Rek9BZtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sgenYq0jYDKj48miNaRhQ6BCgvJy8d3g8kA71YVJw6c=; b=m4HqZ+nu6zynVm7rftoq/3eQwD
	/eIhHibLWzjaHA+6OFPsXQqc3I78pw1kuQdkXBGQLPtjRVorxlW9gCrp/AzufTZGBlUOi5csVyo3G
	uiVJ+axdk0sA5TrCCIZlwzuGlu/ku5o+spFnFiV6zL0ggpibE/vMA+0OS7Y7HlBoVSq7hRg6IwaVi
	cwOMN4sDiBQiowq2kfksfWtjacrTbsEPtBJHbxk7MTwooPLS1irkU30BnSF/ndanAs9d+yBqNKmiQ
	EFz0b1cRlkrnFfH2twLcTr9mrlOzh+K84d3xxma6eJFRQoAA6vKAQ2padBfPzV330hIeGq6ytRSJd
	Pt93x+VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNS-0000000Gk1G-38Vv;
	Fri, 04 Dec 2026 06:02:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNR-0000000Gk0K-2Zmg
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:02:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=; b=TUzqrw3pyJ3bdcgte+DXK+tELx
	vjUuaVG/b4EY4U8LN/h8oUejGruQkT4h9gdGRSpiSs13NzLIhLmeXtM4DxwsVY9SfMgJnbfcPBzPz
	le7TUwit8cJ0CTD06j7QPiXNdTpEilZH/GhaPIt/ktkvIo03hCwosIL0SRkMQA8KtoRpVsuhMg8Rk
	x+QF8bxM9V1AKl4j6q1HTd3ons42HFFV+z1PR/B2vrujnMeCu7atyqAxkeE1uIQ7l0Hh0XrztGh1Y
	XsmUvsx+Mi8emG+kEqW1c+AlURyy+1rD9GD4EDwrLcbwP+Yxzq+xR4YTcZQT0D5lv6QBc9VH4zpve
	mo2xEgug==;
Received: from smtpbgbr2.qq.com ([54.207.22.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNK-0000000E1cg-03yX
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 06:02:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364118;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=Rek9BZtc62/xqEAQ3WUhS9oe4HhJ+nCUr+v7jJPhvY6iufueNpjgGh/LV+OXFna0P
	 1RrhIpDXuoC/8djkc63IQV9TSCCcOuCRgT9D220gWjzDoRCWYnq58vqluIfw562o6A
	 siHEqsNpOjQR7TTDyzUxwCUuh5KuEKU4cBJF0sBg=
X-QQ-mid: zesmtpgz1t1796364111t987dfe78
X-QQ-Originating-IP: Kz3BdylHeL19k0WTCoE4XugjiYe3B7kVoiQLYUANEl8=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:48 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10885879211429674945
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:33 +0000
Subject: [PATCH v5 3/5] riscv: dts: spacemit: Add the K1 APB timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-spacemit-soc-timer-v5-3-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1463;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=dju2cjwL+dklb+gY4s3VaBV/GJM199usGcRTbx/+4PU=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4bZL5ZbNnOubFHfleIbtjVqbyHdmP7Zu378sgqEuQ
 /pm7+HEjlIWBjEuBlkxRZbuBzzbCnyibAsECn1h5rAygQxh4OIUgIlcEWH4XzZzV/jCqisH0s13
 PVAz5OqO3PSzfmV4wuw03lfKbk/0ljP8FfApCdp29MWb94ayzzPKP7206Sq1fNZ14Nz66f+m6J+
 azgIA
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NoB8wbfua8uQA34GYSG36SbHH8VsU8vJmXHmHdppXzi1eJDAMe9E8R1s
	6+ZLGVXfg627zR7WaW4unHbmJ0D5Z4QrDnGjU3OUuCz+VdQjqCWb1YPuVLnlvetwPO2w64H
	N2F+MQI3W9ZU0WrD2JhlRb7GM+J1JT5TKd/CXkmjnlKfQzNRji597HV/k7o4nr/Re36yk9d
	AjqvzFTrXoUT+V294nIIARAzD/T2kvqXCZIz2NI7UjKnclsuhREh8zenhxsxrgmwKCNH/Gf
	YEJswXOUyjU2M2s57ARDspEUf6Hu31jFIQi4Q/bQ/9KhfMu1yqjVPpCk3wkSsbys1wIB5OB
	QqAZvKveL1NXxL1wDvXluc9n/8vEpMvhf50IFGA0U5DyHMVf/IxTRxjgIeP0VtTMnXRk+Qe
	oKTkWj2L+LbrERIgD7xr/S9uFBbuZAS1BSpnyjJU2JVERQljgy7zr80fx0tt5foJtWIZvI2
	/+Pi1z3cqfd94RGIjP8ixbULjmaFWRaD3Rw7de7FMT87fUZ4nkGsScpklzhUUT4UrWTxsOa
	BgUNqbacfzbzAlbPG1UTgAVsGrwYkwpAYTqRuvnCWFoKQwqjNKJ5io5fdINU/4FzJigti0c
	u8gHTGMXNZpnD2nJ3liPpdiRofYRs7pWuTqOP3VF6FHaRAjHiu+0she/w1vYT61FOyVNBU8
	gN7r65Qj5FGv5PSNb6/LEkBj2J1A3+r2E2bgwHKGRLEnFvyTvBoJbwoAHRn7ifQjPodNiPg
	xpu3+4zIR02Df8krSYFvFxDLB8AI/Ja8QqgHNsa8UuZ8tikdUAn7eQj74kFFGsJRGIO8HFS
	RqVLUZNiDDxYIzHBhL7rSjbDjhZDkCyZrnH8Eg4juu8XcKWMNDVridSZWK1P6llHe3i7yps
	QvqKmRqz/8xol/0yaRUlmmECHWPbanNL0kvj4iB6gzPFuVQdj+r4JQtU6fDyMdhHCqZZT10
	W+O0BIYtEu8+2mhjpijNz0COOveU+p5zou2MNUfonk3dfAYaxSORFTNwaJ3DJ58Okl90n+s
	CcXV8ePN1IvaKSfqSkAbZNPTNT8siztzc/iRxvFMsfNHO3XhOQ+//WbIdRb3ilXsuZ+E4Lg
	jyYxgfmorIA1t2JD824p6DRMurH59qw9A==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060230_886894_A0CB7191 
X-CRM114-Status: UNSURE (   9.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVzY3JpYmUgdGhlIGZpcnN0IEFQQiB0aW1lciBibG9jayBhbmQgaXRzIGNvdW50ZXIgMCBpbnRl
cnJ1cHQgc28gaXQgY2FuCnByb3ZpZGUgYSBzaGFyZWQgY2xvY2tldmVudC4gQ29ubmVjdCBpdHMg
ZnVuY3Rpb25hbCBhbmQgYnVzIGNsb2NrcyBhbmQKcmVzZXQsIGFuZCBzZWxlY3QgdGhlIG9zY2ls
bGF0b3ItZGVyaXZlZCAxIE1IeiBpbnB1dCBmb3IgYSBzdGFibGUgY291bnRlcgpyYXRlIGluZGVw
ZW5kZW50IG9mIHRoZSBQTExzLgoKVGVzdGVkLWJ5OiBGcsOpZMOpcmljIE1haMOpIDxmcmVkZXJp
Yy5tYWhlQGNpcmFkLmZyPiAjIEJQSS1GMwpSZXZpZXdlZC1ieTogSWtlciBQZWRyb3NhIDxpa2Vy
cGVkcm9zYW1AZ21haWwuY29tPgpSZXZpZXdlZC1ieTogQW5hbmQgTW9vbiA8bGludXguYW1vb25A
Z21haWwuY29tPgpUZXN0ZWQtYnk6IEFuYW5kIE1vb24gPGxpbnV4LmFtb29uQGdtYWlsLmNvbT4K
U2lnbmVkLW9mZi1ieTogVHJveSBNaXRjaGVsbCA8dHJveS5taXRjaGVsbEBsaW51eC5zcGFjZW1p
dC5jb20+Ci0tLQogYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS5kdHNpIHwgMTIgKysr
KysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEuZHRzaSBiL2FyY2gvcmlzY3YvYm9vdC9k
dHMvc3BhY2VtaXQvazEuZHRzaQppbmRleCA1NDJiZmMwZDE5ZjUuLmNhYTZhZjM4YjU1NSAxMDA2
NDQKLS0tIGEvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS5kdHNpCisrKyBiL2FyY2gv
cmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEuZHRzaQpAQCAtNTgzLDYgKzU4MywxOCBAQCBpMmM1
OiBpMmNAZDQwMTM4MDAgewogCQkJc3RhdHVzID0gImRpc2FibGVkIjsKIAkJfTsKIAorCQl0aW1l
cjA6IHRpbWVyQGQ0MDE0MDAwIHsKKwkJCWNvbXBhdGlibGUgPSAic3BhY2VtaXQsazEtdGltZXIi
OworCQkJcmVnID0gPDB4MCAweGQ0MDE0MDAwIDB4MCAweDEwMD47CisJCQljbG9ja3MgPSA8JnN5
c2Nvbl9hcGJjIENMS19USU1FUlMxPiwKKwkJCQkgPCZzeXNjb25fYXBiYyBDTEtfVElNRVJTMV9C
VVM+OworCQkJY2xvY2stbmFtZXMgPSAiZnVuYyIsICJidXMiOworCQkJYXNzaWduZWQtY2xvY2tz
ID0gPCZzeXNjb25fYXBiYyBDTEtfVElNRVJTMT47CisJCQlhc3NpZ25lZC1jbG9jay1yYXRlcyA9
IDwxMDAwMDAwPjsKKwkJCWludGVycnVwdHMgPSA8MjM+OworCQkJcmVzZXRzID0gPCZzeXNjb25f
YXBiYyBSRVNFVF9USU1FUlMxPjsKKwkJfTsKKwogCQlzeXNjb25fYXBiYzogc3lzdGVtLWNvbnRy
b2xsZXJAZDQwMTUwMDAgewogCQkJY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMS1zeXNjb24tYXBi
YyI7CiAJCQlyZWcgPSA8MHgwIDB4ZDQwMTUwMDAgMHgwIDB4MTAwMD47CgotLSAKMi41Ni4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
