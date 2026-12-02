Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F7C606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w/N9YR2e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3/vY8k7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A74P741ZixVKTlY8GXin5jUIW9z9460+u561i79h588=; b=w/N9YR2eGr4QvTCSZ/Va7USNRn
	C1xYnVZNtbgdG4TDW2XfLRZjjol7ojKCwC9VKXielMgC+M9KDpFsnnIdvLT/2L/2QbF+VybIwKHIV
	D9yqqAL+vhuEkT357B8jRJnjby6bSjr6HmgpnvEaqbId1tYqHFo3EkOBLm0t8w72X5LtxAOJSj/xw
	ZXizTwetCHuBPQAM61iXuMJTLjxgU2KDS3fcSZ7d9ceEJiiDKI7DNlUjiZsVkoKtx5ITd49WyG6HV
	ZraK+fCxu3E8Kj/OZGQKoBN6GV7gv2iDfcq75bnTxNGa7useHIcX7S4AJ+0pMlJ8QTNAFTptZADid
	L/oE5/ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmKu-0000000ByuH-43cK;
	Wed, 02 Dec 2026 15:33:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmKt-0000000Byu4-3qQD
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:33:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70C6F42E5C;
	Wed,  2 Dec 2026 15:33:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7921F00896;
	Wed,  2 Dec 2026 15:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225615;
	bh=0yFvIakgRaIXjUsNxnppj7gN5AOMZf0hkeb2M8BnLrg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g3/vY8k72HnhBdKbocSNPU7FajbjQRo4wjZp4dZ5YxmUKPp+0qEMBFx8OkroDQwL9
	 EUPzSGq6he3vG2DopP4DDdQlDxqz3jHq4wOFG2Hv2IeW7BNyW3/4kb+fPaIs24XLjh
	 NGD0xaZaXajY7wJjOWfmeEpiBm57noiDowDPsLJO8bg5vJXso4e3eyFu5Q10ELXx2l
	 3EOOj+JR+3XbYeEHXOQYAloj/ueg+yKf/ajCM0LOeIwa2r9cGLudtehX+oTbczx3GH
	 eYEZiiMswW7q3iHiklOhVN8dSvMKCIhGcxe5TtEaiPv0e2ESB3ISEO348nPL0zxyCF
	 1wxUF1Qfj5Mjg==
Date: Wed, 2 Dec 2026 16:33:32 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: microchip-corei2c: remove clients before disabling
 clock
Message-ID: <axA3zJ_0B-wRLxTK@zenone.zhora.eu>
References: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:49:59PM +0400, Jiawen Liu wrote:
> mchp_corei2c_remove() disables the controller clock before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and those callbacks can issue transfers through their existing
> client handle.
> 
> Keep the controller clock enabled while clients are removed, and disable
> it after client teardown has completed.
> 
> Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Please, group your similar patches in a series. I'm taking this
one only because Conor has spent some time to review it.

Andi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
