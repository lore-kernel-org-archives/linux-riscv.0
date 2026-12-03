Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24764606A32D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A5POdP0K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=M0vsE5pE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3o67znXwZsHmCsWYzj58DBZ8B/Sd6JbhK8LCDqoEqjQ=; b=A5POdP0KedKtIGBiaQV5rtkjPk
	RkUWyZWCgRmQEA/YL2LX89yD1L3tYYF8VFwFsdhJ7750ibTSq27ZvHK2MYkCvzx48nvBhyWV/I4Hx
	wVwqls1prIvIhhmdRez++t8ghvt56FCi0RaO/F+MQq6EuQcKuVL8Y4+aRrSQG7k/+NhM/gdoED1Hv
	h1R6aqKwDN/LXaDrN1m5Z14BfhiXVN3rWePOdIihpVaOLhjYNB9QGI51KBhhLGsRuW2l0Nf7kCTpT
	rr/Pj6Zusc9snJv8yRsVkXyleQAzldP5R5NcIXTO7223PAX6d4mV0d5iDnMWrm4WPJ9RTFlMpARUe
	VqtV7zew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ64D-0000000EcLy-3Xmd;
	Thu, 03 Dec 2026 12:37:42 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ648-0000000EcLc-0DpC
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:37:39 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-71ac798b8bbso8429018eaf.1
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:37:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301455; cv=none;
        d=google.com; s=arc-20260327;
        b=S/XyJyqfzUVDkEdJPlE3wPduCA00bAS1FP4YI/nw436YTar8YyYmwqPLYb3aX7Huxk
         APAz9EPcaBbJvcEQJv1cD8ahL6HBKOLdcB7GVacKNb9ldKKvHOXXluStc/QcrUT0AytG
         PdtVomTloVgMvpUS7RuuQd1f74FQFiTsQzAc0hNEvJQP5Xwi/5Bl+FxDYcph1FP7/EIg
         ODy1u5Lkaz73v9fPiLaDPn0JNWV7oTtWhP8btgzVPW7T0rUrPv+GvA9+cQL0+te0FEqC
         GvlM8gWh+NFVBn8UGwMhusnGizkxwMCtgn1YgP9jfFAKl9YyZ9un/wYYjZ/elMX7bd3x
         y5Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        fh=Kb6OnkT5emj2Yp9u5eT185s9jjLyXKOT+cAgU0kLABs=;
        b=gzcdLN/A6YMVwaq0jo/wHuNZezrnJYst8v6y8/SOkDnF2Iz+oYomuIbaEyyO70ZDmU
         EDCKuAMcFDYK8dAgKKbaADvpmwk4BMs6CXxA6i0SxPUd6+BLYi9Jk19HWfkhhSa1FKbm
         jbw9+kAjnJenSUPXYnJCZeSAadEAKmHMxjdrDnQwMxl12mYKvkVeLR7vB3ambd94rrXf
         R2taQjcrPM7Ucbm1KJj4CXUPaI9BeXhoCDgttKC+QIB16ZxyeeIqbH8UKI48N2zWLSw+
         Jkb1nLGhRtCbnQhA9cyLy+jIZPz7CQi9/6q3BU908Wn6gCB/LfBVFJQOi5PtIgRqxiiK
         PYAw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301455; x=1796906255; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=M0vsE5pEQvXHILJ5T6H7STMJN4sMlqKbME+Hv3GaIENbbH1/3ZgHmYJ5kvaVo2GW6f
         4nSrDzUuZaWPBOrZh43EqpZ2HPtDZyHu4BWBWsSkm+E+n343juGPrnf6ZTA9RBieBDLT
         JSI5jdrR6IMZoeIMIvwNaghft4RGgLsS8p9QsMdp//KllpAxFnzt6u4xRroH9eBPYSRh
         h1SOgDf3UZ9J1TOgJdazJ68bQzW4LTzXXrrW4EAPU01JbvqEp42l5sgVoxQstpoz803V
         mkPJ0/LASdUKGLaEo1EWylzSW/9DceORkwvrXaN6UEIADNridTWQATwdGVDFi/Byn2fS
         kiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301455; x=1796906255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=baat3UZQLe4y3X2yJaDl7tp1DuAHDMhWibW/sk+rn6UsWataq5rScET2UGfOMieuW4
         T9dpjQXZsVPkhn3oXmhOKqHQkq3838J3DBfmy95IFvBC5WB+WciYUHryZNFaqAA6INBe
         ZFvK0XIvSh9IXUOPkElplwpafvO9dL5TIhXPvCYuaEwot53krfGzSYl6k0jp2yBvpjdH
         pWxceNx6D2QfGOI5BDUrNFUMo21xQQ9u43YHCaISFSGtWq2yt88S46zvxEiCCsEgrtF0
         fKXnhUbvx8iD6uZYk4ExwK4MEk14HHjz92er9qOiWl1N2nFc14POp3jA8qYEUV/na7bi
         C4vA==
X-Forwarded-Encrypted: i=1; AL+hErFdv3lYiP47+yseqHMTuT7gauN0FiIaAed31i1U9ppngxiy2jfnk5EibM6O6Z9xEIwzlx4xdzuQUfFdZQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z++LIRx/HZZOTfRiW0o4cwwz/ddtLcuKhgIcnR1CeC3TPEGylVM
	ZRTMjwLZTdbRPt4o0vL7aXMcVE+dfTeqe4QxmWVbLYVmp1I1zG+WG/yi8FnXQH9RMCMCfX6N6Bf
	uIFX1PfFKNIMKi+i5z9h1eTpMvlQj3/rHQoaiguKWsQ==
X-Gm-Gg: AZFdTZfVOFtCLkgIB5K7OF2CPe8knjnOnaEX3kcomRUU/hG/MhrtmUcV5QCF/Rnmsej
	5dARwlw6x8s5IjhheFmyqJJh43gmEQGeWgfuohimIp1VdoJtRNqZkjQH2lV+D1kaul80JTRTimv
	ulDLfJ8erY7sHAxVFlO9m/T5oDixmz7JGLQ8eaXDRp6ZqMRypww2pSn8WbJc6FgxR2X1hC0e2/a
	DHQxCiKw2ITypD1T8G1bJr3+oJshwIYjXia7ydN3nUe0YpYzU3OEj2IFjqrHChCroFsaa2sn3ai
	pX0YniSMRmE+um4FmTecT/w9JfhOC1ZRVXYBx9eGG1GscJg+rjLgp5TQmrBN86M8qGRH48mctZ1
	FyLWiYYs7tRfRlOuuJ6SreajXLyd0AIRoxvxl2iypJa0G
X-Received: by 2002:a05:6820:a510:10b0:6f7:b0e0:63c3 with SMTP id
 006d021491bc7-71b3963c8fcmr25482186eaf.86.1796301454887; Thu, 03 Dec 2026
 04:37:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-3-cuiyunhui@bytedance.com> <20261112120248.5c8265e2@pumpkin>
In-Reply-To: <20261112120248.5c8265e2@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:37:19 +0800
X-Gm-Features: Aa3M54qbBZk71V83Jj3YVDOw8hblWK5Kf0VurdnZnLULpdPhuRXCkt7qI3V89hI
Message-ID: <CAEEQ3wkJijB8uV-i92ek6vaZZ4TTfpbUYJbSqx-=m-NPaNTeHg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 2/9] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043736_175671_64453033 
X-CRM114-Status: GOOD (  10.49  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGF2aWQsCgpPbiBUaHUsIE5vdiAxMiwgMjAyNiBhdCA4OjAz4oCvUE0gRGF2aWQgTGFpZ2h0
CjxkYXZpZC5sYWlnaHQubGludXhAZ21haWwuY29tPiB3cm90ZToKPgo+IE9uIFRodSwgMTIgTm92
IDIwMjYgMTg6NDE6NDIgKzA4MDAKPiBZdW5odWkgQ3VpIDxjdWl5dW5odWlAYnl0ZWRhbmNlLmNv
bT4gd3JvdGU6Cj4KPiA+ICsvKgo+ID4gKyAqIE1hcmsgYSByZWdpb24gd2hlcmUgdGhlIHBlci1D
UFUgb2Zmc2V0IGFuZCBhZGRyZXNzIHJlZ2lzdGVycyBtYXkgbmVlZCB0bwo+ID4gKyAqIGJlIHJl
d3JpdHRlbiBieSBleGNlcHRpb24gcmV0dXJuIGFmdGVyIG1pZ3JhdGlvbi4gIFRoZSB0aHJlZSBy
ZWdpc3RlcnMKPiA+ICsgKiBtdXN0IHJlbWFpbiBkaXN0aW5jdCBmb3IgdGhlIHdob2xlIHJlZ2lv
bi4KPiA+ICsgKi8KPiA+ICsjZGVmaW5lIF9fUENQVV9HUFJTX0JFR0lOICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiArICAgICBfX0RFRklORV9BU01fR1BS
X05VTVMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAo+ID4gKyAg
ICAgX19QQ1BVX0dQUlNfQVNTRVJUX0RJU1RJTkNUICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIFwKPiA+ICsgICAgICJsaSAlW29mZl0sICIgX19QQ1BVX0dQUlNfVkFMVUUgIlxu
IiAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiArICAgICAic2ggJVtvZmZdLCAlW2dw
cnNdXG4iICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAo+ID4gKyAg
ICAgUkVHX0wgIiAlW29mZl0sICVbcGNwdV9vZmZzZXRdXG4iICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIFwKPiA+ICsgICAgICJhZGQgJVthZGRyXSwgJVtwY3BdLCAlW29mZl1cbiIKPiA+
ICsKPiA+ICsjZGVmaW5lIF9fUENQVV9HUFJTX0VORCAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+ICsgICAgICJzaCB6ZXJvLCAlW2dwcnNd
XG4iCj4KPiBUaG9zZSBhcmUgcXVpdGUgbmFzdHkgd2l0aCBhbGwgdGhlIGhpZGRlbiB2YXJpYWJs
ZSBuYW1lcy4KPiBJdCB3b3VsZG4ndCBkbyBhbnkgaGFybSB0byBwYXNzIHRoZSBuYW1lcyB0aG91
Z2guCgpUaGFua3MgZm9yIHRoZSBzdWdnZXN0aW9uLCBEYXZpZC4gSSdsbCB1cGRhdGUgdGhpcyBp
biB0aGUgbmV4dCByZXZpc2lvbi4KClRoYW5rcywKWXVuaHVpCgo+Cj4gRGF2aWQKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
