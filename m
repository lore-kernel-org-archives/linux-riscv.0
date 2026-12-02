Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9530B606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NXrj0F9h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHtQkpoY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ljCFQTATNkLFhryTVJ2ziUzJClZpuTkGqjeka6MTQzY=; b=NXrj0F9hfzeu0F7IoUQMLNN/dE
	edBZAVP+/OB93XYa9vOA8LUu/cV/adISNX+PP4N/SnxHk+0qWTAhJqyVxrtulDlZ58oiazk8PAy0z
	u0ld8YYdGDq1DKA7PnJQidJEGlRb9MPCAo2g0TQ7oc3KL877BwWqDFpWQ0lu9htV7GobG+Ty0242W
	onRukr91xpQlo+gW4ePgsW7zC6q37G6q0KArb5uHdvmL6xb730n9gwCxEZMvD4yOZUkLhV5mHapAQ
	MbD+rdCRpn8lzJC2jSeRZDyIHDQCUo0phLHtCgW01XWTkZi6vcB58tt8Mw1NSwLLu3lElIiZuEHQ1
	JN0vwQIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeQa-0000000AU4r-2Rqn;
	Wed, 02 Dec 2026 07:06:57 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeQX-0000000AU4T-1Dh7
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 07:06:55 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5786e099cso13129856c88.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 23:06:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195212; cv=none;
        d=google.com; s=arc-20260327;
        b=J7ALOiz+H5Vxba9ta4+NDyiGliY0bFQHu8K6QfQkkCNiXkyDmypcRjm89TB7xWCJpW
         9f+VM+E0q2SNCpKaKhE6zpFm772vZl6p7nfjbPd8tAL84QyM3VstdxRFqX407WXkQvW7
         x4uyiinLZiLhSy/QKBIgSAliSg6kjaUv3REL/NmuGDnzCyr/yejf48qAEywICeJotDVz
         w/M+QvMjadrtF6Um6OAYwIc/4xA+XAxRJZxDuqb2ki4lFWWeR73R9PJImCktMf/FZQpu
         uoa3DpT+s5q26TPwPr+rB1NFvrRCjC0uI54OUpYmxo/FGunDiqPWQd9sdLRRWCPfgJVy
         bXBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        fh=Duu8nkPkKsAUE+fJABobGju4WHgR5ly4yRajNQcxbVU=;
        b=jJc/6KokVtur047Yeuv4Gr5SkNgDKEZA1AIuEGOIo9WLIoNAOylmYq9TZ0U5ZRkkO0
         dPRlFnVQBqrEU+7+7PDTIsPqHLfkwBx4kUKjiaZfhb9G3wVS7QsLUPEVX8NHeQkun66B
         IeNHw3Nq989+yzSFvEeHbjOr/zS1PHIQSh7NqHSXwC78+j/hQAgGIcH7JOK+GS+Z6rWK
         Pt9nOAVD0/2PIxsE12O8GvP3F5yfXpNhA2ilgRI/N9J42QqGuRlo52qt7AIfiBVoCQ/n
         VQ8KDC4Rkl0IxMyi63X+oDLTj+HWS6fBhoTAEEbi+ssu5i95m7R/xysAE2P0Oj+JBpAB
         e0fA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195212; x=1796800012; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        b=fHtQkpoYRfVtwUokpPHa3DFwPHqopb+EWufxVjJkh/dFmcoyW+S6TjlqtiTqknW5qX
         /K/m3Nar14yxFm32wOt/ZR/UsIYVqBmKfqTIeQhfenKOmWkO6jWAkUOz2mwc2TU0AS6+
         1xjn8WZadPYAwKAd/nyFEAjUdMRZqeVIHkcRXgBg2Pe2k3KSAeLVDToPXj4PM/z0jnwg
         sm+kIqAbfCCiANDjGi29xzY+7zpbb6UTAXYKevcl7wSSOB6drZJVUnkeyw5I9py/gInG
         rcYGHPCym99QaJ29D17hJerhWDr6hlE1YIwJHXs3YDJwAdRyO6brIwEuMP58fU/TG9JB
         NofQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195212; x=1796800012;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        b=Ld4n/uETvTkZCCXBWdkBDOVnbQURcsa7+43+/LOKVUGOhryCGgf07BF9PKUF36Agqa
         jOALhcVuuldlNWz3gnQKi4JeTDLjgpNK4No9i3VE4QjDmq9vkdFenbG3OgE2uLFRLUB5
         G8ZBdPKjo7bOa3bnomYuf6MHJOOhfZyVuG0OS/rvqwljmWzGfXsaIVqvB+fU+Q1J4FdC
         4LjT4QhnUvT7+d2jjPigUVdAkewd5AEg92ciHMJTiEF0f/SLRQcn6Nrhw3MO0acvVnBw
         Qhrr/XMm1cFU0QrADaV888Y2rEH2pNcR2E4gcr31w2GXipcf4ChTmhQ9gLTabymQ8n6Y
         akIw==
X-Forwarded-Encrypted: i=1; AL+hErEldvurC+BTyFhW1t6Sxq7Ts2V20/Vh39LqDMUeT+LlSVrw01FSY3WfKMsmu93u3fBfdMZxVOtkphu12Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z/HrS6QjRNLd5mssDCrkZs6t1cj70TdKzv2nFa9tavlFL+cS3/j
	UwhQE7LE3ue04NqHqEGDNygaHidmbd04fcfMFSw9/FkfbU7m15GtTdSElO2DJH5E786na1xOyBZ
	iEMVWaE56KvMmIdqMRxBYGbsbeydHrJo=
X-Gm-Gg: AZFdTZfnlWkeQedQmUvdvwe3efmTqSDl3pyRO5XszXnjH3+47oJm5cOUzFQnioRsjXg
	vi2pN00cHbPpVFsw3mpcDpLf2Ivy6qmoQmarboVJFTTRSdwJG0GfnK3ESFqJlVXpoTRVy3fu6BC
	PGl11n/DQpoq0R0eaxyGVgmRVnjoZBKxykLnuIb4pOnQecyW/auj0tsd1EwLzh/b1WKagwRYrWd
	Q87FW1Ib74txyg1CbNjBHSoQLo0s8e6AmBjqX1OyBoe2D3JaMJ6xaAS5lonTMuf5w+ix5TRSV7X
	+ECcNWX/f8scnwzfyo5UGVoNHra8nk6s+mRHCAuqXlYYJX68A5s8okOENAjx9nCfU6Jz6Rpdm/N
	l3xPzMDSfuVs+J5qPBZYUaCEoYMRfNXtL0P4=
X-Received: by 2002:a05:701b:42d4:20b0:1b5:43d8:b82a with SMTP id
 a92af1059eb24-1b55689e7b7mr37464637c88.9.1796195211350; Tue, 01 Dec 2026
 23:06:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com> <20261202064313-GKA94693@kernel.org>
In-Reply-To: <20261202064313-GKA94693@kernel.org>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Wed, 2 Dec 2026 15:06:39 +0800
X-Gm-Features: Aa3M54rcxf3VO91Q510yDl5IueJk_DfQUPPrktH6Fsp7NAIQ4wR5OWsv1N4JyFs
Message-ID: <CAKyUbwWLm=0-e7HatfeXx9Chbbuk=9K-PMCDzcm-x3Gmyr1XBQ@mail.gmail.com>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
To: Yixun Lan <dlan@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Aurelien Jarno <aurelien@aurel32.net>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Michael Opdenacker <michael.opdenacker@rootcommit.com>, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230653_330085_FE49E0B2 
X-CRM114-Status: GOOD (  15.72  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWl4dW4sCgpPbiBXZWQsIERlYyAyLCAyMDI2IGF0IDI6NDPigK9QTSBZaXh1biBMYW4gPGRs
YW5Aa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBIaSBaaXhpYW4sCj4KPiBPbiAxMjo0MSBNb24gMjMg
Tm92ICAgICAsIFppeGlhbiBaZW5nIHdyb3RlOgo+ID4gVGhlIGJhbmFuYXBpLWYzIGNhcnJpZXMg
YW4gQVQyNEMwMiBjb21wYXRpYmxlIEVFUFJPTSBHVDI0QzAyQiBbMV06Cj4gPiAyNTYgYnl0ZXMg
d2l0aCBhbiA4LWJ5dGUgd3JpdGUgcGFnZSwgd2hpY2ggY2FuIGJlIGZvdW5kIGluIHNjaGVtYXRp
Y1syXS4KPiA+IFRoZSBkZXZpY2UgdHJlZSBkZWNsYXJlcyBwYWdlc2l6ZSA9IDwxNj4sIHdoaWNo
IGRvZXMgbm90IG1hdGNoIHRoZQo+ID4gZWVwcm9tIGNoaXAgZGF0YXNoZWV0IHdoaWNoIGRlY2xh
cmVzIHBhZ2VzaXplIDggYnl0ZXMuCj4gPiBFRVBST00gcGFnZXNpemUgb2YgazEtYmFuYW5hcGkt
Y202LWlvWzNdIGFuZCBrMS1vcmFuZ2VwaS1ydjJbNF0gY2hhbmdlZAo+ID4gdG9nZXRoZXIsIGJh
c2VkIG9uIHRoZSBjaGlwIG1vZGVsIHNob3duIGluIHRoZSBzY2hlbWF0aWMgZGlhZ3JhbS4KPiA+
Cj4gPiBUaGUgVExWIEVFUFJPTSBvbiB0aGlzIGJvYXJkIGhvbGRzIHRoZSBiYXNlIE1BQyBhZGRy
ZXNzIGFuZCB0aGUgTUFDIGNvdW50LAo+ID4gc28gYSBjb3JydXB0ZWQgd3JpdGUgbGVhdmVzIGJv
dGggRXRoZXJuZXQgcG9ydHMgd2l0aG91dCBhIE1BQyBhZGRyZXNzLAo+ID4gd2hpY2ggaXMgaG93
IHRoaXMgd2FzIGZvdW5kLgo+ID4KPiA+IExpbms6IGh0dHBzOi8vd3d3LmdpYW50ZWMtc2VtaS5j
b20vdXBsb2Fkcy8yMDIzMDQxNC9HVDI0QzAyQi5wZGYgWzFdCj4gPiBMaW5rOiBodHRwczovL2Ry
aXZlLmdvb2dsZS5jb20vZmlsZS9kLzE5aUxKNXhuQ0Jfb0s4VmVRamtQR2p6QW4zOVdZeXlsdi92
aWV3P3VzcD1zaGFyaW5nIFsyXQo+ID4gTGluazogaHR0cHM6Ly9wYW4uYmFpZHUuY29tL3MvMTNV
VFlfcU00Z0d1VnhzWjlVN19YcHc/cHdkPTg4ODggWzNdCj4gPiBMaW5rOiBodHRwczovL2RyaXZl
Lmdvb2dsZS5jb20vZHJpdmUvZm9sZGVycy8xcGNJX1UwQzNWSktUQ2c4QTF6ajA4Q3dOYm9obk9O
U1I/dXNwPXNoYXJpbmcgWzRdCj4gLi4KPiA+IEZpeGVzOiBiZmNlNzVlMjM0NWYgKCJyaXNjdjog
ZHRzOiBzcGFjZW1pdDogYWRkIDI0YzAyIGVlcHJvbSBvbiBCUEktRjMiKQo+ID4gRml4ZXM6IDQ2
YThjMDE3MDBhYyAoInJpc2N2OiBkdHM6IHNwYWNlbWl0OiBrMTogQWRkIEJhbmFuYSBQaSBCUEkt
Q002IElPIGJvYXJkIikKPiA+IEZpeGVzOiBhYzQzNmU2ODc5ZjUgKCJyaXNjdjogZHRzOiBzcGFj
ZW1pdDogZW5hYmxlIG9uYm9hcmQgZWVwcm9tIGZvciBPcmFuZ2VQaSIpCj4KPiBDYW4geW91IHNw
bGl0IHRoZSBwYXRjaCBhbmQgaGF2ZSBlYWNoIEZpeGVzIHRhZyBhcHBsaWVkIHRvIGl0cyBvd24g
Ym9hcmQgZHRzPwo+IHRoZW4sIGl0IHdvdWxkIGJlIG1vcmUgZWFzeSBmb3Igc3RhYmxlIHRyZWUg
dG8gcGljayB0aGUgcGF0Y2ggaW5kZXBlbmRlbnRseQoKU3VyZSwgdGhhbmtzIGZvciBwb2ludGlu
ZyB0aGF0LCBJJ2xsIHNwbGl0IGl0IGluIHYyLgoKQmVzdCByZWdhcmRzLApaaXhpYW4KCj4gLS0K
PiBZaXh1biBMYW4gKGRsYW4pCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJpc2N2Cg==
