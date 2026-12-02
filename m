Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E48606A325
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bClzMYGy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mdtAMHyF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QnODHw5qGyoGKAtYFKH+vo1CwsQsC9aXdE9F28/KQwg=; b=bClzMYGyBZ40hTRkZ3FZsAXo0W
	ogtzLNmQDkYCqMS0QRS2Ym0A0Zs6BBpOE3lsMh1SRhB8OZ5OwUHWAnujj5qkXUrY5VUs6kdJaCE7t
	HIIJRkpyy2g3r4yBiM8ctegVdlxVzAlVwDSkGd+SJqLvHNfbOrGasn1K4UG6SZXEx6dSo2izND2MV
	RgJVnrfgNVuuW8uPrYIMFT1HK6o2TnKR1gLzR+tRHymvYdaGxDeIKMP8YKWhLz6T52mb2KINDzoj2
	JoHRYmjs9rzPv4DlhwtlyVlN3ATjMOFXwhNPlmnjd+uJebWpSCALu+a84pHHAUVh0t3VQMyBZu550
	h21obo2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnb7-0000000CHop-1fgb;
	Wed, 02 Dec 2026 16:54:25 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnb5-0000000CHo9-1j8J
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 16:54:24 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2125359566b.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=WOMiGPTec79h3F47WRj1wTg0OxNlc7CYIGPxVbxxTje8ZI2NFx34ecJQSGyrQp7zqX
         ZtVoUQqBNnWSAc+d3NaNVACgxYMQtVeL35FXdy3rmcWIXSzcaxbG4ql/C8X+18Z6nZOV
         Q+O+JWq7TTN6+hphxsghp/wwNbnmRbOc/F7Y/J73wpg/VtT8i6YFZ0yHHvG9a8JHTr9+
         R75nPsvx4RUXBh8ZflyBoFuOzm2UH4PlTri9VYkpTIHCxLbCM/0by01OdSj6YXGPxbav
         pzyv3aad6SAa4u7b76xpFgKo5mwKvDcwXtln0GzeYtXrIJicnSH7Ec/CdruF4JJkSd5P
         qIGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=ETmHMhyJZY7Cb9Dl0Ql8W+SQGLXSnnBSQ6C677LXNcY=;
        b=ahYlZ0MM2Kd0lxdnpe8MYj3iRalJerypc0MrqgnzUxeeaW5Q9qQbteOG2J8CPnzS1g
         a6lOEsTzqr8XqyKY/hQeY/o3lz2uYfr+tbK/mFvH6vEggT9OVDYACRRmhFS9QptIGDwL
         XmvFSj/Dd7hDSR3o1WyqSrdJsGuIyW0/GLB3zRansLG4uR3GMxZ6oGQNtTIgqwVNTzbV
         NYKQ/0zZYIM+bC0vv0Ixf2LlMyGobW68DTCtI9vACO3FGol2Q7KDmtjXklkwui2zUS5U
         vSKDylwuXz61IVnQE/O6gpJT89hsNKKh8X2AMmqPDB6LmsxXLqMeKIWLfenFxghsTCv8
         LquA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=mdtAMHyFRvw2dfhzdKjV9DFhW3sV5TOqrAULUQgWG4SdMNNUvETFdUzfOxcJ5MiH7t
         Ej7VlFckRSRhGQKQtuDRD6N67s+lW+0xBfTIo7bG/a0jk14h8KjzU4/xM9wxNNVga3df
         jkm9rZd0M1Ati+wKA2UMHs9WLFXVzg/B9fXTeZDn+m8G2w2zEBgD3IyoGcI3OgBMJHRV
         xxMoxpvZnGv/ScuxucyqBaQ7pi7YCGXnt2hUKctW/1pio03c1PNTlZYreC3SsMioRwkz
         jzuIn1O5OA1wVljQjDnZd/R3k/xBvmEW/QkTYvfmiJmZA72qfdj82aC76Scq/jjTHrPa
         PayQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=CpTLHzN/RenaxfWHzKHsp4NJ4DdxHqFLA/Te2463c4XkkjXcuWgeNhk7P+3TDv0ED4
         T8JmIPw4mc8rsnzJJB72WKxp2saLFRxoraSIEphjFYkBemi6tjbY8XB4I7ejeN+OTgGK
         hEE9w7wbubTFk9H7lF10elcd/hQtZk4qGK6241qAE/hq0vjy9bcEydrHFcf2rllTgnIs
         sX+DeLTlu7wZzmtJvi9j7hIHl7O+dPT/SVKsFFKIqOuKQrvOn87FqihE40zX88ihP+TQ
         8mDUQzyxLHC8tmoOJD4Ep93bW74pxVpe9pjkGO3PyaN8hRONT7i+sJETAQ9G2YBaeCBW
         AfIQ==
X-Forwarded-Encrypted: i=1; AL+hErHW7quVMQSESFmdlLfHuLyTvMpw5sex03BygEsWLGMZUDqbPPIh1uN62XJbdmJz6uedjU1WwzkadOCDmQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9fXy++ix3dVAQ3WD/VY0dGrPTsMLyF2wdEtoLLgQfJ8FwdZtep
	lPCrWEdLrM9EujaP1zkTDJvbe4NwtCnIqC3f24gZYz2TuOtEppX9IWAwzxhu9iNcDkOVy0WQhg7
	u8T4VG9zyHmpA0bDNRbqUCsevI9bdRgmsdsYYC/3z
X-Gm-Gg: AZFdTZdBOzWx4bvTZhKtcs1Xq69/wiojloOBUiAQ9D1iBP33dP1/rPZR/oxpbcLEqpD
	9BJ07oVo5Q0OWKM+OknbIb1Wg6zlMiuPLZO7fmXyKZ8n+mpjL4ifOWg5MLe53BvjOZjJDUp7L/u
	rPqd30wmDshxbD2cJZt86TeAcvY6IfkTx2+8ditIY/gYZq4FaEHoDXWirFRMKm3/tMIllWClC8g
	pkifaLWMORfNXI/beTd0zU8EKCCSl9sFU+oad9MT5zhWOve6+vRQ2qd66qXzHreJn5k6qRn5Kct
	37prz3onf9SGtc+bmIZsy9Xyo/sDC3XjK1fI91RIJV+WXDLSbxI/8RF4VPDmua8Gyae6YHonhSA
	iwfbxqbdSLjLSYYy0B6d7JlkGJ8+R9bii181S+YYxjPDw9lBgjUwebR5Co/4nl1Bq5tHqEA43MZ
	OZDQTps6nOznrz72vF3F5lN/5nSxV/5G0Xp9ooPm/A2+0rz1RuY8BQvCOzoNaXC2z32jMZKvjVG
	DIwvB6H
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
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
X-CRM114-CacheID: sfid-20261202_085423_469310_B1661B10 
X-CRM114-Status: GOOD (  18.85  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA3OjM24oCvQU0gRGF2aWQgTGFpZ2h0CjxkYXZpZC5sYWln
aHQubGludXhAZ21haWwuY29tPiB3cm90ZToKPgo+IE9uIFdlZCwgIDIgRGVjIDIwMjYgMDI6Mzk6
MTggKzAwMDAKPiBKYW1lcyBIb3VnaHRvbiA8anRob3VnaHRvbkBnb29nbGUuY29tPiB3cm90ZToK
Pgo+ID4gV2l0aCBtYXNrZWQgdXNlciBhY2Nlc3MgKHg4Ni02NCBhbmQgcG93ZXJwYyksIG1hc2tf
dXNlcl9hZGRyZXNzKCkgYW5kCj4gPiBtYXNrZWRfdXNlcl8qX2FjY2Vzc19iZWdpbigpIHRha2Ug
dGhlIHBsYWNlIG9mIGFjY2Vzc19vaygpLCBzbyB0aGUKPiA+IE5VTEwgY3VycmVudC0+bW0gY2hl
Y2sgdGhhdCB0aGUgcHJldmlvdXMgcGF0Y2ggYWRkZWQgdG8gYWNjZXNzX29rKCkKPiA+IGRvZXNu
J3QgY292ZXIgdGhlc2UgcGF0aHMuCj4KPiBVZ2cuLi4KPiBUaGlzIGFkZHMgYSBjb25kaXRpb25h
bCBicmFuY2ggdG8gaG90IGNvZGUgcGF0aHMgdGhhdCBhcmUgcHJldHR5IG11Y2gKPiBjYXJlZnVs
bHkgYXJyYW5nZWQgdG8gbm90IGNvbnRhaW4gb25lLgo+Cj4gVGhlIFdBUk5fT05fT05DRSgpIGFs
c28gYWRkIGlubGluZSBibG9hdCAobW9yZSBzbyBvbiBzb21lIGFyY2hpdGVjdHVyZXMKPiB0aGFu
IG90aGVycykuCj4gKFRoZSBzYW1lIGlzIHRydWUgZm9yIHRoZSBwcmV2aW91cyBwYXRjaC4pCj4K
PiBBZGRpbmcgdGVzdHMgdG8gdGhlIHVudXN1YWwgY2FsbCBwYXRocyBpcyBvbmUgdGhpbmcsIGJ1
dCBub3QgdG8gdGhlCj4gbm9ybWFsIHBhdGhzIHdoaWNoIGFsd2F5cyBydW4gaW4gdGhlIGNvbnRl
eHQgb2YgYSBzeXN0ZW0gY2FsbCBmb3IgYQo+IG5vcm1hbCB1c2VyIHByb2Nlc3MuCgpUaGFua3Mg
RGF2aWQsIHllYWggSSB0aGluayBJJ2xsIHB1dCB0aGUgY2hlY2tzIGJhY2sgaW50byB0aGUgY29w
eWluZwpyb3V0aW5lcyBhbmQgbGVhdmUgdGhlbSBvdXQgb2YgYWNjZXNzX29rKCkgYW5kIHRoZSBt
YXNraW5nIHJvdXRpbmVzLgpDaHJpc3RvcGhlIGFuZCBEYXZlIGhhZCBzaW1pbGFyIGNvbmNlcm5z
WzFdLgoKVGhlIFdBUk5fT05fT05DRSgpIGJsb2F0IGlzIHJlYWwgYnV0IGRvZXNuJ3Qgc2VlbSB0
aGF0IGhpZ2g7IEkKbWVhc3VyZWQgaXRbMl0uIExldCBtZSBrbm93IGlmIHRob3NlIHJlc3VsdHMg
Y29uY2VybiB5b3UuCgpUaGFua3MgZm9yIHRoZSBmZWVkYmFjayEKClsxXSBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9rdm0vYjdhOTIwZGMtYTE1MC00NjhiLWJlZTEtMWMyYzIyZGQ3NWM1QGludGVs
LmNvbS8KWzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2t2bS9DQURyTDhIV1ZFN1pqK2tGRVpi
cmYxNm5tbWRPT05XcG9iWjdMMEtCaUQ0LUFjeXNGa3dAbWFpbC5nbWFpbC5jb20vCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWls
aW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
