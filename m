Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD49606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 20:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBABnFd0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zb4s9ZwD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fJqJ5Ks1JNGH9ivtJTwb1mLCDh9vqk3S3/lo0i/WNKs=; b=fBABnFd0kbasIq9JmM1t2t3b4m
	lZMVjMGWOILXbE70/Z+zEW+tmzk9idfQgOKsZeh5cUKZoutCuBkO8Vw7oQ2tAAThvJRu2xNVVIqxa
	Wt0CLI0TpfD0KOa81eP6Px8L8dgnR5E/Ifj1XbMCMDxcunYJNDKCek0J/oNUMAkMMVESz2lDfWi+z
	Qf9Dg3HdNkk2ei+xY1Coa+EfNH3tad788oThJF/1KaESPpaaCfJkVj1s7aPmZev+wSNtmvFs7iiOz
	vEXI7KvtuWysGgy/x25drAJiGFEuXEm1NlhkXbX0ww/Ks+IjS6IDeWuUOrZ25h5yiSTUElyq5JSw7
	70hU8CtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCe8-00000008qCt-1HC8;
	Mon, 14 Dec 2026 20:27:44 +0000
Received: from smtprelay0012.hostedemail.com ([216.40.44.12] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCe5-00000008qCH-0QUh;
	Mon, 14 Dec 2026 20:27:42 +0000
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D85B6A8DCB;
	Mon, 14 Dec 2026 20:27:32 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 3D67F1B;
	Mon, 14 Dec 2026 20:27:10 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:27:08 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, Juergen Gross <jgross@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, Tejun Heo
 <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Huacai Chen <chenhuacai@kernel.org>, WANG
 Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, Russell King
 <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, Arnd Bergmann
 <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org,
 Michal Simek <monstr@monstr.eu>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>,
 linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, Chris Zankel
 <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, David Hildenbrand
 <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, Anup
 Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
Message-ID: <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
References: <20261208212023.2149318-1-song@kernel.org>
	<CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
	<CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: ghauert6e41nppt185k1fbdkw5cri8h5
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 3D67F1B
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19r8n2jPt165Omq+sxdDy939uDdbY8PB/Q=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=T/u6jg1z3iEKDHl0CsJ5KOldd8y+M6O8xZVD6qsLyzQ=; b=zb4s9ZwDoK1mfG05JX/BjK9KsAM2Gz5DTl+DCvCfioXLS5CC70l8gdSkCzWu4Ji0b5jGv6c5KT1RcaWP+olEebyKIj//IZ5iuaXiUv2NebC85D+fl8/HqAKU37kCjplD5yrv47ZvULz5jVR97YLkC5DxUoanAZqlrKUlq179aWU=
X-HE-Tag: 1797280030-478856
X-HE-Meta: U2FsdGVkX1/x95XFJNRrt6GluZTjKEs+1NIfpmeYlx4VRJ+Oy728YxsWOcFMSOYkAsJ1A1dvClNwRpWtGEdDIF7iEnX53sm5xMqn11u9faDuOd28VeTOE0EsYwAA54ucWApOG0qY8OI2qhlGEtOIA4Ieoa4pkg0lzr5r9QohM0xqQHcQiEuccChfU6hivzvPt7qRLRmf6RmOtvwm4yXZtbUGC8y4ulSOiUVseK887ACRLj0WZA5TkkRMZBQgLYHMsltTu9N8HJWveARhhG/Lb2qr46+9oxqPacGXsSfCT9fekqLhA/0aG/IbG47Fi/Vit+ZVQb4aOeqlnpJTk5RxCVMIMd+NINKC
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_122741_209927_CAC0B06B 
X-CRM114-Status: GOOD (  16.74  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAxNCBEZWMgMjAyNiAxMDo0ODoxNSAtMDgwMApTb25nIExpdSA8c29uZ0BrZXJuZWwu
b3JnPiB3cm90ZToKCj4gT24gV2VkLCBEZWMgOSwgMjAyNiBhdCAxMToyNOKAr0FNIFNvbmcgTGl1
IDxzb25nQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4KPiA+IEhpIE1hc2FtaSwKPiA+Cj4gPiBDb3Vs
ZCB5b3UgcGxlYXNlIHJldmlldyB0aGlzIHZlcnNpb24/Cj4gPgo+ID4gSGkgU3RldmVuLAo+ID4K
PiA+IEhvdyBzaG91bGQgd2UgcHJvY2VlZCBmcm9tIGhlcmU/IFdlIGFyZSBhbHJlYWR5IGF0IDcu
NC1yYzYuIFNoYWxsCj4gPiB3ZSBhZGQgdGhpcyB0byBsaW51eC1uZXh0IHNvb24/ICAKPiAKPiBI
aSBTdGV2ZW4gYW5kIE1hc2FtaSwKPiAKPiBDb3VsZCB5b3UgcGxlYXNlIHNoYXJlIHlvdXIgdGhv
dWdodHMgb24gdGhlIHBsYW4gZm9yIHRoaXMgd29yaz8gSWYgd2UKPiBkZWNpZGUgdG8gZGVsYXkg
dGhlIHNldCwgbWF5YmUgd2Ugc2hvdWxkIGxhbmQgc29tZSBvZiB0aGVzZQo+IHMvaW5saW5lL19f
YWx3YXlzX2lubGluZS8gY2hhbmdlcyBzb29uPwoKSSB3b3VsZCByYXRoZXIgaGF2ZSBlYWNoIG9m
IHRoZSBzdWJzeXN0ZW0gbWFpbnRhaW5lcnMgcHVsbCBpbiB0aGVpciBvd24KY2hhbmdlcy4gSSBj
b3VsZCB0YWtlIHRoZSBmdHJhY2Ugb25lcyBub3cgdG9vLgoKSWYgdGhleSBkbyBub3QgYW5kIHRo
ZXkgaGF2ZSBubyBvYmplY3Rpb24sIEkgY291bGQgZ2V0IHRoaXMgcmVhZHkgZm9yIGFmdGVyCnRo
ZSBtZXJnZSB3aW5kb3cgYW5kIG1ha2UgYSByZWxlYXNlIHNob3J0bHkgYWZ0ZXIgLXJjMSBvciAt
cmMyIGNvbWVzIG91dC4KVGhlbiB3ZSBjYW4gZ2l2ZSB0aGUgbWFpbnRhaW5lcnMgdGhlIHJlc3Qg
b2YgdGhlIHJlbGVhc2UgY3ljbGUgdG8gY29tcGxhaW4KYWJvdXQgaXQuCgotLSBTdGV2ZQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2
IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
