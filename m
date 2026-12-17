Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F4A606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KKG9EhmY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kOuZ+cZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IKnH010MY5f5pg5JwqwzuOuprAX1fVM5Nc0zoWD5woQ=; b=KKG9EhmYHkFBaDTspahthmek4g
	BdLvvaEjeI5e7ES8nz8zKOkzIhzf5dGi6KJkRJPMcvSv6LqkKxGMokP32t/cxKx989o7L28GOhY28
	7tmrcJRrkO26pNit+2gxa1XBaZOiQTXTvZp9fZMwQOHpeL+AO6EJM+WUGiyX4GRJXFghmnvy4fVKr
	fcSJZtd/4z9IXQt0mva+Ap0O7iaS6N1Z/OWuiSbHIwvj/OWKX+IiQq4V0WP8dIh7X4q+cX/sa9/Hn
	oYQeNbd35XlecjGvjRnEGvcPwptxniFf/16+bwTQJVKofhEB7ZxMz8yMM0Zi3HpqOJ4mgKOsOIVHn
	RE4HL+aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7gd-0000000GC7S-11Nv;
	Thu, 17 Dec 2026 09:22:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7gZ-0000000GC6j-2kDO;
	Thu, 17 Dec 2026 09:22:05 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 74B141476;
	Thu, 17 Dec 2026 01:21:59 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BA16E3F86F;
	Thu, 17 Dec 2026 01:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797499322; bh=5kQgXnV12jayKpaKjdItCvJTCLJkdEVTKyl2g/HFouw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kOuZ+cZVVDXdlq99WtC6VU4Lp8MHLRiTK6Z3lT2lDXnt6Kf0JtyYsUfqif4QmFs7s
	 uVYz2DKO8KtR4k4yJ+TXKGP0Bz/ye3tafdoD00ikkAyJ4mUqKoFJ9xxlmBDQ+lMj0V
	 OPmft+G78R2K9zyFjqrF4mlmp2hiVcjsuo5RBxFA=
Date: Thu, 17 Dec 2026 09:21:51 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Ian Rogers <irogers@google.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com,
	rostedt@goodmis.org, jpoimboe@kernel.org, peterz@infradead.org,
	mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com,
	will@kernel.org, linux-arm-kernel@lists.infradead.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-riscv@lists.infradead.org, hca@linux.ibm.com,
	gor@linux.ibm.com, agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com, svens@linux.ibm.com,
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com,
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org,
	arnd@arndb.de, linux-arch@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012203_873008_E5462E18 
X-CRM114-Status: GOOD (  22.42  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMDk6NTk6NTJQTSAtMDgwMCwgSWFuIFJvZ2VycyB3cm90
ZToKPiBPbiBXZWQsIERlYyAxNiwgMjAyNiBhdCA5OjUy4oCvUE0gQm9yaXNsYXYgUGV0a292IDxi
cEBhbGllbjguZGU+IHdyb3RlOgo+ID4KPiA+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDA5OjQ2
OjE1UE0gLTA4MDAsIElhbiBSb2dlcnMgd3JvdGU6Cj4gPiA+IE92ZXJ2aWV3Cj4gPiA+ID09PT09
PT09Cj4gPgo+ID4gQyBEZWMgMTQgSWFuIFJvZ2VycyBbUkZDIFBBVENIIHY0IDAwLzE1XSB1bndp
bmRfdXNlcjogTWluaW1hbCBEV0FSRiBDRkkgdXNlci1zcGFjZSB1bndpbmRpbmcKPiA+IEMgRGVj
IDE1IElhbiBSb2dlcnMgW1JGQyBQQVRDSCB2NSAwMC8xNl0gdW53aW5kX3VzZXI6IE1pbmltYWwg
RFdBUkYgQ0ZJIHVzZXItc3BhY2UgdW53aW5kaW5nCj4gPiBDIERlYyAxNiBJYW4gUm9nZXJzIFtS
RkMgUEFUQ0ggdjYgMDAvMTVdIHVud2luZF91c2VyOiBNaW5pbWFsIERXQVJGIENGSSB1c2VyLXNw
YWNlIHVud2luZGluZwo+ID4KPiA+IFN0b3Agc3BhbW1pbmchCj4gPgo+ID4gWW91J3JlIHNlbmRp
bmcgYSBuZXcgdmVyc2lvbiBldmVyeSBkYXkhCj4gCj4gVGhpcyBmb2xsb3dzIHVwIG9uIHRvZGF5
J3MgU0ZyYW1lIG1lZXRpbmcgYW5kIHdhcyByZXF1ZXN0ZWQgYnkgdGhvc2UKPiBhdHRlbmRpbmcu
IEknbSBoYXBweSB0byBkcm9wIHlvdSBmcm9tIGZ1dHVyZSBlbWFpbHMuCgpJYW4sIHRoYXQgd2Fz
bid0IGEgdW5pdmVyc2FsIHNlbnRpbWVudCBmcm9tIHRoZSBwZW9wbGUgcHJlc2VudCBpbiB0aGF0
Cm1lZXRpbmcuCgpTdGV2ZW4gaGFkIHNhaWQgdGhhdCBzaW5jZSB5b3UgcGxhbm5lZCB0byBkZWxl
dGUgc3R1ZmYsIGl0IHdhcyB3b3J0aApzZW5kaW5nIGEgbmV3IHZlcnNpb24gd2l0aCB0aGF0IGRl
bGV0ZWQgYmVmb3JlIGhlIHdvdWxkIHJldmlldy4gVGhhdApkaWRuJ3QgbmVlZCB0byBiZSAqdG9k
YXkqLgoKSSByZXF1ZXN0ZWQgdGhhdCB5b3Ugd2FpdCB1bnRpbCBKYW51YXJ5LCBnaXZlbiB0aGF0
IHBlb3BsZSBuZWVkZWQgdGltZQp0byBpbmdlc3QgdGhlIHNlcmllcywgYW5kIGl0IHdvdWxkIHRy
aXZpYWxseSB0YWtlIGRheXMgdG8gZ28gb3ZlciBvbmUKdmVyc2lvbiBvZiB0aGUgc2VyaWVzLgoK
R29pbmcgZm9yd2FyZHMsIHBsZWFzZSB3YWl0LiBUaGlzIGlzIG9uIG15IHF1ZXVlIHRvIGxvb2sg
YXQgaW4gSmFudWFyeS4KCk1hcmsuCgo+IAo+ID4gRnJvbTogRG9jdW1lbnRhdGlvbi9wcm9jZXNz
L3N1Ym1pdHRpbmctcGF0Y2hlcy5yc3QKPiAKPiBZb3UgYXJlIHF1b3RpbmcgZ3VpZGFuY2Ugb24g
cmVzdWJtaXR0aW5nIHRoZSBzYW1lIHNlcmllcyBvciBwaW5naW5nCj4gcmV2aWV3ZXJzIGFib3V0
IHRoZSBzYW1lIHNlcmllcy4gVGhpcyBpc24ndCB0aGUgc2FtZSBzZXJpZXMgYXMgbWFkZQo+IGNs
ZWFyIGluIHRoZSBjb3ZlciBsZXR0ZXIuIEluZGVlZCwgeW91ciBxdW90ZSBhYm92ZSBzaG93cyBh
IGRpZmZlcmluZwo+IG51bWJlciBvZiBwYXRjaGVzLiBBbnl3YXksIGRvbid0IGxldCB0aGUgY29u
dGVudCBvZiBhIHNlcmllcyBvZgo+IGNoYW5nZXMgZ2V0IGluIHRoZSB3YXkgb2Ygd2FudGluZyB0
byBzaG91dCBhdCBzb21lYm9keSBvbiBMS01MLiBZb3UKPiBtYXkgd2FudCB0byB3YXRjaCB0aGUg
eW91dHViZSB0YWxrcyBmcm9tIExQQyBvbiBBSSBjb2RlIHJldmlldyB3aGVyZQo+IHRoZSBleHBl
Y3RhdGlvbiBvZiBzbG93ZXIgZmVlZGJhY2sgd2FzIGNhbGxlZCBvdXQgYXMgYmVpbmcKPiB1bnJl
YXNvbmFibGUuCj4gCj4gVGhhbmtzLAo+IElhbgo+IAo+ID4gRG9uJ3QgZ2V0IGRpc2NvdXJhZ2Vk
IC0gb3IgaW1wYXRpZW50Cj4gPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0K
PiA+Cj4gPiBBZnRlciB5b3UgaGF2ZSBzdWJtaXR0ZWQgeW91ciBjaGFuZ2UsIGJlIHBhdGllbnQg
YW5kIHdhaXQuICBSZXZpZXdlcnMgYXJlCj4gPiBidXN5IHBlb3BsZSBhbmQgbWF5IG5vdCBnZXQg
dG8geW91ciBwYXRjaCByaWdodCBhd2F5Lgo+ID4KPiA+IE9uY2UgdXBvbiBhIHRpbWUsIHBhdGNo
ZXMgdXNlZCB0byBkaXNhcHBlYXIgaW50byB0aGUgdm9pZCB3aXRob3V0IGNvbW1lbnQsCj4gPiBi
dXQgdGhlIGRldmVsb3BtZW50IHByb2Nlc3Mgd29ya3MgbW9yZSBzbW9vdGhseSB0aGFuIHRoYXQg
bm93LiAgWW91IHNob3VsZAo+ID4gcmVjZWl2ZSBjb21tZW50cyB3aXRoaW4gYSB3ZWVrIG9yIHNv
OyBpZiB0aGF0IGRvZXMgbm90IGhhcHBlbiwgbWFrZSBzdXJlCj4gPiB0aGF0IHlvdSBoYXZlIHNl
bnQgeW91ciBwYXRjaGVzIHRvIHRoZSByaWdodCBwbGFjZS4gIFdhaXQgZm9yIGEgbWluaW11bSBv
Zgo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBeXl5eXl5eXl5eXl5eXl5eXl5eXl4KPiA+Cj4gPiBvbmUgd2VlayBiZWZvcmUgcmVzdWJtaXR0
aW5nIG9yIHBpbmdpbmcgcmV2aWV3ZXJzIC0gcG9zc2libHkgbG9uZ2VyIGR1cmluZwo+ID4gXl5e
Xl5eXl4KPiA+Cj4gPiBidXN5IHRpbWVzIGxpa2UgbWVyZ2Ugd2luZG93cy4KPiA+Cj4gPiAtLQo+
ID4gUmVnYXJkcy9HcnVzcywKPiA+ICAgICBCb3Jpcy4KPiA+Cj4gPiBodHRwczovL3Blb3BsZS5r
ZXJuZWwub3JnL3RnbHgvbm90ZXMtYWJvdXQtbmV0aXF1ZXR0ZQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
