Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FF0606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 10:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FKTqbLl5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OkEVOqZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/XDPPjFn7qcAmwdQUYdvTVaI7rIIneT9WjYiyLXQh50=; b=FKTqbLl5ZJtjfkeY/ybr90sjui
	qDvgskwEdZsuczUhiKncvaCZKcbYnceJeRcQbX2FWsnytAJUm0FRMvA2ey0pruXKI0i3cka3chZaq
	cs3sDxnPYW1hMxOM/g2lJrhxo66R1+/t7iHt9bdpWTvki7j4K88rKE1BEXA1DDBrOnlyl+hRO3Iut
	14kYJhvHeum2yQkKWkfkbKBPRUnHvuletwlCa7mzG8QqT+AJinOxXMrgTMaFN40ECuHbJhkEf66hq
	we4rL9pSrDB/+7eDx7Dxi257XCNb33u1dZyl3uVoAcP5d2Bd42WD296ehaO9xIBZz3AuHMMmSkkRJ
	32HNbUKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqUx-00000005O60-0ZL9;
	Wed, 30 Dec 2026 10:01:35 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqUt-00000005O3Y-23DH
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 10:01:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798624888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=OkEVOqZ3beIUaBuFcaLnYixvcIz3dBIYi63xLptjtd3lKcE3I5d53W9WhoQDKjAJYs0OcW
	IE2xkwB3s0n43KtpjWq9sCKCoLsUQ1a6dh+4xn2TMudbOeLO3ngOD4K9FxhYyJ1nVGCFR3
	PocRxIivPo7Rq7lUZ3pUamIe0B/gVpI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-246-LgaxvabbMAyObsyAa6ltFw-1; Wed, 30 Dec 2026 10:01:26 +0000
X-MC-Unique: LgaxvabbMAyObsyAa6ltFw-1
X-Mimecast-MFC-AGG-ID: LgaxvabbMAyObsyAa6ltFw_1798624885
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdb698fa3dso52158015e9.3
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 02:01:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624884; x=1799229684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=fLlV7altUKE1zSR/+viPxxz7fpZRFmlf2rvYOTmQNWbvmRuubksLSib07UWzo1bjem
         ItGvi0DfEuO2480GpuppTer05llhVZzsBIAAbxbqaSCXxUO4aEKQrIfYEhkhtlAamm6J
         Vg8qd3hSmzfxL4Qx+U/cvbtKdKHMC+DfNdyKTSCKxVEM+b65s4XY3MAMxNPpnlUWhOQ4
         uu200sj5EM1FG2SbzXi7X6990uwbVjKVaInParBfQJjnmpn4wJSpLgZIIzcq8AXA8rrK
         DABIhSiYzIUX1FR0l0hSbns66YvR2GAxhrg9EDq/ZFMbaM7pvlydb8HTx/VQk6o4wfuv
         hrbw==
X-Forwarded-Encrypted: i=1; AL+hErEdy1OjUuZI30sUlHfu9pjpE6LsuaGwAGELG3lVTob6x/zLKQeknvleJRTWYHB3sMF1kNW0PkV2swUj6g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGUU4IJYwy4z0E/uRqU5cOMhYS5hyXfsnghCR4ye+w/geCS/nwO
	MY4JO8mHW00O8JAkIXNn5HsbggcHuqIfepBNhXA8YD18B/RRtFBkN2vr4NwD6SAXss3Jnbwd0yy
	o7Fv21pP2mZQNZtENsPaavkGrPx0C/I9xuFlmC0SFlNssG3UfvCGMdil9vPJGaKpKkvbs8w==
X-Gm-Gg: AZFdTZfrbdGSnRUw+kAAm4VLcZrGudhpNUekcsZkkehacxocAQttLvmgUZihOdeeu1D
	0bR2HyPFioLSeDNzt8Q88QCjfS55tSKFGlBgwAV4PEt0sbgrIoC1CD7W6dDXOM9V3oE1bH7B7fy
	wd3OJFf+btBUWt1pAUOyGUkmScwXIYxin+dJDSTICgO8GE59tEq2wWNWb4FlWS4hWi50Nv2cvl4
	R+gEyNj1LEqyNSzR7Lwzndx2v4SHBgZJENU/DAzeuDzr9/2jFmGS2KUs3c9g5Cemv+PkGNVKn9F
	kbI93xzN2wdU1DoQ9Jz2MaqqjAYxgTBYtrs4muFyVgYI6iFNMMKj84ZfDM+l7JFmrSiV2mbR035
	OOlujeKViF7VF1avly5NsK6SPioWWZ+uFZJiXSoJHRWNCqqOR5Od+xRldlMT4ysNR0mGGTtLsiy
	B7VzpXkBDkekv1sm2lTCVj23Z+JZ9Wlw9eE0lq5GjgeJwevriDA63RVy+kbGAmYW7DkauSaXq4p
	Ao8dg0OHOK4gb8sdtLtU4pPg7chisQ4lC4ipAbnDaVuCQPSA8+GwsAZa1iXB9t5QA==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405100255e9.4.1798624884546;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405099805e9.4.1798624884153;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm618246305e9.2.2026.12.30.02.01.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:01:23 -0800 (PST)
Message-ID: <096bc191-dbab-4085-93bd-80d9229db336@redhat.com>
Date: Wed, 30 Dec 2026 11:01:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Inochi Amaoto <inochiama@gmail.com>, Junzhong Pan
 <junzhong.pan@spacemit.com>, Chunyan Zhang
 <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
 <20261229-curvy-fervent-quail-bded4a@quoll>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261229-curvy-fervent-quail-bded4a@quoll>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: scMGUBZrLEaQJ0Y-naocY4agNmbtc5B_80Pc_t7etOs_1798624885
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_020131_588488_D0F17C0D 
X-CRM114-Status: UNSURE (   8.20  )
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 10:19, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    maxItems: 1
> 
> You cannot redefine core properties.
> 
>> +  pinctrl-0: true
>> +
>> +  pinctrl-names: true
> 
> Drop both, why do you need them here?

Ack, both points are addressed in my tree. I'll send v2 in the first
week of January.

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
