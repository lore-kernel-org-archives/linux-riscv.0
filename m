Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CE9606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 02:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UGtJcqZE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Muas9AWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Iep69KLcrxMVD6/dThCtfRi0atS+8VcsTBAudMi50Qk=; b=UGtJcqZE9FO++GAJ27zpZrIMQL
	+XaF3iJsyxEHxMA873rPFziWHtOMsQ3wPxzpoL+59EbMJu2expRU9i4XMM6DI6f7u/dn7E7DKoSw1
	Xe06Ory/mDIZ0BmWMXshYuV0k773AYE5N1vOnr587tpDJFzvylGu6QhJQgHSD5v1t12dAj08iTOaa
	KAs827cFMF5JXtJkpmYwcf9uzZbJIkve8Bdr6awChObW2d1z4+o9IL7vh5Iy3feJym7qhkircz3jW
	liASe8gBxaqidTud/6CGu8jv5WBQxwbCfit6qxgU+HLiUsBo0kA9DoDU/OT190YwuEW9NAk1h/WaJ
	K3vpqIXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDwM-00000006MYj-0N91;
	Tue, 01 Dec 2026 02:49:58 +0000
Received: from smtpbgbr2.qq.com ([54.207.22.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDwG-00000006MWV-2MKr
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 02:49:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796093337;
	bh=ZxCwrONesqWSkEoVHZGLW4PrbNuIoGZEUWjzfoOSzPw=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=Muas9AWpzpWE6SS1i5qMv0I/7RweV5f46sUR7LD0FTkGMRMxD8xq45fGwBVNVwnBa
	 IpY5M4ZsAR2K0WsyQYVg60eqUMxBTYrtqdOiqwC2x1qmgtIiKhAzobPMzFKn3ZNxtd
	 jYPBh/iS8frK/7g8QWQm+M1of8Cd077ZoSlhcC/A=
X-QQ-mid: zesmtpsz9t1796093335ta36a2332
X-QQ-Originating-IP: tq+zlmjfgwGP4NDbLUJ/NHjbrswkHJfXErswEEzis5A=
Received: from localhost ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 10:48:52 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5746957857323035285
EX-QQ-RecipientCnt: 20
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 10:48:52 +0800
Message-Id: <DN91Y65ZK8JR.11KRIFRFF04PT@linux.spacemit.com>
Cc: "dri-devel" <dri-devel@lists.freedesktop.org>, "linux-riscv"
 <linux-riscv@lists.infradead.org>, "gye976" <gye976@gmail.com>,
 "imagination" <imagination@lists.freedesktop.org>, "linux-kernel"
 <linux-kernel@vger.kernel.org>, "spacemit" <spacemit@lists.linux.dev>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
From: "Baihui Liang" <liangbaihui@linux.spacemit.com>
To: "Brajesh Gupta" <Brajesh.Gupta@imgtec.com>, "Luigi.Santivetti"
 <Luigi.Santivetti@imgtec.com>, "aou" <aou@eecs.berkeley.edu>, "tzimmermann"
 <tzimmermann@suse.de>, "simona" <simona@ffwll.ch>, "dlan"
 <dlan@kernel.org>, "troy.mitchell" <troy.mitchell@linux.spacemit.com>,
 "airlied" <airlied@gmail.com>, "Alessio.Belle" <Alessio.Belle@imgtec.com>,
 "alex" <alex@ghiti.fr>, "maarten.lankhorst"
 <maarten.lankhorst@linux.intel.com>, "pjw" <pjw@kernel.org>, "mripard"
 <mripard@kernel.org>, "palmer" <palmer@dabbelt.com>
X-Mailer: aerc 0.17.0
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com> <d16e334b07ae9a1ee986767ed36f20e681e84382.camel@imgtec.com>
In-Reply-To: <d16e334b07ae9a1ee986767ed36f20e681e84382.camel@imgtec.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Odky5wNUcHo/qa0XbxzhqGsEK3ASLILb44psMHdy2ZbR7G3vB+GuNdxk
	QG6dt53ArTtAxGDq1DJvGy63qz150vTmriwsqzsOUvY9s+MbdK9Hwjl+XIFFEmGHeO/+Y8a
	AluGMfl9KQH7JBgnx0dXEH70zrPu3zjcBQNJu63wPbDqOOSxXZvjVVPnbsI9oIC4mzIZvFH
	RC7dSgJ5vJfQ9VDpecIXHRO8uEdrk4+JVNBgbIMVKo5Thaql5+xi/VK2FhzC1yaFa3M/OZh
	DVBokrWbY7sPuwDExNKLqnQD92jeM4v04SWBov4qclIa9U4+HKZUlG+EuRoInUgrvO+bX/v
	8dE1tC4gJ7JxMD/eL0vTNqIALCjG4HpiDHgRa/U0WLlnn3Bre85rg/IPJ2A7qMfUrTAM5VR
	+H12lMV085ihN57pFQ5Fi9/k9Wf6xU5jNsS2KyUA3QCv2ytTkUHv2i46rIihzsEcM6gnZ95
	UvDy1AgnTzb5l98jcqJOyP9CDwvxMo9tsdFLxcFEfBS4rP857+tLLW6T+K+wVLfH014cAtd
	2EmdjqpktYtKhGYkDZi+puDPXOcl03fPhN1v/+5LXilh8Yditj5oh/9efvV/4QBn6YhrUvp
	bLVjOjg0DMasBraF7KsVB2vbhjZ32zNCi5BS416mfBOmJ3eSgwqjZ0JNRck6z8R2ESw3gTH
	PCoP7Kd8wHQs72YTFldUxobuOe590A4j35uKZy+UZUjVOxBns+qT5nRAWXyxIAquCly3C+P
	l/d88R3tbCVnphdsII1q0YB4EskgjsIpV0f8w/1ug9WZq8e1lBS9SLyKu4CkfyELGpn8+dt
	Kosuz8gXUDVJf5b6MmWN2Vqbu+ksty/Dphm6g24h4XhOx9ampG4shjQQvV06WnzPaYpmOwT
	pJuYpRkndw6hvfGchaPRCSpKMeJiTM3KvAbapWPl3sbVgYHLzjM/RXzNnuewn2TkIGz21mV
	s38avzdyHMv1JnfyUFhDTTESea8thi5ibDRggzK68dCeHmm01R3tCQeAK1v0iZL3VR5cjpc
	mfJ0yo6Ot59YP9g6e03jrBxVVDes1oo7GAeI1GiA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_184955_496316_B5172C4E 
X-CRM114-Status: GOOD (  24.42  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQnJhamVzaCwKClRoYW5rcyBmb3IgdGhlIHJldmlldy4KCk9uIE1vbiBOb3YgMzAsIDIwMjYg
YXQgNDoyMCBQTSBDU1QsIEJyYWplc2ggR3VwdGEgd3JvdGU6ClsuLi5dCj4gPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9kcnYuYyBiL2RyaXZlcnMvZ3B1L2Ry
bS9pbWFnaW5hdGlvbi9wdnJfZHJ2LmMKPiA+IGluZGV4IDVjOTY1ZWYwMjc0Li5iZjcwY2Q1YzZk
ZiAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZHJ2LmMK
PiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZHJ2LmMKPiA+IEBAIC0x
NDY5LDE5ICsxNDY5LDI0IEBAIHN0YXRpYyB2b2lkIHB2cl9yZW1vdmUoc3RydWN0IHBsYXRmb3Jt
X2RldmljZSAqcGxhdF9kZXYpCj4gPiAgCXN0cnVjdCBkcm1fZGV2aWNlICpkcm1fZGV2ID0gcGxh
dGZvcm1fZ2V0X2RydmRhdGEocGxhdF9kZXYpOwo+ID4gIAlzdHJ1Y3QgcHZyX2RldmljZSAqcHZy
X2RldiA9IHRvX3B2cl9kZXZpY2UoZHJtX2Rldik7Cj4gPiAgCj4gPiArCXBtX3J1bnRpbWVfZGlz
YWJsZShkcm1fZGV2LT5kZXYpOwo+ID4gKwo+ID4gIAlXQVJOX09OKCF4YV9lbXB0eSgmcHZyX2Rl
di0+am9iX2lkcykpOwo+ID4gIAlXQVJOX09OKCF4YV9lbXB0eSgmcHZyX2Rldi0+ZnJlZV9saXN0
X2lkcykpOwo+ID4gIAo+ID4gKwlwdnJfcG93ZXJfZGV2aWNlX3NodXRkb3duKHB2cl9kZXYpOwo+
ID4gKwo+IFdlIGNvdWxkIHBvdGVudGlhbGx5IGRyb3AgdGhlIGludGVyZmFjZSBwdnJfcG93ZXJf
ZGV2aWNlX3NodXRkb3duIGJ5IHJlYXJyYW5naW5nCj4gY29kZSBhcyBmb2xsb3dzIChwbGVhc2Ug
Y2hlY2sgbXkgb3RoZXIgY29tbWVudHMgZmlyc3QgZm9yIHRoaXMgb25lKToKPgo+IHBtX3J1bnRp
bWVfZGlzYWJsZShkcm1fZGV2LT5kZXYpOwo+Cj4gaWYgKCFwbV9ydW50aW1lX3N0YXR1c19zdXNw
ZW5kZWQoZGV2KSkgewo+IAlpbnQgZXJyID0gcHZyX3Bvd2VyX2RldmljZV9vZmYocHZyX2Rldik7
Cj4gCWlmICghZXJyKQo+IAkJcG1fcnVudGltZV9zZXRfc3VzcGVuZGVkKGRldik7Cj4gCWVsc2UK
PiAJCWRybV9lcnIoZHJtX2RldiwgIkZhaWxlZCB0byBwb3dlciB0aGUgZGV2aWNlIG9mZiAoJWQp
XG4iLCBlcnIpOwo+IH0KPiBwbV9ydW50aW1lX2VuYWJsZShkcm1fZGV2LT5kZXYpOwoKQWdyZWVk
LCB3aWxsIGlubGluZSBpdCwgYW5kIGtlZXAgdGhlIGRybV9kZXZfZW50ZXIoKS9kcm1fZGV2X2V4
aXQoKSBwYWlyCmluc2lkZSBwdnJfcG93ZXJfZGV2aWNlX29mZigpIGFzIHN1Z2dlc3RlZCBiZWxv
dy4gCgo+IFBsZWFzZSBhZGQgZm9sbG93aW5nIGNvbW1lbnQgZnJvbSB0aGUgZGVzY3JpcHRpb24g
dG8gdGhlIGNvZGUgYXMgd2VsbC4KPiAiUG93ZXIgb2ZmIGJlZm9yZSBkZXN0cm95aW5nIHRoZSBq
b2IgYW5kIGZyZWUtbGlzdCBJRCBhcnJheXMsIHNpbmNlCj4gdGhlIElSUSBoYW5kbGVyIGNhbiBz
dGlsbCBwcm9jZXNzIGZpcm13YXJlIGNvbW1hbmRzIGR1cmluZyBzaHV0ZG93bgo+IGFuZCBsb29r
IHVwIGZyZWUtbGlzdCBJRHMuIgoKV2lsbCBhZGQuCgo+ID4gIAl4YV9kZXN0cm95KCZwdnJfZGV2
LT5qb2JfaWRzKTsKPiA+ICAJeGFfZGVzdHJveSgmcHZyX2Rldi0+ZnJlZV9saXN0X2lkcyk7Cj4g
PiAgClsuLi5dCj4gPiArewo+ID4gKwlzdHJ1Y3QgZHJtX2RldmljZSAqZHJtX2RldiA9IGZyb21f
cHZyX2RldmljZShwdnJfZGV2KTsKPiA+ICsJc3RydWN0IGRldmljZSAqZGV2ID0gZHJtX2Rldi0+
ZGV2Owo+ID4gKwlpbnQgaWR4Owo+ID4gKwlpbnQgZXJyOwo+ID4gKwo+ID4gKwlpZiAocG1fcnVu
dGltZV9zdGF0dXNfc3VzcGVuZGVkKGRldikpCj4gPiArCQlyZXR1cm47Cj4gPiArCj4gPiArCWlm
ICghZHJtX2Rldl9lbnRlcihkcm1fZGV2LCAmaWR4KSkgewo+ID4gKwkJZHJtX2Vycihkcm1fZGV2
LCAiRGV2aWNlIGlzIHVucGx1Z2dlZCwgY2Fubm90IHBvd2VyIGl0IG9mZlxuIik7Cj4gPiArCQly
ZXR1cm47Cj4gPiArCX0KPiA+ICsKPiA+ICsJZXJyID0gcHZyX3Bvd2VyX2RldmljZV9vZmYocHZy
X2Rldik7Cj4gPiArCWRybV9kZXZfZXhpdChpZHgpOwo+ID4gKwlpZiAoIWVycikKPiA+ICsJCWVy
ciA9IHBtX3J1bnRpbWVfc2V0X3N1c3BlbmRlZChkZXYpOwo+ID4gKwo+ID4gKwlpZiAoZXJyKQo+
IENoYW5nZSB0byAnZWxzZScgcGFydCBvZiB0aGUgaWYgY29uZGl0aW9uLgo+CgpUaGlzIG9uZSBn
b2VzIGF3YXkgd2l0aCB0aGUgaW5saW5pbmcgYWJvdmUg4oCUIHRoZSBmdW5jdGlvbiBpcyByZW1v
dmVkLgoKPiA+ICsJCWRybV9lcnIoZHJtX2RldiwgIkZhaWxlZCB0byBwb3dlciB0aGUgZGV2aWNl
IG9mZiAoJWQpXG4iLCBlcnIpOwo+ID4gK30KPiA+ICsKPiA+ICBpbnQKPiA+ICBwdnJfcG93ZXJf
ZGV2aWNlX3N1c3BlbmQoc3RydWN0IGRldmljZSAqZGV2KQo+ID4gIHsKPiA+IEBAIC0zNzgsMTUg
KzQyMiwxOSBAQCBwdnJfcG93ZXJfZGV2aWNlX3N1c3BlbmQoc3RydWN0IGRldmljZSAqZGV2KQo+
ID4gIAlpZiAoIWRybV9kZXZfZW50ZXIoZHJtX2RldiwgJmlkeCkpCj4gPiAgCQlyZXR1cm4gLUVJ
TzsKPiA+ICAKPiA+IC0JaWYgKFJFQURfT05DRShwdnJfZGV2LT5md19kZXYuaW5pdGlhbGlzZWQp
KSB7Cj4gPiAtCQllcnIgPSBwdnJfcG93ZXJfZndfZGlzYWJsZShwdnJfZGV2LCBmYWxzZSwgdHJ1
ZSk7Cj4gPiAtCQlpZiAoZXJyKQo+ID4gLQkJCWdvdG8gZXJyX2RybV9kZXZfZXhpdDsKPiA+IC0J
fQo+ID4gKwlpZiAoUkVBRF9PTkNFKHB2cl9kZXYtPmZ3X2Rldi5pbml0aWFsaXNlZCkgJiYgIXB2
cl9wb3dlcl9pc19pZGxlKHB2cl9kZXYpKSB7Cj4gQ2hlY2sgZm9yIFJFQURfT05DRShwdnJfZGV2
LT5md19kZXYuaW5pdGlhbGlzZWQpIGNhbiBiZSBkcm9wcGVkIGZyb20gdGhlCj4gY29uZGl0aW9u
LgoKSSdkIHJhdGhlciBub3QgZHJvcCBpdCBhcy1pczogcHZyX2Z3X2ZpbmkoKSBjbGVhcnMgaW5p
dGlhbGlzZWQgYW5kIHRoZW4gZnJlZXMKZndpZl9zeXNkYXRhIChwdnJfZncuYzo1NjYsNTkzKSB3
aXRob3V0IE5VTExpbmcgdGhlIHBvaW50ZXIsIHNvIG9uIHRoZSBwcm9iZQpmYWlsdXJlIHBhdGgg
KHB2cl9kZXZpY2VfaW5pdCgpIC0+IGVycl9wbV9ydW50aW1lX3B1dCAtPiBwbV9ydW50aW1lX3B1
dF9zeW5jX3N1c3BlbmQoKSkKdGhpcyB3b3VsZCBiZSBhIE5VTEwgZGVyZWYgb3IgYSB1c2UtYWZ0
ZXItZnJlZS4KCkhvdyBhYm91dCBtb3ZpbmcgdGhlIGd1YXJkIGludG8gcHZyX3Bvd2VyX2lzX2lk
bGUoKSBpbnN0ZWFkPwoKPiA+ICsJCS8qCj4gPiArCQkgKiBUaGUgZmlybXdhcmUgaGFzIG5vdCBk
cmFpbmVkIHRoZSBHUFUgeWV0LiBSZWZyZXNoIGxhc3RfYnVzeSBzbwo+ID4gKwkJICogdGhlIFBN
IGNvcmUgcmVzY2hlZHVsZXMgdGhlIGF1dG9zdXNwZW5kIGFuZCByZXRyaWVzIHRoaXMgY2FsbGJh
Y2sKPiA+ICsJCSAqIHVudGlsIHRoZSBmaXJtd2FyZSBiZWNvbWVzIGlkbGUuCj4gPiArCQkgKi8K
PiA+ICsJCXBtX3J1bnRpbWVfbWFya19sYXN0X2J1c3koZGV2KTsKPiA+ICsJCWRybV9kZXZfZXhp
dChpZHgpOwo+ID4gIAo+ID4gLQllcnIgPSBwdnJfZGV2LT5kZXZpY2VfZGF0YS0+cHdyX29wcy0+
cG93ZXJfb2ZmKHB2cl9kZXYpOwo+ID4gKwkJcmV0dXJuIC1FQlVTWTsKPiA+ICsJfQo+ID4gIAo+
ID4gLWVycl9kcm1fZGV2X2V4aXQ6Cj4gPiArCWVyciA9IHB2cl9wb3dlcl9kZXZpY2Vfb2ZmKHB2
cl9kZXYpOwo+IGRybV9kZXZfZW50ZXIgYW5kIGRybV9kZXZfZXhpdCBjYW4gYmUgbW92ZWQgdW5k
ZXIgdGhlIGludGVyZmFjZQo+IHB2cl9wb3dlcl9kZXZpY2Vfb2ZmIHRvIHNpbXBsaWZ5IHB2cl9w
b3dlcl9kZXZpY2Vfc3VzcGVuZCBpbnRlcmZhY2UuCgpXaWxsIGRvLCB0b2dldGhlciB3aXRoIHRo
ZSBpbmxpbmluZyBhYm92ZS4KClRoYW5rcywKQmFpaHVpCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgt
cmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
