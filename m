Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546C9606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 17:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2wcCrZue;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWKQve91
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/tA4qOW4LLJtjhAwB02LqZRrN8ag+QrH99CslQJ/Xe0=; b=2wcCrZuey7RBmeUSnv2iLakzs+
	sXIDibLE5JiKvPAB/I2kLV4NGKt+m7dSMTe9EvMyruhmf5vpKZIjfpGQLQZVcgaqLtjubYDNZTK6J
	Kkt02NdjJhaXSyS7mKUyb6lqIGcQa064YhOH8UJ7jwzXwkHH6HryfBvyGPT4GRDzcUSrcprhY6mqQ
	HGfELxItTQxFIkHLkK187UQXkSnB9q/I6+EMrcCub+MWyR4xdgEDg0czQbaFc16Izu2NkNC0XzTuW
	L5MujumYeUc38XtvmuvI1Css9FHELspcbn2VBv5ff6AYAWuS4RUryZIF4nDa3t85kRum9SxOqs7Jl
	bLCJNIUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacYT-00000006hBW-113k;
	Mon, 07 Dec 2026 17:31:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacYQ-00000006hB0-0V9H
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 17:31:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 43CDD622E6;
	Mon,  7 Dec 2026 17:31:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B705C1F0093B;
	Mon,  7 Dec 2026 17:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664669;
	bh=m+uikSI/3JqXrJjzX0hBa5LwfKuMpo2FWIMs7dsOUCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWKQve91tJjySN4rHz5oSHlijj4PKDubyWgWAaakfcQGa8p8wJoqiT7O36YFY00bW
	 Fp3mBg50f3NwznJJcoqOK33Zv6sJT7S0BMNBI2cjb3QoQnSO1qJPWUGDmxPj0AhFdQ
	 WSL2bqV9XUIrgnO5iTwvI3GhNmKJE0QaCgM99S0NuGHRHE05Ppbo5lYfaMX7EbYoTc
	 PNyAua6SKvP2ji1QECMwboTqV4fjj5Z/VVNPkKodDS5lTqi3A2iimGB25+U/vNPV5N
	 cRUONIShg0b674ycXbeEPj64QKq1wpP2I8GA7+ApO92x2vM3il+EVUr3HU7evJj8HL
	 0FfhnpqIds3lQ==
Date: Mon, 7 Dec 2026 11:31:07 -0600
From: Rob Herring <robh@kernel.org>
To: Leo Yu-Chi Liang <leo.liang@sifive.com>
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
Message-ID: <20261207173107.GA1256361-robh@kernel.org>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> From: Eric Lin <eric.lin@sifive.com>
> 
> Add compatible strings for the SiFive pre-ratified encoder and funnel
> trace components. These implement version 0.x of the RISC-V trace
> specification and do not support the generic riscv,trace-component
> fallback.
> 
> A pre-ratified component with an embedded RAM sink can use a reserved
> memory region for its trace buffer, as the sink registers restrict the
> buffer to a single 4GB window. Add an optional memory-region property
> for this.
> 
> Co-developed-by: Nick Hu <nick.hu@sifive.com>
> Signed-off-by: Nick Hu <nick.hu@sifive.com>
> Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> Signed-off-by: Eric Lin <eric.lin@sifive.com>
> Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> ---
>  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
>  1 file changed, 89 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> index bb519bc4a163..10660b8ce071 100644
> --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> @@ -16,16 +16,23 @@ description:
>    The RISC-V trace components have implementation specific directed acyclic
>    graph style interdependency where output of one component serves as input
>    to another component and certain components (such as funnel) can take inputs
> -  from multiple components. The type and version of a RISC-V trace component
> -  can be discovered from it's IMPL memory mapped register hence component
> -  specific compatible strings are not needed.
> +  from multiple components. While the type and version of a RISC-V trace component
> +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> +  are used for pre-ratified trace components.
>  
>  properties:
>    compatible:
> -    items:
> -      - enum:
> -          - qemu,trace-component
> -      - const: riscv,trace-component
> +    oneOf:
> +      - items:
> +          - enum:
> +              - qemu,trace-component
> +          - const: riscv,trace-component
> +      - items:
> +          - const: sifive,trace-encoder0
> +        description: SiFive Pre-ratified Encoder Trace Component
> +      - items:
> +          - const: sifive,trace-funnel0
> +        description: SiFive Pre-ratified Funnel Trace Component
>  
>    reg:
>      maxItems: 1
> @@ -35,6 +42,16 @@ properties:
>      description:
>        phandle to the cpu to which the RISC-V trace component is bound.
>  
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      phandle to a reserved memory region (shared-dma-pool) used for the
> +      trace buffer of a pre-ratified trace component which has an embedded
> +      RAM sink. The sink limit and write pointer registers of such a
> +      component share their upper 32 bits with the sink base address
> +      register, so the trace buffer must not cross a 4GB boundary. The
> +      region must be aligned and sized accordingly.

Should this be restricted to only the sifive compatibles?

> +
>    in-ports:
>      $ref: /schemas/graph.yaml#/properties/ports
>      patternProperties:
> @@ -117,4 +134,69 @@ examples:
>        };
>      };

Looks like existing examples used 2 spaces and then you used 4. Be 
consistent.

>  
> +  - |
> +    // Example 2: SiFive trace encoder and funnel connection
> +    reserved-memory {
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +        ranges;
> +
> +        trace_buf: trace@80000000 {
> +            compatible = "shared-dma-pool";
> +            reg = <0x80000000 0x1000000>;
> +            reusable;
> +        };
> +    };

Don't show providers in examples.

> +
> +    encoder-0@2000000 {

Drop the '-0'.

> +        compatible = "sifive,trace-encoder0";
> +        reg = <0x2000000 0x1000>;
> +        cpus = <&CPU0>;
> +
> +        out-ports {
> +            port {
> +                encoder0_out: endpoint {
> +                  remote-endpoint = <&funnel_in0>;
> +                };
> +            };
> +        };
> +    };
> +
> +    encoder-1@2001000 {
> +        compatible = "sifive,trace-encoder0";
> +        reg = <0x2001000 0x1000>;
> +        cpus = <&CPU1>;
> +
> +        out-ports {
> +            port {
> +                encoder1_out: endpoint {
> +                  remote-endpoint = <&funnel_in1>;
> +                };
> +            };
> +        };
> +    };

This is pretty much the same as encoder-0, drop. Is encoder-0 really 
that different from the existing examples? We generally only have 
multiple examples if they are substantually different.

> +
> +    funnel-0@2002000 {

Drop '-0'.

> +        compatible = "sifive,trace-funnel0";
> +        reg = <0x2002000 0x1000>;
> +        memory-region = <&trace_buf>;
> +
> +        in-ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +            port@0 {
> +                reg = <0x0>;
> +                funnel_in0: endpoint {
> +                    remote-endpoint = <&encoder0_out>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <0x1>;
> +                funnel_in1: endpoint {
> +                    remote-endpoint = <&encoder1_out>;
> +                };
> +            };
> +        };
> +    };
>  ...
> 
> -- 
> 2.43.7
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
