Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E8B606A323
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 12:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KFHZCK7J;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gniadek.dev header.i=@gniadek.dev header.a=rsa-sha256 header.s=ovhmo4746718-selector1 header.b=XNwQ4GWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-ID:References:In-Reply-To:
	Subject:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AT0T+F+0R2NrTX60l7BcL7/dUX9SJWGZPzXtaEH9Rrs=; b=KFHZCK7Jd/EskK75XiFQTLy6gG
	vAZUPdKRpO3Z9jkNemsTYSwVZr+wx5mh6TRb2MyzxhsWNOroOgaTO9+5+6FZYlkPYA0E3nczXCLDG
	QGYMCbAhWoUQX78JXgQWe2q1p7t2FrYL3ukBhU0Y0O0m1/92lAXcIGk202A/zyr1YnplHYXMQisQE
	bTjxuUU9+OAetArB7esAR5o8c2e51IJYlvvDabfn6AS+HE2wAX/cHbP0evCFRY0zkuzBxFDkgZBhh
	qn4sITzj0TtEu5dr9d6JsXgP2/WnVDygbn/WuLcqIuariIc5GXVnsxlxMsgvxy1QOE4/wcEAa7e3g
	fy1KxQvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAtR-0000000Gl1u-0pvu;
	Thu, 17 Dec 2026 12:47:33 +0000
Received: from 4.mo583.mail-out.ovh.net ([178.33.111.247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAtN-0000000GkzQ-1oo6
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 12:47:32 +0000
Received: from director3.ghost.mail-out.ovh.net (unknown [10.110.0.24])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jqrCV17jTz5vq3
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 12:47:18 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-nx759 (unknown [10.110.37.128])
	by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E6A49C0339;
	Thu, 17 Dec 2026 12:47:15 +0000 (UTC)
Received: from gniadek.dev ([37.59.142.114])
	by ghost-submission-7d56dd4568-nx759 with ESMTPSA
	id wrpQM9PZI2s+uAQAD5RMMg
	(envelope-from <michal@gniadek.dev>); Thu, 17 Dec 2026 12:47:15 +0000
Authentication-Results: garm.ovh; auth=pass (GARM-114S0087822e068-3446-44ff-a305-24c69604b636,
                    9149018CC8E10552BC7E377B32C3B89411D48172) smtp.auth=michal@gniadek.dev
X-OVh-ClientIp: 51.77.4.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:47:15 +0100
From: =?UTF-8?Q?Micha=C5=82_Gniadek?= <michal@gniadek.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato
 <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev,
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 0/2] mm/vma: ensure VMA flag operations are
 constant-folded
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
Message-ID: <4d2d0859f3a9305f7548c945d21fbb68@gniadek.dev>
X-Sender: michal@gniadek.dev
X-Webmail-UserID: michal@gniadek.dev
x-ovh-tracer-id: 15696733552780610576
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGJwEccr4D6A1baK2p7m2aTKOtAt7hG9mvgP6Hur+/gaX2u7N5A9hnkTFDfAcu+Qgzj6BNosN0Hi1/YPZDRk2keTot4BQNaQJv7PYgDoFWBPcCmMnBx+D/oDsfjoXp0iS4E7M/09EqVyGf8jlILUNoS3nfcck/AOgFZz/XcIcxoPysDo3VlKiMdo9S8YsEoA99/+BNn/D0Ia+L9OHbGead7kyRl1RUumL0g/CfMnHSHK912vSU3fLE6e+ycQU6MGaVNDwVIHB2iPCcNuXh98w3QqD2dELKSxPxaghWbuNu3LfrvUj+N+lnQRW05D4LU8mr/W8AE1+epyCK7oWJYDyWToXUeMe2d8wUm1UBcLEI9trws7uwfsmfND28EJUXfxyrOiPjiQ4jwR+xHBChDIDOMcwWRF53XizEfOitFB9E+i8dgkUjif40w+gUZfjESQnOyE5/YiVLEyGB1g9+s8kFMDAW6EfsDpj0mNkNeFCIXixXoiQRLUdJOKOoIoJ7jAs+lGT2zxtv1DOufRm+AT+hmZVxemVY4SUM8isBO35tWs7mmzahPLI7ccgupOjAXTmCNzMPoFLJBWC6ZI3DDzlsLcgVRNqujX5nh9ChLm4YcdGSr4UlKfCqyXk7Bx93asWEI01GyVVva67K/Oqyk29Fm1COoQDTzVez05F+ZDrzTLg
DKIM-Signature: a=rsa-sha256; bh=c7gtCrm/Ooo5rq0MueXgrGoF+IkcJQFZ1h9NGk6+lNg=;
 c=relaxed/relaxed; d=gniadek.dev; h=From; s=ovhmo4746718-selector1;
 t=1797511638; v=1;
 b=XNwQ4GWyJSBFRtBNTdiOdvHMOIbog/1/gPMfHyEoku0u9jpkXMO0Ob2BOsVXhGKpJ+tnAFZS
 X5j1MnwGbOZqca5QgSC9tUsXIrySu5zvGETFe69YGEKwHBCIzYUmt8mqT6pptF+tHo04gyWnEmW
 I+O5AmKoToTN14CESdJLQW19NPq+1ODe6mdv+iwh00gB8MlqC4OvMoTs4AIq2/nVG7OS/O1tdyP
 R9W5uPB5TucmOdRsB8XeRtzfo6OMnEc/PY+QOdbHtyYgcJX+bsJzrrXyq+Iu1H4SvKA/gtjeWvR
 bEVDTfLWdKBOTpPo5GECzRLFNp63QncuxxodfgZCjSQ7Q==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_044730_478676_A7D20E98 
X-CRM114-Status: UNSURE (   8.10  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTG9yZW56bywKCj4gUGF0Y2ggMSBoYXMgYSBGaXhlcyB0YWcgYnV0IGludGVudGlvbmFsbHkg
bm8gQ2M6IHN0YWJsZSAtIHRoZSBnZW5lcmF0ZWQKPiBjb2RlIGlzIGxhcmdlciBhbmQgc2xvd2Vy
IHRoYW4gaW50ZW5kZWQgYnV0IGlzIGNvcnJlY3QsIGFuZCB0aGVyZSBpcyBubwo+IG1lYXN1cmVk
IHVzZXItdmlzaWJsZSBpbXBhY3QsIHNvIHRoaXMgZG9lcyBub3QgbWVldCB0aGUgYmFyIGZvciBz
dGFibGUuCgpUaGVyZSBpcyBhIG1lYXN1cmFibGUgaW1wYWN0IG9uIGZvcmsoKSBvZiBsYXJnZSBw
cm9jZXNzZXM6IGl0IGlzIGFib3V0IDQ1JQpzbG93ZXIgb24gNy4zIGFuZCA3LjQtcmM3IHRoYW4g
b24gNy4yLCBhbmQgdGhpcyBzZXJpZXMgZml4ZXMgaXQuIFdvdWxkIHlvdQpiZSBPSyB3aXRoIGl0
IGdvaW5nIHRvIDcuNC55IG9uY2UgaXQgaXMgaW4gbWFpbmxpbmUsIGFuZCB0byA3LjMueSBpZiB0
aGF0CmlzIHN0aWxsIHN1cHBvcnRlZCBieSB0aGVuPyBJIGhhdmUgYmFja3BvcnRzIHRlc3RlZCBv
biA3LjQtcmM3IGFuZCA3LjMuOS4KCkkgbm90aWNlZCBpdCB3aXRoIFJlZGlzLCB3aGljaCBmb3Jr
cyB0byB3cml0ZSBpdHMgc25hcHNob3RzIGFuZCBpcyBibG9ja2VkCndoaWxlIHRoZSBwYWdlIHRh
YmxlcyBhcmUgY29waWVkLgoKTWVkaWFuIGZvcmsoKSB0aW1lIGZvciAxIEdpQiBvZiBhbm9ueW1v
dXMgbWVtb3J5IGluIDRLIGZvbGlvcywgdXNpbmcKRGF2aWQncyBiZW5jaG1hcmsgWzFdOgoKICAg
ICAgICAgICAgICAgICAgICAgICAgICB0aW1lICAgICAgdnMgNy4yLjEyCiAgNy4yLjEyICAgICAg
ICAgICAgICAgICAgMTQuMiBtcwogIDcuMy45ICAgICAgICAgICAgICAgICAgIDIwLjkgbXMgICAg
ICs0NyUKICA3LjMuOSArIHBhdGNoIDEgICAgICAgICAxNy43IG1zICAgICArMjUlCiAgNy4zLjkg
KyBib3RoIHBhdGNoZXMgICAgMTQuNCBtcyAgICAgICsyJQogIDcuNC1yYzcgICAgICAgICAgICAg
ICAgIDIwLjcgbXMgICAgICs0NiUKICA3LjQtcmM3ICsgYm90aCBwYXRjaGVzICAxMy4wIG1zICAg
ICAgLTglCgpCdWlsdCB3aXRoIEdDQyAxNC4yLCB0aW1lZCBpbiBhIEtWTSBndWVzdCBvbiBhIFJ5
emVuIGxhcHRvcC4KCkFJIChDbGF1ZGUpIHdhcyB1c2VkIHRvIGZpbmQgdGhlIGNhdXNlLCBwcmVw
YXJlIHRoZSBiYWNrcG9ydHMgYW5kIHJ1bgp0aGVzZSB0ZXN0cy4KClsxXSBodHRwczovL2dpdGxh
Yi5jb20vZGF2aWRoaWxkZW5icmFuZC9zY3JhdGNoc3BhY2UvLS9ibG9iL21haW4vcHRlLW1hcHBl
ZC1mb2xpby1iZW5jaG1hcmtzLmMKICAgIChwdGUtbWFwcGVkLWZvbGlvLWJlbmNobWFya3MgMCBm
b3JrIDIwKQoKVGhhbmtzLApNaWNoYcWCCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJpc2N2Cg==
