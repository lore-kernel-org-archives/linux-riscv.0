Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4F0606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pu8VUaYD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQudrtZz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DNy97sr0W57LkwLMZZa5RG24o+sn7E6TZSKk5sVYIcg=; b=pu8VUaYD3iiqC4mS3/Ut1qEN2j
	vOhdrXZMNkCFDPqT+kOA1oNhe3uAigE1TBuQ9tpb54rsFxSjhIsPdhT4EV4EZXotJpKm3PHLm8FBo
	kTRXaqaIbGD9H3IqH7E27kFor5U2BqmrS+mRoAztd+oionJDJAL/5zjnP2IoTaE4pANc+t3WIrRaC
	jubax37rTnfgeA3cuvWYbJae7E5vZM62nmEK9yBWhWIDx2KkGiDfgoJ+NIvUGi2SlqOSTfEeVF2nz
	4SlNGEmwWOeCX0hZAhOjXgVjY6R8IH5pcni5zJskTZmCKboJr13Xra9QyWL0XPpQE3FQsjeIp0J6C
	pBsr4f8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDLe-0000000BI3T-31SW;
	Wed, 09 Dec 2026 08:48:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDLR-0000000BI0I-1yLN
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 08:48:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D644941499;
	Wed,  9 Dec 2026 08:48:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DCA21F0092B;
	Wed,  9 Dec 2026 08:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806092;
	bh=o+p0zbi/aQtMhIa4MESMhVVtV0xZm1v9iV6zBjkGNWE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EQudrtZzNtUE6TSL6cDPzB8JrAYzvu3e5KV9Pzh85cNCEl5MRg732JWQSQA8Eelwh
	 fRP1UuRyd4sxDVkdCJ22GqCSikChslIofwagPI4PtyJARORDqMTjPiiMQWLOjWnkEH
	 83X5AfpEEwFgWjWRzBS9Oof1vT8b8i0SZ6kFuBw0OZFnvDVSOJ1qSYkXsEAPeDsDIb
	 9RiRUK02zkYPo/1lwB1lkTkKYUU/7RZWRDN/TnvborUOjpl2gaf86OmxNpkJbOUiRz
	 FAFLIUMXBk13TzIKU+Iv/XFTqzdAAZQQxPvyNQNllMCmkES4OzHGTwJyXTTWzi0SRu
	 abi1v41tLR0qw==
Date: Wed, 9 Dec 2026 09:48:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, devicetree@vger.kernel.org, chrome-platform@lists.linux.dev, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH v2 05/13] dt-bindings: embedded-controller: Add SpacemiT
 K3 EC window
Message-ID: <20261209-worthy-immortal-dinosaur-a8aa15@quoll>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-6-yang.wang@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204042112.2985112-6-yang.wang@deepcomputing.io>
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

On Fri, Dec 04, 2026 at 12:21:03PM +0800, Wang Yang wrote:
> Describe the K3 non-linear peripheral window before the controller
> binding references it. Reuse the existing keyboard and I2C tunnel

Do not reference some other in-flight patches, unless necessary. Why is
it necessary here?

> schemas. Keep the Google EC binding unchanged.
> 
> Prepared with OpenAI Codex assistance.

This should not be placed in commit msg. Why do you want to advertise
some company's product?

> 
> Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
> ---
>  .../spacemit,k3-cros-ec.yaml                  | 77 +++++++++++++++++++
>  1 file changed, 77 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
> 
> diff --git a/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
> new file mode 100644
> index 000000000000..fa9343e3ebf7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
> @@ -0,0 +1,77 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/embedded-controller/spacemit,k3-cros-ec.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ChromeOS EC on the SpacemiT K3 peripheral window
> +
> +maintainers:
> +  - Wang Yang <yang.wang@deepcomputing.io>
> +
> +description: |
> +  The embedded controller implements ChromeOS EC host commands through the
> +  memory-mapped peripheral window of the SpacemiT K3 eSPI controller. The
> +  window uses a non-linear LPC register layout. Offset 0x00 provides host
> +  command writes and status reads; offset 0x01 provides host data/results.
> +  Protocol v2 arguments and parameters are at 0x10 and 0x18, protocol v3
> +  packets at 0x100, and the EC memory map at 0x200. This programming interface
> +  is distinct from an EC connected to an ordinary SPI controller. Child
> +  functions use the common ChromeOS EC host-command interface. Devices on
> +  an EC-controlled I2C bus are described below an I2C tunnel child.
> +
> +properties:
> +  compatible:
> +    const: spacemit,k3-cros-ec
> +
> +  reg:
> +    maxItems: 1
> +    description: EC peripheral memory window, at least 0x300 bytes.
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  wakeup-source: true
> +
> +  keyboard-controller:
> +    $ref: /schemas/input/google,cros-ec-keyb.yaml#
> +
> +patternProperties:
> +  "^i2c-tunnel[0-9]*$":

"^i2c-tunnel(-[0-9]+)$"


> +    type: object
> +    $ref: /schemas/i2c/google,cros-ec-i2c-tunnel.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    bus {
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +
> +        ec@0 {
> +            compatible = "spacemit,k3-cros-ec";
> +            reg = <0x0 0x1000>;
> +            interrupt-parent = <&gpio>;
> +            interrupts = <1 11 IRQ_TYPE_EDGE_RISING>;
> +

Missing keyboard-controller.

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
