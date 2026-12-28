Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F42606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 17:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5U08pIj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aurel32.net header.i=@aurel32.net header.a=rsa-sha256 header.s=202004.hall header.b=b1SUND+E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dCoTMVO/JIUIvAPEjiycqqBVofUsw+X9LU/pMEd0Mnk=; b=i5U08pIjXmZGw6dN5lAt/CBrr9
	vlaFgj3umI4+z492inUgC/aacDxW7d+HDCa09lzmmQUqwOsOLm/6Mvd7BWXZgVPrW5IDJ4hD9wHGm
	M07Rqoa52B0SH2sJPs0Dw2l+XgTQIecisbfP0hDDI53ly3NSyEXEll6XMHuL+qlkey8yIdKSlETFE
	F3cA7mbJWhNRNrqWdF28xSngB8Gncq5+OR91aeoba7Johk1EeDUFO6wInHleuC6T2gRKLOEXqj/JP
	FDBz0KHny1Us6TBtlRlD/60TUnhet9L2DR89IgSifW82qMV9zcUeynD6hlGJ4wn0hWS+oAdw6q2FL
	EgaiQ/eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEvu-00000002ghM-33rE;
	Mon, 28 Dec 2026 17:54:54 +0000
Received: from hall.aurel32.net ([2001:bc8:30d7:100::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEvr-00000002ggs-2TvO
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 17:54:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=aurel32.net
	; s=202004.hall; h=In-Reply-To:Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:Reply-To:
	Subject:Content-ID:Content-Description:X-Debbugs-Cc;
	bh=JoTDuOWvdBlHYLBYgvMF+jIRbdwbztjNSZE6Fo/ZfbA=; b=b1SUND+E/tlyGOBOyg04ZIvpPd
	mrdX2JYv+Vn9CnGIGIcbAokYrEcktppsrt+9vdOAX76KDy5TT7yphgm78hab3+ZrqbeoimtW1M77a
	4gHl3hT6OLva7ROWlnMdc/9NqoCj+EjXy5SEQ9kHiixpFsMfsIoHmDIWRLdaoUxFzaCXQMLkxizBE
	XmI6opIJTkjfW9VHpPnJBKtYx7tF8LV6tQa9R3Id0fY7TQBYfuFQVZ49OjGgXtNupgQUWExErqoXo
	Pam2yp2t6TGWG2KN5WfmrA+nDConcc/WpKQ2Yvhskr85oWMwNOEInkBiP1WT/AGNzo83/bS9376D+
	Ew1shAhw==;
Received: from authenticated user
	by hall.aurel32.net with esmtpsa  (TLS1.3)  tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <aurelien@aurel32.net>)
	id 1xiEvb-0000000Bru0-0NTp;
	Mon, 28 Dec 2026 18:54:35 +0100
Date: Mon, 28 Dec 2026 18:54:33 +0100
From: Aurelien Jarno <aurelien@aurel32.net>
To: =?utf-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
Cc: kevin zhang <zhangmeng.kevin@linux.spacemit.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Jason Montleon <jason@montleon.com>, spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org
Subject: Re: Random corruption on SpacemiT K3
Message-ID: <azKiWTlBFT7VoL_J@aurel32.net>
References: <apSYF5x1Tu7PlyL1@aurel32.net>
 <ap-SIQ9DLt-CfAx6@aurel32.net>
 <aqGNGp8PInSV4vty@aurel32.net>
 <arL0QBe_XYLO8Yy7@Tao-Chiu's-Mac>
 <auulITfR8BrabdVF@aurel32.net>
 <47902FCAC1DDFAB2+525255ac-cc05-4a57-bd83-a4a29edcbe01@linux.spacemit.com>
 <avSWseBxLUyf5X0t@aurel32.net>
 <20261113080209.606179-1-frederic.mahe@cirad.fr>
 <avb_p4b7C21aZqNG@aurel32.net>
 <20261113162011.643861-1-frederic.mahe@cirad.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261113162011.643861-1-frederic.mahe@cirad.fr>
User-Agent: Mutt/2.4.1 (2026-07-04)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_095451_657438_B2977F00 
X-CRM114-Status: GOOD (  15.00  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAyMDI2LTExLTEzIDE3OjIwLCBGcsOpZMOpcmljIE1haMOpIHdyb3RlOgo+IEhpIEF1
cmVsaWVuLAo+IAo+IE9uIDIwMjYtMTEtMTMgMTM6MTYsIEF1cmVsaWVuIEphcm5vIHdyb3RlOgo+
ID4gWW91IG1lbnRpb24gImFsbCIsIGJ1dCB5b3Ugc2VudCB0aGUgbWFpbCBvbmx5IHRvIEtldmlu
IGFuZCBtZS4gSXMgaXQKPiA+IHdhbnRlZD8KPiAKPiBObywgYSBtaXN0YWtlIGluIG15IGdpdCBz
ZW5kLWVtYWlsIG9wdGlvbnMsIHNvcnJ5LiBBZGRpbmcgZXZlcnlvbmUgYmFjay4KPiBGb3IgdGhl
IGxpc3RzOiBteSBmaXJzdCBtYWlsIGhhZCBhIHVzZXJzcGFjZSByZXByb2R1Y2VyIChhZ2FpbiBh
dCB0aGUgZW5kCj4gb2YgdGhpcyBvbmUpOiB0d28gdGhyZWFkcyBkbyB2bGU4LnYgKGU4LCBtOCkg
ZnJvbSBhIHNoYXJlZCBtZW1mZCBtYXBwaW5nCj4gd2hpbGUgdHdvIG90aGVyIHRocmVhZHMgbWFk
dmlzZShNQURWX0RPTlRORUVEKSBpdC4gU29tZSBsb2FkcyByZXRpcmUKPiB3aXRoIG9ubHkgdGhl
aXIgZmlyc3QgMTYqbiBieXRlcyB3cml0dGVuLCB3aXRob3V0IGEgdHJhcC4gSXRzICJrIiBtb2Rl
Cj4gZG9lcyB0aGUgc2FtZSB0aHJvdWdoIHdyaXRlKCkgYW5kIGdpdmVzIEF1cmVsaWVuJ3MgdXNl
cmNvcHkgc2lnbmF0dXJlIG9uCj4gYSBzdG9jayA2LjE4IGtlcm5lbC4gQXVyZWxpZW4gY2FuIHJl
cHJvZHVjZSBib3RoIG9uIGhpcyBzaWRlOyBub3QgKHlldCkKPiBvbiB0aGUgSzMuCgpJIGhhdmUg
bm90IGJlZW4gYWJsZSB0byByZXByb2R1Y2UgdGhlIGlzc3VlIG9uIHRoZSBLMy4gSXQgYXBwZWFy
cyB0byBiZSAKYSBkaWZmZXJlbnQgaXNzdWUsIGFuZCB0aGUgc3RhYmlsaXR5IGlzc3VlcyB0aGVy
ZSBhcmUgdmVyeSBsaWtlbHkgZHVlIHRvIAp0aGUgazNza2lwIGlzc3VlIGZvdW5kIGJ5IEphc29u
IE1vbnRsZW9uIFsxXS4KCkFzIHN1Z2dlc3RlZCBpbiB0aGUgazNza2lwJ3MgUkVBRE1FLm1kIGZp
bGUsIEkgaGF2ZSB0cmllZCBjbGVhcmluZyBiaXQgNCAKb2YgQ1NSX01TRVRVUCwgd2hpY2ggYWNj
b3JkaW5nIHRvIHRoZSB1cHN0cmVhbSBPcGVuU0JJIGNvcnJlc3BvbmRzIHRvIApkaXNhYmxpbmcg
YnJhbmNoIHByZWRpY3Rpb24gWzJdLiBUaGUgYm9hcmQgaXMgcnVubmluZyBmaW5lIGZvciBvbmUg
d2VlayAKYnVpbGRpbmcgc3R1ZmYsIGFuZCBJIGhhdmVuJ3Qgbm90aWNlZCBhIHNpbmdsZSBjcmFz
aCBzbyBmYXIuIEkgaGF2ZW4ndCAKdHJpZWQgS1ZNIHRob3VnaC4gVGhlcmUgaXMgYSBwZXJmb3Jt
YW5jZSBpbXBhY3QsIGJ1dCB0aGUgYm9hcmQgaXMgc3RpbGwgCmZhc3RlciB0aGFuIHRoZSBLMS4K
ClRoZSBwYXRjaCBJIHVzZWQgYWdhaW5zdCB0aGUgdmVuZG9yIHZlcnNpb24gb2YgT3BlblNCSSBp
cyBhdmFpbGFibGUgCmJlbG93LiBJIGFtIG5vdCBzdXJlIHRoYXQgcGF0Y2hpbmcgdGhlIHRocmVl
IGxvY2F0aW9ucyBpcyByZWFsbHkgbmVlZGVkLCAKYnV0IGF0IGxlYXN0IHRoYXQgd29ya3MuCgpS
ZWdhcmRzCkF1cmVsaWVuCgpbMV0gaHR0cHM6Ly9naXRodWIuY29tL2phc29ubW9udGxlb24vazNz
a2lwClsyXSBodHRwczovL2dpdGh1Yi5jb20vcmlzY3Ytc29mdHdhcmUtc3JjL29wZW5zYmkvYmxv
Yi9tYXN0ZXIvcGxhdGZvcm0vZ2VuZXJpYy9pbmNsdWRlL3NwYWNlbWl0L2NvbW1vbi5oI0wxOC1M
MzIKCgotLS0gYS9maXJtd2FyZS9md19iYXNlLlMKKysrIGIvZmlybXdhcmUvZndfYmFzZS5TCkBA
IC0zNTIsNiArMzUyLDExIEBAIF9zdGFydF93YXJtOgogCWx1aQlhNSwgMHgxMAogCWFkZGkJYTUs
IGE1LCAxMTUgIyAxMDA3MwogCWNzcnMJQ1NSX01TRVRVUCwgYTUKKworCS8qIGszc2tpcCBpc3N1
ZSAqLworCWxpCWE1LCAweDEwCisJY3NyYwlDU1JfTVNFVFVQLCBhNQorCiAJZmVuY2UJaW9ydywg
aW9ydwogCiAJLyoKQEAgLTQ4Niw2ICs0OTEsMTEgQEAgX3N0YXJ0X3dhcm1fZHVtbXk6CiAJbHVp
CWE1LCAweDEwCiAJYWRkaQlhNSwgYTUsIDExNSAjIDEwMDczCiAJY3NycwlDU1JfTVNFVFVQLCBh
NQorCisJLyogazNza2lwIGlzc3VlICovCisJbGkJYTUsIDB4MTAKKwljc3JjCUNTUl9NU0VUVVAs
IGE1CisKIAlmZW5jZQlpb3J3LCBpb3J3CiAKIAkvKiBGaW5kIEhBUlQgY291bnQgYW5kIEhBUlQg
c3RhY2sgc2l6ZSAqLwotLS0gYS9pbmNsdWRlL3NiaV91dGlscy9jYWNoZS9jYWNoZS5oCisrKyBi
L2luY2x1ZGUvc2JpX3V0aWxzL2NhY2hlL2NhY2hlLmgKQEAgLTExNSw2ICsxMTUsOSBAQCBzdGF0
aWMgaW5saW5lIHZvaWQgY3NpX2RjYWNoZV9pbnZhbGlkX3JhbmdlICh1aW50cHRyX3QgYWRkciwg
dW5zaWduZWQgaW50IGRzaXplKQogc3RhdGljIGlubGluZSB2b2lkIGNzaV9lbmFibGVfY2FjaGUo
dm9pZCkKIHsKIAljc3Jfc2V0KENTUl9NU0VUVVAsIDB4MTAwNzMpOworCisJLyogazNza2lwIGlz
c3VlICovCisJY3NyX2NsZWFyKENTUl9NU0VUVVAsIDB4MTApOwogfQogCiBzdGF0aWMgaW5saW5l
IHZvaWQgY3NpX2Rpc2FibGVfZGF0YV9wcmVmdGNoKHZvaWQpCgotLSAKQXVyZWxpZW4gSmFybm8g
ICAgICAgICAgICAgICAgICAgICAgICAgIEdQRzogNDA5NlIvMURERDhDOUIKYXVyZWxpZW5AYXVy
ZWwzMi5uZXQgICAgICAgICAgICAgICAgICAgICBodHRwOi8vYXVyZWwzMi5uZXQKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
