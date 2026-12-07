Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECB4606A31C
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKnDRpXK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8JtZhlo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nU1KHI8DAPcczlZcbSkDLJJz+y3juz5oVUjXvv8sfhE=; b=kKnDRpXK0UK2j7i4SFsbkZvN/A
	gBTVN+YXj865g2EQZevAj9aOvd11PO+bK0DC4E9hQkoqNY44zTkqVlu7TF6f0Yx+Rk/W2kc7C/TbG
	sB3qVYM03X5uhVxXIlmjFJjZtUN+z1sqNQKW+WqdUlD1bZ5j1TeqcIe4CTtWw656XigEASQzMFNPc
	Z/Cx6fNRAphRgAWNgSN9Wo8vEzC29zqY/zACeNWle6QTVqfYtv9sxOSN6z41c4vkWSrzm6ZjcIuyB
	LuCUHLxX+VFuaByY9QtmynmzXoI93PKjjAP9ESRNXqTG5qsMMtt6gLQghvIznceGrc6sLvNwTk2IZ
	Pkvp3LsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafuh-00000007KU3-1NFn;
	Mon, 07 Dec 2026 21:06:23 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafuY-00000007KN7-48VJ
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:06:20 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-55c48582654so36045741cf.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677573; x=1797282373; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=A8JtZhlolieIZ8W5KR6vx8A5Jjva1wVD+JkrGC9uVlxvp1NGNw4ZlbuGHnY38goD1c
         jrYcgKjwKIIYjFMSsHxb/g6f5LPJFRZeKcRFlu/LR1sTYQw5l6FNDc28lRcK5OVvvSqm
         mW7XjVPNUowFsEp3ntFxq3rYuA+TyM8B6/lsn+5MA3BISic1pGT95l4Od0QbUYyVQTnf
         eEI5PKVrpWt1G71dleZ95XR/iL2jspUtyPue5ngwiUtHBD/iy6K9scW+6X9HFV8y35XF
         zYWO2Ib/1T1i63nWhHJyZXzAAKVflEJoiCdtyyTPv1LWUbiWy1u/Nvqnj7MuQoMNv+iD
         JcPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677573; x=1797282373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=GnKTZEKSE5HNnBH6eRFYFFgaxP3BoqTzv3DIoyZQ14j3Ki57eW514ku3CGjKdI6IDa
         3Zimvr28m/PvsnC4ZLHK+qPTdOkJAPRkkERG1hIQ7crwPEEnD+f1O6LsniwJb4XbunY4
         MUvjWjD99hn8yHoXOMazBOKflypJ9FYY6XXYAHQQyzAtA02CgtUk96JkXFPTYcmRep50
         z/y8656wet5/kONM2nf9rzTMcyiHfIW4QBwFZQ01Imm2R12tX66aAtXHNLUrnPrzwwKD
         mKwkfekiy3ponHPyLkGhNQ8NZFFCqCl485d21BbZ4LsoLYDSoq842bRe+CyEfFH4FmyP
         F22g==
X-Forwarded-Encrypted: i=1; AL+hErHo3sBPOJlIEj8Q8j20zmIbF+HmmQdvVLdVvCSa3k9ed0W/vhrYIyfF7CFQ6RgYSALg2+YlEYi4iLfjwg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8C6tbtR7GtiZfsWBrpM59ZsgE2oB4Y1hOJ/mAMiDrNbNnQ8Qoa
	AHrrptlqJhhoVxu01jR32rPih3N3CXBb69ta4F7I6uZIWpmnIGsHfjEQjAoBdZms
X-Gm-Gg: AZFdTZcyz1NvxuOU3jCQNbXAUiLiy3piJHh/QyGznl7j2kyjVVak6huVpBdvrGjR28p
	WDdyzr7/gM39XmGYynrBR6Ou0kbrtgubkB6GrWxIhNDpjUdBulUTJ55+kAC4TlnD91fT550rOmf
	20Y4CGPme4NWUrrZfnHEAjhEOwyd7yPTPq7lrft8eiLaWT3RicFnWT8S9CjvodSvcUE88jHx1sC
	IQ/h/plfC/p/YYqxRk1qBcqrtTt2kBTMQ4KsUUsrgqlTJS7lCP4moW6JOFqW+hvx5Ypo1/jZ2EN
	5DFgyYR2m5Jc8CDIXJiehQWi8TUVyX0QwZ0OtIrxX+wKFCwX07tqKCHRMvu0JN6aGgO85hDpoXh
	ryYOvonA43DJcCAE4laDwE7uJfC9qIK5ePuOXC0ry3lTMk8n4BlHLYdD5WiverR7Vc2CsOijkQh
	BOEtfch7nkAVEcSX3gYwMfkIKc4d7610YHWqId9+sIou8r2Yri+hVIXfLgA2dlQdFm2D9kxviN+
	OEG7UxBYpaH3tu5ANeNBLxbl6plc60NM/dmvOZYlaLfJ4HhJRpxEwNBScz8OxaDXsYq06veEz/0
	caXlPoJQcaxdHDBNmR7rK+20c4ixTfdzFGBcmrAAeKwgkGNW1DJcHnsQpPlbO1UA9em3QrnAPbC
	bZUpY8UppyvDk0ozeUhB6pByCBnNtTX6fUe8SVmH/hkINbY+5VxwcWImHXVZG
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr163583701cf.35.1796677573430;
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 3/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 13:05:34 -0800
Message-Id: <20261207210534.47295-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130615_241535_764B062C 
X-CRM114-Status: GOOD (  12.27  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

Fill the node in, add it to the list with __llist_add_ordered(), and
only then replace the return address.  An unwinder asks for the node
only when it finds the trampoline address, and by then the node is on
the list.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 kernel/trace/rethook.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 0ccb4b7c76d7..99649c9b4b3b 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,8 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	__llist_add_ordered(&node->llist, &current->rethooks);
 	arch_rethook_set_return(regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
-- 
2.39.3 (Apple Git-146)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
