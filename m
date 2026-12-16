Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE328606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TD7SNw6u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=EiYoHGVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mcRRGZR1R2/wx/bZyhj0bg/f7dJND0KPoAdr+DtHVqA=; b=TD7SNw6u3Pr9RJXR5ZXilKeI/e
	mqJPgeamex0fKFSluQfwOchzbhVrObFnK11GZiCAoKHl65EYx3MdhV7+StqIQcXtWRFLukEuUQu73
	p4dhI2VHuJwuDznCjEFmPzi3HA1jCGRMxL5+YsJal2TBtN9Y9ELEnN1NRzt/ZxQRIGaiAUNZ/VZOo
	RjUvccFthdiGuY+ZfHV7MUSiCw8PpD2IoE5FBONaVNoniaeQ5e1H96cpw2HbfRc/+LDMmzBRUmpFT
	OoLDNsDGyIBFQUsBDS2++XVFbP8F1UD0A20DgQd2xZrdARxJcQKfjkdngZOUct4HsYMi569+yUCAv
	bxEU3cng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhUi-0000000CT5G-1vj4;
	Wed, 16 Dec 2026 05:24:04 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhUg-0000000CT4n-1eIK
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:24:03 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cded3aee68bso787739a12.0
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797398641; x=1798003441; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=86Z5dz1AVyENQtu6hrjyexpLLkwoUwkzJCtK7kV1NIU=;
        b=EiYoHGVlC0c08kTZF7Kazz8wUy8l2QMlzXAsvXsDnhZq3JAlVPINg5qfhE9vepnDXq
         7Z3kmujaCDzYH1kVnHUsFFtoTRdqjn/3dbnYLeRTFCxtMF/S/8fH2+F1FLosYuzFJGwJ
         B5wKeMhc/5cEqOnaFRnV/9w7K9a05gCd5lZVLstV0lid8HUnW4pJsjUyRLOITtxC4KLn
         itk41yQM6sMSMtFPHNch7P94jIEFW2j8LZ8Eglkw8aGsW3yayO4IE5ACbgxit/Z4MMKd
         sDjTUtpRdu7hESSpPY5g38YMohR9pcULMCAcPpYTqgT8Jfioe55GzZmw8XD/Sb7UftDv
         rhZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398641; x=1798003441;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86Z5dz1AVyENQtu6hrjyexpLLkwoUwkzJCtK7kV1NIU=;
        b=a7QAbpca0eCjiCW0A9Wbkldtdgdp8g32I3JZmoV14nOmIMKLYvksy6yGWpIqfUjH6n
         kAn2kqY1Kpdj3jyoe413CfI9DZzA1XMVE2BJLr7bdwFUIRxSUded70UOf5UDpSKltl3x
         OtczwhuMsSeVoQVC1BbiUp53AKfX7oId4ExqSumGvoOP9Cg+fzkPJP8ObiIBXoKDfAbl
         m6guUOHyoy6lAtC7OIOZbXEhlxmr8/O0XUPEaWrAtENDW8xKz7D1X3rsQEDd1doSKzVj
         9K3VMwgTcaJiTKExzMAL+gGtoWu7gY1D24vnVi+94CwCLCsTyDLyHzvxe0gQ/twDaMUb
         s6lA==
X-Forwarded-Encrypted: i=1; AL+hErEJUWKy6m777rXDHDJoFEClfvRVAcUUB3Y7Lz1/eqWFuR/hnBY74BHjAsqt4hCb74MQx8nJR9hH3Vjusw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQ4u9HZqmMFdLPv46dWENdoine1sNhvxbz0v0PqY96ovbVNOU8
	9hA0GhdKIqGNygzVAr4HsnaSPcRUue3KtxVuMHaPVe17wRH/5xKP+bfx9hP30T3oUXQ=
X-Gm-Gg: AZFdTZfHcAK/v4WxarwQfEqjPHmGHtMZ//pBqIYOuj58PKz0MKEMym+IXvp5zQHgi8C
	O6PDQ9gRHOnlUW042cp/z3BVPnueuVOE9uBp+u7gArRW7xvMJSOyIZxDzVKMZFPg/FAlnL2dzBv
	y85DjQeiQ2m2LE2N1yVgO45xIdEnN2ESJQOMTPoFUiN/n1IOy9Zpg4XY0fWlQMvEGM3A4oNRloT
	S7wa49gpPpiBiyxc/CnwOcCQiQs9ZZ85apLB7sC7CTAsYFkukn9H95VyFx6eVFTsILfd0zCiSxv
	I2gDVBnCtnCMhhtUOCZG84oPUf7pBVI3Ah5PbDrgpoxie0LmImUzT6SOpB1li2gC/bcQuwWW2oN
	9ojgxJBIGiaWiSQnKGCnNlNwx7Yy2Fm13zCtIBjUgHsLU1uzT97Xmz6xbyLzawqsTu4cBs2yM+1
	dtnWIsqLQVUCiMD1yPLdhUNf73c0HutoiPuIcw8XcGr+kbwfJhbR4n5ZtquTQ+t/AfyduPY/1ok
	eLyTSrvxA2NTBDGRIBhBtoGzev7SevIUuxON3GjSmqFoHmaMURBezSDCImhdCY9AdZULqyWy3dI
	UgzXAXPuBkP2rTF4DRbBH1XHqrf/PtIi3/07PqTlxJ3WVzdQxpqlAn7tdnsFJKOzCvhLTk5awMz
	V5mND3AweLunBmA==
X-Received: by 2002:a17:90b:564c:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b94d0935c1mr549550a91.12.1797398641261;
        Tue, 15 Dec 2026 21:24:01 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.190])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94af106e7sm1023827a91.4.2026.12.15.21.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:24:00 -0800 (PST)
Date: Wed, 16 Dec 2026 13:23:53 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Rob Herring <robh@kernel.org>
Cc: Mayuresh Chitale <mchitale@gmail.com>, Anup Patel <anup@brainfault.org>,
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
Message-ID: <ayIgaWQ_9OCqpm9q@lliang-1876.localdomain>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207173107.GA1256361-robh@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212402_450425_6DAF3081 
X-CRM114-Status: GOOD (  33.70  )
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

Hi Rob,

Thanks for the review!

On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > From: Eric Lin <eric.lin@sifive.com>
> > 
> > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > trace components. These implement version 0.x of the RISC-V trace
> > specification and do not support the generic riscv,trace-component
> > fallback.
> > 
> > A pre-ratified component with an embedded RAM sink can use a reserved
> > memory region for its trace buffer, as the sink registers restrict the
> > buffer to a single 4GB window. Add an optional memory-region property
> > for this.
> > 
> > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > ---
> >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
> >  1 file changed, 89 insertions(+), 7 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > index bb519bc4a163..10660b8ce071 100644
> > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > @@ -16,16 +16,23 @@ description:
> >    The RISC-V trace components have implementation specific directed acyclic
> >    graph style interdependency where output of one component serves as input
> >    to another component and certain components (such as funnel) can take inputs
> > -  from multiple components. The type and version of a RISC-V trace component
> > -  can be discovered from it's IMPL memory mapped register hence component
> > -  specific compatible strings are not needed.
> > +  from multiple components. While the type and version of a RISC-V trace component
> > +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> > +  are used for pre-ratified trace components.
> >  
> >  properties:
> >    compatible:
> > -    items:
> > -      - enum:
> > -          - qemu,trace-component
> > -      - const: riscv,trace-component
> > +    oneOf:
> > +      - items:
> > +          - enum:
> > +              - qemu,trace-component
> > +          - const: riscv,trace-component
> > +      - items:
> > +          - const: sifive,trace-encoder0
> > +        description: SiFive Pre-ratified Encoder Trace Component
> > +      - items:
> > +          - const: sifive,trace-funnel0
> > +        description: SiFive Pre-ratified Funnel Trace Component
> >  
> >    reg:
> >      maxItems: 1
> > @@ -35,6 +42,16 @@ properties:
> >      description:
> >        phandle to the cpu to which the RISC-V trace component is bound.
> >  
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      phandle to a reserved memory region (shared-dma-pool) used for the
> > +      trace buffer of a pre-ratified trace component which has an embedded
> > +      RAM sink. The sink limit and write pointer registers of such a
> > +      component share their upper 32 bits with the sink base address
> > +      register, so the trace buffer must not cross a 4GB boundary. The
> > +      region must be aligned and sized accordingly.
> 
> Should this be restricted to only the sifive compatibles?

Ah yes! will fix!

> 
> > +
> >    in-ports:
> >      $ref: /schemas/graph.yaml#/properties/ports
> >      patternProperties:
> > @@ -117,4 +134,69 @@ examples:
> >        };
> >      };
> 
> Looks like existing examples used 2 spaces and then you used 4. Be 
> consistent.

Roger! thanks for the catch!

> >  
> > +  - |
> > +    // Example 2: SiFive trace encoder and funnel connection
> > +    reserved-memory {
> > +        #address-cells = <1>;
> > +        #size-cells = <1>;
> > +        ranges;
> > +
> > +        trace_buf: trace@80000000 {
> > +            compatible = "shared-dma-pool";
> > +            reg = <0x80000000 0x1000000>;
> > +            reusable;
> > +        };
> > +    };
> 
> Don't show providers in examples.

Got it! will fix!
> 
> > +
> > +    encoder-0@2000000 {
> 
> Drop the '-0'.

Got it! will fix!

> 
> > +        compatible = "sifive,trace-encoder0";
> > +        reg = <0x2000000 0x1000>;
> > +        cpus = <&CPU0>;
> > +
> > +        out-ports {
> > +            port {
> > +                encoder0_out: endpoint {
> > +                  remote-endpoint = <&funnel_in0>;
> > +                };
> > +            };
> > +        };
> > +    };
> > +
> > +    encoder-1@2001000 {
> > +        compatible = "sifive,trace-encoder0";
> > +        reg = <0x2001000 0x1000>;
> > +        cpus = <&CPU1>;
> > +
> > +        out-ports {
> > +            port {
> > +                encoder1_out: endpoint {
> > +                  remote-endpoint = <&funnel_in1>;
> > +                };
> > +            };
> > +        };
> > +    };
> 
> This is pretty much the same as encoder-0, drop. Is encoder-0 really 
> that different from the existing examples? We generally only have 
> multiple examples if they are substantually different.

This is trying to demonstrate tha a funnel could have several input
nodes. Can this node stay if it serve such purpose?

> 
> > +
> > +    funnel-0@2002000 {
> 
> Drop '-0'.

Roger! will drop!

> 
> > +        compatible = "sifive,trace-funnel0";
> > +        reg = <0x2002000 0x1000>;
> > +        memory-region = <&trace_buf>;
> > +
> > +        in-ports {
> > +            #address-cells = <1>;
> > +            #size-cells = <0>;
> > +            port@0 {
> > +                reg = <0x0>;
> > +                funnel_in0: endpoint {
> > +                    remote-endpoint = <&encoder0_out>;
> > +                };
> > +            };
> > +
> > +            port@1 {
> > +                reg = <0x1>;
> > +                funnel_in1: endpoint {
> > +                    remote-endpoint = <&encoder1_out>;
> > +                };
> > +            };
> > +        };
> > +    };
> >  ...
> > 
> > -- 
> > 2.43.7
> > 

Best regards,
Leo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
