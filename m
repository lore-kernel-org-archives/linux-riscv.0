Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99402606A32F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 20:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bRvR8ctZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vdpNmdQN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m5iR65Hwi4kZIxT9U21sgMvSX0yyupqRtXca9HtGBhc=; b=bRvR8ctZf/6rcqg3KpEuOEZWGr
	unsb9+wltVMpGID20bctTgye9J69+wIyGAnhwQnXZhPvFFRccXIIdZ2aN6ptkUDUFlO694RowSdWM
	8g/M+0AY6/ny+A4mEAaGc6LS1Y/reqR/OR3b9nTX8EOmUXUeQ5TEriJsuNm3eZnvBNThDSk6+7bKX
	i1cEvzLaSQHJovCgcsRUoaH6+yk2prYGw1MQMDO+Qf0VfEIYbKvbqv+e6HozMt1yPxEFWoHuQCYsR
	y593a6pBoM1nxBDMe46Z3OTYcCPwFwtLzHGRoG5atiUqgJ0YuNYhwhAYJbYsBqX9InTlWIczFSbVm
	GbLm0Yig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf0S-000000079vJ-0bcs;
	Mon, 07 Dec 2026 20:08:16 +0000
Received: from smtprelay0017.hostedemail.com ([216.40.44.17] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf0O-000000079uT-3deo;
	Mon, 07 Dec 2026 20:08:14 +0000
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AB9B9807EF;
	Mon,  7 Dec 2026 20:08:06 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id D8B133C;
	Mon,  7 Dec 2026 20:08:00 +0000 (UTC)
Date: Mon, 7 Dec 2026 15:07:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com,
 peterz@infradead.org, tglx@kernel.org, frederic@kernel.org,
 paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261207150759.0c42485d@gandalf.local.home>
In-Reply-To: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<20261202121150.15e37fc8@gandalf.local.home>
	<undine-1796261589185057774-8ff3144da289638c@undined.local>
	<CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
	<undine-1796351292985256604-4bff1b4983af2813@undined.local>
	<CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
	<undine-1796398914565982910-3410a3bada702b0f@undined.local>
	<CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: D8B133C
X-Stat-Signature: z1jfm31ss8qt73a9kfdjc6h7efafnqb9
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/V/rhHtHpsvJFGJ0S7EOeHirjIrhRidYU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=b5wjGXb7rVOaZ2SnRLp7tHg+ub3rJXamL3wuJWMjFqU=; b=vdpNmdQN8g3W3IcBjTeYykAC+wvaBBA01WRGJhcpdtvtggBscdtKK6TcoBlC3h7jmqwVkykaHVuQjS4Vhglqk3+BKMvKNenZt1Fdja7+fAaMOXnmLb7d1tvd7Qzy7y0IYpPr6MLf0VaZx8VLuVAEi0sx8V2lNO6PLRtkdAj4vR4=
X-HE-Tag: 1796674080-912907
X-HE-Meta: U2FsdGVkX1/x6e9QuuDCJp/c67UJbvscE01RlN8Qvs0tDzgIOjU8uPmqhSlNUMZ8oSrlrvTqUIBXNfhQQBBD5V9tOkO0ArSoGBXCqv9qaOWCOku3QwsprIysgCdzbQEhWBF/fOOkKofc7nXCWbRNife5a7MyauUkDgozkPMNJFDw3NPNi8A1Ci8lUK227M7WmrqfQUprJxq2s0Q3+iHl2d2+HggkIziY8U2UJuOMrTrZyEHZJrvfdeOaPd65hGpBXP6p2wgiLEZcjDfZN1n9mQwenSN50c+WFuKuPAOxCbKr5iNMugb75nsbSZ/rTVCWA25xBXBLVlHnn19DpEpjCMQAsKGyNIzQX5Jm7i9vyMvqoewSi8Po4Fsx/s+tupEK
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_120813_079095_3FD828C6 
X-CRM114-Status: GOOD (  25.61  )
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

T24gTW9uLCA3IERlYyAyMDI2IDEwOjQ3OjE2IC0wODAwClNvbmcgTGl1IDxzb25nQGtlcm5lbC5v
cmc+IHdyb3RlOgoKPiBPbiBGcmksIERlYyA0LCAyMDI2IGF0IDc6NDLigK9BTSBNYXNhbWkgSGly
YW1hdHN1IChHb29nbGUpCj4gPG1oaXJhbWF0QGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4KPiA+IE9u
IFRodSwgMyBEZWMgMjAyNiAyMDo0NDoxNyAtMDgwMCwgU29uZyBMaXUgPHNvbmdAa2VybmVsLm9y
Zz4gd3JvdGU6ICAKPiA+ID4gSGkgTWFzYW1pLAo+ID4gPgo+ID4gPiBPbiBUaHUsIERlYyAzLCAy
MDI2IGF0IDY6MjjigK9QTSBNYXNhbWkgSGlyYW1hdHN1IChHb29nbGUpCj4gPiA+IDxtaGlyYW1h
dEBrZXJuZWwub3JnPiB3cm90ZTogIAo+ID4gWy4uLl0gIAo+ID4gPiA+IE9uIHRoZSBvdGhlciBo
YW5kLCBpZiBub3RyYWNlIGlzIHJlbW92ZWQgZnJvbSBpbmxpbmUgbWFjcm8gd2l0aG91dCBzdGF0
aWMKPiA+ID4gPiB2ZXJpZmljYXRpb24sIGFuIHVuLWlubGluZWQgImlubGluZSIgaGVscGVyIGNh
bGxlZCBmcm9tIG5vdHJhY2Ugb3IKPiA+ID4gPiBmdHJhY2UgcHJlLXJlY3Vyc2lvbiBwYXRocyBo
YXMgbm8gc3VjaCBzYWZlZ3VhcmQuIFRoYXQgaXMgd2h5IEkgYmVsaWV2ZQo+ID4gPiA+IHdlIG5l
ZWQgY29tcGlsZS10aW1lIHZhbGlkYXRpb24gKHNpbWlsYXIgdG8gbm9pbnN0ciBjaGVja3MpIGJl
Zm9yZQo+ID4gPiA+IGNoYW5naW5nIGlubGluZSBnbG9iYWxseS4gIAo+ID4gPgo+ID4gPiBIb3dl
dmVyLCBpdCBhcHBlYXJzIHRoYXQgd2UgYXJlIHVzaW5nICJpbmxpbmUiIGFzICJub3RyYWNlIiwg
d2hpY2gKPiA+ID4gc2VlbXMgd3JvbmcuIElJVUMsIHJlY3Vyc2lvbiBhdm9pZGFuY2UgaXMgdGhl
IHJlcXVpcmVtZW50IGZvciB0aGUKPiA+ID4gdHJhY2luZyBzdWJzeXN0ZW0sIGJ1dCAiaW5saW5l
IG1lYW5zIG5vdHJhY2UiIGFwcGxpZXMgdG8gdGhlIHdob2xlCj4gPiA+IGtlcm5lbC4KPiA+ID4K
PiA+ID4gU2hhbGwgd2UgcmV2aWV3IGFsbCB0aGUgImlubGluZSIgdXNlcyBpbiB0aGUgdHJhY2lu
ZyBzdWJzeXN0ZW0sIGFuZAo+ID4gPiBhZGQgIm5vdHJhY2UiIHRvIGZ1bmN0aW9ucyB0aGF0IGNh
bm5vdCBiZSB0cmFjZWQuIFRoZW4sIHdlIGNhbgo+ID4gPiByZW1vdmUgbm90cmFjZSBmcm9tICJp
bmxpbmUiLiBXb3VsZCB0aGlzIHdvcms/IEFGQUlDVCwgd2UgbWF5Cj4gPiA+IG9yIG1heSBub3Qg
bmVlZCBhIHN0YXRpYyBhbmFseXNpcyB0b29sIGZvciB0aGlzLiAgCj4gPgoKTm90ZSwgYWxsIG9m
IGtlcm5lbC90cmFjZSBoYXMgbm90cmFjZSBieSBkZWZhdWx0LCB1bmxlc3MgeW91IGVuYWJsZSB0
aGUgbmV3CmNvbmZpZyBDT05GSUdfRlVOQ1RJT05fU0VMRl9UUkFDSU5HLCB3aGljaCBkb2VzIHNl
bGVjdGl2ZSBlbmFibGluZyBvZiBmaWxlcwppbiB0aGUgZGlyZWN0b3J5IGFuZCBtYWtlcyBzdXJl
IGFsbCBmdW5jdGlvbnMgdGhhdCBzaG91bGQgbm90IGJlIHRyYWNlZCBhcmUKbWFya2VkIHdpdGgg
bm90cmFjZS4KClRoZXJlIGFyZSBsaWtlbHkgYSBmZXcgcGxhY2VzIGluIGZ0cmFjZS5oIHRoYXQg
bmVlZHMgbm8gdHJhY2UgdGhhdApjdXJyZW50bHkgaGFzIGlubGluZSAobGlrZSBmdW5jdGlvbl9n
cmFwaF9lbnRlcigpKS4KCj4gPiBZZXMsIEkgdGhpbmsgdGhhdCBhcHByb2FjaCBzaG91bGQgd29y
ay4gSW4gYW55IGNhc2UsIEkgYmVsaWV2ZSBpdCB3b3VsZAo+ID4gYmUgYmV0dGVyIHRvIGludHJv
ZHVjZSBhIHBvc3QtYnVpbGQgdG9vbCB0aGF0IHBlcmZvcm1zIHN0YXRpYyBhbmFseXNpcy4KPiA+
IFN0ZXZlLCB3aGF0IGRvIHlvdSB0aGluaz8gIAo+IAo+IFRoYW5rcyBNYXNhbWkhCj4gCj4gVG8g
ZW5zdXJlIHdlIGFyZSBvbiB0aGUgc2FtZSBwYWdlLCB0aGUgbmV4dCBzdGVwIHdvdWxkIGJlOgo+
IAo+IDEuIFRob3JvdWdobHkgcmV2aWV3IGFsbCBpbnN0YW5jZXMgb2YgImlubGluZSIgaW4gdGhl
IHRyYWNpbmcgc3Vic3lzdGVtLgo+ICAgIEFkZCBuZWNlc3NhcnkgIm5vdHJhY2UiIHRvIGZ1bmN0
aW9ucyB0aGF0IHNob3VsZCBub3QgYmUgdHJhY2VkLgoKWW91IHNob3VsZG4ndCBuZWVkIHRvIGxv
b2sgYXQgdGhlIGtlcm5lbC90cmFjZSBkaXJlY3RvcnksIGFzIHRoYXQncwpzb21ldGhpbmcgdGhh
dCBzaG91bGRuJ3QgYmUgYm90aGVyZWQgd2l0aCBpdC4KCj4gMi4gTW92ZSBub3RyYWNlIGZyb20g
ImlubGluZSIgdG8gIl9fYWx3YXlzX2lubGluZSIuIFRoaXMgaXMganVzdCBsaWtlIHRoZQo+ICAg
IHNldCBkb2VzIG5vdy4KCldlbGwsIG5vdHJhY2Ugc2hvdWxkbid0IG5lZWQgdG8gYmUgcGFydCBv
ZiBfX2Fsd2F5c19pbmxpbmUgYXMgYW4gaW5saW5lZApmdW5jdGlvbiBpcyBuZXZlciB0cmFjZWQg
Oy0pCgo+IAo+IERpZCBJIG1pc3NpbmcgYW55dGhpbmc/Cj4gCj4gU3RldmVuLAo+IAo+IERvZXMg
dGhpcyBwbGFuIGxvb2sgZ29vZCB0byB5b3U/CgpZZWFoIHN1cmUuCgotLSBTdGV2ZQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1h
aWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
