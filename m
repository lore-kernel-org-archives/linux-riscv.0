Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AC0606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2T2fqdxA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9A6129x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TqrX2SDeyefQVM9gAT530JUvVscImzb3WKpbakonMFg=; b=2T2fqdxAcO4WB86Z/3mq8cxyeV
	/r4dghY2ieGv47IZiU3OzKl65dXbIkUwed5Ahg3o64WUprJZGI8NmjZHXoe67CO/1WyOhRcE46Qpy
	dPB8MhlTxz5LwaPGoiORPvnyMDCeS1KPiRMsz5Z5fX9PTrZx9OiSWA1D0seEMKFg0YIFqKuC8LguA
	KBr4wRxWXi/CfbeAUBdLvO9pJ7l8HRRAjoLkGzlqVa00bEn4yRzXJiLBAgyfAnpNH9hrVdkDT1oyi
	PeW5IU5iCNNlLi0DuVI5GXjpLp44QKIkclLFSM/QqFcOvCEK1kOfYckHu1JOOlr50yPSWGtxKd1A2
	b9UXsfUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzez-00000001R61-1fFI;
	Mon, 28 Dec 2026 01:36:25 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzex-00000001R5g-1naW
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:36:24 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8f24950ad78so1952406b3a.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 17:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421782; x=1799026582; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=p9A6129xujOVVqB6hMJG0qNlI77BJb24Y7g/N9ANDQhj0pophYXRMH4rHYoKYhgSlk
         WaNJWkR/zSlAmRhCfg4NNImbwUlI67y/bdaLwSiHPa4jxjbM7QOxcw4AbhxxuB521Dxp
         AJMkMDd80uqKRyoSbJRRouKKkIBuEGq8nh0hEgiFEAlHD6bpb2Hbe/L70P6hDx5nat2j
         lzOOVM4+ZdS7wo2SbD4ucfV2zCTYiZsKsM0fYNK3Mf+fGZelYJPLeD1EweEMdOz7ow7V
         Xnf+y22OrdY5qcYclGFOceIklwTc7TOAsaMnN4mIyuFGRI2ibzydIMpDkNoG2cUlLI+Q
         RXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421782; x=1799026582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=D8r2vtdl77pOOdiQmQbUyBJhDLIQLu57CVfO3ThnQlBZCNhYht6uQdyEj1nLz+GzwM
         yVm4eZV+jm2UXChIJsM83nBmymyP/AQZSDVkWyfKrJYzeJbznQ71CdIOOSKarxA0MdyG
         kl/o0NV7NRGDkQ8i05qIr4PzD9Ecn6qDR1UZRGlJ3xfVQRRtUXb4Mj3DbRDlUwz4hhiE
         DkSI17fHae8wWh/mMZIwNon3aD9CGhAEmU0aLjH48B8hMhu0SCjxjN9881SEha3B65OX
         c+WYxelUW79Gh/J1nRIjNgjGvGNQaegGItDOSbNjy/O5aliUWuJ9PQ5NZVfU679p8fpi
         70Ug==
X-Forwarded-Encrypted: i=1; AL+hErFho78I3L0i1p1c+ND4Sov0xOwsL2UCcwvfV0X+ygQl+h+FjaGChmy/XeHoBQsGjU7+3zT0sed1wvqZrw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFD3czgnoas4xFgMj7ntV0Ixi9JgNALUDqAXnfXsQxgxol73H6q
	zDHIe4wqIcZchzrbP+lG9GVkW2hVnLJuB06l0q31HxBzpKA4jSnRIwddeDhATQ==
X-Gm-Gg: AZFdTZe9gkLU5B8wHugFmbSYs6KbfbbNlibhjLdSgefitpotDVT9WSUIIu8gh2vZD01
	geExmKh4YXwG6cxNR0vzM1VMzdNZxQZ4ynfpmEwg4WutvPjVqbGrB8HKV3b4kKC0ZbfEINaDxZG
	X7Sndp5bhTSZuhhGkYLDC3+0qcmAuljKbROZhT3iMlvjWL39zVV7Pwxt4nlrsvYMGBrnyQvPr6B
	8ph2VA7Y7BbbYAj/1WglDxzgQMH1j5PH27M8nYTM/T7kNhQdEVTSgvGVGDXd0wcTGruEt6l4kTa
	OBBtoY3ggPDaFAHOmiCkm3YKPHnx4cxa0ReQ4QDbTyoAbl52yHdYN3FdI8qXZ4QIDgAxjBAdCaq
	farBrZhGc8pIGXOalrG7Fe59Beyx9H1VUOBHZBcaRqx/VQQK2ibGgjG+BytPsLPJ9Y+x8Mx7vJF
	1z4PG+FaBylbBAw/H6KyytztSYYL5wvDfGtj1yk64apKa9/vm0eeyU87TJkj2Wg/EY0XWjKtAYs
	NZqUlmf2mtZOcCS+dbqZ/IrhP0bEuRDkWgy4vZq9lxRj6KWwCUvKlivXI/T0DkUA9DiRBOBy3/X
	oDwas98ZlPI0xIzwCvl1aahneAZ7v0Z/wO0VzR5nrLtE2Wst
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr15159721b3a.52.1798421782301;
        Sun, 27 Dec 2026 17:36:22 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm18818315b3a.47.2026.12.27.17.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:36:21 -0800 (PST)
Date: Mon, 28 Dec 2026 09:35:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
Message-ID: <azG8XqWf0WR9D-B_@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_173623_482158_A33E5A67 
X-CRM114-Status: GOOD (  17.42  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
> streams from the two CSI-2 MACs and writes RAW frames to memory.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> new file mode 100644
> index 000000000000..bdafd7707c88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> @@ -0,0 +1,101 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 Image Signal Processing Unit
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-isp
> +
> +  reg:
> +    maxItems: 1
> +

NAK on this binding and patch 5 too, the same reason for the requirement
to split the device into small, maintainable device. Submitting vendor
design directly is not accepted as it can be maintained across different
sophgo IPs.

Regards,
Inochi

> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: raw
> +      - const: top
> +      - const: cfg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 0.
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 1.
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    isp@a000000 {
> +        compatible = "sophgo,sg2000-isp";
> +        reg = <0x0a000000 0x80000>;
> +        clocks = <&clk CLK_SRC_VIP_SYS_0>,
> +                 <&clk CLK_RAW_VIP>,
> +                 <&clk CLK_ISP_TOP_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "raw", "top", "cfg";
> +        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
> +        resets = <&rst 6>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out0>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
