Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E36606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J7jij0l3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So3Jt16S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJ/rXfHahBSfvM/eyJa0pn3ywlyJTIuZCY3XsQJeiyk=; b=J7jij0l34hktkM0JGnR7aroFN9
	rFKPeKW/jFXFM73q4++6585VISB1YCmhm0rDrQaMOUqiJprutXMhvg7Y0RJB/KbqiC+fTKsHavmix
	hcW8jFWHnx4qdj0GnCof1Ltkon9QCn9lwiqh3weo1vUWbEaS3mVOwUHvqLzkyoTVcp8ZRdGf9IjyU
	rItScP4TF1FhPoCIe1idx4kFsa9kuB1nOZl2PuySF58DbcG3RwW1UauxDsd6+d9V0qaSFNfr2SdqC
	1rj5ngm2JFCaFdy2m+s/gxmqX76KBtJMLs3A8f0x439Mb6Xw6wnD7QU2gA7aBMk72hDTA1OKrlE0l
	aeA2WoiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisJk-00000005YAd-0rtR;
	Wed, 30 Dec 2026 11:58:08 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisJi-00000005Y9o-073A
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 11:58:07 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8f2f4266d5dso12147b3a.2
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 03:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631885; x=1799236685; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=So3Jt16SPGmrMhq+56hqLguvneCPjX3lhYmbK7EYMOe6RPW2HdkTxAJUf07hn1OOME
         6Y7Tp0+sBQm49YulqaGdID4mqK2fDsRsUu/YAZhlXecZX3QgrRA5ezDdEY743u+L++Ed
         dkXLKEGvl1ai2mvio6S8CixV3RZlTKOd9N5bFCfUWz3w6G17gkHb+CLqlIAy0COhHI4z
         j+LgGc1mgRIksSKtv2JDi4MXaoUgidI8l5o/Ry6D/hbHdfa7Fa58yi+X7dT11r3sTzm7
         T7DZlTg2xdZv6GJIEJk6PYOpLT8asN4caDxm4nQH1y+cM4AtddgZOs2AnHuFgcagqJ9R
         dEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631885; x=1799236685;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=CHTmtj5jTNrXOlWl//zjniDno5XziOXvgRuH3I6ZORlSrs1t7Wo4Fb0LDQARroDt/N
         IGN/0go+qwgAqn3jFAfeofLVFe3mlyIdvBASCAjnXcq9abxPxznk/OxXnHimSuCB3AXu
         SCMe+xN4iqELGisaz5S9ueKnkhlqHYA02VTSesU/W5jcIQpuAYWqAgR0tqi65M/rh0GF
         KCaJXlq8M4vmebVZ4UjsXfc6CaIaa/eQ9QFNq3SH7zzNTQ9F/NN96NvMa4waLB4ZVagF
         akhBZd2crJKVxb1Vi9vvNUun5yrcpM2V/xYSq/84NOq8AKXe9eVqLS8yK8G+pfheiSq3
         wbOQ==
X-Forwarded-Encrypted: i=1; AL+hErEfF6xa9dta79VSFynWP2Myv2vMX9y8B49d/Z5H9nZ5U9l7M/rTbQQDTkQJtnIPdJKL9ViQJrOp6UwI3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHltMu6oWHrU1hhMy9Tb34o5NqtAykcAj53b+JpXFysFLpFBDCT
	rX8CC2KFcnqiFaT0CLufyqJr5qpSICDc3NSE5Ry/77pVwES2c7Zl1/Lg
X-Gm-Gg: AZFdTZdmSxo2pgnWVukKCw7OnPlvOL6RKZCGbX8k1KhfjLhMEvyAxFHkrvqd8Dv/ZTt
	wX6RutJbeMKeM6CMyr6Dnr8hO5zFdnqW27AacUbwbq5nh3Mk+2iYFfOzarJmE49hGkf8qClFbNv
	Y0PfTdejDr+n+7Y5dPjV5Znz+qs8IaL6x7Jdnymi9cMV7SijRZvWK/iCYJSbcgTuPsfZsLBINmL
	PQkTk20isIDzk2EiQMzOaWIKlRppTkZApiUb1TLgKwIR5GIwdlc1QEWo1bO21QDdMKNnXAshZyi
	mSYIz/Wc61CK3274Bf87VjxZhgOlw+QFl1zwoNGUAf3pzbbKSrRSpAjUfRmxVZFyl5NecKTbK+j
	HnZUTqj9aQhBAKXGPE52finjDxGpgL9oVuqp2IlWLHXI+5WZlNmYKtkCaomPzft8WL9TXZEvbEv
	HXZbqNZHrnlJgj6brEJFfGHpJbTlavHDFBiZAzAv3mancctvOrjiQgflXbxw39s1B3d4634Askl
	/kO3FCw+o85Wkr9VbgpWRC1BxYcVjpxSku5UVeXLLAenZhZRyJpQP47b9Vps1Bh3X249xmCi5mm
	L/XQogxhHDneakWzChCL9lEk7FSvy9HK8l+1ZwMqk1Wc5Y1M
X-Received: by 2002:a05:6a00:94f2:b0:8f2:2bc5:3ec9 with SMTP id d2e1a72fcca58-8f274c64f74mr21946645b3a.15.1798631884527;
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm24789645b3a.8.2026.12.30.03.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Date: Wed, 30 Dec 2026 19:57:27 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azTwk1M-XmHQinjb@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
 <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_035806_073858_66D5DF6A 
X-CRM114-Status: GOOD (  29.18  )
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

On Wed, Dec 30, 2026 at 07:47:43PM +0800, Shuwei Wu wrote:
> Hi Inochi,
> 
> On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> > On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> >> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> >> receiver sharing a six-lane D-PHY.
> >> 
> >> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> >> ---
> >>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
> >>  1 file changed, 220 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> new file mode 100644
> >> index 000000000000..ad99a71934d1
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> @@ -0,0 +1,220 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Sophgo SG2000 MIPI CSI-2 receiver
> >> +
> >> +maintainers:
> >> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> >> +
> >> +description:
> >> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> >> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> >> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: sophgo,sg2000-csi2
> >> +
> >> +  reg:
> >> +    maxItems: 3
> >> +
> >> +  reg-names:
> >> +    items:
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: dphy
> >
> >
> > NAK on this design.
> >
> > The mac and the the phy must be spilt into separated devices.
> >
> > IIRC the mac can be also seperated. Using the same device abstraction
> > of the vendor code is discouraged. This will make the binding and
> > the driver unmaintainable for newer devices.
> 
> Thanks for pointing this out.
> 
> I will seperate them in the next version.
> 

Before you do something further, I want to ensure whether you understand
the vendor codew fully? or just rewrite them with LLM? 

Even for me, I  can hardly understand the vendor code because of limited
documents. If you just do the rewrite with LLM without any document.
Please stop doing this and try to submit the thing you can ensure. 

My LLM scan told me that there are multiple behavior can not be ensured,
especially in the CSI device. So I am very curious about how do you
write this driver.

Regards,
Inochi

> >
> > Regards,
> > Inochi
> >
> >> +
> >> +  clocks:
> >> +    maxItems: 7
> >> +
> >> +  clock-names:
> >> +    items:
> >> +      - const: sys
> >> +      - const: be
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: rx0
> >> +      - const: rx1
> >> +      - const: cfg
> >> +
> >> +  resets:
> >> +    maxItems: 2
> >> +
> >> +  reset-names:
> >> +    items:
> >> +      - const: vip
> >> +      - const: cam0
> >> +
> >> +  sophgo,vip-syscon:
> >> +    $ref: /schemas/types.yaml#/definitions/phandle
> >> +    description:
> >> +      VIP system controller providing the per-MAC reset controls.
> >> +
> >> +  ports:
> >> +    $ref: /schemas/graph.yaml#/properties/ports
> >> +
> >> +    properties:
> >> +      port@0:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 0.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                oneOf:
> >> +                  - minItems: 1
> >> +                    maxItems: 2
> >> +                  - minItems: 4
> >> +                    maxItems: 4
> >> +                items:
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                oneOf:
> >> +                  - minItems: 2
> >> +                    maxItems: 3
> >> +                  - minItems: 5
> >> +                    maxItems: 5
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@1:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 1.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                minimum: 3
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                minItems: 1
> >> +                maxItems: 2
> >> +                items:
> >> +                  minimum: 3
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                minItems: 2
> >> +                maxItems: 3
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@2:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 0 to ISP.
> >> +
> >> +      port@3:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 1 to ISP.
> >> +
> >> +    required:
> >> +      - port@2
> >> +      - port@3
> >> +
> >> +required:
> >> +  - compatible
> >> +  - reg
> >> +  - reg-names
> >> +  - clocks
> >> +  - clock-names
> >> +  - resets
> >> +  - reset-names
> >> +  - sophgo,vip-syscon
> >> +  - ports
> >> +
> >> +additionalProperties: false
> >> +
> >> +examples:
> >> +  - |
> >> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> >> +    #include <dt-bindings/media/video-interfaces.h>
> >> +
> >> +    csi@a0c2000 {
> >> +        compatible = "sophgo,sg2000-csi2";
> >> +        reg = <0x0a0c2000 0x1000>,
> >> +              <0x0a0c4000 0x1000>,
> >> +              <0x0a0d0000 0x1000>;
> >> +        reg-names = "mac0", "mac1", "dphy";
> >> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> >> +                 <&clk CLK_CSI_BE_VIP>,
> >> +                 <&clk CLK_CSI_MAC0_VIP>,
> >> +                 <&clk CLK_CSI_MAC1_VIP>,
> >> +                 <&clk CLK_CSI0_RX_VIP>,
> >> +                 <&clk CLK_CSI1_RX_VIP>,
> >> +                 <&clk CLK_CFG_REG_VIP>;
> >> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> >> +        resets = <&rst 6>, <&rst 99>;
> >> +        reset-names = "vip", "cam0";
> >> +        sophgo,vip-syscon = <&vip_sys>;
> >> +
> >> +        ports {
> >> +            #address-cells = <1>;
> >> +            #size-cells = <0>;
> >> +
> >> +            port@0 {
> >> +                reg = <0>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <2>;
> >> +                    data-lanes = <0 1>;
> >> +                    remote-endpoint = <&sensor0_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@1 {
> >> +                reg = <1>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <5>;
> >> +                    data-lanes = <3 4>;
> >> +                    remote-endpoint = <&sensor1_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@2 {
> >> +                reg = <2>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in0>;
> >> +                };
> >> +            };
> >> +
> >> +            port@3 {
> >> +                reg = <3>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in1>;
> >> +                };
> >> +            };
> >> +        };
> >> +    };
> >> 
> >> -- 
> >> 2.55.0
> >> 
> 
> -- 
> Best regards,
> Shuwei Wu

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
