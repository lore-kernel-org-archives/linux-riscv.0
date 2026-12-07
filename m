Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF5C606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 06:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4NHf5b9r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+MELfA3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KDjboSjDu+OtdNf0oEB5HwwH3wZMfh+jxy2p2BtepJA=; b=4NHf5b9rJquwFDft90cShhjrbt
	UgqwM4JV7mCPOFXv16rzVvIDYWDaAgwvPjqXR5CVzjNjuFgYg53DXvfWkWbj2kngBt/k6uiNFYfzk
	1hNy3mLn7dqcXYSGo0e7+eQYqkO+YMsDRmZww+phdPmLICSV6F8Ni98o/LTRXdijYd3jIqTCsV6BF
	htgR+TFSGKM2xepVUPFSI2R/0e1TbnbE502o18TZb613yy4C1wi99Zz1gY/ZvEGJqTBr2pR+eePvG
	OEpsvWShjaLW4JLOyERp6zwIQL8QDW+6bWUqcW7OKJNFCYy9w3uOBFSwZxd99aE6DEhETvLRpuTbV
	P2lDz2Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRph-00000004gT2-3scj;
	Mon, 07 Dec 2026 06:04:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRpg-00000004gSw-3fsy
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 06:04:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F14A060D4B;
	Mon,  7 Dec 2026 06:04:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D7A1F00936;
	Mon,  7 Dec 2026 06:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623455;
	bh=aDxg3/oVl/aYYuWbvxXaxE8fyaT33VehlS3nikvQxr4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=M+MELfA3jvFOefWTgLO4dqPrcGCBHTNA/GIqR+I0hlO1mK74HY+Qizk+kPlf7yhyA
	 YCk36PU+F95FQHT5E5Y/shn8bl2VC+7rUt6N7RTidkP9Io8Oy+PfhBWUMn1ux7+Ody
	 dDpRTKw8LmrPwXP1/Z3cr+IpD0G2Q+s881swi7GX64rm8Nu7I8tH95uBoXYfWvYZp7
	 CMWKFBqlQeSe/fcw6REZcTsLMFDl2H3djSC5rLVjKWVotGEUzKUwaDQZFKxoBFdEmk
	 VbnjLyG9QDsU681J5HuopCMFduc2CaKb7WNMlQhEzqwj8S5yDok8B286Kn4IXR34sn
	 UW67PFoviGAew==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
In-Reply-To: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
Date: Mon, 07 Dec 2026 07:04:11 +0100
Message-Id: <179662345195.586375.8520878504877754859.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Drew Fustini <fustini@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, Guo Ren <guoren@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-riscv@lists.infradead.org, Fu Wei <wefu@redhat.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 17:32 +0800, Icenowy Zheng wrote:
> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> interrupt control registers is in the Nth 4K page, and the other 4K
> pages are 3 individual channels, so mailboxes with different ID behave
> differently.
> 
> As the user manual assigned names for all individual mailboxes, add
> compatible strings for the previously unsupported mailbox with their
> name at the end of the compatible string. The currently supported first
> mailbox, called C910T, has its compatible string kept unchanged for
> compatibility.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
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

Missing users, so this patch is redundant/pointless. See also
requirements mentioned in submitting patches in DT.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
