Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3039606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J66pECul;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONb3FUWH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u2Ld7y0phwX4oKUMFAQP25fxwjTaC+ivxyapfy9b3cw=; b=J66pECulRBFdndsL+XNTzwnI5z
	n6ejf6n8MDcFLHJhKQpwbjBqx8DvcLCbW/1isbLavuAc0iqxdC9aenDd5b1I8V6fi44Tvk1vhETS8
	SnsLsXm8j991sT5JWc8fSydQvFIs2tIX9x+ulaWQLHuQ1TaWofg0/TduYPhS+o8/IzbeRwJMVC0d1
	0pWaLMvpoUasm8ltByBJIaTODN4rKHRtjo+BFaixIVBGzCCVHP60u9aW9x1m7unUkcEyx5wUfBigu
	aG22wUtssboGq07PElgNYvriCBf9mDyDXf+UTPVDEoHOUb51Tez2AzDSBVxmtwhjK8/yMDqVpbyqh
	Mt0AWrlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYltP-0000000BqXB-0ZwG;
	Wed, 02 Dec 2026 15:05:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYltN-0000000BqWu-41oe;
	Wed, 02 Dec 2026 15:05:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40B9E40DDC;
	Wed,  2 Dec 2026 15:05:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3500E1F00893;
	Wed,  2 Dec 2026 15:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223908;
	bh=MwioD7d0fAzPxxW2/QIGQhUJm38wJXEosronTT0s9iM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ONb3FUWH1jNxbULVFXZZD0cPgZkB3i5SuLU4tuJbXOyZcyGtTCoZxH7B3oMko7XN3
	 qVbnU0GaRJCRZh9JPXaB9meD1FskBdu83q5U1pqdw6wCqOMVEo9lrBOW9ieXNXO5Me
	 L50d2useofWwNM86rgRBj7jRlLkJMgLDZZI98gTCCXMPsHIfyP8iB/einvP189GH2o
	 jtPthSWxZ3ehqd+kgh2un8Yg8syyakoEQedxofMv5nXULF0scZ1ZtcCne3yHstdEU+
	 f4Ijph3l981X+zKFqK8tHVX7s2n72xWHAtI9mdnEsES5a0BjQCxvNi7cRqDHQqcK6B
	 C9CH8qfeFPP+g==
Message-ID: <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
Date: Wed, 2 Dec 2026 16:04:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>,
 Jens Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
References: <20261202023920.595207-1-jthoughton@google.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFtZXMsCgpMZSAwMi8xMi8yMDI2IMOgIDAzOjM5LCBKYW1lcyBIb3VnaHRvbiBhIMOpY3Jp
dMKgOgo+IEhpIGV2ZXJ5b25lLAo+IAo+IFRoaXMgc2VyaWVzIGNvbWVzIG91dCBvZiBhIHNldCBv
ZiBidWdzIHRoYXQgd2VyZSBmb3VuZCBpbiBLVk0gd2hlcmUgdGhlCj4ga2VybmVsIGNhbiBzb21l
dGltZXMgd3JpdGUgdG8gYSByYW5kb20gcHJvY2VzcydzIHVzZXIgbWVtb3J5WzFdLiBTZWFuJ3MK
PiBLVk0gZml4ZXMgZm9yIHRob3NlIGhhdmUgc2luY2UgYmVlbiBtZXJnZWQsIGUuZy4gY29tbWl0
IDI1MjA2OTRlNjA0OAo+ICgiS1ZNOiBSZWplY3QgdXNlciBhY2Nlc3NlcyB0byBndWVzdCBtZW1v
cnkgaWYgY3VycmVudC0+bW0gIT0ga3ZtLT5tbSIpLgo+IFRoZXkgYXJlIHN0aWxsIHJlcXVpcmVk
IHdpdGggdGhpcyBzZXJpZXMsIGFzIHRoZXkgYWxzbyBoYW5kbGUgdGhlIGNhc2UKPiB3aGVyZSB0
aGUgVk0gaXMgZGVzdHJveWVkIGZyb20gYW5vdGhlciBwcm9jZXNzLCB3aGljaCB0aGlzIHNlcmll
cyBjYW4ndAo+IGRldGVjdC4KPiAKPiBXZSBoaXQgb25lIG9mIHRoZSBLVk0gYnVncyBpbiBwcm9k
dWN0aW9uLCBhbmQgaXQgd2FzIGNoYWxsZW5naW5nIHRvCj4gZGVidWcuIFRoaXMgc2VyaWVzIG1h
a2VzIHN1Y2ggYnVncywgd2hlcmUgdGhlIGtlcm5lbCBpcyBkb2luZyB1YWNjZXNzCj4gd2l0aG91
dCBhbiBtbSwgbXVjaCBtb3JlIG9idmlvdXMuCj4gCj4gVGhlIGJlZ2lubmluZyBvZiB0aGlzIHNl
cmllcyBpbmNsdWRlcyBmaXhlcyBmb3Igc2ltaWxhciBidWdzIGZvdW5kCj4gdGhyb3VnaCBzdGF0
aWMgYW5hbHlzaXMgd2l0aCBDbGF1ZGUgT3B1cyA1LjUuCj4gCj4gVGhlIG1haW4gY2hhbmdlIGlu
IHYyIGlzIHdoZXJlIHRoZSBuZXcgY2hlY2sgbGl2ZXMuIEZvbGxvd2luZyBBcm5kJ3MKPiBzdWdn
ZXN0aW9uWzJdLCBpdCBpcyBub3cgaW4gYWNjZXNzX29rKCkgaXRzZWxmLCBwbHVzIHRoZSBtYXNr
ZWQgdXNlcgo+IGFjY2VzcyBwYXRocyBhbmQgdGhlIHVuY2hlY2tlZCBfX2NvcHlfe2Zyb20sdG99
X3VzZXJ7LF9pbmF0b21pY30oKQo+IGFjY2Vzc29ycywgaW5zdGVhZCBvZiBpbiBlYWNoIGdlbmVy
aWMgY29weSBoZWxwZXIuIFRoaXMgY292ZXJzIG1vcmUKPiAoZS5nLiBnZXRfdXNlcigpLCBwdXRf
dXNlcigpIGFuZCBjbGVhcl91c2VyKCkgb24gbW9zdCBhcmNoaXRlY3R1cmVzKSwKPiBhbmQgbWFr
ZXMgbW9zdCBuZXcgdXNlciBhY2Nlc3MgY29kZSBnZXQgdGhlIGNoZWNrIGF1dG9tYXRpY2FsbHku
IFNlZQo+ICJDaGFuZ2VzIGluIHYyIiBiZWxvdyBmb3IgdGhlIGZ1bGwgbGlzdC4KCkknbSBhIGJp
dCBjb25jZXJuZWQgd2l0aCB0aGlzIGNoYW5nZS4gSXQgaW1wYWN0cyBob3QgcGF0aGVzLiBBbGwg
aGFzIApiZWVuIGRvbmUgdG8gZ2V0IGFjY2Vzc19vaygpIGFzIGxpZ2h0IGFzIHBvc3NpYmxlIG92
ZXIgdGhlIHllYXJzLCBhbmQgCm5vd2FkYXlzIHdlIGFyZSBvbiB0aGUgd2F5IG9mIHJlbW92aW5n
IF9fZ2V0X3VzZXIoKSB3aXRoIHRoZSBhcmd1bWVudCAKdGhhdCBhY2Nlc3Nfb2soKSBpcyBzbyBs
aWdodCB0aGF0IHRoZXJlIGlzIGFsbW9zdCBubyBkaWZmZXJlbmNlIGJldHdlZW4gCmdldF91c2Vy
KCkgYW5kIF9fZ2V0X3VzZXIoKS4gSXQgbG9va3MgbGlrZSB5b3VyIHNlcmllcyBnb2VzIGluIHRo
ZSAKb3Bwb3NpdGUgZGlyZWN0aW9uLgoKQWxzbyBhYm91dCB0aGUgbWFza2VkIHVzZXIgYWNjZXNz
IHBhdGgsIHRoZSBwcmluY2lwbGUgb2YgdGhhdCBwYXRoIGlzIHRvIApiZSBicmFuY2gtbGVzcywg
dGhlIHdob2xlIHB1cnBvc2Ugd2FzIHRoZSByZW1vdmUgdGhlIHRlc3QvYnJhbmNoIGZyb20gCmFj
Y2Vzc19vaygpLiBXaXRoIHlvdXIgbmV3IGNoZWNrIGl0IGlzIG5vdCBhbnltb3JlIGJyYW5jaC1s
ZXNzCgpGb3IgYSB2ZXJ5IHNpbXBsZSBmdW5jdGlvbiBsaWtlOgoKbG9uZyBteXRlc3QobG9uZyAq
cHRyKTsKbG9uZyBteXRlc3QobG9uZyAqcHRyKQp7Cglsb25nIHZhbDsKCglpZiAoZ2V0X3VzZXIo
dmFsLCBwdHIpKQoJCXJldHVybiAwOwoKCXJldHVybiB2YWw7Cn0KCldpdGhvdXQgeW91ciBwYXRj
aCBpdCBpczoKCjAwMDAwMDAwMDAwMDMwYjAgPG15dGVzdD46CiAgICAgMzBiMDoJMzkgMjAgZmYg
ZmYgCWxpICAgICAgcjksLTEKICAgICAzMGI0Ogk3OSAyOSAwNCA4MCAJY2xybGRpICByOSxyOSwx
OAogICAgIDMwYjg6CTdjIDIzIDQ4IDQwIAljbXBsZCAgIHIzLHI5CiAgICAgMzBiYzoJNDEgYzEg
MDAgMTQgCWJndC0gICAgMzBkMCA8bXl0ZXN0KzB4MjA+CiAgICAgMzBjMDoJZTggNjMgMDAgMDAg
CWxkICAgICAgcjMsMChyMykKICAgICAzMGM0Ogk0ZSA4MCAwMCAyMCAJYmxyCgogICAgIDMwZDA6
CTM4IDYwIDAwIDAwIAlsaSAgICAgIHIzLDAKICAgICAzMGQ0Ogk0ZSA4MCAwMCAyMCAJYmxyCgpX
aXRoIHlvdXIgcGF0Y2ggaXQgYWRkcyB0d28gbWVtb3J5IHJlYWRzIHRvIHJlYWQgcGFjYS0+X19j
dXJyZW50LT5tbToKCjAwMDAwMDAwMDAwMDMwZTAgPG15dGVzdD46CiAgICAgMzBlMDoJZTkgMmQg
MDYgNTggCWxkICAgICAgcjksMTYyNChyMTMpCiAgICAgMzBlNDoJZTkgMjkgMDQgYjAgCWxkICAg
ICAgcjksMTIwMChyOSkKICAgICAzMGU4OgkyYyAyOSAwMCAwMCAJY21wZGkgICByOSwwCiAgICAg
MzBlYzoJNDEgYzIgMDAgMjQgCWJlcS0gICAgMzExMCA8bXl0ZXN0KzB4MzA+CgogICAgIDMwZjA6
CTM5IDIwIGZmIGZmIAlsaSAgICAgIHI5LC0xCiAgICAgMzBmNDoJNzkgMjkgMDQgODAgCWNscmxk
aSAgcjkscjksMTgKICAgICAzMGY4Ogk3YyAyMyA0OCA0MCAJY21wbGQgICByMyxyOQogICAgIDMw
ZmM6CTQxIGMxIDAwIDE4IAliZ3QtICAgIDMxMTQgPG15dGVzdCsweDM0PgogICAgIDMxMDA6CWU4
IDYzIDAwIDAwIAlsZCAgICAgIHIzLDAocjMpCiAgICAgMzEwNDoJNGUgODAgMDAgMjAgCWJscgoK
ICAgICAzMTEwOgkwZiBlMCAwMCAwMCAJdHd1aSAgICByMCwwCgogICAgIDMxMTQ6CTM4IDYwIDAw
IDAwIAlsaSAgICAgIHIzLDAKICAgICAzMTE4Ogk0ZSA4MCAwMCAyMCAJYmxyCgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
