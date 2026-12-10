Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E081606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 19:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=icKvUTzF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG9bX2c+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jlp9Ujv04UNdCoHsKh8DvTqFxWu/aYsUaqnp22aT1dM=; b=icKvUTzFHrJY81TK/9bgUuHFwI
	V+nsBchGOo+96BfQ2XWVwoTZG+Sl9LATkmYM0FYuMXTkL13i8UMzVfrorJa3nG5VPzQr8n5fDy/3M
	usXZYuIwaCbg2RaZWrMhRBS46fkJl5LGKUVnwIYAVTgOy8xcP5m9XZLtTX6qLqd9uyQel5BWsR5YX
	K3MrYmm7no5DYVj8aUTndi90ADxB0Z5r3BPvUg2rYkG+aABwrFRI1YG3jLefyxGSJ0xUXxNNwHmWI
	41LiRY9tXzJt3gjntiDlbmQimlFHur2rG0kR0AHU1o90EcMfAQW2WZ9kOq84CvHiBPcVSqCDYp6Mv
	kjUUsafQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk0J-0000000GQMQ-2FSJ;
	Thu, 10 Dec 2026 19:40:35 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk0H-0000000GQLO-0Nw7
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 19:40:34 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so107735f8f.1
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=xG9bX2c+9IQECX5McDBvzaZ5t4MVZtYNqAYvGJ/cfRp18e4dcU2vNcg/t7hnyCUBRc
         qG41+uvLdnyDSdoW+LMzECJZNHI6knS17kgIk5mwIlXuDJn+HzNB4Ky4fscXoMVDf0Eg
         rKqJ/hGkNOH/M+ewERsKFZCALaXt+smXNKG8h+IzX0D3m4BBJ5wTangkEgzi8cmxnlPS
         YtgnDbqFH4LJSkBj8KGe7rAMvrRfFQWqAaLqFPAtXyC3uqFqRB2CMkfLyjbu/Sk5GRcH
         l5A2rsWq8zAm8Oz1d32mKZysRK5GW2lyhJC0ipgzRGyC96nO8KAXzA2dedpzDlCMa9gk
         SZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=JwzbBJfgxWR1YVEH205Zd3euw55udWPCkc8LdFJ0A1HjZ7cuZ1baGNzLWvonYGv8yp
         X5IyM89EK2f2tOqruu3gEQOaD3mzJOJqxFa4qr638ipL+EXX0mB2AwD9BG4x9ZflYg9s
         yttqeGKCfxkRpdQsH6YeYY3f7uTLoYPP+dRpeBE2FMrtP+soVigGm0P9EfisCTpXrGyb
         9Y2S55VTO30IsAaDBDFvyYbL/uSGX56uTEp4pcPjRI2XONtqY2CpL4q/oEvT5TyQSKB4
         Fw2NzYV0DEMRZ3sLryYgq8uenbO2ZYPdV7Kpc6gS5aFzo0+GXWtxAoeRFselD/Wmd39e
         ybQA==
X-Gm-Message-State: AB4q+uENLUMAtmsmn/Da5vDIwl819WWgvoutvgeW/Ka95l1/iyLU2kFi
	ZxPMXywjrJS/pEku0eKT91l2rix3keHpo3KBMHfpGmPVSedi+ftN/dEL
X-Gm-Gg: AZFdTZdYbyuWocve7or4DVg4UGubljhIytPuBO3Ra4uv0foAK/pZDkcBPdLNzd91EMX
	Qasj7kqAT8LuTLKu+gv1hC5pvc34W4pt+rNNA8AWZ7yle2pPiQfbaPTHx+8/2JG1KRVbuRB5L9N
	/vdpSsj2+AtVnNM0opCdvCANUZAK0oq+HeavyR8i4GlVWbzKJkwixBhFUW3CzG1rt16qHPFOJyz
	CvQIP45vGZ79LqQwQKFPAWpMm8wdSdlRqh3nCJe7AZuZsCXH+nx3jhYZK8evCDwVVPO2vyCX67Q
	hbzkFw4YjUocj3QfUumAuHbph6J2t8OyyhIh919HoRNNk3R7wyHpuNAIgBPgLLmPi4rPJctbC7f
	q5C9jASgOMdf9D8JunGOSqGnIKPiIaZqhTUn0EUtyeKqzAEHTQdnjfJgU7fiRWtZUPx+GWfgQYo
	IDo0ONO8BaPW2vkm4A4ZOci0qk8g2P+aoV/miMFn7mYs7Lw6nfiOuR6N7NKOwspC6+MKunVkmvM
	0fV5SHXI2IJ81DJEBFbIwTqahAJUGVBk/HGHD0OwlnyOAYL5ODr/Qc+mp6D9Q8T2nHcHQitG/M7
	hJ9CDy59oh/MsuvzkajB+BLy+00o2Q3BJv+dJ4plNP0UytuvivP++REQzhEp6rRlzU9QSvjVC30
	zROxNpbu4LCO1RinvHTXWj9+9DUWKYFuDKwkWzrdr0QCpxyDqHZkKJnMQwurbEEGElRdSmq8Shd
	NoJ0m/GurstAsMDV1pY/b+Ps4kFkXvtcgj7JVwVEqCoc83ewNK6djeO8blPhqOFSCFtjUTrYRL8
	EaM3CPUyGvXpQ41bfHUQenG4UgJE1DXq9nHoLicILXTe+utMLrK3Pyd
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Subject: Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_114033_297033_0D3E72AF 
X-CRM114-Status: GOOD (  13.48  )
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
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RG5lIHBvbmVkZWxqZWssIDcuIGRlY2VtYmVyIDIwMjYgb2IgMTc6MDk6NDcgU3JlZG5qZWV2cm9w
c2tpIHN0YW5kYXJkbmkgxI1hcyBqZSBIYW4gR2FvIHZpYSBCNCBSZWxheSBuYXBpc2FsKGEpOgo+
IEZyb206IEhhbiBHYW8gPGdhb2hhbkBpc2Nhcy5hYy5jbj4KPiAKPiBMaWtlIHRoZSBkaXZpZGVy
IGFuZCBtdXggY2xvY2tzLCBhbiBNUCBjbG9jayB3aXRoIENDVV9GRUFUVVJFX1VQREFURV9CSVQK
PiBuZWVkcyB0aGUgdXBkYXRlIGJpdCBzZXQgZm9yIG5ldyBkaXZpZGVyIHZhbHVlcyB0byB0YWtl
IGVmZmVjdC4gU2V0IGl0Cj4gaW4gY2N1X21wX3NldF9yYXRlKCkgYXMgd2VsbC4KPiAKPiBTaWdu
ZWQtb2ZmLWJ5OiBIYW4gR2FvIDxnYW9oYW5AaXNjYXMuYWMuY24+CgpBY2tlZC1ieTogSmVybmVq
IFNrcmFiZWMgPGplcm5lai5za3JhYmVjQGdtYWlsLmNvbT4KCkJlc3QgcmVnYXJkcywKSmVybmVq
Cgo+IC0tLQo+ICBkcml2ZXJzL2Nsay9zdW54aS1uZy9jY3VfbXAuYyB8IDIgKysKPiAgMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9z
dW54aS1uZy9jY3VfbXAuYyBiL2RyaXZlcnMvY2xrL3N1bnhpLW5nL2NjdV9tcC5jCj4gaW5kZXgg
N2NkYjBlZWRjNjliLi5lMTQwN2U0Mzk4ODkgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvc3Vu
eGktbmcvY2N1X21wLmMKPiArKysgYi9kcml2ZXJzL2Nsay9zdW54aS1uZy9jY3VfbXAuYwo+IEBA
IC0yNDMsNiArMjQzLDggQEAgc3RhdGljIGludCBjY3VfbXBfc2V0X3JhdGUoc3RydWN0IGNsa19o
dyAqaHcsIHVuc2lnbmVkIGxvbmcgcmF0ZSwKPiAgCQlyZWcgfD0gaWxvZzIocCkgPDwgY21wLT5w
LnNoaWZ0Owo+ICAJZWxzZQo+ICAJCXJlZyB8PSAocCAtIGNtcC0+cC5vZmZzZXQpIDw8IGNtcC0+
cC5zaGlmdDsKPiArCWlmIChjbXAtPmNvbW1vbi5mZWF0dXJlcyAmIENDVV9GRUFUVVJFX1VQREFU
RV9CSVQpCj4gKwkJcmVnIHw9IENDVV9TVU5YSV9VUERBVEVfQklUOwo+ICAKPiAgCXdyaXRlbChy
ZWcsIGNtcC0+Y29tbW9uLmJhc2UgKyBjbXAtPmNvbW1vbi5yZWcpOwo+ICAKPiAKPiAKCgoKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNj
diBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
