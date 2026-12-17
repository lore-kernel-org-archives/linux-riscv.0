Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5391F606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zm9nMSzQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jiqOyL13Hkc1YibmdPmpzmzRMIEsJI8JnlncewlOaVo=; b=zm9nMSzQHUzwQDgmgSymSSkCPX
	JLfdHdCk7ls6na07ZktcIr27M+TL+iiFWurci3t06MSqg0badyu5XZiB+VFILtoNcsf9+LF8WF/Zz
	rZgX9lFnKL3yMt+ZeE6lXnOf2S7gZSoW5h1zwozp+b1xyydLuwv1okXxo04VrTGPSnYjJb0eLQh/Q
	c9Fg9gRyG6EjnI0SDHWvToZf5fghKBJOlhseSoUJ91RG0HZaxsdZh0Vl3e7cIucsItav2gTF98LvN
	e79aA72h7PiXHO9yIviXIqMLOD56OLv22Akp/Q7dI/e3CUfqMKDtl+nwnXGqLTNthb64zWHfqIayi
	6X5mtsuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD0V-0000000H9kq-0xMI;
	Thu, 17 Dec 2026 15:02:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD0T-0000000H9kd-2Lt5
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 15:02:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C35945F04
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038451F0156E
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519777;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OVywE5ccaeojjGlqS1uMb4FBNHHN+d3VhijiuxxOuyxIuL/hz3AugO3/FzcxFLIr6
	 BOgJ/vRGcYHy4QMu1tQfCZh9KcKE33qGHu1probcw8+vTCUZxmZYVbn+OlXiUUcbnY
	 1ZW/NHWlKSATqtX85JtWV2cFxN8o77S8B6TMSnvm+ysS2FyJu/ANCcDD3k7ha7Z9Ed
	 RM7rcyonjWCcy0Hxvnwq0iWwJwzt+IV9GTR//4A+NS+QDsH6ZW0vD5HPxYXGOq6epp
	 dltoMRdozn+xN0e9xiAhXWcmtHiC7C8SMpPGOgtPdB/qVZv8kIgJ7eAd7xe2Cx6k+E
	 nb2L1j68MDN3w==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso981183a12.3
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 07:02:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGHFISqeZ2J3WtQ1VuXWacggwqLKX7v+NslqLfcr5qo7ehr5sMiX0Y6YvMkvRcSYHivxL6NulWI94Ag4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uE1EeNGIAf1BFtt0rdJ7pXcF4ftcbxeLCKJNV58uMCHzpBfCkon
	wmm4P1VjgP9AqqhqzBeXm9DSWBtUmlUHXkKhtDdMJq22dAInS8ziR+TUyFzziigELozcFvMdFpd
	eIKiK5aaIJFomangPKeAUnK/p3pJpQg==
X-Received: by 2002:a05:6402:2710:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6cb345d6ad2mr1192111a12.22.1797519775598; Thu, 17 Dec 2026
 07:02:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com>
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 17 Dec 2026 09:02:43 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
X-Gm-Features: Aa3M54qUiNoYaPa3HnDqLZs3V2C7gLPvsiDIeewj5bCLoUuaYMnuVAMsLQu30Nc
Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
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

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgNDoyMuKAr0FNIFNla2UgS2F6dXJ1IDxrYXp1cnV1bmlA
Z21haWwuY29tPiB3cm90ZToKPgo+IENvbW1pdCA4ZWJkMmViODdmNTAgKCJraG86IHJlbmFtZSBL
SE8gc2NyYXRjaCB0byBLSE8gYm9vdG1lbSIpIGFsc28KPiByZW5hbWVkIHRoZSAvY2hvc2VuIHBy
b3BlcnR5IHRoYXQgY2FycmllcyB0aGUgS0hPIGJvb3QgbWVtb3J5IHJhbmdlLAo+IGZyb20gImxp
bnV4LGtoby1zY3JhdGNoIiB0byAibGludXgsa2hvLWJvb3RtZW0iLiBUaGUgd3JpdGVyCj4gKGRy
aXZlcnMvb2Yva2V4ZWMuYykgYW5kIHRoZSByZWFkZXIgKGRyaXZlcnMvb2YvZmR0LmMpIHdlcmUg
Y2hhbmdlZAo+IHRvZ2V0aGVyLCBzbyBhIGtlcm5lbCBvbmx5IGZpbmRzIHRoZSByYW5nZSB3aGVu
IHRoZSBwcmV2aW91cyBrZXJuZWwKPiB1c2VzIHRoZSBzYW1lIG5hbWUuCj4KPiBUaGUgcHJvcGVy
dHkgaXMgcGFydCBvZiB0aGUgaGFuZG92ZXIgYmV0d2VlbiB0d28gZGlmZmVyZW50IGtlcm5lbHMu
Cj4gQSB2Ny4zIGtlcm5lbCB3cml0ZXMgImxpbnV4LGtoby1zY3JhdGNoIi4gdjcuNC1yYzcgbG9v
a3Mgb25seSBmb3IKPiAibGludXgsa2hvLWJvb3RtZW0iLCBkb2VzIG5vdCBmaW5kIGl0LCBhbmQg
ZWFybHlfaW5pdF9kdF9jaGVja19raG8oKQo+IHJldHVybnMgd2l0aG91dCBjYWxsaW5nIGtob19w
b3B1bGF0ZSgpLiBUaGUgbmV3IGtlcm5lbCB0aGVuIGJvb3RzIGFzCj4gaWYgZnJvbSBhIGNvbGQg
Ym9vdCwgYW5kIHRoZSBwcmVzZXJ2ZWQgc3RhdGUgaXMgbG9zdCB3aXRob3V0IGEKPiBtZXNzYWdl
LiBBIGtleGVjIGZyb20gdjcuNC1yYzcgYmFjayB0byB2Ny4zIGZhaWxzIGluIHRoZSBzYW1lIHdh
eS4KPiBUaGUgS0hPIGFuZCBMVU8gY29tcGF0aWJsZSBzdHJpbmdzIGFyZSBlcXVhbCBpbiBib3Ro
IGtlcm5lbHMsIHNvCj4gbm90aGluZyByZWZ1c2VzIHRoZSBwYWlyLiB4ODYgaXMgbm90IGFmZmVj
dGVkLCBzaW5jZSBpdCBwYXNzZXMgdGhlCj4gcmFuZ2UgaW4gc2V0dXBfZGF0YS4KPgo+IFRoZSAv
Y2hvc2VuIGJpbmRpbmcgaW4gZHQtc2NoZW1hIGRvY3VtZW50cyAibGludXgsa2hvLXNjcmF0Y2gi
LCBhbmQKPiBubyByZWxlYXNlZCBrZXJuZWwgd3JpdGVzICJsaW51eCxraG8tYm9vdG1lbSIuIFJl
c3RvcmUgdGhlIG9sZCBuYW1lIGluCj4gYm90aCBwbGFjZXMsIHdpdGggYSBjb21tZW50IHNvIHRo
YXQgdGhlIG5hbWUgaXMgbm90IGNoYW5nZWQgYWdhaW4uIFRoZQo+IHJlc3Qgb2YgdGhlIHJlbmFt
ZSBzdGF5cy4KPgo+IFRlc3RlZCBvbiBRRU1VIGFybTY0ICh2aXJ0KSB3aXRoIHRoZSBsaXZldXBk
YXRlIHNlbGZ0ZXN0Cj4gbHVvX2tleGVjX3NpbXBsZTogd2l0aCB0aGlzIHBhdGNoIHRoZSBwcmVz
ZXJ2ZWQgc2Vzc2lvbiBpcyByZXRyaWV2ZWQKPiBhZnRlciBhIGtleGVjIGZyb20gdjcuMy44IGlu
dG8gdjcuNC1yYzcgYW5kIGJhY2s7IHdpdGhvdXQgaXQsIG5laXRoZXIKPiBkaXJlY3Rpb24gcmV0
cmlldmVzIGl0Lgo+Cj4gVGhlIGZhdWx0IHdhcyBmb3VuZCB3aXRoIGEgY3Jvc3MtdmVyc2lvbiBs
aXZlIHVwZGF0ZSB0ZXN0IGhhcm5lc3MKPiB3cml0dGVuIGZvciBhbiBvbmdvaW5nIHN0dWR5LiBU
aGUgaGFybmVzcywgdGhpcyBwYXRjaCBhbmQgaXRzCj4gY2hhbmdlbG9nIHdlcmUgcHJlcGFyZWQg
d2l0aCBhbiBBSSBjb2RpbmcgYXNzaXN0YW50IChDbGF1ZGUgQ29kZSwKPiBBbnRocm9waWMpIGFu
ZCByZXZpZXdlZCBieSB0aGUgc3VibWl0dGVyLgoKVGhlIGluY29tcGF0aWJpbGl0eSB3YXMgZGlz
Y3Vzc2VkIGR1cmluZyByZXZpZXcgb2YgdGhlIHJlbmFtZSBhbmQgaXQKd2FzIGEgY29uc2Npb3Vz
IGRlY2lzaW9uIHRoYXQgY29tcGF0aWJpbGl0eSB3YXMgbm90IG5lZWRlZC4gQXJlIHlvdQpzYXlp
bmcgdGhhdCB3YXMgd3JvbmcgYW5kIHRoZXJlJ3MgcmVhbCB1c2VycyBpbiBwcm9kdWN0aW9uPwoK
Um9iCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
