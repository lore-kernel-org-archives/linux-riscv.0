Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789D4606A695
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 10:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4aXBi5uo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H9PpMLAemPwoFbe6EPw9oEYFwfzWAB6pEFWL/o5IovQ=; b=4aXBi5uoc4Yl2e2XQjxfYgQmz/
	NJ/1TE5jV2lDz/MFkw63dcdBRxVlucH643B0XnHr5twJ/kpGSbLeMpIihd4GtAeyP8RE0bNe9ylE4
	gkHFp54wlB1fYho50FXHMPUvzN7A5yde43KeZCOwSLzDaS9BDPNrViSgC17iquRjWmBhAIPDpkM+p
	2hJlXIws2dNzs4AXoF5Uu/9Ss2UgfXK2ym8YuYZMy53oACe5LPCsUISje+8d7aB7NxXqt6f1znfnI
	J08hnabEcFL4301MOicGZvUKOnByCTqU+LDoU7ILnQXQEAbhaA1FHRp5ry+J0DAkY3+s3f7jOhJwI
	x8fcpqhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqt9-00000005Pa6-39oO;
	Wed, 30 Dec 2026 10:26:35 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqt6-00000005PZ3-3A5h
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 10:26:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798626391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=IkjKdAvq8dmNiNOI+6xOqk8GGhM3zE07BwE7YPtRBSPYFKiForcSeuGzP+0phFA2azrn7+
	RoHDxvA1bxeTOQaEFNGW/TZKhpXXYEfFtXs6GdCzI2Z6n7NQtzREl8rziUbep+/Y9stei2
	vQPehdLnrn2ghWljZONJcVI3tXpRvP8=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-sauzexZ7OiGjwadgcdVamQ-1; Wed, 30 Dec 2026 10:26:29 +0000
X-MC-Unique: sauzexZ7OiGjwadgcdVamQ-1
X-Mimecast-MFC-AGG-ID: sauzexZ7OiGjwadgcdVamQ_1798626388
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f07466aaso713223566b.1
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 02:26:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626388; x=1799231188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=G3TS5xEXlOKO9rK36it0dSELJtVoFHt/MuKf+QnXo5pmmDcDuVwgx/l+kaFnVqc/9C
         yVRgFrgiyTM4fHGSyuvXvqKHvibinaGgz04Zsu7SyntkKBbu2nrMwAh1CP3ZcBkWH/yS
         C/uWHC492w3I8Ec/O5wG+xe09x1R8LJ4cSqQiGlABHMhFu4y4RXcSGEisKNwkVchZHHm
         sbQfTmpYidB9B7mqq7nIgLA1tAaO/o2O7Q+HfazIx+m9ANT8p3zC6X/s5/fvUqoWBLML
         KuYlpA1zSW/Cb6q+57rcoe3WkbKt4ndGQc4NC8ybtys1VmzYIjMP3CnAp4jGfigdnSBa
         rYXA==
X-Forwarded-Encrypted: i=1; AL+hErHuWrjyocWwP2EEOdSzfnBxZ7SqvXcKyHS6LYCeFqJOKN5/LzT9Fl892QMrItRGrc1rqrssgka2vXFhuA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEVpxKGDZRGWklxBT30TErP/jps95yU8g+vsCEPUnv6RzYAVAja
	QTC2eMMtoqrCBl/LjN+IYdJVyDQR/WNLjjSlhxMzpH3AKApOI64iVUI1IeM7SidMpZCf2fS/t3l
	Q4wBV7e/Aw7W8hX28r1ZuXTocNsayhhEQD+VMi90WhCMm6QbkuMcLPrPZSgYOegOIRvypBQ==
X-Gm-Gg: AZFdTZc9Z5t0DF1zCP5cfWXfKPg/NQdcW/OK2IClAw0C+r8pbPwTq0lgqVV9xjXO9uB
	LBd41c/80SOmcKhWQfIXevcd7qsZPAfydpWLqeW9aiZXzg3TFJbtg1hRQdHe+6/+M3kLl6uTRjA
	JrDJ3fwIyrT5ObJJCUcN/xJB5q+2/K/VOeOlLIiwqG/QmYZB9a5HRhHwNtdthcqTOQeVLgPTp4M
	l5gd5jjiW+VJZjpxbZZdVDpvraCCBTI2j8qmy8H7H5oNpu+5rH6NLty+0LCtrm9F72K//lFNwrQ
	lDZ1Un/G/F8T9zHIrcQzDoYOAj+Cdyy0Y45VIT/OyP2h/1pcekV+eZTVEX2S7De6yV3kF3igLcs
	/asrK4xkZPYtCMCD+gzFD62MbMnHW0q2B2BFZeMXUg0AAgNpejOSQJDtrNRnj96PwmVsGPQhFij
	nIhwTR/ixNJwkQ3zAOcfEvkrDCDghsxkVOqxmFKgqU5SUs/QEb1b0Y9VmtvdTUL3utXtXVO5pEg
	EjEBzA9O5o6QWp1dySVAr+AW/Xo4FhxdssosqaifYt/M5+cnUD9AwSJZfEc3ep00Q==
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520385166b.5.1798626388080;
        Wed, 30 Dec 2026 02:26:28 -0800 (PST)
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520382466b.5.1798626387681;
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm992021966b.10.2026.12.30.02.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Message-ID: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
Date: Wed, 30 Dec 2026 11:26:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azLf3PPkPsRtY9p5@inochi.infowork>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Rz1RRZaKbOr1A2VbDNOZET8xBrN_SNe5ng2jvd9LWAc_1798626388
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_022632_863811_717D2055 
X-CRM114-Status: UNSURE (   7.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjgvMTIvMjYgMjM6MTcsIElub2NoaSBBbWFvdG8gd3JvdGU6Cj4+ICtzdGF0aWMgY29uc3Qg
c3RydWN0IHBoeV9vcHMgazNfdXNiM19wb3J0YV9waHlfb3BzID0gewo+PiArCS5pbml0CQk9IGsz
X3VzYjNfcGh5X2luaXQsCj4+ICsJLmV4aXQJCT0gazNfdXNiM19waHlfZXhpdCwKPj4gKwkucG93
ZXJfb24JPSBrM191c2IzX3BoeV9wb3dlcl9vbiwKPj4gKwkucG93ZXJfb2ZmCT0gazNfdXNiM19w
aHlfcG93ZXJfb2ZmLAo+PiArCS5vd25lcgkJPSBUSElTX01PRFVMRSwKPj4gK307Cj4+ICsKPiAK
PiBTaGFsbCB3ZSB1c2UgazNfcGNpZV9waHlfb3BzIGluIHBoeS1rMy1jb21tb24uYz8KPiAKPiBJ
SVJDIHRoZSB0eXBlIEMgcGh5IGFuZCB0aGUgbm9ybWFsIHBoeSBzaGFyZSB0aGUgc2FtZSBiYWNr
ZW5kCgpIaSBJbm9jaGksCgpUaGUgYmFja2VuZCByZWdpc3RlciBpbml0IHNlcXVlbmNlIGlzIGlu
ZGVlZCBzaGFyZWTigJR0aGlzIGRyaXZlciBjYWxscwprM191c2IzcGh5X2luaXRfcG9ydCgpIG9u
IGJvdGggcmVnaXN0ZXIgY29waWVzLgoKVGhlIHBoeV9vcHMgdGhlbXNlbHZlcyBjYW5ub3QgYmUg
cmV1c2VkIGRpcmVjdGx5LCB0aG91Z2guIFRoZSBjb21tb24gb3BzCm9wZXJhdGUgb24gYSBsYW5l
IGdyb3VwIChvbmUgbWFwcGVkIGJhc2Ugd2l0aCBsYW5lIG9mZnNldHMgaW5zaWRlIHRoZSBzYW1l
CnJlZ2lvbiksIHdoZXJlYXMgUG9ydCBBIGhhcyB0d28gaW5kZXBlbmRlbnQgcmVnaXN0ZXIgcmVn
aW9ucyAodHdvIHJlZwplbnRyaWVzIDB4MTAwMDAgYXBhcnQsIDB4MjAwIGxvbmcgZWFjaCkuIEFk
ZGl0aW9uYWxseSwgdGhlIGNvbW1vbiBvcHMgb25seQppbXBsZW1lbnQgLmluaXQsIHdoaWxlIFBv
cnQgQSBhbHNvIG5lZWRzIC5leGl0IGFuZCAucG93ZXJfb24vLnBvd2VyX29mZgp0byBtYW5hZ2Ug
dGhlIHBvd2VyLWRvd24gb3ZlcnJpZGUgYW5kIHRoZSBMRlBTIFJYIGZpbHRlciB2aWEgcmVnaXN0
ZXJzCnRoZSBjb21ibyBkcml2ZXIgbmV2ZXIgdG91Y2hlcy4KCkJlY2F1c2Ugb2YgdGhhdCwgdGhl
IGRyaXZlciBrZWVwcyBpdHMgb3duIG9wcyB3cmFwcGluZyB0aGUgc2hhcmVkIGluaXQKc2VxdWVu
Y2UuCgotLSAKQmVzdCByZWdhcmRzLApJa2VyIFBlZHJvc2EKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51
eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
