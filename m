Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3B4606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gggpbPQ+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eWm/TqtH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YGqPvrmRa0aWxJke2uAOaJM8P5uU9GrS/4+9f8NPRBg=; b=gggpbPQ+TUiui9XI3WJbS9LbIc
	tw0C4fqpo2XnP07H0N76LVLNVorAbCuGWJdfj11Pv/OXHunlQIs2sSeZAnlEDaMxZ4Df/QXsqUCes
	kwwKkCcvxEmEjhiIvJmW8Tguugeehdh6VfVryQnSjpcDV7/iibdx7EhlaxdSdHPiwp4bm0w1RjRyw
	tfNirQVvbsqAjYtDmJVPg7Ds3RogSYW33z/M0YRV0h3ap4f4ykwM8DcB6bFA4JXPLLFhuNAhVRHer
	X25qQ4HGHpsXPWXYhaDllSPbs2z85+X29o490p8klk5xIGeImN9S7nLD5U7zeBfZIybDUPeRGeEuO
	uTi6rZXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNeI-0000000GvKZ-2UJq;
	Fri, 04 Dec 2026 07:24:06 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNdk-0000000GvF0-0CPx
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 07:23:55 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-862bb0a189aso290872a34.1
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 23:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796369011; cv=none;
        d=google.com; s=arc-20260327;
        b=JXbP2rlRjiOFgn5MVG5yPChkxBvAcrAhRgkJhSxUVDmYtuq0UlNucd6TjyqIKiwMTP
         OFjHZBCaWkvxBoIavFdde0ZVGQT1bkn4Ur8CphMq9bXiC1wQPvbbMsHmhWGcgj+lQFBd
         844kaLVMnuyPLXjZehfI6P/E3cRNy27KUEC0RNjmgwgs5yOCqVwyjuWJDx681H6OKIkn
         fPoVHwsDK3Z/BgXrT/Nu+Z5JAeukZ7umMh2PiGvqwVkgy5I5c1A47F5gFKwGGd8XLAOD
         Oz9+E7f5W9NtasfFsJLTlvjuN+rvIQg8BO4utFvcWzymzFknpCiEDFisHeejsfOcM0iz
         DtpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4nG49lrgy8mkakvVhZQN5QF4lTdvN1542ehaLOQvIUE=;
        fh=cFX98wNVG2aydE4HVms7oxxTa0C67PvWhqsEesR6kMI=;
        b=lb3wu9/ovN9PiahaEtbUJ//Uoj06zmmKiK3VB3iV7Bp16U1ziqTzvkKIilFsDb+Bum
         kPgxjba9bFej5hH7Uk5asNq8Ucg8n1Lpn8RTTm3tUl9ocfBVntfQ+uABPgynPllcLGOU
         eALFqJExijhvTmRb+C4/bVeL3X1Q8HUdk9dUfjqhOwRREDvoIzTWowi49d2wfUKpsahb
         9qXe/vadJ3lmNWgSnYST/6UQjloFIVj/puuMG6AyGEWr7zxNSfxQ/dBClQOvT7ObnmNQ
         nF9Zq1HSUh1xWo1H0OHTWFdsWQqo2E1JcOh0BkVUhRVxHmBp1yCpXhdmlc0IKwIjAVOJ
         9jHg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796369011; x=1796973811; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4nG49lrgy8mkakvVhZQN5QF4lTdvN1542ehaLOQvIUE=;
        b=eWm/TqtHJEH4Op9uO7650FsaXIHvBJi48hLFXVqV7VtqE7Xql940psoYfEadoGZfCX
         oiJy0zOzSZXdmG9+RoZOdEB9YcTD+FvGcgdhuTAPSA/oFEVF1RK7mwxo5XAKfRMRvdtD
         LFk0fs7qnK+qretMkKgK+Z0Lra0MViTGtOOIlGgfZ9kknZ1KKMiqpazkcaxkG3ORHEwF
         Os30mQJczdrm5jO2UzNlgJGx16sPYux/9gcJUAqt14Jawsp1iErz09Eu7fN/8ouaGrh5
         WUOF+Vz3tiD223i1GcRWh9YRT8u1UBKZnkwyKEtMeAlE6ryb7HASpCHe+4RAG2o8IICI
         zzxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369011; x=1796973811;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4nG49lrgy8mkakvVhZQN5QF4lTdvN1542ehaLOQvIUE=;
        b=r1pbNRtkynHaRm5wVnN+JCjFSGr+rZneJFQEVfItnM9wtJa0yS40UD6n/gDAk2v78W
         nOb2KahYd4UIqxV+BX3qxPUbVj5J71Xzqb7QX7Zh8U3fuHNUgNWDbtyHy0AXdXPzW9ON
         V3YoE5dSYsWW9GwJWmsv/qB6BbnIFw+ECg/vjC42fB/TTdALGDEA0DCDhx5JaI7LGFMI
         7wFZwdLOBMDDbFh5LwbJiWIqarlx1RyIctklHcoJLnIvZAt0o89otdQTrGVTB0UEbcth
         4W5Xur2zUZYHept9S1jIJKclO2vgSdXDnkHM8Fnlz9XBK1oVzlsJzBmk6VMFxcQ3lqhb
         rC1w==
X-Forwarded-Encrypted: i=1; AL+hErFbTLfw4J8C+qg/3fAY1pXWSfJ9p/AFQVnCM1jP0CtY6okx50GMN6wzkoUCMuUGpuoPr9f+YarUNxjt9g==@lists.infradead.org
X-Gm-Message-State: APuU4Z95FqvfayPRPMTZinVJt8pgZT2HwbuzMzR2D9348i1NY8kHQRf8
	jzxT40Jav3pU659wg7HlECdTAIQ41pkVJhyyJrg/09LO3MnJbKM2pvPNJ5xjO8kDmc74LZSilSv
	V3xCHHjUgn4aTPlW//mxQu4zJH3Nq+bn7b1+Y5+85cw==
X-Gm-Gg: AZFdTZfOhdTs9NT71qhNYCY1O7KD6AvrqS1wRRr99Rs07Q00i5K/SQN5CajRM5DOawd
	p/eRsJOMSbqiuOMiCgDG/wReRc4plr7xmVa48uJV9JicrNvbpK5wOAjB+ewKcsU2YkVCwq639eV
	Kb2i9siAM2tuDRHPttNi5ex1BsLRrMCz6G9kkTgfuRgNjNkIvryNqY5ROlWz7v92hyrUuydXj3k
	MHckDdBMQjwK5aWurEfwNz0FRorNSvEPrk5VeD488y0GNq60BeOz1MTi/HVPtt3bqfvR/BTGLd+
	iNytBMobkEjBmCAhgRLNQ44CgcMGkNXYqslwbpf2IJFr/X/0iHfLfIV2dG8XGlOz/Spay9pRMC3
	BywNjBuG4G6YLhargO4q7wUTptiSYEEJSwVskF0UaVjA=
X-Received: by 2002:a05:6820:5086:b0:71a:e96b:d510 with SMTP id
 006d021491bc7-71bf2038cc7mr863154eaf.23.1796369010813; Thu, 03 Dec 2026
 23:23:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202141826.45757-1-yang.yicong@picoheart.com>
In-Reply-To: <20261202141826.45757-1-yang.yicong@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 4 Dec 2026 15:23:18 +0800
X-Gm-Features: Aa3M54qeBuIkVH6TKx19Yi6zCDh0T3BA0uTr9ZVuI-yvGmE2wUzP8u2hUpZKJqs
Message-ID: <CAEEQ3wk6Tq62yiKrccZNo=BYObfvETf_KRjmt6gLvbhMKww1iw@mail.gmail.com>
Subject: Re: [External] [PATCH v7 0/5] Add workarounds for Picoheart errata
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	linux-riscv@lists.infradead.org, conor@kernel.org, wangruikang@iscas.ac.cn, 
	ganboing@gmail.com, alex@ghiti.fr, cleger@meta.com, geshijian@picoheart.com, 
	niehaitao@picoheart.com, gaohan@iscas.ac.cn, jszhang@kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232341_058280_3D6596DB 
X-CRM114-Status: GOOD (  19.95  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWljb25nLAoKT24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMDoxOOKAr1BNIFlpY29uZyBZYW5n
IDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29tPiB3cm90ZToKPgo+IFRoaXMgc2VyaWVzIGFkZHMg
YW4gZXJyYXRhIGZyYW1ld29yayBmb3IgUGljb2hlYXJ0IFNvQ3MgYW5kIHdvcmthcm91bmRzCj4g
Zm9yIHR3byBoYXJkd2FyZSBpc3N1ZXM6IHVucmVsaWFibGUgY2JvLmNsZWFuIHdyaXRlYmFjayBh
bmQgdW5hdmFpbGFibGUKPiBBTU9DQVMuUSBkZXNwaXRlIHRoZSBaYWNhcyBleHRlbnNpb24gYmVp
bmcgYWR2ZXJ0aXNlZC4KPgo+IE9uIGFmZmVjdGVkIENQVXMsIHVzZSBjYm8uZmx1c2ggZm9yIGtl
cm5lbCBjYWNoZSB3cml0ZWJhY2sgYW5kIHRyYXAKPiB1c2Vyc3BhY2UgY2JvLmNsZWFuL2Niby5m
bHVzaCBpbnN0cnVjdGlvbnMgdG8gZW11bGF0ZSB0aGVtIHdpdGggY2JvLmZsdXNoLgo+IERpc2Fi
bGUga2VybmVsIGNtcHhjaGcxMjggc3VwcG9ydCB3aGlsZSByZXRhaW5pbmcgdGhlIG90aGVyIFph
Y2FzCj4gb3BlcmF0aW9ucy4gVGhlIHN1cHBvcnRpbmcgcGF0Y2hlcyBzaGFyZSB0aGUgaW5zdHJ1
Y3Rpb24tZmV0Y2hpbmcgaGVscGVyCj4gYmV0d2VlbiBmYXVsdCBoYW5kbGVycywgYWRkIE1YUiBz
dXBwb3J0IGZvciBleGVjdXRlLW9ubHkgbWFwcGluZ3MsIGFuZAo+IGFkZCBDQk8gaW5zdHJ1Y3Rp
b24gZGVjb2RpbmcgZGVmaW5pdGlvbnMuCgpDb3VsZCB5b3UgcGxlYXNlIHRha2UgYSBsb29rIGF0
IHRoZSBTYXNoaWtvIHJldmlldyBmaW5kaW5ncyBmb3IgdGhpcwpyZXZpc2lvbiBhbmQgZm9sbG93
IHVwIG9uIHRoZSBhcHBsaWNhYmxlIHBvaW50cz8KCmh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIwMjE0MTgyNi40NTc1Ny0xLXlhbmcueWljb25nJTQwcGljb2hlYXJ0LmNvbQoK
Rm9yIHBhdGNoIDUvNSwgSSBzdWdnZXN0IGRyb3BwaW5nIGl0IGZyb20gdGhpcyBzZXJpZXMgZm9y
IG5vdyBhbmQKc3VibWl0dGluZyBpdCBzZXBhcmF0ZWx5IG9uY2UgdGhlIHJlbWFpbmluZyBaYWNh
cyB1c2Vyc3BhY2UgZXhwb3N1cmUKcXVlc3Rpb25zIGFyZSByZXNvbHZlZC4KClRoYW5rcywKWXVu
aHVpCgo+Cj4gQ2hhbmdlcyBzaW5jZSB2NjoKPiAtIFJlYmFzZSBvbiByaXNjdi9mb3ItbmV4dAo+
IC0gTW92ZSBvdmVycmlkZSBvZiBzeXN0ZW1faGFzX2NtcHhjaGcxMjgoKSB0byBlcnJhdGFfbGlz
dC5oIHRvIHJlc3RyaWN0Cj4gICB0aGlzIG9ubHkgdG8gdmVuZG9yIGNvZGVzLgo+IC0gUmVmaW5l
IHRoZSBjb21taXQgaW4gUEFUQ0ggNS81IGZvciB0aGUgcmVhc29uIG9mIHJldGFpbmluZyB0aGUg
WmFjYXMgd2l0aGluCj4gICBrZXJuZWwgc3BhY2UKPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9saW51eC1yaXNjdi8yMDI2MTEwNDA3NTcwNi43MzY1Ny0xLXlhbmcueWljb25nQHBpY29o
ZWFydC5jb20vCj4KPiBDaGFuZ2VzIHNpbmNlIHY1Ogo+IC0gUmViYXNlIG9uIHY3LjQtcmMxIGFu
ZCBkcm9wIHRoZSBvYnNvbGV0ZSBSSVNDVl9BTFRFUk5BVElWRSBzdHVmZnMKPiAtIFVzZSB0aGUg
c2ltcGxlciB2NC1zdHlsZSBnZXRfdXNlcigpIHdyYXBwZXIgaW4gX19yZWFkX2luc24oKQo+IC0g
QWRkIFRlc3RlZC1ieSB0YWdzIGZyb20gSGFuIEdhby4gVGhhbmtzIGZvciB0ZXN0aW5nLgo+IExp
bms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJpc2N2LzIwMjYxMDE3MDgzMTAwLjQw
MTU3LTEteWFuZy55aWNvbmdAcGljb2hlYXJ0LmNvbS8KPgo+IENoYW5nZXMgc2luY2UgdjQ6Cj4g
LSBSZWJhc2Ugb24gdjcuMy1yYzcuCj4gLSBNYWtlIHRoZSBDQk8gZXJyYXR1bSBkZXBlbmQgb24g
TU1VLgo+IC0gTGltaXQgTVhSIGVuYWJsZW1lbnQgdG8gX19nZXRfdXNlcigpLgo+IC0gUmVzdHJp
Y3QgUGljb2hlYXJ0IGVycmF0YSB0byA2NEJJVCBhbmQgc2tpcCBhbHRlcm5hdGl2ZSBwYXRjaGlu
ZyBkdXJpbmcKPiAgIFJJU0NWX0FMVEVSTkFUSVZFU19FQVJMWV9CT09ULgo+IExpbms6IGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJpc2N2LzIwMjYwOTE1MDgzMzA1LjgxOTEzLTEteWFu
Zy55aWNvbmdAcGljb2hlYXJ0LmNvbS8KPgo+IENoYW5nZXMgc2luY2UgdjM6Cj4gLSBXb3JrIGFy
b3VuZCBBTU9DQVMuUSBieSBwYXRjaGluZyBzeXN0ZW1faGFzX2NtcHhjaGcxMjgoKS4KPiBMaW5r
OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1yaXNjdi8yMDI2MDkwNzA3MjE0OS43MjAz
MS0xLXlhbmcueWljb25nQHBpY29oZWFydC5jb20vCj4KPiBDaGFuZ2VzIHNpbmNlIHYyOgo+IC0g
UmViYXNlIG9uIHY3LjMtcmMyLgo+IC0gTWVyZ2UgdGhlIE1YUiBmaXggYW5kIGdldF9pbnNuKCkg
ZXh0cmFjdGlvbiBpbnRvIG9uZSBwYXRjaC4KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9saW51eC1yaXNjdi8yMDI2MDcyODA5NDYyNy45NDk3NS0xLXlhbmcueWljb25nQHBpY29oZWFy
dC5jb20vCj4KPiBDaGFuZ2VzIHNpbmNlIHYxOgo+IC0gRmFjdG9yIG91dCBhIGNvbW1vbiBnZXRf
aW5zbigpIGZvciByZWFkaW5nIHVzZXJzcGFjZSBpbnN0cnVjdGlvbnMuCj4gLSBGaXggaW5zdHJ1
Y3Rpb24gZmV0Y2hpbmcgZnJvbSBleGVjdXRlLW9ubHkgbWFwcGluZ3MuCj4gLSBBcHBseSBjbGVh
bnVwcyBhbmQgY29kaW5nLXN0eWxlIHJlZmluZW1lbnRzIGZyb20gcmV2aWV3Lgo+IExpbms6IGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJpc2N2LzIwMjYwNzE1MDg0NzI0LjI2NTc4LTEt
eWFuZy55aWNvbmdAcGljb2hlYXJ0LmNvbS8KPgo+IFlpY29uZyBZYW5nICg1KToKPiAgIHJpc2N2
OiBNYWtlIGdldF9pbnNuIHB1YmxpYyBmb3IgaW5zdHJ1Y3Rpb24gZmF1bHQgaGFuZGxpbmcKPiAg
IHJpc2N2OiBpbnNuOiBTdXBwb3J0IGRlY29kaW5nIG9mIENCTyBpbnN0cnVjdGlvbnMKPiAgIHJp
c2N2OiBlcnJhdGE6IEFkZCBpbml0IGZyYW1ld29yayBmb3IgcGljb2hlYXJ0IGVycmF0YQo+ICAg
cmlzY3Y6IGVycmF0YTogcGljb2hlYXJ0OiBBZGQgd29ya2Fyb3VuZCBmb3IgY2JvLmNsZWFuIGVy
cmF0YQo+ICAgcmlzY3Y6IGVycmF0YTogcGljb2hlYXJ0OiBBZGQgd29ya2Fyb3VuZCBmb3IgQU1P
Q0FTUSBlcnJhdGEKPgo+ICBhcmNoL3Jpc2N2L0tjb25maWcuZXJyYXRhICAgICAgICAgICAgICAg
ICAgICB8ICAzNSArKysKPiAgYXJjaC9yaXNjdi9lcnJhdGEvTWFrZWZpbGUgICAgICAgICAgICAg
ICAgICAgfCAgIDEgKwo+ICBhcmNoL3Jpc2N2L2VycmF0YS9waWNvaGVhcnQvTWFrZWZpbGUgICAg
ICAgICB8ICAgNSArCj4gIGFyY2gvcmlzY3YvZXJyYXRhL3BpY29oZWFydC9lcnJhdGEuYyAgICAg
ICAgIHwgMjM5ICsrKysrKysrKysrKysrKysrKysKPiAgYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9h
bHRlcm5hdGl2ZS5oICAgICAgICAgfCAgIDMgKwo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Nt
cHhjaGcuaCAgICAgICAgICAgICB8ICAgNCArLQo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Nz
ci5oICAgICAgICAgICAgICAgICB8ICAgMSArCj4gIGFyY2gvcmlzY3YvaW5jbHVkZS9hc20vZXJy
YXRhX2xpc3QuaCAgICAgICAgIHwgIDQ3ICsrKy0KPiAgYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9l
cnJhdGFfbGlzdF92ZW5kb3JzLmggfCAgIDUgKwo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2lu
c24uaCAgICAgICAgICAgICAgICB8ICA2MyArKysrLQo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNt
L3Byb2Nlc3Nvci5oICAgICAgICAgICB8ICAgMiArLQo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNt
L3ZlbmRvcmlkX2xpc3QuaCAgICAgICB8ICAgMSArCj4gIGFyY2gvcmlzY3Yva2VybmVsL2FsdGVy
bmF0aXZlLmMgICAgICAgICAgICAgIHwgICA1ICsKPiAgYXJjaC9yaXNjdi9rZXJuZWwvYXNtLW9m
ZnNldHMuYyAgICAgICAgICAgICAgfCAgIDYgKy0KPiAgYXJjaC9yaXNjdi9rZXJuZWwvY3B1ZmVh
dHVyZS5jICAgICAgICAgICAgICAgfCAgIDMgKwo+ICBhcmNoL3Jpc2N2L2tlcm5lbC9lbnRyeS5T
ICAgICAgICAgICAgICAgICAgICB8ICAxNCArLQo+ICBhcmNoL3Jpc2N2L2tlcm5lbC90cmFwcy5j
ICAgICAgICAgICAgICAgICAgICB8ICAgNCArCj4gIGFyY2gvcmlzY3Yva2VybmVsL3RyYXBzX21p
c2FsaWduZWQuYyAgICAgICAgIHwgIDUyIC0tLS0KPiAgYXJjaC9yaXNjdi9rZXJuZWwvdmVjdG9y
LmMgICAgICAgICAgICAgICAgICAgfCAgIDYgKy0KPiAgMTkgZmlsZXMgY2hhbmdlZCwgNDI2IGlu
c2VydGlvbnMoKyksIDcwIGRlbGV0aW9ucygtKQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgYXJjaC9y
aXNjdi9lcnJhdGEvcGljb2hlYXJ0L01ha2VmaWxlCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBhcmNo
L3Jpc2N2L2VycmF0YS9waWNvaGVhcnQvZXJyYXRhLmMKPgo+IC0tCj4gMi41NC4wIChBcHBsZSBH
aXQtMTU3KQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
bGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
