Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55201606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 13:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hLJ1f1Ll;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K7n6G+Dg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f3YiRxJR9pr4RgETWZC76cvofnYpdIEgiO06RrEMMuo=; b=hLJ1f1Llav538AozwK6lebbPG+
	AcvDmlfth/G78KYhOd6krugkFACYZT/x/QCtd6YNqi4RSrViHSJq/8hiGALbeYGwqnIq0VDDXGgSp
	ollOR0ikmMrKo+O9cWHd3hV1z9l3BhaNnVVhLCvoGXPW/hu3DrWDc0O467JTxC+xoEn8D+nXq90fO
	CpKFdJ6kDlVrTkr5jVMbDSvFuhWnrhljaBXsDMRY/dVQO09opjHIUnZKRHxtKV0onSS/iUGSE6CfZ
	fxu2Aw+Den1p+7oGqUDimpEJ2rnc6A0YoyR2fqhOFvg5rMO8t2I6DOs+7MUVHslsq6v1ck2a94+RA
	wJgRR7jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeeO-0000000FLln-3bmO;
	Thu, 10 Dec 2026 13:57:36 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeeL-0000000FLlS-472R
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 13:57:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796911052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=K7n6G+Dgixjps3C07bgRLRjaqTrPtux9sbRCkwdOUrSnI2dlokKBbEfHJzsC3wM7ETrYqO
	CU/wKGC3UEEYLHq99pNKzHgxQQRTqwnz0qLk5za3AVP3mtRIU4Zl6vyqABvKVBcCuAZPWQ
	IE00BOphYenruz0QBrwGuqAXF9+0keg=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-455-sKHoVn3-OzKO4_r7F7SFzQ-1; Thu, 10 Dec 2026 13:57:31 +0000
X-MC-Unique: sKHoVn3-OzKO4_r7F7SFzQ-1
X-Mimecast-MFC-AGG-ID: sKHoVn3-OzKO4_r7F7SFzQ_1796911050
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so1490587f8f.0
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 05:57:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911050; x=1797515850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
        b=lEOpurO4VfIgGUvRtH56EISufyKX3OSlebvnToYfxuRHDxgbA6se5IxO7sPrBPx6EM
         y+/hCCDogmXZ2wisXUiwthgh38Ukb8bs6hhI4q0GBFl1QDUWwWzpejZk0qFe8awp36jA
         /+yEzsRi1NbZe1DNDQrLAYAqCZuiB2hys/VbWKkeg+TaTfHOm9D1zl2VQ+SdD9C0aa94
         kt0JZI0SSEKRC3jareI2e346Z8xgEfUFmMo6F2/aBaE0l4904ufEWMSxcrqJmQI70Rj6
         y1SWK0ZlEYuUXjZPe4g38Xs/0jBzWvLD6DaZxZ5D0o+QTlq8XlNovZPV7rkDf0k7+jY9
         eUJw==
X-Forwarded-Encrypted: i=1; AL+hErEfnyRRucgXLVUL4ck9ucLrUAa+q3NJwk7y84JNVgJocZyufOkswtvNo1x1NSr1/LJPBxGeD2Wjze07Sw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFG0GzuG3/fYzgzHwApuMizHU1Bwj2ypDI+jo7fPZEUAmY+Yz2J
	rWbMOnBbk27ySRzYd1zlun7ryUGhGMdY+htYrVE31kF9l4RVSPAjbfY1cK9sqRvdCppYckcxFRe
	FVKMI6ObBNZesK4iHeTPM3m/GAPg0rYCAJiP+tAMXyZe13z+EivUOxKaufWtO0ugeDlsQ6w==
X-Gm-Gg: AZFdTZcBVCP8df/QwsyBCiE4vP3KPDuTwZY0j10p374NEqzTOVaDnk6oCNdYK1rSlQa
	fWMf76MSw+J0oDJFPA/fpanZ5WpIejjGpGglp3PBaErZAc6zeWAI5SsrkbPKtOxeFGwQmCrZwJC
	7avWuRiCS+xYlFt1I3qYBtsArCi7zfsehAoLOvOa+gjYbuWCxtXsKPIRZWQjzWhNhMNcruTrwXn
	Nq6bP7/VfXZE0aeFVGIOyHaiTYVfxtEl3uH45oi25W1JwjqASgdtYPy7pmFBjapeDaTAT21iDgs
	o7S6gO8JF/4IeuYcwn2GCKqF2Y54P0rwAz6FzdEFUXb20ornDKbwy290ekM7rLyyCRetErW5ubM
	lG6vBiPU9Am9rRpul04MTti6WB4k0qX10NIL+jqBaIXc5U8QRDbVHcjuus0VUKsD+yBZTcXY/sn
	z7ljppPaDZolbBre/MoYPxbYYAXbm5q+Y2IUgvwTwLqB25cbn60/TSJsKWhGH7BJRqv4ktgI7zN
	iGzOrT7KG/IS2tbObxnlNcogEFuiSNa25Y+SHepbkb2KdPeq/0bQTw=
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199939f8f.54.1796911050198;
        Thu, 10 Dec 2026 05:57:30 -0800 (PST)
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199907f8f.54.1796911049786;
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm12917322f8f.48.2026.12.10.05.57.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Message-ID: <8bba5fc6-3f69-4a31-9cf5-b08ec9bdd35c@redhat.com>
Date: Thu, 10 Dec 2026 14:57:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature
 trim cells
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-4-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-4-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oPfEVdcShL6vUIdoFEw4oQpADYuraGkEPLwe7vNJhuk_1796911050
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_055734_207560_2C5F1892 
X-CRM114-Status: UNSURE (   5.45  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/11/26 15:42, Jiayu Du wrote:
> Add the K3 eFuse controller and NVMEM cells for the temperature
> calibration data in bank 0 and bank 7.
Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
