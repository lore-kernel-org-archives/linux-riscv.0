Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8115606A32C
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLEERLDI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDs9gDWo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZGNLnSfcWZvJrWXebPCorSz9jwQLfVUBndtixLsucCY=; b=HLEERLDIAeLXuoGqHM+YCn54PE
	FCYVi1320CHj7CfKvcvGQ0CNunXow9L2JCfDieimUH+WYlx2UZwlW3BoVDXMHjkSxK2q3iFkZ+1Vr
	Hztlv9y2vDeA1+DhWWXFxJnGt1V8UDoflC2Z62vxGNyScZwATBYKV3tvbQjpWHBfWThtGV3k/wyqf
	9V7olaJKgps+0GlKfsgb/DwTzef3p9zLZf6V01HUpCQK7pCBoEQbtWApdXquU2Z1+yFExTazH79+A
	IfjXecwVxF5ETQhMb/+5EhHjCN73T4Ub4KD9X9LEqNdwxucxm4fFvx9OSyKlpzky9GaANd2K0ynMY
	lUXag4Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlGt-0000000D8ZX-1wBL;
	Wed, 16 Dec 2026 09:26:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlGs-0000000D8ZD-1mD2
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 09:26:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 316B64487B
	for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155611F01565
	for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413162;
	bh=9vL2JUyBBLPlq6NBl2rWF6QfljiIdDRTrwLssKseeFA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IDs9gDWomcNaZR3N8gCGs+HCRJ5h1k392E2+uFvRHlbfM8wS9K8EH+Kfscqz64pB1
	 N7rWqTmrWch37pbfVo6z9+hpNvE82FnBZ5n4Wwzi0YrOSbfwis89AEaRQtGpj2Ks0M
	 qz+nXFAe/iJuYM1lr8qKilMyHoAFLxto5xl/jSPeFyniVpKJqAkwE1P5P7eoY1xYg0
	 Dvsc4aW5QFruGBZCw+wECaB6nbws5t3E1IH5B6QoY7r7cZL5DpgRPm0W6fNxceE3/r
	 5rDDZFK6I0MEyqDbK3QRc1E6sErdFa/P3KZYDFW+1pV3cyVHsIbFmqSr+ANyOrBIPV
	 E/gzbY7kU1s3A==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso17496831fa.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 01:26:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETXFGWTlrgeMy+QB2kf3YuZkpYqtqOj27nxJKsNnNVnuG5Y2zdVSnKTnyXbRcCeJjtcI+cNNh2zTkJoA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgqSjeUy5AzQUrFI+TyviBBAFRKh6wYp0sPQ6Z5mQ+VazQhJfz
	WUdh2r9q0LKy0VNN1If2h/n1E7hueK9frQjyR1LPziZJC9FX+2sfdFyAtLoVWv04QqIiJPMhkgw
	fh9drCYOUNHmspOxiY/WhWdd4SYNwE5w=
X-Received: by 2002:a05:6512:4012:b0:5c5:4fe7:f474 with SMTP id
 2adb3069b0e04-5c54ff73852mr311621e87.26.1797413160859; Wed, 16 Dec 2026
 01:26:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215163318.2861664-4-conor@kernel.org>
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:25:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=c999Cfb06FwXLZaq80e809JyrpTHO4J0niAoxRFRdhA@mail.gmail.com>
X-Gm-Features: Aa3M54razXj_3JeM73YNwMOI2y4_pRCPL9VxjoybFwPwkY3CcpmdyZivoqj_xYk
Message-ID: <CAD++jL=c999Cfb06FwXLZaq80e809JyrpTHO4J0niAoxRFRdhA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: mpfs-mssio follow ups
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgNTozM+KAr1BNIENvbm9yIERvb2xleSA8Y29ub3JAa2Vy
bmVsLm9yZz4gd3JvdGU6Cgo+IFNvbWUgc3R1ZmYgcG9pbnRlZCBvdXQgYnkgU2FzaGlrbyBvbiBt
eSByZWNlbnQgZml4ZXMgd2Fzbid0IHdvcnRoCj4gZGVhbGluZyB3aXRoIChJTU8pIGJ1dCB0aGVz
ZSB0d28gYXJlLgoKUGF0Y2hlcyBhcHBsaWVkLCB0aGFua3MgQ29ub3IhCgpZb3VycywKTGludXMg
V2FsbGVpagoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
bGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
