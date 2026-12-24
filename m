Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3062606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u36ay9Y4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVW7+VE9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iiXXq33BrCU8QH/aew5Q8rCqa8vHYVXUFKHq6XQVrnA=; b=u36ay9Y47HG7MtprWDShUjGeuF
	LjXVon5YlU4tmdwGpJ54QU9aU2WGzOZzxdY9kD3FOa0px83jokktvwVkCVFZjPHj89/RCwkMFUGzZ
	7eO8uU34MUoT/xwW3hlclGOjSKHTKYPcZuDGvqDxTnAuCLe/3BeTF3KN3E1Qg1hzcdiCzpieNoWDN
	rDH4osm3WJIXm1Sk5PNo1t0QR1w7YADqggJvhdiPq8UTXYhNuxikr9PoeQjhtfvNXRDTtH5cb847T
	/Uxs4iBd7b7FZXaee57INGaI2TSJZ4ExEtMLN1tCU5MlM60/jh3dsAw3sjNQY5jZenhZrDXOvA5I/
	7t0b7IsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg0z-0000000EtH1-1j0T;
	Thu, 24 Dec 2026 10:25:42 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg0w-0000000EtGJ-40ag
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:25:40 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f59f770a06so15962285ad.1
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107938; x=1798712738; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=XVW7+VE9ZAb34DIIXVn/O4yJt7DLp7HdyEi5aTRsqoSE1grcObTvAIzE6cAszcvtmI
         E+x2geGQjL7k/lR7kHVdjoVSisSlr4SPFDtGmXWkQD4p9eOkZz045MqsxXFd7ZSft3Lp
         nunTcfiE1vqKXYPTQwayyuRu5MwbjX2eyTDfKiOUUvg8KsV6q5Ep1sfiFcRWlU9/nRJ2
         peQnHPjhyvvVDhi9z47Qe5rubUGluuG7r01YmYYrE+Q0zUPFVIINKf8v8gIeh/E7Nn1+
         ChvoacQKbo4NT/iUhqc7irCFqM2qMmjAqSZAXs6XfdyVjzI+mO7tbVSprFYTKSW9PbVm
         zWaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107938; x=1798712738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=G8GlubwNYKuxX3AVXtUTT6ZIB7+tVKCgb5GUaV591yqyyxWzdW9yJ3NOGDHn4aygu8
         uTeQr5BrJY7IZYVaMgTkzfQr2zAYXft2AMGlNR3u1uoUVTvZoQyFLxk9MUp+1a/G4JJY
         jBVhwFi20JpGy1w/xxTukQB3V2PemCcL7rxPRRAUmWehj3Ncfwb+p3EU/Jwyav350O1i
         T7E5rdmez/ntEhMwYUqIzlUEsXIeux43gWoIClZkyZweFycIrVnck2O4VfyDeFAL8tcX
         5c8eEi+CHHMsnKGP1KhdXlpBgqepdS05e1Jw6e+3JuVBsLdayPM5r7+vVF87Io2cC3aR
         Acsg==
X-Forwarded-Encrypted: i=1; AL+hErGevkFPGKwemCr33mIZo/NQOPiuDbT611jrUOhCoYu4VenhqK3mwOXcfIl3119jGtdiEFThpCiXahsooA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEPX6ARdgWNK1hIjec/YsH8u/s4MHxd686kmWeLuOqk1Nn3RH3J
	5Ag7yIFNrrKCiwq+7XRqjymlciCe7mZ6FWCxVzbwaHfRzR0HGX/OGmtV
X-Gm-Gg: AZFdTZf0QKPdXm6G7p99ELs6LEu0VQwodbpPpZ18FsD/HF95+RJ6cMJ7gI0dsDzby3M
	Nvm+IN+2EaQr/Pf54r3SxlvYDQihGKR/FPZgdfugKUPItFVqLQb95BYDfvdDF5f1hkT2spigIWJ
	5Q42EDrIe4OX7MX26uAG2efVPveJJ8jJ0Q1+8FyOCia/j1FOiZnvsMCnSrhtnyZAPm3Cp32jRt7
	Q9UXOncQfjEPaV20ZBNbCE84KbyZYOBVnLo7AovH9853GhwC9CVy7/Rq8FxU0lLYq5fd4pD4xOO
	qFRF4T6D4bPi6Tw+n+ILUKuhFcqeguvFe3oM4Zz+DErqR4QIVXGxtFJC+BrC1fVT2wOre9KwB/i
	c6EEsvCsGRu5SSuDJ1u8Z/XoF6qsBL/KLWd6Oesg7xGpQD5H0QyymiEGHgRtg6vv4FHzdYRN8Hv
	+zfhyx27v5wlI1qW64oNRrGWcQJmqttZ9C9+MqmJ0i3aFF6Wr2IPi+vfftHweXxfQ0phvy43QWn
	Pp1F838ehfb4rfEvvzDbyp9fmHf4zL8Rcz/7Y4J/ACoSTPnTsofTbqefi09AH58gPcHNZawlKvj
	uYWHpeFdToHDTXx2z4jNwn+qIrXLDkMrBa3E6uFL0yqEj3cWGv622Z36WIOF3FJLam5bQ3hlvjf
	6adM=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr64413175ad.14.1798107937280;
        Thu, 24 Dec 2026 02:25:37 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm113540055ad.52.2026.12.24.02.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:25:36 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Date: Thu, 24 Dec 2026 18:25:30 +0800
Message-ID: <20261224102531.2999727-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_022539_002041_1DF79BF8 
X-CRM114-Status: GOOD (  15.62  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> > Allow each SG2042 PCIe host controller to specify its local NUMA node.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> > --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > @@ -34,6 +34,10 @@ properties:
> >  
> >    msi-parent: true
> >  
> > +  numa-node-id:
> 
> : true
> 
> You do not need to redefine standard properties.

It seems this was previously described in numa.txt,
but that file appears to be completely gone now.

However, of_numa.c still uses these attributes.

$ rg numa-node-id | grep -v dts
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:    * "numa-node-id" property
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",

$ rg numa-node-id | grep binding

Nothing

Thanks,
Han

> 
> Best regards,
> Krzysztof
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
