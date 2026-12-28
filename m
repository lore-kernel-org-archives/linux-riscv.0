Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43986606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L16ZUYyp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKTDcEy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+rchjbqJDZpJxwt5c+tzbZtVJir5mjApkNNI4ndTv4I=; b=L16ZUYypEcO7OXL7TCSXCnSLM4
	b41kpsbi1t2HOJQRfpfzOMwdsTUP4HK2SSMXzGlKuYwz/DTDdqgtDEcpv5dSITAfR7C36LNdZZXty
	A9+AE0lWJBPz/bl8HMMsZ2Jt/bHgII3uGCW0cty47Z0YPbj5vb0JHK7CEaflXUS8nLhDp/ABlerDM
	qlWNa0qjWHy40fQ74xAEhpdAqHpDG1kuEpOrQboNvUkDTb6ROFFotXoISwr6q66V1RZ6fQt+wTtsA
	R9+4umLj1gkGRwm1Cy3MbemkobFgu1bQlxPaoc5IXt70K55RUHUNj8EhFzh272//J/yIAah5N7/NN
	LuWTnFiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzbx-00000001QoR-46wi;
	Mon, 28 Dec 2026 01:33:18 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzbv-00000001Qo4-0Ye8
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:33:16 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2330381a91.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 17:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421594; x=1799026394; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=rKTDcEy+SBT7O/y7+WFfr3NTuKz12jppORLN+FFwQ+KuV8PtSowG91ZtPAAC05oerf
         sdKMBLb0Vt0EYZWw6JQ5wqFg4hWdhpbo4UDdSXQvP+ZQScLDTWQyEc56dc1BtHdIyG9W
         vF1tSE+Qm9KE/43IqO5Knhn5oNDO4W2WnV9r5EF/OK0On9XxaJoe19uOrDTBP2CTkdft
         XtVotD++4arB+zfL/ekK1YJwmysPsXq+ORBzANRiqZ86gxnSlZItyM0I/OTZpFeuhm4p
         AXwHaSRZteBDgaqxAaDhlimuiBlpDnIgqNYQXuw/kQS8pnCEkZ8DZecMIKiralJl9oWN
         HdCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421594; x=1799026394;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=baEPUsjQzeFjMsU2FFdwhbb86R8YQjQk3pnW8txzzTf/FsobfeGnQbT17dkAOhKBeV
         KCBs04vZpoI1wx8Bwo98nnYWxL8lBNBOyal+NOw7Up36q+M8M1vobZ0v5TwolEwufl8z
         7pgFeyBsuBGznci/8dN3dDC6u+8Q0f7CpdcWKW1eWFJHXhI9aPyNfKhV5xrQokRRUU2t
         trZf/E47xQEgZUaI0PbHI4f+AMnBPaV1z3bd2xYN6+YQ9y5QjQWn7EQLCCIJrciJ59D+
         UQLCvWf3jCuhSneZTUXM4yTTJ7qdVhS8YBfJ220986uu3lt/3opgMR8c/MQnrmfwdZ5f
         BjPA==
X-Forwarded-Encrypted: i=1; AL+hErG0G5r9yko8Q3GRRi6g0M5f4Z4hWjRDnBcI9pTEBty8Egb/dK1ybt7Xwu0a6xR0h+vIUjUqGLdI9ZDcgA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFEnh0KBW7q6nadDUd8jG0EE0WXNPHzjxxvMRUtd2on+gXM5kuf
	zEjzWm1MzZYOHYP7LjHSC8BeTz0jiPByXt2UHZ0uRSnIZYU72vD3pEmh
X-Gm-Gg: AZFdTZeLrwIxGOzEBOaw7u8imn28amH+vO9hwyV8O4MVSOTUZHZqJ9qQHiYsjTcVEbD
	U5hKPjQMLwMOMhi4o9V6zuWl4Hofhrx1AJCj4Aw04Lul15Z6ylbUXRdfi8YooBvS0gSwPEON//y
	6RAmEPQvj15ejof/rxwcb1YtbiELKu+UYO/bPnO+h4AJaUklmVo+r3x6Gwp8ZDop8oGaFkaRJLv
	jWTwOLPkHjghZ34cxS2jrJx0rMepnKqAzEimoG7fD+NE3OIfMUN9hrvioNxmii3cnjgn08aT83c
	G6UU9IpCUc3QewOBduegBJnHQWSQf8IcM3rSbCheqvpClVbN4I+QRds/NJoqsLEeMjVFvUbCxee
	KvvPGDlj7i/ALHrPXHoq+v8dooTcaZYhdPqZFYd/pS5xA6DFAPPwaCYz8/bC0WDu82K6NG6cYkZ
	vmdV0WqaxXG3JliAS18TfcL/Nrz1FoXvJFEe7Ldx6rl8gl2cc2BJbhOutltNfnzuHiMy7B2cogz
	E2+bAYBq9nSUM9vrI6sbaQkenMao/0AJx7U5+YDa5fFGW2qjDI14YKWmRZ2T4oNPccE6h0tc1IN
	UAzUFQcy/VzsozN2iiJ86PtMttjBM0qTozVDbtGhghQQkhyUSQ==
X-Received: by 2002:a17:90b:288c:b0:3bc:453d:e2f5 with SMTP id 98e67ed59e1d1-3bc453de474mr5125090a91.30.1798421593745;
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm37917200a91.15.2026.12.27.17.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Date: Mon, 28 Dec 2026 09:32:40 +0800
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
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azG7gB-h3DXsCGtY@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_173315_203057_82B3DC12 
X-CRM114-Status: GOOD (  19.50  )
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

On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> receiver sharing a six-lane D-PHY.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
>  1 file changed, 220 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> new file mode 100644
> index 000000000000..ad99a71934d1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> @@ -0,0 +1,220 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 MIPI CSI-2 receiver
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-csi2
> +
> +  reg:
> +    maxItems: 3
> +
> +  reg-names:
> +    items:
> +      - const: mac0
> +      - const: mac1
> +      - const: dphy


NAK on this design.

The mac and the the phy must be spilt into separated devices.

IIRC the mac can be also seperated. Using the same device abstraction
of the vendor code is discouraged. This will make the binding and
the driver unmaintainable for newer devices.

Regards,
Inochi

> +
> +  clocks:
> +    maxItems: 7
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: be
> +      - const: mac0
> +      - const: mac1
> +      - const: rx0
> +      - const: rx1
> +      - const: cfg
> +
> +  resets:
> +    maxItems: 2
> +
> +  reset-names:
> +    items:
> +      - const: vip
> +      - const: cam0
> +
> +  sophgo,vip-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      VIP system controller providing the per-MAC reset controls.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 0.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                maximum: 5
> +
> +              data-lanes:
> +                oneOf:
> +                  - minItems: 1
> +                    maxItems: 2
> +                  - minItems: 4
> +                    maxItems: 4
> +                items:
> +                  maximum: 5
> +
> +              lane-polarities:
> +                oneOf:
> +                  - minItems: 2
> +                    maxItems: 3
> +                  - minItems: 5
> +                    maxItems: 5
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 1.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                minimum: 3
> +                maximum: 5
> +
> +              data-lanes:
> +                minItems: 1
> +                maxItems: 2
> +                items:
> +                  minimum: 3
> +                  maximum: 5
> +
> +              lane-polarities:
> +                minItems: 2
> +                maxItems: 3
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@2:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 0 to ISP.
> +
> +      port@3:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 1 to ISP.
> +
> +    required:
> +      - port@2
> +      - port@3
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names
> +  - sophgo,vip-syscon
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/media/video-interfaces.h>
> +
> +    csi@a0c2000 {
> +        compatible = "sophgo,sg2000-csi2";
> +        reg = <0x0a0c2000 0x1000>,
> +              <0x0a0c4000 0x1000>,
> +              <0x0a0d0000 0x1000>;
> +        reg-names = "mac0", "mac1", "dphy";
> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> +                 <&clk CLK_CSI_BE_VIP>,
> +                 <&clk CLK_CSI_MAC0_VIP>,
> +                 <&clk CLK_CSI_MAC1_VIP>,
> +                 <&clk CLK_CSI0_RX_VIP>,
> +                 <&clk CLK_CSI1_RX_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> +        resets = <&rst 6>, <&rst 99>;
> +        reset-names = "vip", "cam0";
> +        sophgo,vip-syscon = <&vip_sys>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <2>;
> +                    data-lanes = <0 1>;
> +                    remote-endpoint = <&sensor0_out>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <5>;
> +                    data-lanes = <3 4>;
> +                    remote-endpoint = <&sensor1_out>;
> +                };
> +            };
> +
> +            port@2 {
> +                reg = <2>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in0>;
> +                };
> +            };
> +
> +            port@3 {
> +                reg = <3>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in1>;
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
