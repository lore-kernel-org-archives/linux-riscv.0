Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF415606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qyhGE/qX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MRUiKTOj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w6eHw6MfWlCNbPxYMn3ez4Yv/Cs1EneIvqSEwCVNHxk=; b=qyhGE/qXK3zfhQrn7Z5EiI0FSU
	XLlx0AhuWriizPLNedCRFREZRXW91TqZL11zy7A0xJ6jpvX/o3xiofykvoKx36Jw9o0vp2B3qS7np
	ZYOYaPMyTGbtxzDTIJlQSDzZLmbdv7oBIGUz3lWH4eu1+ycXOUcGtrq2rwrtWcd1rkfageQ2+nmT3
	PfdpPiE1iEISqxX9VfFd8ZfEOKhuQfpz66/GDy/pKNhO4+VvdiR+DN48XEG1Xgp9SWdNJqHoeELwb
	1YcwsOUQ8ktX+HXTH9IXdOMpFztT2NJdnlS0kVzkjojkb4tOMautYb2wFCtHcosALUomGrzr2O4ye
	bE7ajRkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnF5-0000000CDHr-16r4;
	Wed, 02 Dec 2026 16:31:39 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnF2-0000000CDGv-1LNz
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 16:31:38 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c51bf011392so1000883566b.3
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=FRgGuDNoiV5fnAYzPId5SM22qwMRqpwLkAc97Se1afT6CpUkXP75XXU5Y7CqivIqQs
         tWzUF7G6B0rwFM3BViWIsX7YcQPYLzujZml4Iq6ZtUt5qIDptedQiTcN2acnWG7D9t+/
         Zmw7rMleJ7J2OQI13v2zmGPFPkrqGhihnUtiBPKjIUrzOSkknI5CG43IxdfX7JXH9eRM
         7wUDyBpqDsI5CTDDJUwQWPca0JuSDTEcWljt1uZAEYVeeNPwP5MP3AlOA1Ug0Jrcu9lf
         neeI2Prcp6TACTzQgtZb1hWLS5aUdMLWb2Tm5vp+fQuTUF6/+lIWysh7AOOwt+bcc8xw
         H6dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=sSQd6sPTOLhWARFWNNT4DDRda1Tq6DZ7qbYpt19Mqf4=;
        b=U1tTEDvtXErljkW8SK1MHtkdR1E9WgFmhnO8pGD5dudCsptzVGN2x1NkBSXvmBjYCJ
         y5Nr+js8HS4UrXIxfYWE9QsEBIQ6NC2Entma6lvLiuqQbeuf63BEnuULRGx3qqp0BlJ6
         QDgBdgX6jySr0iwiJdoP+LysdpXmNC7yTmXnFRKWUSMAEJhFSSefypW1J8Wp1NO5LMPL
         RO53t0hfKhhiryKqVu5F8jTxHuqROJLEk/D63Q66YNPlWBqJ0R9iAQ0AqXycPa+1vnvF
         Es6nXgU1EFQveHMQIR9PyPWh+iUwyDIH3ADxLaSu5X2M4dZ4VI9LCWwbfj7NRhTu8Ap9
         TK5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=MRUiKTOjF3qv7GM2pNo9qzoVW00IyCj7pFlU8dbqcPEqwHy/hx+uBM1j4rPBtO541s
         Q+5GXS+iu6yMc6e3rvH9NtEp/TdFU1jVbDdl5KpY4bv5gItorQDp7iiTyLVArZtt2Uf3
         IKQni+g8UJuEIRfZZARmLwYbPRGPW/u50XSgtE+aq9zyARA/O4CIpdO7/tsOucyWWWl0
         w/ykXKj7a9EeNu2OL1AA1W/tqFECt2+Xf/ovUBG8OhBQSly20RfafdZXAXltSIFPgBjT
         crDaiHSjM4C6PJYktZJ6HIHNmmtm0cBDkJgxrrcoSSFluIfQpg30RSdIsiCD+rOfBWdx
         NSMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=unWURsY7kQti5kadmfRT4bXlaVYtxBiiTCyOhfGxLYu6QTzlIN7IJovMaKYxOvjCwR
         ddHQiEFlqjeGT4GsBRkJ41eh8lcTIdNymkXYlHk1hGREsQhAZMiS5BIpTG4ElXYXSzFd
         Xh3ALMT0oG4209RLZ7p23zrpoVBxTlYrMrLKOR3NyEx4Ld4mAjeyx1CS3IXVmGICp9RY
         mWrZyqgRUv+ZeL+ZnNdgjRoRTNHz/Z/rXBc/095VT3n+pWaa6q16hiUFGK/D24YcR5nM
         v0jPHTcmCZipdylumZPKoDCyBVhkwM/9jqipFkPdWYL1xvcbb8krWvzcI1D3YBtuIASj
         cAEg==
X-Forwarded-Encrypted: i=1; AL+hErHod9vApHt1XIAiBPwwFjNZA/gOzt6cLAqtEacpcQ+eQ6WyyzTB9uXfoabBosXO4c+S/pr9KrOjHOKd7A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+VDa4iqSsijEUSmxHp5s4Nna5iyzh07c8II7v6WUQPVjppaCP/
	9EYVLsPdev42Ib7K0zqSyY76QjwHZ02bGdffnITqQxpO3pCmAc2HN8XwztwGkuqIWvwltu4aEZH
	Kx3NE4pUNsch5mMdDfV4bPdPWrMsubyizaGuIuQ5z
X-Gm-Gg: AZFdTZcW0XS3kTzOb4GZ8mrOKZwYSlKkuXZqhDEJ30dvh0b2exkMC3zTkrduGzUjSaQ
	VLBNP4pJD6PWrmJv/RawHgitw6QKcGY7f15xjERtdTHvXepKF288mG4eECl941ma/XEyyYkIR9S
	TPhh3vjQrpM4UGdZrWPLFbU9yHXLmtenOn+jGB3h9i4vQT0zFu0SCXj38s68mj0sxx49LiFKu7j
	G1hNRghNytMGLvX0Qje54bw2l7hnYLF0a9OAYh6rKpFTyQMbsZxp/jYT27X1iFcy2PIoAEWq0Ss
	wXh9XKnbDhMLx7G6QvQ9EPF6HOJTzh6oYTYwaxA8dJAUqzLUc0pYR78eqqgHkR2bMp3dhFYGn3X
	91pGQcLZkFYFdzu7dEFxQcFWSmfosqJgDSRP/i7i+/Pb7If0A+hgq1kfez8Bk9Qggkl9d83xAuV
	HokW42PJM2TCCSfDK+clQdG1Rk1UXYsekIU0Q+SqryK9CwMNUFGX0lVM36t3V2zwpOsG6L5J9fR
	3tWPciUQcE7QZ8hUuhfX/2x7DvXig==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_083136_624575_2E32E18D 
X-CRM114-Status: GOOD (  21.55  )
X-Spam-Score: -17.6 (-----------------)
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
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMToxMOKAr0FNIENocmlzdG9waGUgTGVyb3kgKENTIEdS
T1VQKQo8Y2hsZXJveUBrZXJuZWwub3JnPiB3cm90ZToKPiBMZSAwMi8xMi8yMDI2IMOgIDAzOjM5
LCBKYW1lcyBIb3VnaHRvbiBhIMOpY3JpdCA6Cj4gPiBfX2NvcHlfe2Zyb20sdG99X3VzZXIoKSBh
bmQgX19jb3B5X3tmcm9tLHRvfV91c2VyX2luYXRvbWljKCkgZG9uJ3QgY2FsbAo+ID4gYWNjZXNz
X29rKCk6IHRoZXkgcmVseSBvbiB0aGUgY2FsbGVyIGhhdmluZyBjYWxsZWQgaXQgZWFybGllci4g
VGhhdAo+ID4gZWFybGllciBjaGVjayBtYXkgaGF2ZSBoYXBwZW5lZCBpbiBhIGRpZmZlcmVudCBj
b250ZXh0LCBlLmcuIEtWTSBjaGVja3MKPiA+IGEgZ3Vlc3QncyBtZW1vcnkgc2xvdHMgd2hlbiB0
aGV5IGFyZSBzZXQgdXAsIGFuZCB0aGVuIGFjY2Vzc2VzIHRoZW0KPiA+IHRocm91Z2ggX19jb3B5
X3tmcm9tLHRvfV91c2VyKCkgZnJvbSB3aGljaGV2ZXIgdGFzayBoYXBwZW5zIHRvIHJ1biB0aGUK
PiA+IHZDUFUsIG9yIHRvIHRlYXIgZG93biB0aGUgVk0uIFNvIHRoZSBjaGVjayBpbiBhY2Nlc3Nf
b2soKSBkb2Vzbid0IGNvdmVyCj4gPiB0aGVzZSBhY2Nlc3Nlcy4KPiA+Cj4gPiBBZGQgdWFjY2Vz
c19zaG91bGRfZmFpbCgpLCB3aGljaCBjb21iaW5lcyB0aGUgTlVMTCBjdXJyZW50LT5tbSBjaGVj
awo+ID4gd2l0aCB0aGUgZXhpc3Rpbmcgc2hvdWxkX2ZhaWxfdXNlcmNvcHkoKSBmYXVsdCBpbmpl
Y3Rpb24sIGFuZCB1c2UgaXQgaW4KPiA+IHBsYWNlIG9mIHNob3VsZF9mYWlsX3VzZXJjb3B5KCkg
aW4gX19jb3B5X3tmcm9tLHRvfV91c2VyKCkgYW5kCj4gPiBfX2NvcHlfdG9fdXNlcl9pbmF0b21p
YygpLiBfX2NvcHlfZnJvbV91c2VyX2luYXRvbWljKCkgbmV2ZXIgY2FsbGVkCj4gPiBzaG91bGRf
ZmFpbF91c2VyY29weSgpLCBzbyBvbmx5IGFkZCB0aGUgTlVMTCBtbSBjaGVjayB0aGVyZSwgcmF0
aGVyIHRoYW4KPiA+IHN0YXJ0IGluamVjdGluZyBmYWlsdXJlcyB0aGF0IHNvbWUgb2YgaXRzIGNh
bGxlcnMgZG9uJ3QgZXhwZWN0LCBlLmcuCj4gPiBfX3dwX3BhZ2VfY29weV91c2VyKCkgd2FybnMg
aWYgdGhlIGNvcHkgZmFpbHMgdHdpY2UuCj4gPgo+Cj4gSW5zdGVhZCwgc2hvdWxkbid0IHdlIHRy
eSB0byBnZXQgcmlkIG9mIHRoaXMgdW5jaGVja2VkIHVzZXIgYWNjZXNzZXMKPiBjb21wbGV0ZWx5
ID8gTGludXMgc3RhcnRlZCBhbHJlYWR5IHRvIHRyeSBhbmQgZ2V0IHJpZCBvZiBfX2dldF91c2Vy
KCkKPiBhbmQgX19wdXRfdXNlcigpIGNvbXBsZXRlbHkuIFNob3VsZG4ndCB3ZSBjb250aW51ZSBp
biB0aGF0IGRpcmVjdGlvbiA/CgpZZXMhIEkgYW0gd29ya2luZyBvbiB0aGlzIChBcm5kIHN1Z2dl
c3RlZCBpdCB0b29bMV0pLiBGcm9tIHRoZSBjb3ZlciBsZXR0ZXI6CgogLSBQYXRjaCAxMiBhZGRz
IHRoZSBjaGVjayB0byB0aGUgdW5jaGVja2VkIGFjY2Vzc29ycywKICAgX19jb3B5X3tmcm9tLHRv
fV91c2VyKCkgYW5kIF9fY29weV97ZnJvbSx0b31fdXNlcl9pbmF0b21pYygpLCB3aGljaAogICBy
ZWx5IG9uIGFuIGFjY2Vzc19vaygpIGRvbmUgYmVmb3JlaGFuZCwgcG9zc2libHkgZnJvbSBhIGRp
ZmZlcmVudAogICBjb250ZXh0LiBUaGlzIGlzIHRoZSBwYXRoIEtWTSdzIGd1ZXN0IG1lbW9yeSBh
Y2Nlc3NvcnMgdG9vay4gSSdtCiAgIHByZXBhcmluZyBhIHNlcGFyYXRlIHNlcmllcyB0aGF0IHJl
bW92ZXMgdGhlc2UgYWNjZXNzb3JzLCBhcyBBcm5kCiAgIHN1Z2dlc3RlZCwgYWZ0ZXIgd2hpY2gg
dGhlc2UgY2hlY2tzIGNhbiBnbyBhd2F5LiBJJ3ZlIHVwbG9hZGVkIGEKICAgZHJhZnQgaGVyZVsz
XS4KCiAgWzNdIGh0dHBzOi8vZ2l0aHViLmNvbS80OGNhL2xpbnV4L3RyZWUvbm8tdW5jaGVja2Vk
LXVhY2Nlc3MKClRoZSBzZXJpZXMgaXRzZWxmIGlzIHF1aXRlIGxvbmcgYW5kIHRvdWNoZXMgY2Fs
bGVycyBhbGwgb3ZlciB0aGUKa2VybmVsLiBJJ2QgcHJlZmVyIHRvIHRhY2tsZSBpdCBhZnRlciB0
aGlzIHNlcmllcy4gOikKClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9sa21sLzMyZmFkMjFi
LTViYWQtNDY0MC05N2RmLWVmMGY2MzhjZDllOUBhcHAuZmFzdG1haWwuY29tLwoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
