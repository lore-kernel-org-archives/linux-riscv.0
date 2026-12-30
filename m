Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63457606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 06:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KnFmqnGW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=BFZcbGhc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rUOPJa5o6K4gBB/Y/KAfljkSOBrFSnLN09RLAkhIlI8=; b=KnFmqnGWgMmlvqgUoJ+dP0PSxl
	YYjPNXwCvKiMhoNtr9RTg9dbqnCIJqXUCfSBtazC2ZzzNGf63McwBM8RWK0FC8/yxrkHREqeCw1AP
	DgcqZL3kYMxcLXVUGb0azQxl2EPwJA1Zt26PPegGnyW4s1oYo9xEWuux8sdXMjHbV7xwCPZP4RxIy
	kA7B1ugzBwkBRWWZCWbyFAGYpMYRuFzHApcZo9d4Hhztn1ZH13N9OHKpVyEmteiNz0mrE1gJ9CCut
	nbAlIH/ILzpGM/NAP0RvA5zr56xMZBTRD1snI50WKV/nf8eFr1E98BIZIs6jsdOLdvqrktjN49WSo
	UJoNzbAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinSP-000000057cZ-0RGV;
	Wed, 30 Dec 2026 06:46:45 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinSM-000000057cE-1twY
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 06:46:43 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2091147b3a.0
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798613201; x=1799218001; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=BFZcbGhc7vTcKA+NrZ+RTT4ePB/Ti0x4PMHN7KUDCDUC2oLY0556rbkeQ6c50Rycfh
         1AOFkYxG5Ndcyc1bdjwhKmwmRUvFXHlBkuiGHVgbei0vA2zyKaV8OvQ+/coIjEt+FdIv
         0tv0Ly5AjzAZo3IrNuD0eWj3Tw1Y+Z3YXZttubF67lcC9RRPrKfxtyhOxJs/Y/hLtFh/
         CfHP0XGKzorhOaaBaD2nLvIei0JnbuoxTUXR4lv/WtOUV10lua6+OkitH/qp2Ra49TWj
         qyrPem1SBVAtUa3kWLZRVBp5O7Id0P+7rXFrOaoRl3BPvNJo+meFa5EmT9C03JKz9Eic
         DTTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613201; x=1799218001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=yUISutX4WgMl9u08b+p11X3FM+r/6aYQmn3vJq06Z79tAYuzS8pHHePIG33jy3fp0X
         d1Pgk+UEybZfT0NFiiBA0eIkaCksnR0DDIH/9cWE9WAi9kGEYhIif0/6xHpVeo5GypEH
         vWh9rsy9/W18X0wzngk+k4ebCCQcqWoFCUnO84cfnTbhLGlYieB2PUU+cZTd2PW1XhF8
         SO7VmJHU8BR4wqDFL8X1bYI+mgBVYbjJY4l0PnH/viYCFcVS9W/f5OuhllnaOHz9GtTV
         q6tfeitfC9pZPihZzfRKMuI7FxUSj5fUpDUZT0V42DMtsQQsq3p6ihjYFbIGYlagUMRy
         LkMQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ4T3E0iM+vmIZFBFbZZzJ/VE4PVL9W9sEhwgctHQsOC83VVZk3scNnRj1HiAcTcxDR/lyCbpn70G8eA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHpGuWuzKbl29geHXGqwmMCFevBF0RiSIIpb4V+duGKmeQe8T6r
	kdroTFkibEAb6XWwyl7cJmLlJMryRKlYIS2R8s/7o0DM3kL5jtHUYkmE5fAnRTMrDTM1qpChJpH
	dz6l+wP8=
X-Gm-Gg: AZFdTZeiSiEE+jE7CZKQA2dsCNj1CZEw21auRFhLTRnurztDVdI6TSemccSGO0+J2bY
	Iu1lr/H6jLX0NO3dUO7U7Am9d+ignboiGVfgLY1wa8vm00eqSUPPsgOM6RZwAxhQKREECI9grzn
	Y7DGQDbB4yRMPBZNFuCfi2jk8eTFRU6x3fggSzIZzS4MWv1b2Fp15iTbEiVrBbkiCR9EcLc8aDD
	bzXnq+/GOgbPukvdiMUuSiHzU3FaiinUD8gOWYixBF0dl1F7qxcock6EDv+SH9WRHdBThNz1RJk
	BzOJDZDWJH4SVxQCN78rkPcnPjI16KsPIhIWjBXEiVEQfxpj/BVvcLex3uRg7sSrDZH81h75ZJl
	cx9D648tf0C4rh0jAusTH40+7jJFV7kc3QnFh4IQE5nvB7frAvlCvRU+9JfqqidMAQNqbsuoaOL
	i1/bz6fnDC1ASLW3elnww6BS64hZXDznahL9SzPuOAViqklAo99RCIiDlSLKD32wDgU7IB/VerZ
	gHhqjAk6whtHSzY2WjooOZxbdN0PcdNpKHmsAPSlR6lgABtIm9PH3juOY905GFqzlh2Aai1IuXa
	ouMAXkUvRJyy26vOjj2uHL3ox+86TJFEpCTMjfMusfXOFd1tRnYR9Yvqots+Cc2h57nZwQ==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr13298647a91.44.1798613201044;
        Tue, 29 Dec 2026 22:46:41 -0800 (PST)
Received: from localhost ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm41333303a91.11.2026.12.29.22.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:46:40 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	samuel.holland@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed, 30 Dec 2026 14:46:38 +0800
Message-Id: <20261230064638.4144215-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-258551@kernel.org>
References: <sashiko-outbox-258551@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_224642_536967_54AAFA77 
X-CRM114-Status: GOOD (  19.37  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpCZWxvdyBhcmUgbXkgcmVzcG9uc2VzIGFuZCBwbGFubmVkIHVwZGF0ZXMgZm9yIHYyLgoK
PiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBDYW4gdGhlIDB4RkZGRkZGRkYgc2VudGluZWwgaW4gI2Fj
Y2Vzcy1jb250cm9sbGVyLWNlbGxzIGFjdHVhbGx5IGd1YXJhbnRlZQo+IHRoYXQgbm8gYWNjZXNz
IGlzIGdyYW50ZWQ/Cj4KPiBCZWNhdXNlIHdnQ2hlY2tlciBtYXRjaGVzIGJ5IGFkZHJlc3MgcmFu
Z2UsIG9taXR0aW5nIGEgcGFydGl0aW9uIG9ubHkKPiBkZW5pZXMgYWNjZXNzIGlmIGFuIHVuc3Bl
Y2lmaWVkIGNhdGNoLWFsbCBkZW55IHBvbGljeSBpcyBhY3RpdmUgYW5kIG5vCj4gb3RoZXIgcGFy
dGl0aW9uIG92ZXJsYXBzIHRoZSBjb25zdW1lci4gIFN0YW5kYXJkIERUIG1hcmtzIGluYWNjZXNz
aWJsZQo+IGRldmljZXMgd2l0aCBzdGF0dXMgPSAiZGlzYWJsZWQiIG9yIG9taXRzIHRoZSBub2Rl
IGluc3RlYWQuCgpBZ3JlZWQgb24gdGhlIDB4RkZGRkZGRkYgc2VudGluZWwuIEluIHYyIEkgd2ls
bCByZW1vdmUgdGhlIHNlbnRpbmVsIGFuZApjaGFuZ2UgI2FjY2Vzcy1jb250cm9sbGVyLWNlbGxz
IHRvIDAgc28gYWxsIHBhcnRpdGlvbiBjaGlsZCBub2RlcyB1bmRlciBhCndnQ2hlY2tlciBhcmUg
YWN0aXZlIGFuZCBlbmZvcmNlZCBieSB0aGUgcHJvdmlkZXIsIHdpdGggbm9uLW92ZXJsYXBwaW5n
CmFkZHJlc3MgcmFuZ2VzLgoKSSB3aWxsIGFsc28gZG9jdW1lbnQgdGhlIGRlZmF1bHQgdmlvbGF0
aW9uIHJlcG9ydGluZyBhbmQgbG9jayBwcm9wZXJ0aWVzCihzaWZpdmUsYnVzLWVycm9yLW9uLCBz
aWZpdmUsaW50ZXJydXB0LW9uLCBzaWZpdmUsbG9jaykgZGlyZWN0bHkgb24gdGhlCndnQ2hlY2tl
ciBub2RlIHNvIHRoZSBjYXRjaC1hbGwgcG9saWN5IGlzIGV4cGxpY2l0LgoKPiBJbiBhZGRpdGlv
biwgc2lmaXZlLHdnLXJlZ2lvbiBtYW51YWxseSBzcGxpdHMgNjQtYml0IGJhc2UgYW5kIHNpemUg
aW50byBhCj4gZm91ci1jZWxsIHVpbnQzMi1hcnJheSBpbnN0ZWFkIG9mIHVzaW5nIHN0YW5kYXJk
IERUIGFkZHJlc3Mvc2l6ZSBlbmNvZGluZwo+IG9yIHVpbnQ2NC1hcnJheSwgYW5kIGR1cGxpY2F0
ZXMgYSBwZXJpcGhlcmFsIGNvbnN1bWVyJ3MgcmVnIHdpdGhvdXQKPiBkZWZpbmluZyBtaXNtYXRj
aCBvciBvdmVybGFwIGhhbmRsaW5nLgoKd2dDaGVja2VyIGlzIG5vdCBhIGJ1cyBjb250YWluZXIg
KGEgc2luZ2xlIG1lbW9yeSByZWdpb24gY2FuIHNpdCBiZWhpbmQKbXVsdGlwbGUgd2dDaGVja2Vy
cyBvbiBkaWZmZXJlbnQgaW5ncmVzcyBwYXRocyksIHNvIHJhbmdlcyBkb2VzIG5vdCBhcHBseTsK
YW5kIHRoZSBwcm90ZWN0ZWQgYWRkcmVzcyByYW5nZSBpcyBub3QgYSByZWdpc3RlciBibG9jayBi
ZWxvbmdpbmcgdG8gdGhlCndnQ2hlY2tlciBpdHNlbGYsIHNvIGl0IGlzIGtlcHQgb3V0IG9mIHJl
Zy4gS2VlcGluZyBhIDQtY2VsbAo8YmFzZV9oaSBiYXNlX2xvIHNpemVfaGkgc2l6ZV9sbz4gdWlu
dDMyLWFycmF5IGZvbGxvd3MgdGhlIHVzdWFsIDY0LWJpdCBEVAo8aGkgbG8+IGNlbGwgY29udmVu
dGlvbiB3aXRob3V0IHJlcXVpcmluZyAvYml0cy8gNjQgaW4gRFRTLCB3aGlsZQp1bmlmb3JtbHkg
Y292ZXJpbmcgMzQtYml0IHBoeXNpY2FsIGFkZHJlc3NlcyBvbiBSVjMyIGFuZCA2NC1iaXQgcGh5
c2ljYWwKYWRkcmVzc2VzIG9uIFJWNjQuCgpJbiBvdGhlciB3b3Jkczogc2lmaXZlLHdnLXJlZ2lv
biBpcyBub3QgYSAxOjEgZHVwbGljYXRpb24gb2YgYSBjb25zdW1lcidzCnJlZzoKLSBBIHNpbmds
ZSBtZW1vcnkgbm9kZSBpcyBjb21tb25seSBzcGxpdCBpbnRvIG11bHRpcGxlIHBhcnRpdGlvbnMg
Zm9yCiAgZGlmZmVyZW50IHdvcmxkcy4KLSBDb252ZXJzZWx5LCBvbmUgcGFydGl0aW9uIG1heSBj
b3ZlciBtdWx0aXBsZSBhZGphY2VudCBNTUlPIHBlcmlwaGVyYWxzLAogIG9yIGEgZGV2aWNlIHdp
dGggc2VwYXJhdGUgTU1JTyBkb21haW5zIChlLmcuLCBBUExJQyBNLW1vZGUgYW5kIFMtbW9kZQog
IGRvbWFpbnMpIG1heSBuZWVkIGRpc3RpbmN0IHBhcnRpdGlvbnMgd2l0aCBkaWZmZXJlbnQgd29y
bGQgcGVybWlzc2lvbnMuCgo+IEZpbmFsbHksIHJlZyBhbGxvd3MgYW4gYXJiaXRyYXJ5IDMyLWJp
dCBwYXJ0aXRpb24gSUQgd2hpbGUgc2libGluZwo+IHByb3BlcnRpZXMgY29uZmlndXJlIGhhcmR3
YXJlIGNoZWNrZXIgc2xvdHMsIHdpdGhvdXQgc3BlY2lmeWluZyB3aGV0aGVyCj4gcmVnIG1hcHMg
MToxIHRvIGEgaGFyZHdhcmUgc2xvdCBpbmRleCwgaG93IG92ZXJsYXBwaW5nIHJlZ2lvbnMgYXJl
Cj4gcHJpb3JpdGl6ZWQsIG9yIGhvdyB0aGUgZGVmYXVsdCBjYXRjaC1hbGwgc2xvdCBpcyBjb25m
aWd1cmVkLgoKSW4gdjI6Ci0gQmVjYXVzZSAjYWNjZXNzLWNvbnRyb2xsZXItY2VsbHMgaXMgbm93
IDAgYW5kIHRoZXJlIGlzIG5vIHJ1bnRpbWUKICBwYXJ0aXRpb24tSUQgbG9va3VwLCBJIHdpbGwg
ZHJvcCAjYWRkcmVzcy1jZWxscywgI3NpemUtY2VsbHMsIGFuZAogIHBhcnRpdGlvbiByZWcgYWx0
b2dldGhlciwgdXNpbmcgbmFtZWQgY2hpbGQgbm9kZXMgbWF0Y2hpbmcKICBecGFydGl0aW9uLVth
LXowLTktXSskIGluc3RlYWQuIFRoaXMgcmVtb3ZlcyB0aGUgdW51c2VkIG51bWVyaWMgSUQgYW5k
CiAgYXZvaWRzIGFueSBhbWJpZ3VpdHkgYWJvdXQgbWFwcGluZyB0byBoYXJkd2FyZSBzbG90IGlu
ZGljZXMgKHRoZSB0cnVzdGVkCiAgYWdlbnQgYWxsb2NhdGVzIGhhcmR3YXJlIHNsb3RzIGZvciBl
YWNoIHBhcnRpdGlvbikuCi0gUGFydGl0aW9uIGFkZHJlc3MgcmFuZ2VzIHdpdGhpbiBhIHdnQ2hl
Y2tlciBhcmUgcmVxdWlyZWQgdG8gYmUKICBub24tb3ZlcmxhcHBpbmcsIHNvIG5vIG92ZXJsYXAg
cHJpb3JpdGl6YXRpb24gaXMgbmVlZGVkLgotIERlZmF1bHQgY2F0Y2gtYWxsIHZpb2xhdGlvbiBy
ZXBvcnRpbmcgYW5kIGxvY2sgY29uZmlndXJhdGlvbiBhcmUKICBkZXNjcmliZWQgb24gdGhlIHBh
cmVudCB3Z0NoZWNrZXIgbm9kZSB2aWEgc2lmaXZlLGJ1cy1lcnJvci1vbiwKICBzaWZpdmUsaW50
ZXJydXB0LW9uLCBhbmQgc2lmaXZlLGxvY2suCgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IFNob3Vs
ZCBNLW1vZGUgZmlybXdhcmUgc2VjdXJpdHkgcG9saWN5IGFuZCByYXcgaGFyZHdhcmUgcmVnaXN0
ZXIgYml0ZmllbGRzCj4gYmUgZW5jb2RlZCBpbiB0aGUgRGV2aWNldHJlZSBiaW5kaW5nPwo+Cj4g
VGhlIHBhcnRpdGlvbiBjaGlsZCBub2RlcyBlbWJlZCBzb2Z0d2FyZS1jaG9zZW4gcG9saWN5IGFz
IHJhdyByZWdpc3Rlcgo+IHZhbHVlczogYXJiaXRyYXJ5IERSQU0gc3BsaXRzLCBhIDY0LWJpdCBX
SUQgcGVybWlzc2lvbiBiaXRtYXAgaW4KPiBzaWZpdmUsc2xvdC1wZXJtaXNzaW9ucywgYW5kIGhh
cmR3YXJlIHNsb3QgY29udHJvbCBiaXRzIChidXMgZXJyb3IsCj4gaW50ZXJydXB0IHJlcG9ydGlu
ZywgYW5kIHNsb3QgbG9jaykgaW4gc2lmaXZlLHNsb3QtY29uZmlnLgoKQWdyZWVkIG9uIGF2b2lk
aW5nIHJhdyBoYXJkd2FyZSByZWdpc3RlciBiaXRmaWVsZHMuIEluIHYyIEkgd2lsbCByZXBsYWNl
CnNpZml2ZSxzbG90LXBlcm1pc3Npb25zIHdpdGggc2VtYW50aWMgdWludDMyLWFycmF5IHByb3Bl
cnRpZXMKKHNpZml2ZSxyZWFkLXdvcmxkcyBhbmQgc2lmaXZlLHdyaXRlLXdvcmxkcykgYW5kIHJl
cGxhY2Ugc2lmaXZlLHNsb3QtY29uZmlnCndpdGggc2VtYW50aWMgcHJvcGVydGllcyAoc2lmaXZl
LGJ1cy1lcnJvci1vbiwgc2lmaXZlLGludGVycnVwdC1vbiwgYW5kCnNpZml2ZSxsb2NrKS4KCj4g
RXhpc3RpbmcgYWNjZXNzLWNvbnRyb2xsZXJzIHByb3ZpZGVyIGJpbmRpbmdzIGluIHRoZSB0cmVl
IChzdWNoIGFzCj4gc3Qsc3RtMzItZXR6cGMueWFtbCwgc3Qsc3RtMzJtcDI1LXJpZnNjLnlhbWws
IGFuZCBmc2wsaW14OG1wLWFpcHN0ei55YW1sKQo+IGRvIG5vdCBlbWJlZCBmaXJld2FsbCBwb2xp
Y3kgdGFibGVzLCBwZXJtaXNzaW9uIGJpdG1hcHMsIG9yIGxvY2sgcmVnaXN0ZXIKPiBiaXRzIGFz
IERUIGNoaWxkIG5vZGVzLgoKVW5saWtlIHRob3NlIGJpbmRpbmdzIHdoaWNoIG9ubHkgZGVzY3Jp
YmUgdGhlIExpbnV4LXZpc2libGUgc2lkZSBvZiBhCnBlcmlwaGVyYWwgZmlyZXdhbGwsIHRoaXMg
YmluZGluZyBpcyBjb25zdW1lZCBieSB0aGUgdHJ1c3RlZCBhZ2VudAooaG9sZGluZyB0aGUgdHJ1
c3RlZCBXSUQpIOKAlCBlLmcuLCBNLW1vZGUgZmlybXdhcmUgc3VjaCBhcyBPcGVuU0JJLCBhbmQK
cG9zc2libHkgb3RoZXIgRFQtYmFzZWQgdHJ1c3RlZCBTLW1vZGUgT1NlcyDigJQgdG8gY29uZmln
dXJlIHN0YXRpYwpib290LXRpbWUgaGFyZHdhcmUgcGFydGl0aW9uaW5nIG9uIFdvcmxkcy1jYXBh
YmxlIHBsYXRmb3Jtcy4gSGF2aW5nIHRoZQpwYXJ0aXRpb24gc2NoZW1hIGhlcmUgYWxsb3dzIHRo
ZSBjb21wbGV0ZSBwbGF0Zm9ybSBEVCB0byBiZSB2YWxpZGF0ZWQKd2l0aCBkdC1zY2hlbWEgaW4g
b25lIHBsYWNlLgoKPiBJbmRleGluZyBzaWZpdmUsc2xvdC1wZXJtaXNzaW9ucyBkaXJlY3RseSBi
eSBudW1lcmljIFdJRCBhbHNvIGZyZWV6ZXMgYQo+IFdJRC1iYXNlZCBEVCBBQkkgYmVmb3JlIGFu
eSBSSVNDLVYgV29ybGRzIG9yIFdJRCBiaW5kaW5ncyBleGlzdCB1bmRlcgo+IERvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9yaXNjdi8sIHJpc2tpbmcgYW4gaW5jb21wYXRpYmxlIEFC
SQo+IG9uY2UgdGhvc2UgYmluZGluZ3MgYXJlIGRlZmluZWQuCgpXb3JsZCBJRHMgMC4uMzEgYXJl
IHRoZSA1LWJpdCBudW1lcmljIElEcyBjYXJyaWVkIG9uIHRoZSBpbnRlcmNvbm5lY3QgYW5kCm1h
dGNoZWQgZGlyZWN0bHkgYnkgU2lGaXZlIHdnQ2hlY2tlciB2MiBoYXJkd2FyZS4gUmVmZXJlbmNp
bmcgdGhvc2UKbnVtZXJpYyBXSURzIGluIHNpZml2ZSxyZWFkLXdvcmxkcyBhbmQgc2lmaXZlLHdy
aXRlLXdvcmxkcyByZWZsZWN0cyB0aGUKd2dDaGVja2VyIGhhcmR3YXJlIGludGVyZmFjZSBpdHNl
bGYgYW5kIGRvZXMgbm90IGRlcGVuZCBvbiBob3cgZnV0dXJlClJJU0MtViBJU0EgRFQgYmluZGlu
Z3MgcmVwcmVzZW50IFdvcmxkcyBleHRlbnNpb25zIG9uIENQVSBub2Rlcy4KCkZvciB0aGUgcHJl
dmlldywgdGhlIG5leHQgdmVyc2lvbiBvZiB3Z0NoZWNrZXIgbm9kZSB3aWxsIGJlOgoKICBzZXJp
YWxAYzAwMDAgewogICAgICBjb21wYXRpYmxlID0gIm5zMTY1NTBhIjsKICAgICAgcmVnID0gPDB4
YzAwMDAgMHgxMDAwPjsKICAgICAgaW50ZXJydXB0cyA9IDwxMCA0PjsKICAgICAgYWNjZXNzLWNv
bnRyb2xsZXJzID0gPCZ3Z2NoZWNrZXIwPjsKICB9OwoKICB3Z2NoZWNrZXIwOiBhY2Nlc3MtY29u
dHJvbGxlckBjMTAwMCB7CiAgICAgIGNvbXBhdGlibGUgPSAicWVtdSx3Z2NoZWNrZXIyIiwgInNp
Zml2ZSx3Z2NoZWNrZXIyIjsKICAgICAgcmVnID0gPDB4YzEwMDAgMHgxMDAwPjsKICAgICAgI2Fj
Y2Vzcy1jb250cm9sbGVyLWNlbGxzID0gPDA+OwogICAgICBpbnRlcnJ1cHRzID0gPDgwIDQ+Owog
ICAgICBzaWZpdmUsYnVzLWVycm9yLW9uID0gInJlYWQiLCAid3JpdGUiOwogICAgICBzaWZpdmUs
aW50ZXJydXB0LW9uID0gInJlYWQiLCAid3JpdGUiOwogICAgICBzaWZpdmUsbG9jazsKCiAgICAg
IHBhcnRpdGlvbi11YXJ0IHsKICAgICAgICAgIHNpZml2ZSx3Zy1yZWdpb24gPSA8MHgwIDB4MDAw
YzAwMDAgMHgwIDB4MDAwMDEwMDA+OwogICAgICAgICAgc2lmaXZlLHJlYWQtd29ybGRzID0gPDAg
Mz47CiAgICAgICAgICBzaWZpdmUsd3JpdGUtd29ybGRzID0gPDAgMz47CiAgICAgICAgICBzaWZp
dmUsYnVzLWVycm9yLW9uID0gInJlYWQiLCAid3JpdGUiOwogICAgICAgICAgc2lmaXZlLGludGVy
cnVwdC1vbiA9ICJyZWFkIiwgIndyaXRlIjsKICAgICAgICAgIHNpZml2ZSxsb2NrOwogICAgICB9
OwogIH07CgpUaGFua3MsClBldGVyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXJpc2N2Cg==
