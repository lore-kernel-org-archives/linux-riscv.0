Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0406D606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DWK8kyCV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgvvYYqZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yOQabAcgM44Y7waQpWCAGNRvGc4fsC/Q26XrCDFcvtY=; b=DWK8kyCVdGyOpFVyssNh4SL7+8
	tVaoUNT7UtIPgj3qhnf93R55+CClN5SMQbeRrxIHOc1bOKOQ/Kz1ytD+YeedIphkg5P5+MN+hHPiX
	CtPHOJlTrDc0/GRtiGjalJTmgC/f/M72j3wUGoSoHtH/SIaK4TRvhWYYWklPMrLXMfSHJ9uh3XAnp
	I7bpjBYKFNSt/yf26QVI+3yTNq1YqpHLhLdY/ingbUsSfk64hs+66KxmoVYw+2uZhkGTuTN3KDOEO
	ry4SQzd7rvxSjUfjYQUWLRCi9U/sxgxD+pSg3D4LvPBy8qCSgvEetHdMGGteqvpAIQXF+jpKUVRh4
	XxPkW6vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoYE-0000000CRVJ-15WX;
	Wed, 02 Dec 2026 17:55:30 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoY9-0000000CRTl-2KLp
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 17:55:26 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6908638f8f.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 09:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=AgvvYYqZxif3RKrzGrOqy1erwh9Yos61CgTGlONXZeDNP68Lygn06yYg8tliok5nnH
         99IMhRoz/sXCnKfxwkvcTLD7hFhVMvKtDLizN+9SVFFVu8oNzq5mbOlsmWnmwDwI5yYx
         kOQ4xv8fENG2e6v5GRzQhperxoRlOWxblN2QtMOQfac0QcnHJjsZO/ZO+S3n+wwMnrCp
         HFQqX4dpKTV1E1a4M7WsPwhoN72ivX768YKP08pe8TlFgh09+JPPVQYiDpzMVJL0Hlm9
         3Ty2aQ1Cm+flMZQPVmWOZQ3VssgZ4mFTupPi6ty48plS+eVyJnq5rn2oECNxEdhSA7m7
         YUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=ANAS2QLBitzVTkkvv5H8zgv219qXTJ6PRQ1yG5Wvp8kLnp0hruIiNRUzYVm/907EvN
         5DtwGIOdhbfwhUZuit+uF9nafjDj3ws1Q8j8VRWKBmms5uwzeE+oyansbaqEKyiwOx+w
         vGoDcB4RAUjlTLXYgKazoLd5T/GAs9NEChKQQBlL7tsm+8o+LpxnSRDsM51tflw7Bxzm
         e6Udna9nfBm89CYEFyyAPq6weIkPX+pX2rNZNym0q3ONFPuOITF9HJNQur8MJFAm3BKd
         XX6TC25cBuuPnrEIH4PGe6vumPcWtPCwMMppSOxz1mDG01DS0r2BTa5sDuG1vYH90tgs
         8W2A==
X-Forwarded-Encrypted: i=1; AL+hErH5U/XlWKsZMPIWYZtzWfvgGX+3K+sCN8g3BGu6oaJKyci5idBu9gf2TWXnsV1i00iAtwG174KC6ekRmA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9+koLDY0s6uQVc+CCxqefx1FzAKBawe0eQ/73JeokqOXUxck4y
	8+slVJWL0ZLyCYNfYunkOwRnEf7UAHN9qXAGqxvb/rlNT0yk7Y/bgOzZ
X-Gm-Gg: AZFdTZcgaA1vgwCcj+QjbpEKqQW/+EVC9jWry0Xso1yfFJbDiJ3dODWjfkagyV9gYWO
	nTwxqWyW8GIvk4h/Fgj3p4nXuW6K5qg53bqZ8ki/LU48S15g4POPdPmzVEKG/dSmkZBWUdCwllC
	afPt4NzES2BmHjBj48yUpbJ9TT+/8gUytSGBGz+JoMbiMcFaOjdbOUJTMs9ni01BpKBSGaiI4y1
	zxGkHm0Suo9SNPkco4V+Rc9IEY9KWUwVFfjQnM+dgogobABoyLb7kdMtmjjKYcJqUsq6MmoePY+
	DCA9HyXAq62kS0JhMs2vsZfFUotKFdU3mmZ550jqLcTgW+2G8tt/X00ugNLB0bFRRnKIHi0Adp9
	4TCEzvlNpiMXyW47K96ZVt15vvL5d+MbJJtOUEC5/WOIVES2WLqLIo74KAnvJA36WTI1nzlKyMg
	LCRZE/tS0+J93tYpQnDBnFQdFE6ahCs+mrcSHmfFvxvp1j/n7/HuemijpjV775J8MfS2LSJOK8f
	G2MV2tkEbPcJO5+4goC+5nPVgNdCMUiOsafVN1aZlMorEVVlA4JdxS52oXBgsUdoU5KJKzCaw5O
	4W6NLIWyDEEn20kXwDcYCejctoK/N764L1cBYJxwhRk1kqQp7MGVoZwfwpHgmzF05GDPTY/56By
	fDglpztp9OQ==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_095525_620956_62956126 
X-CRM114-Status: GOOD (  25.12  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyIERlYyAyMDI2IDExOjUzOjQzIC0wNTAwCkphbWVzIEhvdWdodG9uIDxqdGhvdWdo
dG9uQGdvb2dsZS5jb20+IHdyb3RlOgoKPiBPbiBXZWQsIERlYyAyLCAyMDI2IGF0IDc6MzbigK9B
TSBEYXZpZCBMYWlnaHQKPiA8ZGF2aWQubGFpZ2h0LmxpbnV4QGdtYWlsLmNvbT4gd3JvdGU6Cj4g
Pgo+ID4gT24gV2VkLCAgMiBEZWMgMjAyNiAwMjozOToxOCArMDAwMAo+ID4gSmFtZXMgSG91Z2h0
b24gPGp0aG91Z2h0b25AZ29vZ2xlLmNvbT4gd3JvdGU6Cj4gPiAgCj4gPiA+IFdpdGggbWFza2Vk
IHVzZXIgYWNjZXNzICh4ODYtNjQgYW5kIHBvd2VycGMpLCBtYXNrX3VzZXJfYWRkcmVzcygpIGFu
ZAo+ID4gPiBtYXNrZWRfdXNlcl8qX2FjY2Vzc19iZWdpbigpIHRha2UgdGhlIHBsYWNlIG9mIGFj
Y2Vzc19vaygpLCBzbyB0aGUKPiA+ID4gTlVMTCBjdXJyZW50LT5tbSBjaGVjayB0aGF0IHRoZSBw
cmV2aW91cyBwYXRjaCBhZGRlZCB0byBhY2Nlc3Nfb2soKQo+ID4gPiBkb2Vzbid0IGNvdmVyIHRo
ZXNlIHBhdGhzLiAgCj4gPgo+ID4gVWdnLi4uCj4gPiBUaGlzIGFkZHMgYSBjb25kaXRpb25hbCBi
cmFuY2ggdG8gaG90IGNvZGUgcGF0aHMgdGhhdCBhcmUgcHJldHR5IG11Y2gKPiA+IGNhcmVmdWxs
eSBhcnJhbmdlZCB0byBub3QgY29udGFpbiBvbmUuCj4gPgo+ID4gVGhlIFdBUk5fT05fT05DRSgp
IGFsc28gYWRkIGlubGluZSBibG9hdCAobW9yZSBzbyBvbiBzb21lIGFyY2hpdGVjdHVyZXMKPiA+
IHRoYW4gb3RoZXJzKS4KPiA+IChUaGUgc2FtZSBpcyB0cnVlIGZvciB0aGUgcHJldmlvdXMgcGF0
Y2guKQo+ID4KPiA+IEFkZGluZyB0ZXN0cyB0byB0aGUgdW51c3VhbCBjYWxsIHBhdGhzIGlzIG9u
ZSB0aGluZywgYnV0IG5vdCB0byB0aGUKPiA+IG5vcm1hbCBwYXRocyB3aGljaCBhbHdheXMgcnVu
IGluIHRoZSBjb250ZXh0IG9mIGEgc3lzdGVtIGNhbGwgZm9yIGEKPiA+IG5vcm1hbCB1c2VyIHBy
b2Nlc3MuICAKPiAKPiBUaGFua3MgRGF2aWQsIHllYWggSSB0aGluayBJJ2xsIHB1dCB0aGUgY2hl
Y2tzIGJhY2sgaW50byB0aGUgY29weWluZwo+IHJvdXRpbmVzIGFuZCBsZWF2ZSB0aGVtIG91dCBv
ZiBhY2Nlc3Nfb2soKSBhbmQgdGhlIG1hc2tpbmcgcm91dGluZXMuCj4gQ2hyaXN0b3BoZSBhbmQg
RGF2ZSBoYWQgc2ltaWxhciBjb25jZXJuc1sxXS4KPiAKPiBUaGUgV0FSTl9PTl9PTkNFKCkgYmxv
YXQgaXMgcmVhbCBidXQgZG9lc24ndCBzZWVtIHRoYXQgaGlnaDsgSQo+IG1lYXN1cmVkIGl0WzJd
LiBMZXQgbWUga25vdyBpZiB0aG9zZSByZXN1bHRzIGNvbmNlcm4geW91LgoKVHJ5IG9uZSBvZiB0
aGUgYXJjaGl0ZWN0dXJlcyB3aGVyZSBpdCBlbmRzIHVwIGJlaW5nIGEgcmVhbCBjYWxsLgpJSVJD
IHg4NiBtYW5hZ2VzIHRvIHVzZSBhbiB1bmRlZmluZWQgaW5zdHJ1Y3Rpb24gYW5kIHRoZW4gZG8g
YWxsCnRoZSB3b3JrIG91dCBvZiBsaW5lIGluIHRoZSB0cmFwIGhhbmRsZXIuClRoZSBpc3N1ZSB3
aXRoIGEgcmVhbCBjYWxsIGlzIHRoYXQgaXQgcmVkdWNlcyB0aGUgbnVtYmVyIG9mIHJlZ2lzdGVy
cwp0aGUgY29tcGlsZXIgaGFzIGZvciB0aGUgZW5jbG9zaW5nIGZ1bmN0aW9uLgoKRGF2aWQKCiAK
PiAKPiBUaGFua3MgZm9yIHRoZSBmZWVkYmFjayEKPiAKPiBbMV0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcva3ZtL2I3YTkyMGRjLWExNTAtNDY4Yi1iZWUxLTFjMmMyMmRkNzVjNUBpbnRlbC5jb20v
Cj4gWzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2t2bS9DQURyTDhIV1ZFN1pqK2tGRVpicmYx
Nm5tbWRPT05XcG9iWjdMMEtCaUQ0LUFjeXNGa3dAbWFpbC5nbWFpbC5jb20vCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
