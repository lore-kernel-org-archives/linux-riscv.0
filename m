Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698D7606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 08:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJssuHqr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEeypc1G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bC1WkQPXTQ1TkozEoipfgA4EFwUdMcQLi5GLL4lQJ3M=; b=eJssuHqrfjBx0Dx78IdnM/WAhS
	9vlmhGX9QjkS4wwc+ncWUiXi2Wd+wemiYFbD39RvIv4R0Q9yDvMo6QTpnVhiJZItLHUEllppR8bq6
	shVDhZRmyUiSbzpND1rmZ6v13wefplYLUS9zhXD7Od7lCa1ti/3rLMIoWo0JlqBiwjrOup6+i4AZM
	F91OPU3hmDk3aQbZmKK3Aj2PNCrw/d1tJ2ZmbbVNqP1ARBuukSS/xB4G1Y9Ix8pkNJlm5L7bB/nK5
	KgHX4NWF7P0BUzUDy0mTbU54Yg1W5w9778G2qienpY7CaR4gOxisiuIm0Qa9kCJ0LSw/8KkOl4+tx
	ayP2d0nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZJo-0000000E6uW-1Ufx;
	Thu, 10 Dec 2026 08:16:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZJm-0000000E6uL-2FRd
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 08:15:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA15F620D6;
	Thu, 10 Dec 2026 08:15:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB911F00936;
	Thu, 10 Dec 2026 08:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890557;
	bh=1vASEcxQ68iPFJ5TZ3isyfiFHaZQpHmGYOJ+N9uBZcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NEeypc1G4IeAgC+frb2/G35cHM+Z3bOeN56dAKd+t4/PCvg4D7wn7wrqtgc8X0+AV
	 X5qa0dhH1rCzmDLcWDoPzLOIf2SB1aIxp9ewMHx7qVSQTb2sT19AzxYX1KnTGI66Lo
	 Rk+t3M5lrasljP5K+15ln/KpwnBo/8Kba6BOdQvt8nc11hNNQLeRsRWlj0P+hHpkvi
	 Kk/WDwJAZvf1I9hRrEP9ChstiISX5sBfEDc7wunidZf2vPuHXX1XliuPchTXVVNjLs
	 xy5yKm+LztVZ7Vc97MuI4gpaACkrLJyBnHmTG9S2xj7izNr1sNG3OYwz+4eyL5J6QG
	 JiFfDFUIccvCw==
Date: Thu, 10 Dec 2026 16:15:53 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 09/13] platform/chrome: Add SpacemiT K3 eSPI EC
 transport
Message-ID: <axpfuU2rVGf-ruKL@tzungbi-laptop>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-10-yang.wang@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204042112.2985112-10-yang.wang@deepcomputing.io>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:21:07PM +0800, Wang Yang wrote:
> Map the K3 non-linear window and reuse the common LPC-style protocol
> helpers. Keep K3 readiness, five-second timeout and link recovery
> in the vendor backend. Recover a timed-out link without replaying
> a command that may already have executed. Let the EC core request
> the firmware-configured event IRQ.
> 
> Use module cros_ec_espi_spacemit, CONFIG_CROS_EC_SPACEMIT_K3 and
> compatible spacemit,k3-cros-ec. This is a K3-specific interface.
> 
> Require the firmware event IRQ before accessing the EC. Serialize host
> commands and direct memory reads with link recovery. Retry transient
> negotiation failures, then wait for the EC ID on the established link.
> Give the already negotiated link time to publish its ID before resetting
> it at probe. Recover synchronously during protocol negotiation. Once
> the core installs the dedicated GPIO IRQ action, defer link recovery to
> a workqueue so the GPIO bank thread can service other pins. Prevent
> queued recovery from outliving a failed probe. Reject window accesses
> while recovery is active. Check request and response sizes against the
> K3 packet window.
> 
> Check a pending link recovery before enabling the event IRQ on resume.
> Prepared with OpenAI Codex assistance.

The commit message reads like a list of implementation details rather than
a high-level summary.

> @@ -160,6 +160,18 @@ config CROS_EC_LPC
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called cros_ec_lpcs.
>  
> +config CROS_EC_SPACEMIT_K3

Forgot to rename?  See comments below.

> +	tristate "SpacemiT K3 ChromeOS EC over eSPI"

Remove the "K3" and position the driver to support SpacemiT ChromeOS EC.

> +	depends on CROS_EC && SPACEMIT_ESPI_BUS
> +	select CROS_EC_LPC_PROTO
> +	help
> +	  Support a ChromeOS EC connected through the SpacemiT K3 eSPI
> +	  peripheral shared-memory window. The transport supports host
> +	  command protocol versions 2 and 3 and EC event interrupts.

Newer transport drivers usually support version 3 only.  I'm curious why
it supports version 2 as well.

> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called cros_ec_espi_spacemit.

As the module name suggests, the Kconfig should be renamed to
CROS_EC_ESPI_SPACEMIT.

> diff --git a/drivers/platform/chrome/Makefile b/drivers/platform/chrome/Makefile
> index 00d3d9fba1e0..a0731d359104 100644
> --- a/drivers/platform/chrome/Makefile
> +++ b/drivers/platform/chrome/Makefile
> @@ -15,6 +15,7 @@ obj-$(CONFIG_CROS_EC_I2C)		+= cros_ec_i2c.o
>  obj-$(CONFIG_CROS_EC_ISHTP)		+= cros_ec_ishtp.o
>  obj-$(CONFIG_CROS_TYPEC_SWITCH)		+= cros_typec_switch.o
>  obj-$(CONFIG_CROS_EC_RPMSG)		+= cros_ec_rpmsg.o
> +obj-$(CONFIG_CROS_EC_SPACEMIT_K3)	+= cros_ec_espi_spacemit.o

As the file name suggests, the Kconfig should be renamed to
CROS_EC_ESPI_SPACEMIT.

> diff --git a/drivers/platform/chrome/cros_ec_espi_spacemit.c b/drivers/platform/chrome/cros_ec_espi_spacemit.c
> new file mode 100644
> index 000000000000..cb5c37d1a24d
> --- /dev/null
> +++ b/drivers/platform/chrome/cros_ec_espi_spacemit.c
> @@ -0,0 +1,568 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * ChromeOS EC interface for the SpacemiT K3 eSPI controller
> + *
> + * Copyright (c) 2012 The Chromium OS Authors.
> + * Copyright (c) 2024 SpacemiT, Inc.

Only the SpacemiT copyright is needed here.

> +static int cros_ec_espi_read_bytes(struct cros_ec_device *ec,
> +				   unsigned int offset, unsigned int length,
> +				   u8 *dest)
> +{
...
> +	if (offset == EC_LPC_ADDR_HOST_CMD) {
> +		if (*dest == ESPI_INVALID_STATUS_VALUE)
> +			ec_espi->invalid_status_polls++;
> +		else
> +			ec_espi->invalid_status_polls = 0;
> +	}
> +
> +	if (offset == EC_LPC_ADDR_HOST_CMD &&
> +	    ec_espi->invalid_status_polls >= ESPI_INVALID_STATUS_MAX_POLLS)
> +		return -ETIMEDOUT;

The two if-blocks can be combined.  invalid_status_polls is only possible
to reach ESPI_INVALID_STATUS_MAX_POLLS after it is incremented.

> +static int cros_ec_pkt_xfer_espi_once(struct cros_ec_device *ec,
> +				      struct cros_ec_command *msg)
> +{
> +	struct cros_ec_espi *ec_espi = ec->priv;
> +
> +	if (msg->outsize > EC_LPC_HOST_PACKET_SIZE - sizeof(struct ec_host_request) ||
> +	    msg->insize > EC_LPC_HOST_PACKET_SIZE - sizeof(struct ec_host_response))
> +		return -EMSGSIZE;
> +
> +	ec_espi->invalid_status_polls = 0;
> +	usleep_range(500, 1000);

Why the delay?

> +static int cros_ec_cmd_xfer_espi_once(struct cros_ec_device *ec,
> +				      struct cros_ec_command *msg)
> +{
> +	struct cros_ec_espi *ec_espi = ec->priv;
> +
> +	if (msg->outsize > ESPI_HOST_PARAM_SIZE || msg->insize > ESPI_HOST_PARAM_SIZE)
> +		return -EMSGSIZE;
> +
> +	ec_espi->invalid_status_polls = 0;
> +	usleep_range(500, 1000);

Same here, why the delay?

> +static int cros_ec_espi_read_id(struct cros_ec_device *ec, u8 *buf)
> +{
> +	return cros_ec_espi_read_bytes(ec, EC_LPC_ADDR_MEMMAP + EC_MEMMAP_ID, 2, buf);
> +}

What is the expected return value of the function?

> +static int cros_ec_espi_wait_for_id(struct cros_ec_device *ec,
> +				    unsigned long deadline)
> +{
> +	u8 id[2];
> +	int ret;
> +
> +	do {
> +		ret = cros_ec_espi_read_id(ec, id);
> +		if (ret < 0)
> +			return ret;
> +		if (cros_ec_espi_valid_id(id)) {
> +			/* The ID appears before the command window is ready. */
> +			msleep(100);

If the msleep() is for waiting until the command window is ready, the
function should be renamed to something like
cros_ec_espi_wait_until_ready().

> +static int cros_ec_espi_recover_controller(struct cros_ec_device *ec,
> +					   unsigned long deadline)
> +{
> +	unsigned long interval = msecs_to_jiffies(ESPI_RECOVERY_RETRY_INTERVAL_MS);
> +	int ret;
> +
> +	do {
> +		ret = spacemit_k3_espi_recover(ec->dev->parent);
> +		if (!ret)
> +			return cros_ec_espi_wait_for_id(ec, deadline);
> +		if (ret != -ETIMEDOUT && ret != -EBUSY && ret != -EIO)
> +			return ret;
> +		if (time_after_eq(jiffies + interval, deadline))
> +			break;

It can return ret or an error code directly.

> +		msleep(ESPI_RECOVERY_RETRY_INTERVAL_MS);
> +	} while (time_before(jiffies, deadline));

And the loop can be converted to a pure for(;;) (i.e., no need to check
for time_before() as the time_after_eq() already checks).

> +static int cros_ec_espi_xfer(struct cros_ec_device *ec,
> +			     struct cros_ec_command *msg,
> +			     int (*xfer_once)(struct cros_ec_device *ec,
> +					      struct cros_ec_command *msg))
> +{
> +	struct cros_ec_espi *ec_espi = ec->priv;
> +	int ret;
> +
> +	mutex_lock(&ec_espi->io_mutex);
> +	ret = cros_ec_espi_ensure_ready(ec);
> +	if (ret)
> +		goto unlock;
> +
> +	ret = xfer_once(ec, msg);
> +	/*
> +	 * A lost completion does not mean that the EC did not execute the
> +	 * command. Repair the link without replaying a potentially destructive
> +	 * operation, such as an I2C passthrough write.
> +	 */

What does the comment mean?

> +	if (ret == -ETIMEDOUT) {
> +		ec_espi->needs_recovery = true;
> +		cros_ec_espi_ensure_ready(ec);

Why does it call cros_ec_espi_ensure_ready() in the error handling path?

> +static int cros_ec_espi_readmem(struct cros_ec_device *ec, unsigned int offset,
> +				unsigned int bytes, void *dest)
> +{
> +	struct cros_ec_espi *ec_espi = ec->priv;
> +	int ret;
> +
> +	mutex_lock(&ec_espi->io_mutex);
> +	ret = cros_ec_espi_ensure_ready(ec);
> +	if (!ret)
> +		ret = cros_ec_lpc_readmem(ec, &cros_ec_espi_io, EC_LPC_ADDR_MEMMAP,
> +					  offset, bytes, dest);

To be neat, use an "unlock" label and goto just like cros_ec_espi_xfer().

> +static int cros_ec_espi_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct cros_ec_device *ec;
> +	struct cros_ec_espi *ec_espi;
> +	struct resource *res;
> +	int irq, ret;
> +
> +	irq = platform_get_irq(pdev, 0);
> +	if (irq < 0)
> +		return irq;
> +
> +	ec_espi = devm_kzalloc(dev, sizeof(*ec_espi), GFP_KERNEL);
> +	if (!ec_espi)
> +		return -ENOMEM;
> +
> +	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +	if (!res || resource_size(res) < 0x300)

The magic number deserves a comment.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
