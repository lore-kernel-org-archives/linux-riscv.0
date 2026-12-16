Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643D6606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OPjk/vJO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=kZd0AFTZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uKGrIA8Zc24568+1OdfDG9eUwhdY6Di5ukMgkakHCic=; b=OPjk/vJOA2tOR0f4+Iw4CyVYEU
	XcCSBRg9qWRVsUfhQBOSYH9R26BYfuM/UsvC5MNbkKCz9zLZfngHxGAcv7xMjOxB1Jx/la63B/7/G
	+UToDUzTkT43f44OE84I07r1dODFqcKX1VvVArgv+5/y25D5cEQKvYb5gI5HgLK3IePJGjGoeor9L
	2pu69oathG+PIjs9qE0KfgoqGGV2ghKElz3FpLXkpqgmYLT8wsxSm7+apM2F3aSJC7bv1zEnuzsDO
	lNkuNVnMTfk1iieci/A5XeJ9crK1fIdnjYLMN/3h1TnyKPjCDIrKTVvIZdhR2G9zKXg4qBvozQRDO
	7F4C4Tyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhX1-0000000CTh8-1eRL;
	Wed, 16 Dec 2026 05:26:27 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhWz-0000000CTgJ-049B
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:26:26 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1398762a91.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797398784; x=1798003584; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
        b=kZd0AFTZ2zvV7YPiwlu87btPuo7lAk6qZLwcOwTlalcTK1bAFmDnQYw73Q+a8psNuH
         NW+sZ1PEpwULMpnkoXZP6PJWmaly8rThduPQecJRDromG/sM3KORkcnQsrzlEPu3on2Z
         Cs2G7O58N+ftREVj8Uc6dMCt/6r77Tk0jQcJE/EjfqXCfLM92i0O2X+2JkikJjnzKR8F
         LkDvoendSxbR4fZJTvJi5KfBwaWQQHBnHYxtuzl1nkWWpWi63cuKABuwrZxkL0nxolkc
         mf/l9xAFftbZ070lMgCcggwW4hRSbsdJeZIlgRKjgzCxL0nKJZWOENGPgpvd1FB+r7WK
         Cmyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398784; x=1798003584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
        b=rGtIi8rRdrXsp/QhkwqdS9JGwlsu3yWI+OzsPIHDphqNpzbg9kLLlp5gye++a875mU
         AWr6LYs0/WDYClAE/b/d/I7cxQ/ZxrrhnwJsY6YpxSmh7qFQyfkw4guZ79x3gGSSqWO6
         u1cUuTc9eRhwPAgJ29Itv+gJJeWya/mrEWoopSPUF9f2A4extF17tgkKCgBEMOLiXKRR
         ScfzAZO/IQTEllk1zuzv/ydoILOL+J/jo3DY+kI30euwrlcuKBAmalKcyFFpnayUru06
         AafSoh/ftuPC5m8/NUD5qAtNnpHuCiWaYsyTOowTkxOb5CWCN2t+wQQjHb9BQNlXoK5Z
         LIbg==
X-Forwarded-Encrypted: i=1; AL+hErHkg5LOCd0MnfCKkyeBc5VaBe1nW4PJ8aIXrN6t9cldrGU9PgHhiOzbh6thdBMjhl9+eHiWMMPcpkL17w==@lists.infradead.org
X-Gm-Message-State: AB4q+uG8XfSNHNWmEvd/ivfhGjQMQHXMv+U4IOj6IMcgMSDAoMew3Qpy
	Yeui/hPWP/WaNe7QGz8NIfFNf0wtfTrEdAQttyICkeK9QfchKNKXrknIEogYxkbJga0=
X-Gm-Gg: AZFdTZcnjEfhLEaDVUOSPSZoMB4xtF6XkAST+Zk/LWtYVcNKQYvQU6h99B4SkaGoAGV
	zZK6oUJ4nJ40L+MFsvLR4n3xHiyGnpjv4a9a3+FA2Aq0A/jonsrutrSjSo0pq86J25UyUqOYfZ/
	vA+3N/gJzUv6gAfxbl+jc535OPkANMzmL2d5hvg38AKqmuK5DHthc/C0tIRzsIRvxf/tvn/fTKA
	OeCDzkaxGM0ndbHNYvEW2YU7xMQcejezJLZMfKt7ramOhThadWkgdx3tFE/5F9tNGJk5MzkMbWj
	qM3S28RPti6uAz1+SsT3zCMB4HNhIvcbu6ybttFqNRvgDJ+m3pcCCkjs79HXPnmjD2tptRXUDqO
	cWnm6VQZuZt3Y6S6NbBrAY/qrArv6qV+4FJBrzK6shpyor1qzFMG0hXMxqQTk0OokCz/m9g2GcN
	14Hgi2Q4M8aOfjpnCgJsZP+DpVXR85AkPqg7y+SWbbapplSOxJgw9OYSBMir4Ut9yhDpbf3CVjd
	4qyVHfBmWI98L95DI+4pGUdUZeZW/bDMVqP/J2Ae4GyfflxVr7G4cyBlVew4mv9ZBw8D0iZvJns
	wo0YtwLJCf1kQneYrgv41dsvi7DBAXBJhf2WPQBHDW9IykWJIVlanUxmcwJqezPK6ltB
X-Received: by 2002:a17:90b:1350:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b94c94c14fmr568556a91.0.1797398783912;
        Tue, 15 Dec 2026 21:26:23 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.190])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm7747705a91.13.2026.12.15.21.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:23 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:15 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linmin@eswincomputing.com,
	vincent.chen@sifive.com, luyulin@eswincomputing.com,
	pritesh.patel@einfochips.com, ganboing@gmail.com,
	dongxuyang@eswincomputing.com, pinkesh.vaghela@einfochips.com,
	nick.hu@sifive.com, eric.lin@sifive.com,
	huangyifeng@eswincomputing.com, darshan.prajapati@einfochips.com
Subject: Re: [PATCH 01/10] dt-bindings: riscv: Add SiFive pre-ratified trace
 components
Message-ID: <ayIg9_pWkuGSOi_E@lliang-1876.localdomain>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
 <20261207-hardened-crane-6b0c585493e4@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207-hardened-crane-6b0c585493e4@spud>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212625_057719_D4FA829B 
X-CRM114-Status: GOOD (  28.55  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:45:52PM +0000, Conor Dooley wrote:
> On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> > On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > > From: Eric Lin <eric.lin@sifive.com>
> > > 
> > > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > > trace components. These implement version 0.x of the RISC-V trace
> > > specification and do not support the generic riscv,trace-component
> > > fallback.
> > > 
> > > A pre-ratified component with an embedded RAM sink can use a reserved
> > > memory region for its trace buffer, as the sink registers restrict the
> > > buffer to a single 4GB window. Add an optional memory-region property
> > > for this.
> > > 
> > > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > > ---
> > >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
> > >  1 file changed, 89 insertions(+), 7 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > index bb519bc4a163..10660b8ce071 100644
> > > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > @@ -16,16 +16,23 @@ description:
> > >    The RISC-V trace components have implementation specific directed acyclic
> > >    graph style interdependency where output of one component serves as input
> > >    to another component and certain components (such as funnel) can take inputs
> > > -  from multiple components. The type and version of a RISC-V trace component
> > > -  can be discovered from it's IMPL memory mapped register hence component
> > > -  specific compatible strings are not needed.
> > > +  from multiple components. While the type and version of a RISC-V trace component
> > > +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> > > +  are used for pre-ratified trace components.
> 
> I don't love this rewording, it now reads like specific compatibles are
> not needed at all for spec compliant devices. The old wording mentions
> that component specific compatibles are not required, but device
> specific ones still are, hence the qemu compatible rather than
> "riscv,trace-component" in isolation. The new wording sounds like
> specific compatibles of any kind are required only for pre-ratified
> components. I think the SiFive stuff should come as an additional
> sentence here, rather than rewording of anything related to the ratified
> stuff.

Hi Conor,

Thanks for the review! I understand what you mean.
I will fix the wording in the next revision.

Best regards,
Leo

> Cheers,
> Conor.
> 
> > >  
> > >  properties:
> > >    compatible:
> > > -    items:
> > > -      - enum:
> > > -          - qemu,trace-component
> > > -      - const: riscv,trace-component
> > > +    oneOf:
> > > +      - items:
> > > +          - enum:
> > > +              - qemu,trace-component
> > > +          - const: riscv,trace-component
> > > +      - items:
> > > +          - const: sifive,trace-encoder0
> > > +        description: SiFive Pre-ratified Encoder Trace Component
> > > +      - items:
> > > +          - const: sifive,trace-funnel0
> > > +        description: SiFive Pre-ratified Funnel Trace Component



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
