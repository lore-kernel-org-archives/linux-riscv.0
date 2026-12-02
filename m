Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BDE606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dm8LRhjh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mCyAbH9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LVHS18rhYpSLE/TAgK7rx3ZqULf2aA62yjPRwL9aUYo=; b=Dm8LRhjht8beflu4VOITb3dNkB
	dlr/NtzOyx1PF39+KZ0Vszo+R7u9L4+HhjhzEtQtrdix4hHcIfGlcfVCy9w4r1NwPJ7yjB+ynx7yf
	78bKv4psv2Qb84/iG2RE2memGnNzmzbWvojSir7MROyy4VOJRfyKUQphPlh131vBuSdWgl91je3C6
	fHsAl1WkZohQd+4O7Djr6t8KQtysG+NCVnrmhQ8xCaFR5HAUR5Rf0BiciSB0GQgcJtiC1n0Sj63TR
	YjrLSdKiiiXuHEwd2nZqH719qhtw7X9rB87FNHtEh3obPSm/9C09EyUaW/AS33MgM7TVkueW7+wNT
	hgtfbfhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdI-0000000BcjC-0PK9;
	Wed, 02 Dec 2026 13:44:28 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdC-0000000Bchc-2U27
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 13:44:26 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-9496473b511so1541271485a.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
        d=google.com; s=arc-20260327;
        b=DDjaVCiXiLFrk9W+I0/On7Ie+iPgyMmUy2SR46ioNKIcdg4QIZDG6WuA/9UU6tbxRk
         PBdoFyCn8tGFoVmAX1s1f/5bJ3juKeqOjVbDQTUTQSHloIObGZYYM4UsRUn1eVglU45O
         0e8NL/iHQqJTPmWsck662U6pNiG1JuIugMHOA20FY2PvxW6WJxQlVq7ZPgNZ8s4l+kgV
         l/di5/gmT3E9iES83GmeM0UrziI24nmeSjlCLpNK31hLhrDMeeXjEN3Hrar7NZnss6Mp
         YeoaiIDTOLKhccouIIZRsxE1f0J//4+PvMMWlKHQnLFv6bYk/e8lZkCR6ngccErXsfs5
         EyhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=7Cba5UzmkjndPEQT0SBCNhPAEvD7988tRax/QGklB6o=;
        b=or2Z/hAT5PhoCsR8VEbuOWO3gWCuVwevzy7VVemltATsuBeQyDkdMHQqqaL8vnzW9d
         zY1GGXgnznR6h/+wDTpeACDnSKsuwhFtD+5UNCv/DnDaffjJg6Z6Os3cUDEKmKibWD9b
         wLfqBuCIXtr8sgh1oDsiis+hrgGkuL+3S/U5RPhuua0yKSe8OuCsA0sMlw6Hst/fibhT
         8fh+revqjrdoqk8VeD09DLNq3h8XybcXJ185311xsDhCR/P6v3ZeJybSsgDWDIe3HeXs
         bEAaR1guHcY3/HNADHjJNvFvJra0ilwsIYOONJc9Q+zJaC92X82Vxjb/hIqI/suaJOsk
         PpqQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219061; x=1796823861; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=mCyAbH9FPYfSLBEWpzbEzJFJTgzgMw4GgiNRjF7DgKSbs3AynAWfSxpIkh750qngce
         6A+M96VroMRbZeJRWRTtAyZBoeVrAz4S2+D4M3EAti4f9Yra+3xcgYveea6Rin1pBWxm
         ormzU+EA8KH5xzokq7nPFC9/g3QOLU6xrEBLiaLdYVMQNRwzPeu3inKIQpkmabZnGMZE
         9pSuobdDgddcHG1W5nRHchwmXhx9Jv0fTCZRV9e2lFgP520icfwTV/+V+8F5xIwffHtI
         KkV7QvzeLxM8TlC2V1xK+rFCsQbV5S4blYeKGBdrhJoTFg1cnCGqbwWHWqF/y867Jcv1
         4hGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219061; x=1796823861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=Tj6rRXDEJptPWucAeD0J+8Q4zR9eUlyTDAxvVn0wboslUOIm5qQRrrQTvWk7rVfRVN
         gqa0aUUN6BvVCqK7BHh0hNKSTboizrP6BU5W4zVFE53Rn+omx60nXbq+Bj96bwQVWrTd
         tgd217f19SpdkN5RjMtmoQNLowHrCBMa4h078vl9oqgwq+165uK89XaCQ/OzdYTgxqHX
         ONfM5OO0xE/NSDYtO2Vpba/QglZy8unLM/fcQW+KcnsTuc9iJXIH8L1l6p3+6EHSf+Ea
         kDh5MudESnIuaM8zdsk/J3G3V8NJvXwJfIGO3WwCcbPE63uK/CiHx0K6COJZJ4zAPBwU
         zsxQ==
X-Forwarded-Encrypted: i=1; AL+hErFO65qccrpJ9ZQWoGNsarHUhqlaNwpKzVQHDKjaN7LYZg2pJRty7oMDt4q3xN07hY6AgHoSxcH4yHMYgg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8QsIscRMCOV7ura588DHi+oZBY0o/sDg1I/vxELhfJmdxhsF90
	0bJAM7NJs0riYd2TaR+ZfaWulzBzMTDWFm1qhCMLT7DBTj9lXbrOS0wEiit+09GRfGyFjnxnxMl
	cFnex+Pq/zridMzUqR/h8SSvTRHMF1MNBNjN1zcUpTA==
X-Gm-Gg: AZFdTZeC1MBnj9+WSktERoOv/Zt1qfrNJ/eNLsp1dgJi5BiWgAdSluiVyNCvpt5BYQX
	bVqaNwNtGuKZBysuxBtiatUWNHdrMKJ4g9hdWFE9ikxhwov+CSNvJqFTkEB+0mju4rmyXbcXQly
	FGz7QA33rX7HUBgNVcrAuciTJjI1ks1xBERaNluVklHUfUush+k+mNXu7YjDLN/rWE9iMCEPR3Q
	o+G2x/N2kdIOUO1uNu2Ra8FsvfajH+PYnEA8oYadZTUcibzlcNYsKJH3p49qI3NLFi+Y+ScDm5w
	ItInBwJR61/+VeHxnOci4ff+OtF/L1xKTCpwqZU8QnWiZDfPbObM77w9TeXtmrm0Cp8MhkO7G8D
	8xOqLLg6UMqVVHzgoBLnJb5WAEbinGlvfKtHhDkJBH7J8P4n6a9eg/7GFtnnyyIv6jzyjtw==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_054422_666959_65CECA4C 
X-CRM114-Status: GOOD (  25.32  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA5OjM24oCvQU0gTG9yZW56byBTdG9ha2VzIChBUk0pIDxs
anNAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPYnZpb3VzbHkgTkFLIHRvIHRoaXMsIGFuZCBldmVy
eXRoaW5nIHlvdSdyZSBkb2luZy4gU3RvcC4KPgo+IE9uIFdlZCwgRGVjIDAyLCAyMDI2IGF0IDAz
OjE3OjM2QU0gKzAwMDAsIEVyaWMgQ3VydGluIHdyb3RlOgo+ID4gRnJvbTogRXJpYyBDdXJ0aW4g
PGVyaWMuY3VydGluQGRvY2tlci5jb20+Cj4gPiBUaGUgcGF0Y2hlcyBoZXJlIGNvbnZlcnQgUkRN
QSBkcml2ZXJzLiBUaGV5IGFwcGx5IG9uIHRvcCBvZiB0aGUgY29yZSBzZXJpZXMKPiA+IFsxXSwg
d2hvc2UgcGF0Y2ggMSBhZGRzIFBBR0VfU0laRV9NSU4vTUFYLCBhbmQgYXJlIG90aGVyd2lzZSBp
bmRlcGVuZGVudAo+Cj4gVGhlICdjb3JlIHNlcmllcycgaXMgeW91IHRha2luZyBzb21lYm9keSdz
IHByZXZpb3VzbHkgc3VibWl0dGVkIHdvcmssIGZlZWRpbmcgaXQKPiBpbnRvIGFuIExMTSBhbmQg
cHV0dGluZyB5b3VyIG5hbWUgb24gaXQuCgpDb3VsZCB3ZSBhdm9pZCB0ZWxsaW5nIGZpYnMgcGxl
YXNlPyBUaGUgcHJldmlvdXMgd29yayBpcyBhdHRyaWJ1dGVkCmZvciwgb25lIG9mIHRoZQpwbGFj
ZXMgaXMgbGl0ZXJhbGx5IG9uZSBsaW5lIHVuZGVyIHdoZXJlIHlvdSBsZWZ0IHRoaXMgY29tbWVu
dD8gVGhlCnByZXZpb3VzIHdvcmssIGlzCmFsc28gMiB5ZWFycyBvbGQuIEF0IHNvbWUgcG9pbnQg
aXQgc2hvdWxkIGJlIG9rIGZvciBzb21lb25lIHRvIHBpY2sgdXAKYW5kIGNvbnRpbnVlCndvcmtp
bmcgb24gYSBmZWF0dXJlLiBXZSBjYW4gc2FmZWx5IGFzc3VtZSBJIHRoaW5rLCB0aGUgaW50ZW50
IGZvciB0aGUKb3JpZ2luYWwgd29yawp3YXMgdG8gaXRlcmF0ZSBvbiBpdCBhbmQgZ2V0IGl0IGlu
dG8gYSBtZXJnZWFibGUgc3RhdGUuCgpJJ20gaG9waW5nIHRvIGZpcnN0IGl0ZXJhdGUgb24gdGhl
IG9yaWdpbmFsIHBhdGNoc2V0IGZyb20geWVzdGVyZGF5LApwYXVzaW5nIHRoaXMgb25lLgoKPgo+
ID4gb2YgZWFjaCBvdGhlci4gUGF0Y2hlcyBhdXRob3JlZCBieSBSeWFuIFJvYmVydHMgY29tZSBm
cm9tIGhpcyB2MSBbMl0sCj4gPiB1cGRhdGVkIGZvciB2Ny40LXJjNS4gVGhlIGZ1bGwgdHJlZSBp
cyBhdDoKPiA+ICAgaHR0cHM6Ly9naXRodWIuY29tL2VyaWNjdXJ0aW4vbGludXgvdHJlZS9ib290
LXRpbWUtcGFnZS1zaXplLXYyCj4gPgo+ID4gVGVzdGluZzogYWxsbW9kY29uZmlnIHdpdGggdGhl
IG9wdGlvbiBlbmFibGVkIGJ1aWxkcyBjbGVhbmx5IG9uIGFybTY0Cj4gPiB3aXRoIGFsbCBvZiB0
aGVzZSBhcHBsaWVkLCBhbmQgdGhlIGRlZmNvbmZpZyBrZXJuZWwgYm9vdHMgdG8gdXNlcnNwYWNl
Cj4gPiB3aXRoIDRLLCAxNksgYW5kIDY0SyBwYWdlcyB1bmRlciBRRU1VL0tWTSAoZGV0YWlscyBp
biBbMV0pLiBUaGUgY29kZSBpbgo+ID4gdGhpcyBzZXJpZXMgaXMgbm90IG90aGVyd2lzZSBleGVy
Y2lzZWQgb24gaGFyZHdhcmUuCj4gPgo+ID4gVG9vbCB1c2U6IHRoZXNlIGNvbnZlcnNpb25zIHdl
cmUgcHJlcGFyZWQgd2l0aCBhbiBMTE0gY29kaW5nIGFzc2lzdGFudAo+ID4gKG9wZW5jb2RlIHdp
dGggQ2xhdWRlIFNvbm5ldCksIGRyaXZlbiBieSBidWlsZCBlcnJvcnMgYW5kIGZvbGxvd2VkIGJ5
IGFuCj4KPiBTb25uZXQuLi4gKnNoYWtlcyBoZWFkKi4KPgo+ID4gYXV0b21hdGVkIHJldmlldyBw
YXNzLiBJIGhhdmUgbm90IGhhbmQtYXVkaXRlZCBldmVyeSBwYXRjaCwgc28gcGxlYXNlCj4gPiBy
ZXZpZXcgd2l0aCB0aGF0IGluIG1pbmQgYW5kIHRlbGwgbWUgd2hlcmUgeW91IHdvdWxkIHByZWZl
ciBhIGRpZmZlcmVudAo+ID4gYXBwcm9hY2ggZm9yIHlvdXIgc3Vic3lzdGVtLgo+Cj4gIlBsZWFz
ZSBkb25hdGUgeW91ciBhY3R1YWwgaHVtYW4gdGltZSB0byBzdHVmZiBJIGdvdCBhbiBMTE0gdG8g
ZG8gYW5kIGRvIG5vdAo+IHVuZGVyc3RhbmQuIgo+Cj4gPgo+ID4gIC5jbGFuZy1mb3JtYXQgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgIDgwNyArCj4KPiA8Li4uIDEyIE1pQiBv
ZiB0ZXh0IC4uLj4KPgo+IFNpZ2guCj4KPiBQbGVhc2Ugc3RvcCB3aXRoIHRoaXMsIHlvdSBjbGVh
cmx5IGhhdmVuJ3QgYSBjbHVlIHdoYXQgeW91J3JlIGRvaW5nIGFuZCB3ZSdyZQo+IG5vdCBpbnRl
cmVzdGVkIGluIHlvdXIgZmF1bHR5IEFJIHNsb3AsIHRoYW5rcy4KPgo+IC0tCj4gQ2hlZXJzLCBM
b3JlbnpvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
