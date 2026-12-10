Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB70606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 09:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B42hlhhj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bYFgRkx4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Subject:To:From:
	Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UeEDx6FGGGxe0j2xGtKCdTXWzDNagiPJabgIXxRB0Vk=; b=B42hlhhjDLcdBKLClCbAEcX+/k
	YuvO/zMrju3cSOfP3rHSx3Q6xBR595olGfyKXfA9bNk7BtcsfcS4cnFU8CK8tZ1wn5ThObd5FDdgI
	Xh6x30zWSa64p6cdz4m57TcPex06mSZwqfkiBYoDgv84mjsp9Uq0E6jOwO7/rs5iYJBaC63cctiQZ
	Gak2UbqzWPqoFeXuwqVqzzJRHqKAdWr661UBQrniabfDV/nPIyySIxz36uxAEc6KSlY3Dc0W9cS2x
	OJROoHBXiOrSl4nN4GMq8g4aKFeEhwhEDktPFDBbB5wczaBTv3zcvBfeJuFED2jg5OXFV87Fc8t2Z
	Kd8rPi2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaAL-0000000EHJQ-40sc;
	Thu, 10 Dec 2026 09:10:17 +0000
Received: from mout-p-103.mailbox.org ([2001:67c:2050:0:465::103])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaAH-0000000EHIQ-3sXP
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 09:10:16 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jlRk33XVGzKpB2;
	Thu, 10 Dec 2026 10:10:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796893804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wq8wrFlBqrD2A/WoUtk7KKKoT4gLGRAUgSYWo+4MXlc=;
	b=bYFgRkx4sKwaCEB4mSRUTlvXwcUUOuFHA6jzNziE2p5omj/VfteQD7JzL5hNssRIWQ4De6
	ZsMxkPeniNoebTb3F5GFab/sl1LB4F1SeRk6mysE/K/9Q8chfUlSEKeSVAZbUuus2wSFOT
	2IcbmmrSo01uPbn1tZQ3ZWk3nNccxXsRmi+edJqQcpxK/20rlexofOZB/4w2wW8/lIrOqa
	eS2tYHch/HqPapkKqzoPeoMAswyNrLuw40QhMZTVR+3CpzrrAjE+WXYqRoPVeFIn00OAK8
	uoaNRlMvMbZ1pkMvLIxudZW8Y0gdf09bW3Ohu7f3RuJhU3nUExcxZDoPEpK8cQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 10 Dec 2026 17:09:36 +0800
Message-Id: <DNGXOL48GUTL.120GOBLLD2STI@mailbox.org>
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Jiayu Du" <duge1256@gmail.com>, <daniel.lezcano@kernel.org>,
 <rafael@kernel.org>
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
X-Mailer: aerc 0.21.0
References: <20261204142313.137015-1-duge1256@gmail.com>
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
X-MBO-RS-ID: 8810c2b880dae3aa584
X-MBO-RS-META: brs7os6ac4ekdzo8tb4dh6g15ectsqkx
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_011014_141186_88D45ADD 
X-CRM114-Status: GOOD (  16.64  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmlheXUsCgpPbiBGcmkgRGVjIDQsIDIwMjYgYXQgMTA6MjMgUE0gQ1NULCBKaWF5dSBEdSB3
cm90ZToKPiBUaGlzIHNlcmllcyBhZGRzIHBvbGxpbmcgdGVtcGVyYXR1cmUgbW9uaXRvcmluZyBm
b3IgdGhlIFNwYWNlbWlUIEszIFNvQy4KPiBJdCBleHBvc2VzIHNldmVuIG9uLWRpZSBzZW5zb3Jz
IGZvciB0aGUgU29DLCBWUFUsIEdQVSBhbmQgZm91ciBDUFUKPiBjbHVzdGVycyB0aHJvdWdoIHRo
ZSB0aGVybWFsIGFuZCBod21vbiBpbnRlcmZhY2VzLiBJdCBkb2VzIG5vdCBhZGQKPiB0aGVybWFs
IHRyaXBzLCBjb29saW5nIG1hcHMgb3IgaW50ZXJydXB0LWRyaXZlbiB1cGRhdGVzLgo+Cj4gVGhp
cyBzZXJpZXMgZGVwZW5kcyBvbiB0aGUgSzMgZUZ1c2UgdjQgc2VyaWVzIFsxXSwgd2hpY2ggcHJv
dmlkZXMgdGhlCj4gTlZNRU0gZHJpdmVyIGFuZCB0aGUgcHJpbWFyeSBhbmQgYmFja3VwIHZvbHRh
Z2UgcmVmZXJlbmNlIGNhbGlicmF0aW9uCj4gY2VsbHMuCj4KPiBUZXN0ZWQgb24gYSBTcGFjZW1p
VCBLMyBDT00yNjAgS2l0IGFmdGVyIGEgY29sZCBib290LiBBbGwgc2V2ZW4gY2hhbm5lbHMKPiBy
ZXBvcnRlZCB0ZW1wZXJhdHVyZXMgdGhyb3VnaCBib3RoIHRoZSB0aGVybWFsIGFuZCBod21vbiBp
bnRlcmZhY2VzLgo+IFRoZSB0ZXN0IGtlcm5lbCBhbHNvIGluY2x1ZGVkIHRoZSBzZXBhcmF0ZSBT
b0MgaW5mb3JtYXRpb24gcGF0Y2hlcywKPiB3aGljaCBhcmUgbm90IHJlcXVpcmVkIGJ5IHRoaXMg
c2VyaWVzLgo+Cj4gVFNFTiBDRkcgYml0cyAyNS8yNiBzdGlsbCBuZWVkIGNsYXJpZmljYXRpb24u
IEFmdGVyIGVuYWJsaW5nIHRoZSBzZW5zb3JzLAo+IHRoZSBkb3duc3RyZWFtIGRyaXZlciBbMl0g
c2V0cyBib3RoIGJpdHMsIHJlYWRzIGJhY2sgQ0ZHLCBjbGVhcnMgYm90aAo+IGJpdHMgYW5kIHJl
YWRzIGl0IGJhY2sgYWdhaW4uIFRoaXMgUkZDIGxlYXZlcyB0aG9zZSBiaXRzIHVuY2hhbmdlZC4K
PiBJIGhhdmUgYXNrZWQgU3BhY2VtaVQgd2hhdCB0aGVzZSBiaXRzIGNvbnRyb2wsIHdoZXRoZXIg
dGhpcyBzZXF1ZW5jZSBpcwo+IHJlcXVpcmVkLCBhbmQgd2hldGhlciB0aGVyZSBhcmUgYW55IHRp
bWluZyBvciByZWFkYmFjayByZXF1aXJlbWVudHMuCj4gSSBhbSB3YWl0aW5nIGZvciB0aGVpciBy
ZXBseS4KPgo+IEZlZWRiYWNrIG9uIHRoZSBpbml0aWFsaXphdGlvbiBzZXF1ZW5jZSBhbmQgdGVz
dGluZyBvbiBvdGhlciBLMyBib2FyZHMsCj4gaW5jbHVkaW5nIHRoZSBQaWNvLUlUWCwgd291bGQg
YmUgd2VsY29tZS4KPgo+IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjExMjkx
NDQyNTAuMzIxMjA1Ni0xLWR1Z2UxMjU2QGdtYWlsLmNvbS8KPiBbMl0gaHR0cHM6Ly9naXRodWIu
Y29tL3NwYWNlbWl0LWNvbS9saW51eC02LjE4L2Jsb2IvazMtYnItdjEuMC55L2RyaXZlcnMvdGhl
cm1hbC9rMy10aGVybWFsLmMjTDI0Mi1MMjUxCj4KPiBKaWF5dSBEdSAoMyk6Cj4gICBkdC1iaW5k
aW5nczogdGhlcm1hbDogQWRkIFNwYWNlbWlUIEszIHRlbXBlcmF0dXJlIHNlbnNvcgo+ICAgdGhl
cm1hbC9kcml2ZXJzL3NwYWNlbWl0L2szOiBBZGQgdGVtcGVyYXR1cmUgc2Vuc29yIHN1cHBvcnQK
PiAgIHJpc2N2OiBkdHM6IHNwYWNlbWl0OiBEZXNjcmliZSBLMyB0ZW1wZXJhdHVyZSBtb25pdG9y
aW5nCj4KPiAgLi4uL2JpbmRpbmdzL3RoZXJtYWwvc3BhY2VtaXQsazMtdHNlbnNvci55YW1sIHwg
IDgyICsrKysrKysKPiAgTUFJTlRBSU5FUlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgICA2ICsKPiAgYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMy5kdHNpICAgICAg
ICAgIHwgIDUxICsrKysKPiAgZHJpdmVycy90aGVybWFsL3NwYWNlbWl0L0tjb25maWcgICAgICAg
ICAgICAgIHwgIDExICsKPiAgZHJpdmVycy90aGVybWFsL3NwYWNlbWl0L01ha2VmaWxlICAgICAg
ICAgICAgIHwgICAxICsKPiAgZHJpdmVycy90aGVybWFsL3NwYWNlbWl0L2szX3RzZW5zb3IuYyAg
ICAgICAgIHwgMjI0ICsrKysrKysrKysrKysrKysrKwo+ICA2IGZpbGVzIGNoYW5nZWQsIDM3NSBp
bnNlcnRpb25zKCspCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBEb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvdGhlcm1hbC9zcGFjZW1pdCxrMy10c2Vuc29yLnlhbWwKPiAgY3JlYXRlIG1v
ZGUgMTAwNjQ0IGRyaXZlcnMvdGhlcm1hbC9zcGFjZW1pdC9rM190c2Vuc29yLmMKPgo+Cj4gYmFz
ZS1jb21taXQ6IGQ2YmNmYzk0ZWI0ZGE2ZTA4OWM1NDczOTcwY2Q5NjcyNzI5MmZkOTcKPiBwcmVy
ZXF1aXNpdGUtcGF0Y2gtaWQ6IDQ2ZWZjMTM1NTkzY2YwMmMwZmUwZTRlY2VlNjQ0MTRjNmEwYmY0
YWUKPiBwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IDkwNzgxYWRjZTZiOWY1ZTI3YzU0NjBlM2U0OWIw
ZmEyODQ1NWZjZDkKPiBwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IDU0NTg4Y2VlZjdhNTY3MTE3MGQ0
MzBlNDY0ZDQxZWEyY2IxY2NhMDEKClRlc3RlZCBvbiBTcGFjZW1pVCBLMyBQaWNvLUlUWCBib2Fy
ZCBydW5uaW5nIG1haW5saW5lIGtlcm5lbCA3LjQuMC1yYzYuCkFsbCBzZXZlbiB0aGVybWFsIHpv
bmVzIHJlcG9ydGVkIHRlbXBlcmF0dXJlcyBiZXR3ZWVuIDIyLjUgYW5kIDI2LjQgwrBDLgoKfiAj
IGdyZXAgLUggLiAvc3lzL2NsYXNzL3RoZXJtYWwvdGhlcm1hbF96b25lKi90eXBlCi9zeXMvY2xh
c3MvdGhlcm1hbC90aGVybWFsX3pvbmUwL3R5cGU6c29jLXRoZXJtYWwKL3N5cy9jbGFzcy90aGVy
bWFsL3RoZXJtYWxfem9uZTEvdHlwZTp2cHUtdGhlcm1hbAovc3lzL2NsYXNzL3RoZXJtYWwvdGhl
cm1hbF96b25lMi90eXBlOmdwdS10aGVybWFsCi9zeXMvY2xhc3MvdGhlcm1hbC90aGVybWFsX3pv
bmUzL3R5cGU6Y2x1c3RlcjAtdGhlcm1hbAovc3lzL2NsYXNzL3RoZXJtYWwvdGhlcm1hbF96b25l
NC90eXBlOmNsdXN0ZXIxLXRoZXJtYWwKL3N5cy9jbGFzcy90aGVybWFsL3RoZXJtYWxfem9uZTUv
dHlwZTpjbHVzdGVyMi10aGVybWFsCi9zeXMvY2xhc3MvdGhlcm1hbC90aGVybWFsX3pvbmU2L3R5
cGU6Y2x1c3RlcjMtdGhlcm1hbAoKfiAjIGdyZXAgLUggLiAvc3lzL2NsYXNzL3RoZXJtYWwvdGhl
cm1hbF96b25lKi90ZW1wCi9zeXMvY2xhc3MvdGhlcm1hbC90aGVybWFsX3pvbmUwL3RlbXA6MjQ3
NTAKL3N5cy9jbGFzcy90aGVybWFsL3RoZXJtYWxfem9uZTEvdGVtcDoyMjUwMAovc3lzL2NsYXNz
L3RoZXJtYWwvdGhlcm1hbF96b25lMi90ZW1wOjI1NzUwCi9zeXMvY2xhc3MvdGhlcm1hbC90aGVy
bWFsX3pvbmUzL3RlbXA6MjYzNzUKL3N5cy9jbGFzcy90aGVybWFsL3RoZXJtYWxfem9uZTQvdGVt
cDoyMzEyNQovc3lzL2NsYXNzL3RoZXJtYWwvdGhlcm1hbF96b25lNS90ZW1wOjI0NzUwCi9zeXMv
Y2xhc3MvdGhlcm1hbC90aGVybWFsX3pvbmU2L3RlbXA6MjMzNzUKClRoYW5rcyEKClRlc3RlZC1i
eTogU2h1d2VpIFd1IDxzaHV3ZWkud3VAbWFpbGJveC5vcmc+CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
