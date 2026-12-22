Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7948606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iVUam1R1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=flE190QU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O3R29tJ/iHI/nU9pTKs2Yms47stdIj5c++Lv0ROtKqs=; b=iVUam1R1EN6voz/G/6pXR4rzt2
	9caFcp2BJjXZsnBLV/9e7O0DrAYQclJrIGONMSgSS0beOxj5V0jRsicB5T9GRsOGn1vd67Q3ottNj
	CZS/z9NNjYCh+hgQ+TdpXCp5xcL3RwvQVLZyPnoYDhxBBnRSzziRHax+SNEYy3/2gYADh9fQSkcN3
	7WcbNBJmtOYOHf3JtaPlo7sARywXRsnpLPql+JPT/EAkazKPDyyJjz1065r2qCxQJn89nYRUtFUSr
	Rj6qSjQwfBHsfbxhwlAuG4fL6lKZ3lJj+gRci4LZ+m1M0aoRyjKZl8Vm61RjaTRIIE/Wa050jhqB2
	yOP+JYQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxGg-0000000AQBL-42Qi;
	Tue, 22 Dec 2026 10:38:54 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxGe-0000000AQAG-0oXd
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:38:54 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-8665dbe1d36so427419a34.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 02:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797935928; cv=none;
        d=google.com; s=arc-20260327;
        b=nEB+vpWJ+7TRj5TgWAQTfcXwHcSKFG8wgmsYfckMQvV6zOBow6K1Ih5vR+wug7zZLD
         4lKyvDBU40/9QI5sE6L2Dsdt4rhhoSlQ9+xRNFyfmPRQtJeOqFD8Ug8TfebLtQ53CP1y
         KrXMn5QVkc8o6+M8eD/J4v4sYIxGMXm/x0OnAsqMwn4a9kcvtKInIP7zXIRU9McF1itg
         a70EMEPJwU8HyWhPyZzu+HxFxZtK3FhwrA6YWSToNhoCe0deumzAci3H0CRa7nieXzK1
         EtIwwhr0wH4605p8VGSDELCMbIZA+Ig3KD9w7BW5qzVPLdTZiu/amuU9+mA8NH/U36Uv
         zNjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        fh=rk8VkA0AAlOfb9j8PvhRlKQiRyCbQUYOSlsVH8xHlrE=;
        b=QW7nF0EGPoZCcQShg9jXa7MWxE8mNdRdVawPAZiiEQn2NT6h8D4cVi7yi1vDiNnyOW
         GF+MYnF8HFOPbHrdQePAN83Tcm/ItTSXKsxaTjI6VAwDHxooj8P/8eqK1jBAwUpYHoTc
         59156wgTOPWoKkrMEIZS/ibjrWPCLKeCiVeiIPFpU/wtY5zLfFEsOU5YtYdMMCirqx+0
         ZQ64IZ4uI4gnadyNsrqrm/+nZbHQTrNUuBaqLQWuiuUVj2WsAW1sQG6CssyBgEbeIHIW
         0VEKDYqtmL5AtRYCIjDf0vU1t0bF7UZdaX1nwc43200dzEhLZW6JiAjBpuuGJ0+skDyv
         ZS/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797935928; x=1798540728; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=flE190QU6Y4t4ohs4fIN5wqfKx/85KmfDW1pAzdIaatTIJbc0XZijG2qgAwpq/mQOw
         Mi2Mq91ODAUbOVcxKAtuJy6vmYrKkmBhVYU+h5GUKZnw+rYuBtidRlsR6lUoITXbOhPu
         oM7rW2QMb80rWwHMBHrmZmORLEFutrJTIxz5AWU/3hbXP4p+loWA1u0LGANFP/Jf0W+6
         YAWJI7PHod9YP3/KBI0tAmfRsKrHbiEIZMTCmcS3prGRKZKzmgaq/+MZhsKYcEP36ier
         AbocL27/+Bjw3F2R38S2+9/ZqOt9eLq3Y2TyRksDWb9pwVh1oQ//oTaK325mfU1J7yaq
         Oa/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935928; x=1798540728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=d/3gHc6AzwIU6SUR5GBpTUZAuTn8AH/py1baBMBrbAqYhejJTHTpna9924eGsvPYHq
         DhQU9GUI+b75t/igWibL+9JoLfOT7fgrB+clYIX8B3LV0TpXspa44zgFPhAshuBaMgui
         FlDqct09jPhHb1nsafsogj32GdrjTR8ck7GjjoYdo8i0UpBKfYAVd2V/DwKeTzPRehay
         8FbPog3W2Euoyj0wmTmGZvAQ/PXSRw8eenjjusG8JLN5wwMVmD+Zu4nCgJeTwv78VHel
         ZxM4bbUlJWtqmbUKkdQ0RGBhzy0qHFeBMADaI9K77tiEzy5m3ggKLMw2PeIqV9D7RmsO
         LnvQ==
X-Forwarded-Encrypted: i=1; AL+hErHVuWBH0u1Xf6IR71RZygdaobkHq7nv+7JlVu12hiZ/eC2wKEdaln71eG7B9/WeIQSjC4aC1buehMvhXw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH+kZ4T2CTNNtocZIAIDnKr82u8Dwe2n/y82pyS6yjpKb5NrFeH
	b7UisHH7PgoRJXeVPsFxCAcVftH6E/plShpH2ChDPXTbXXFhUxW3+wAXweSrI6jLbUhzIRsC+oi
	iAV/pUYHPjh6EmbHGJjr82eHfVgNnL4VojCesGXcIWQ==
X-Gm-Gg: AZFdTZcmHDlO5XME19Q3BCAGF3JhoAcxV13zK4P7yYF2OUZ04/B6BpHX2BvHhmGNp41
	OKtfNTVMv3UvWoeJURDFdbuC5+b5bp5jYy5QejImCo/8HmHaZy35aw7MG46vf6BtXn7lSe1fMU8
	wcuihxTeCx93EiED1oYxnZmJyfSFfYEVdK4B4HTf5bEyKL4i/pfwXpDBXIg3HeRW/936hyD3o0h
	O/DRsNkHcXYyQYiETWYb+lruvM2D4ue5I4KnC05udYwflEgSa+0bwNH7YxhXzeqO5PDjsZCmDLS
	oaAQaoyepEJPkt/mxtFGropqbRH1iJAYUkZqFHXqpSOuDXppwOw7EUsv1sxFBQjv8yhghqPeOkj
	Y0vETc2AWouMeY7xFyRm/OvxiKXM+LDI4awuuQbGa3yFaweCuvcrld9oK9FOBrVtj
X-Received: by 2002:a05:6830:44a7:b0:866:7155:7067 with SMTP id
 46e09a7af769-86684064246mr1073443a34.30.1797935928252; Tue, 22 Dec 2026
 02:38:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 22 Dec 2026 18:38:35 +0800
X-Gm-Features: Aa3M54qrwTBL_i1e5_E6eoiZBTg859_kGhGwrpUp6MV8tjRZkuEJuZ8O8Iroe2Q
Message-ID: <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
To: Atish Patra <atish.patra@linux.dev>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Charlie Jenkins <thecharlesjenkins@gmail.com>, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_023852_253020_1E765220 
X-CRM114-Status: GOOD (  19.06  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQXRpc2gsCgpPbiBUdWUsIERlYyAyMiwgMjAyNiBhdCA1OjMz4oCvUE0gQXRpc2ggUGF0cmEg
PGF0aXNoLnBhdHJhQGxpbnV4LmRldj4gd3JvdGU6Cj4KPiBBZGRyZXNzIHRoZSBpc3N1ZXMgcmVw
b3J0ZWQgYnkgU2FzaGlrbydzIEFJIHJldmlldyBbMi01XSBhZ2FpbnN0IHRoZSB2MTAKPiBjb3Vu
dGVyIGRlbGVnYXRpb24gc2VyaWVzIFsxXSBjdXJyZW50bHkgaW4gcmlzY3YvZm9yLW5leHQsIGFz
IG5vdGVkIGluCj4gWzZdLiBNb3N0IG9mIHRoZSBpc3N1ZXMgZG8gbm90IGFmZmVjdCBhbnkgcmVn
dWxhciBmdW5jdGlvbmFsaXR5IGJ1dCBhcmUgbmVlZGVkCj4gZm9yIGNvcnJlY3RuZXNzIGFuZCB0
byBhdm9pZCB1bmludGVuZGVkIHNpZGUgZWZmZWN0cyBvZiBtaXNjb25maWd1cmF0aW9uLgo+CgpU
aGUgc2V2ZW4gRml4ZXMgdGFncyBwb2ludCB0byB2MTAgY29tbWl0cyBpbiByaXNjdi9mb3ItbmV4
dC4KSWYgdjEwIGlzIHJld29ya2VkLCB0aG9zZSBjb21taXQgSURzIGNvdWxkIGNoYW5nZS4gSXMg
dGhlIGlkZWEKZm9yIHRoZSBtYWludGFpbmVyIHRvIGZvbGQgdGhlIGZpeGVzIGludG8gdGhlIGNv
cnJlc3BvbmRpbmcgdjEwCmNvbW1pdHMsIG9yIHRvIHNlbmQgdGhlbSB1cHN0cmVhbSBhcyBzZXBh
cmF0ZSBjb21taXRzIGFsb25nc2lkZQp2MTA/IE15IHVuZGVyc3RhbmRpbmcgaXMgdGhlIGZvcm1l
ci4KClNpbmNlIHYxMCBjYW4gc3RpbGwgYmUgdXBkYXRlZCwgY291bGQgeW91IHNlbmQgYSB2MTEg
ZGlyZWN0bHksCndpdGggdGhlc2Ugc2V2ZW4gZml4ZXMgYW5kIHRoZSBlYXJsaWVyIHBhdGNoCiJk
cml2ZXJzL3BlcmY6IHJpc2N2OiBSZXN0b3JlIFNCSSBQTVUgZml4ZXMgbG9zdCBpbiBhIHJlYmFz
ZSIKZm9sZGVkIGludG8gdGhlIGNvcnJlc3BvbmRpbmcgdjEwIHBhdGNoZXM/IFRoYXQgd291bGQg
Z2l2ZSB0aGUKbWFpbnRhaW5lciBhIGNvbXBsZXRlIHNlcmllcyB0byBwaWNrIHVwIGFuZCBsZXQg
dXMgcmV2aWV3IGFuZAp0ZXN0IHRoZSB2ZXJzaW9uIGludGVuZGVkIGZvciB1cHN0cmVhbS4KClRo
YW5rcywKWXVuaHVpCgo+IFRoaXMgc2VyaWVzIGFwcGxpZXMgb24gdG9wIG9mIHJpc2N2L2Zvci1u
ZXh0IGluZGVwZW5kZW50bHkgb2YgWzddLgo+IFByZS1leGlzdGluZyBTQkkgUE1VIGJ1Z3MgKHN1
Y2ggYXMgdGhlIHVucHJpdmlsZWdlZCBleGNsdWRlX2tlcm5lbAo+IGJ5cGFzcyB2aWEgY29uZmln
MSkgYXJlIGxlZnQgb3V0IGludGVudGlvbmFsbHkgYW5kIHdpbGwgYmUgYSBwYXJ0IG9mCj4gYSBm
b2xsb3cgdXAgc2VyaWVzLgo+Cj4gVGhlIHBhdGNoZXMgZW5kIHVwIGluIGEgYml0IGxhcmdlciBj
bGVhbnVwIHRoYXQgSSBleHBlY3RlZCBzbyBJIHdpbGwKPiBzcXVhc2ggdGhlc2UgdG8gdjEwIGFu
ZCBzZW5kIGEgdjExIGluIGNhc2UgUGF1bCBwcmVmZXIgdGhhdCBhcHByb2FjaAo+IGFzIHdlbGwu
Cj4KPiBUZXN0ZWQgaW4gUUVNVSB3aXRoIE9wZW5TQkkgYWNyb3NzIFNCSSBhbmQgY291bnRlciBk
ZWxlZ2F0aW9uIG1vZGVzCj4gKG5vbi1yZXRlbnRpdmUgaWRsZSwga2R1bXAsIEtWTSB3aXRoL3dp
dGhvdXQgU0JJIFBNVSwgYW5kIFNCSSB2Mi4wKS4KPiBSVjMyIGNoYW5nZXMgYXJlIGNvbXBpbGUt
dGVzdGVkIG9ubHkuCj4KPiBbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIxMS1j
b3VudGVyX2RlbGVnYXRpb24tdjEwLTAtZjFjZjNlYmE4M2FiQG1ldGEuY29tCj4gWzJdIGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL3Ivc2FzaGlrby1vdXRib3gtMjYzMjAxQGtlcm5lbC5vcmcKPiBb
M10gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtvLW91dGJveC0yNjMyNDdAa2VybmVs
Lm9yZwo+IFs0XSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL3Nhc2hpa28tb3V0Ym94LTI2MzI4
MkBrZXJuZWwub3JnCj4gWzVdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Ivc2FzaGlrby1vdXRi
b3gtMjYzMzI1QGtlcm5lbC5vcmcKPiBbNl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci80ZWE0
NmM5Zi04YjU0LTRkNTMtOTI1YS1jYTU0MTU0ODM2NmRAbGludXguZGV2Cj4gWzddIGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMTUtcmlzY3YtcG11LXJlc3RvcmUtc2JpLWZpeGVzLXYx
LTEtYzRmYjc5MDM1OGU3QG1ldGEuY29tCj4KPiAtLS0KPiBBdGlzaCBQYXRyYSAoNyk6Cj4gICAg
ICAgZHJpdmVycy9wZXJmOiByaXNjdjogRml4IGN5Y2xlY2ZnIGFuZCBpbnN0cmV0Y2ZnIHdyaXRl
cyBmb3IgY291bnRlciBkZWxlZ2F0aW9uCj4gICAgICAgZHJpdmVycy9wZXJmOiByaXNjdjogRml4
IGxlZ2FjeSB1c2VyIGFjY2VzcyB3aXRoIGNvdW50ZXIgZGVsZWdhdGlvbgo+ICAgICAgIGRyaXZl
cnMvcGVyZjogcmlzY3Y6IFJlamVjdCByYXcgZXZlbnQgY29kZXMgd2lkZXIgdGhhbiBocG1ldmVu
dAo+ICAgICAgIGRyaXZlcnMvcGVyZjogcmlzY3Y6IEZpeCBjb3VudGVyIHN0YXRlIGluaGVyaXRl
ZCBhY3Jvc3Mga2V4ZWMva2R1bXAKPiAgICAgICBkcml2ZXJzL3BlcmY6IHJpc2N2OiBSZXByb2dy
YW0gZGVsZWdhdGVkIGNvdW50ZXJzIGFmdGVyIHN1c3BlbmQKPiAgICAgICBkcml2ZXJzL3BlcmY6
IHJpc2N2OiBIYW5kbGUgbWlzc2luZyBvciBwcmUtdjMuMCBTQkkgUE1VIHdpdGggZGVsZWdhdGlv
bgo+ICAgICAgIGRyaXZlcnMvcGVyZjogcmlzY3Y6IFVuaWZ5IGNvdW50ZXIgbWFzayBsb29rdXAg
YW5kIGZpeGVkLWNvdW50ZXIgc2VsZWN0aW9uCj4KPiAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9z
YmkuYyB8IDI3OSArKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4g
IDEgZmlsZSBjaGFuZ2VkLCAxNDQgaW5zZXJ0aW9ucygrKSwgMTM1IGRlbGV0aW9ucygtKQo+IC0t
LQo+IGJhc2UtY29tbWl0OiA1Nzg5ZjAzMGFkOTc2YmVhYTc4ZjUyMzFmY2E2YTZjMDQwOTg1M2Vh
Cj4gY2hhbmdlLWlkOiAyMDI2MTIxNi1yaXNjdi1wbXUtY2RlbGVnLWZpeGVzLTUyYTRkOGQwM2Ez
Mgo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gQXRpc2ggUGF0cmEgPGF0aXNocEBtZXRhLmNvbT4K
Pgo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
