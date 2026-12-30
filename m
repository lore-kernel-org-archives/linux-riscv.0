Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13347606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hlFhRGOk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sic8+ZwK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Mime-Version:
	Subject:Cc:To:From:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ev34ojRikGDvV4jWAh/FyY1TsQuLb76gMXI8Yv1OsIQ=; b=hlFhRGOki0L0JDPcYghnr2Brjm
	iIE8Oh6uq+qvHk44NLY3QLu5sRtUiJqVvGf7S5Pq7LzOdnw+Gs93JriXUbuQiAPeaveNdzB4rslKD
	spDE7iOakxSWe+8HYsnJn97zI6RXimOR+HY/ZElxTeBNDI7hwLpAkXVaS+NSVBWDnbVPJvGnuGST6
	0pHRG5yEk3tW6CgKe5GpQ67lmuQ4xswIW6BZlyE84T99YpT9JlttchkRG/7wiSCs/5oGlPCQEQNop
	Vp6rKX9+CHgDCwgtZmHyozw8IelpwYZ113Dsd6lcKKWXULsK16yrxbzFR5UI7Lp6JsNlvI6C/3yX5
	YzikS+Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisA3-00000005XWD-0ci9;
	Wed, 30 Dec 2026 11:48:07 +0000
Received: from mout-p-101.mailbox.org ([80.241.56.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xis9z-00000005XVR-3TUG
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 11:48:05 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jzpH11VNQz8v0t;
	Wed, 30 Dec 2026 12:47:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798631277;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CrKbluZTeoU4i+/3LeuKDZyj7DqDK1fdFBIfmTAXzjQ=;
	b=sic8+ZwK2DSlNWsCbLgopndS0FksbrCDl6g5pU5Szp4R/J3x1YsCWk/8h+ExlgKyoTlmSw
	c+Slgc9TJx3yIPWdWDeepqxMWrdFdVfpDxyQdy4/cWHzB3MMNnUtH3g/y9x7vOw7L5pZg2
	7JY4PlCK8eakMoGKAs1WTdufNCrI2K++u1jjwTY7Bo0rWaacIwRrEEW3BZl7vuLahogTOf
	eiRMVj2h2H79m0BuKePu4cncF99xrAL+TkA9fjrkjfhsnlXrPq0m1OlZ75SyzH0ECrmcYC
	Mv/oGyYfV5ZpEoKjSTBElaakE+I//H9weyf8kwsR4Biv4CjKfUpoqWgQ807qpg==
Date: Wed, 30 Dec 2026 19:47:43 +0800
Message-Id: <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Inochi Amaoto" <inochiama@gmail.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Chen Wang" <chen.wang@linux.dev>, "Mauro
 Carvalho Chehab" <mchehab@kernel.org>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>
Cc: <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>,
 <sophgo@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: aerc 0.21.0
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
In-Reply-To: <azG7gB-h3DXsCGtY@inochi.infowork>
X-MBO-RS-ID: af99cd6fe6b9a085558
X-MBO-RS-META: yycphxaqfd4kx8y7tqugkxaux7h4oxqh
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_034804_023303_845FADFC 
X-CRM114-Status: GOOD (  17.35  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Inochi,

On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
>> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
>> receiver sharing a six-lane D-PHY.
>> 
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
>>  1 file changed, 220 insertions(+)
>> 
>> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
>> new file mode 100644
>> index 000000000000..ad99a71934d1
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
>> @@ -0,0 +1,220 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Sophgo SG2000 MIPI CSI-2 receiver
>> +
>> +maintainers:
>> +  - Shuwei Wu <shuwei.wu@mailbox.org>
>> +
>> +description:
>> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
>> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
>> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
>> +
>> +properties:
>> +  compatible:
>> +    const: sophgo,sg2000-csi2
>> +
>> +  reg:
>> +    maxItems: 3
>> +
>> +  reg-names:
>> +    items:
>> +      - const: mac0
>> +      - const: mac1
>> +      - const: dphy
>
>
> NAK on this design.
>
> The mac and the the phy must be spilt into separated devices.
>
> IIRC the mac can be also seperated. Using the same device abstraction
> of the vendor code is discouraged. This will make the binding and
> the driver unmaintainable for newer devices.

Thanks for pointing this out.

I will seperate them in the next version.

>
> Regards,
> Inochi
>
>> +
>> +  clocks:
>> +    maxItems: 7
>> +
>> +  clock-names:
>> +    items:
>> +      - const: sys
>> +      - const: be
>> +      - const: mac0
>> +      - const: mac1
>> +      - const: rx0
>> +      - const: rx1
>> +      - const: cfg
>> +
>> +  resets:
>> +    maxItems: 2
>> +
>> +  reset-names:
>> +    items:
>> +      - const: vip
>> +      - const: cam0
>> +
>> +  sophgo,vip-syscon:
>> +    $ref: /schemas/types.yaml#/definitions/phandle
>> +    description:
>> +      VIP system controller providing the per-MAC reset controls.
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> +        unevaluatedProperties: false
>> +        description: MIPI CSI-2 input port for MAC 0.
>> +
>> +        properties:
>> +          endpoint:
>> +            $ref: video-interfaces.yaml#
>> +            unevaluatedProperties: false
>> +
>> +            properties:
>> +              bus-type:
>> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> +
>> +              clock-lanes:
>> +                maximum: 5
>> +
>> +              data-lanes:
>> +                oneOf:
>> +                  - minItems: 1
>> +                    maxItems: 2
>> +                  - minItems: 4
>> +                    maxItems: 4
>> +                items:
>> +                  maximum: 5
>> +
>> +              lane-polarities:
>> +                oneOf:
>> +                  - minItems: 2
>> +                    maxItems: 3
>> +                  - minItems: 5
>> +                    maxItems: 5
>> +
>> +            required:
>> +              - clock-lanes
>> +              - data-lanes
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> +        unevaluatedProperties: false
>> +        description: MIPI CSI-2 input port for MAC 1.
>> +
>> +        properties:
>> +          endpoint:
>> +            $ref: video-interfaces.yaml#
>> +            unevaluatedProperties: false
>> +
>> +            properties:
>> +              bus-type:
>> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> +
>> +              clock-lanes:
>> +                minimum: 3
>> +                maximum: 5
>> +
>> +              data-lanes:
>> +                minItems: 1
>> +                maxItems: 2
>> +                items:
>> +                  minimum: 3
>> +                  maximum: 5
>> +
>> +              lane-polarities:
>> +                minItems: 2
>> +                maxItems: 3
>> +
>> +            required:
>> +              - clock-lanes
>> +              - data-lanes
>> +
>> +      port@2:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Video output from MAC 0 to ISP.
>> +
>> +      port@3:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Video output from MAC 1 to ISP.
>> +
>> +    required:
>> +      - port@2
>> +      - port@3
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - reg-names
>> +  - clocks
>> +  - clock-names
>> +  - resets
>> +  - reset-names
>> +  - sophgo,vip-syscon
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/sophgo,cv1800.h>
>> +    #include <dt-bindings/media/video-interfaces.h>
>> +
>> +    csi@a0c2000 {
>> +        compatible = "sophgo,sg2000-csi2";
>> +        reg = <0x0a0c2000 0x1000>,
>> +              <0x0a0c4000 0x1000>,
>> +              <0x0a0d0000 0x1000>;
>> +        reg-names = "mac0", "mac1", "dphy";
>> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
>> +                 <&clk CLK_CSI_BE_VIP>,
>> +                 <&clk CLK_CSI_MAC0_VIP>,
>> +                 <&clk CLK_CSI_MAC1_VIP>,
>> +                 <&clk CLK_CSI0_RX_VIP>,
>> +                 <&clk CLK_CSI1_RX_VIP>,
>> +                 <&clk CLK_CFG_REG_VIP>;
>> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
>> +        resets = <&rst 6>, <&rst 99>;
>> +        reset-names = "vip", "cam0";
>> +        sophgo,vip-syscon = <&vip_sys>;
>> +
>> +        ports {
>> +            #address-cells = <1>;
>> +            #size-cells = <0>;
>> +
>> +            port@0 {
>> +                reg = <0>;
>> +
>> +                endpoint {
>> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +                    clock-lanes = <2>;
>> +                    data-lanes = <0 1>;
>> +                    remote-endpoint = <&sensor0_out>;
>> +                };
>> +            };
>> +
>> +            port@1 {
>> +                reg = <1>;
>> +
>> +                endpoint {
>> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +                    clock-lanes = <5>;
>> +                    data-lanes = <3 4>;
>> +                    remote-endpoint = <&sensor1_out>;
>> +                };
>> +            };
>> +
>> +            port@2 {
>> +                reg = <2>;
>> +
>> +                endpoint {
>> +                    remote-endpoint = <&isp_in0>;
>> +                };
>> +            };
>> +
>> +            port@3 {
>> +                reg = <3>;
>> +
>> +                endpoint {
>> +                    remote-endpoint = <&isp_in1>;
>> +                };
>> +            };
>> +        };
>> +    };
>> 
>> -- 
>> 2.55.0
>> 

-- 
Best regards,
Shuwei Wu

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
