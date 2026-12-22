Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D848606A333
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lg7R1mZi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIjM2fJ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C8nfXQxnpqgpfcq2AUwkfToPDD1jfu43uNZ0qeeSWd8=; b=Lg7R1mZimv9TQsPVPmrWckigU7
	kRnVMW9S+GY/DAhfnxOO57lvhqoWY/e2woxPQbY6/+0foVYeS/f/3uwlQ+yGstmondmlqN6lHaMf+
	CMaYlrDpfGiStiF3slXa65yHuV9FCSPNF2l+E6Ip8ZbrflhCysSm/g4KflhySitCpY2FRGd44tcWv
	H1o8KddBn3vxosA4nUaQSrzsA1iGo5w3IIdUQ5wD1q6z0KiBh/dc7nSB177SvTq+O+vcWtkgg7+l/
	X4+ldNN4tIt7rpEPRZDM5n6Sq2f8kRMXaxKPmuLfgFDIykMPFFEGXg7n9Xmw0k9tUPXqrf7W33fy4
	XSRTCyGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwkC-0000000ALTg-1fdZ;
	Tue, 22 Dec 2026 10:05:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwk9-0000000ALTN-1ze6
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:05:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5F5B61756;
	Tue, 22 Dec 2026 10:05:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1EA1F000DA;
	Tue, 22 Dec 2026 10:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933916;
	bh=8xFTwxLnJmFMK1+0lR+r7D46J4g2PaZG8LEhl48fMCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SIjM2fJ4Ia2xUVIAz4/mpRKh7fjfDIgn27LZxYC1Udt9KntI8ggtGQObeOP1s/ZGy
	 04vjAu9WM+Jnt/6nDc2xIwveviwAevIUUZNUnV/lcbNjkeQfxgwK9L6qqImxzVXy4A
	 lpkEPpUaSQqOzkCNW++gxmCm8MlmIRWjw2y4J4ouV/VH3vpggWIT3bz/vE604CPJHV
	 xeTpdgHnv+8fEZljfuzQjkj4ehipJ9KXW5Aa7gFUEPNXvO0M8ztaQ9kDSSwRsD677Y
	 BjTzNyMZPaJE8tl7+tV52VSdwI+Q7IrgAVE1s6IcBL/diCZe5lImlQYP6jEjzMoFJc
	 eV0o/bIuj0zsg==
Date: Tue, 22 Dec 2026 11:05:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH 01/12] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
Message-ID: <20261222-vague-black-urchin-de6250@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-1-248d1d2eb083@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-1-248d1d2eb083@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Drew Fustini <fustini@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Guo Ren <guoren@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, Fu Wei <wefu@redhat.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:31:13PM +0800, Icenowy Zheng wrote:
> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> interrupt control registers is in the Nth 4K page, and the other 4K
> pages are 3 individual channels, so mailboxes with different ID behave
> differently. Figure 10-1 of the user manual[1] is explaining this
> design.
> 
> As the user manual assigned names for all individual mailboxes, add
> compatible strings for the previously unsupported mailbox with their
> name at the end of the compatible string. The currently supported first
> mailbox, called C910T, has its compatible string kept unchanged for
> compatibility.
> 
> Link: https://git.beagleboard.org/beaglev-ahead/beaglev-ahead/-/raw/main/docs/TH1520%20System%20User%20Manual.pdf [1]
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

So that is a v2. Always version your patches.


>  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> index 0971fb97896ef..2d548abe8fd6f 100644
> --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> @@ -17,7 +17,11 @@ maintainers:
>  
>  properties:
>    compatible:
> -    const: thead,th1520-mbox
> +    enum:
> +      - thead,th1520-mbox # C910T
> +      - thead,th1520-mbox-e902
> +      - thead,th1520-mbox-c906
> +      - thead,th1520-mbox-c910r

My previous comments stand - I see no users of it, unless I missed some
code in this patchset (I skimmed briefly). Which patch is the user?


Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
