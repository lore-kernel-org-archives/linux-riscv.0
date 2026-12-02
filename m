Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9C7606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 04:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F49XRreo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3bXj7AF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6qFFnTwwzO+XGnR8FseBzEjflf/SfT5Bkgch+Akqz1g=; b=F49XRreojB051BmdK9dl3MR9Om
	D+UlAcpUpFikjUa1UoWPd/bTRQ6rLNvPkp5CAuG4TXTHRNrBIZtmRu01WhUqQ3+RK2UWtX8f3e4Ea
	WmOnsJ3QB9r4nZaMEvzlWM797ElGdUVpV8VM2yw6uYrGJxwQXO8/M+ZHr7HPfmahq/SjcsQWrCyOS
	/PhGkiq21O+icGKK0B7BmZTVizD+sdcPIMDIq74dY3TG7KIfMclPHWhTy+jG5JTUU+O+V/6OlOqpl
	xsCxOEiPnZIMr9JAfxMtKy2pXMH0/eC9WvEmfR+4RuMpxrvcRQ1IzrAv3h4J01fGupovUyNpMCRb8
	1W5Tpisw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbZQ-0000000AABF-2DdY;
	Wed, 02 Dec 2026 04:03:52 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbZN-0000000AA9Z-2RXW
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 04:03:51 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5b910c838so2946665c88.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 20:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184229; x=1796789029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQ6I1O5Ly3DRk3/iDt7fE3fVGiNPviMD2CLL5c/SlIk=;
        b=I3bXj7AF//UEw9wlOXpabLZqVNfIE4i5wcd+EXubufjF5bc3IhYJyN4eIMbg7+pAcu
         8qUMyh77bAUKWMntY7kq+/ImXznbOthJq1Ndi6zjh1lOvhJ8Ae+UIrZONFT0rjsUUMLd
         oqr85wCxQjG1m90X/piMNeWmmJDy+xE0y3niSA5WvLeF6Mzx9Jcz2aCiyIUTh5EdtwXX
         8nWxv1STckJkekjLUeW+5Y+jnp0GLMiZbmxYHOOFSnRDCYrrwM7qD7jbNLoalwM6ppvW
         Q2uj/Id4NI/TI3KLdchBIt3f7+daIrAeFELWV7jF4VoXT/PsO0EWgieUmCQMMTBFQsMp
         tPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184229; x=1796789029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQ6I1O5Ly3DRk3/iDt7fE3fVGiNPviMD2CLL5c/SlIk=;
        b=pOknNPY7wGOG+UN83b9rfXm7YdwzwYyQKOcdtoygVSBZ7cFaj6/NEsR8uJ6DFGghHJ
         bsLEx7KozoRW33DBey27US9Wr15tHVw/WTTwqdzL7ZRYUdJ/jDgZCKmOkyhuDIGP3dhA
         rn/3wg5LrgOlahwat0Z2VgtAj6Kfpcq0GKh4LnTuSeF4SszehrKZUtBU18uPfl8uz/XC
         4oSChjJOUZtm9P+rIQvVof19Som4VmB5u70n+WMKb/37Z4KUAbkRc8hvhUmkJPi8T+D7
         KgmtlcJ7DCaRJi3QI6d3puKHBSQKdRsK4lbkKlTfs56W02483tsbOgCOdoI0eC/abLKV
         FYwQ==
X-Forwarded-Encrypted: i=1; AL+hErEdqOE25nia4cnfqbtN+XZ1gO569aLQVq7juRILGU1pqfamHrdzqFTIjy9ZS+A9fzD9bz2FBaspcvOipg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/4DWDXn9sA5D1B0kRENH6N7KTGnKGqPuwnWKrl7wgH7DhRglHP
	J/lBBF4Fp7qdpw9NIM9F2KZRNyM/ctFnCxVFoWlXMmLbiDO6e73Efw+6
X-Gm-Gg: AZFdTZf9Yf6WCLg+DcgXnkoHSu4LvRUrj8UDemFCM4z80C+4n8TUu0qDjJ30WKIyKKD
	vzGSJFUtst0Yck4TxxdYqjL6ElLYo2fQZD4P3xFIU0e3l9KXeMMiSlkADngsWkJGgMTkv5gx2/q
	oDulycqGGdZrzppIlCb3ecjLJurvJZicsv+2z62hqdnZqfIjr9KCRqmLAzjemuzJlJaV2iuGz8R
	TnfnulWmaaxZ+HKK+HBVT0o9CwB19eCNSmn2HT/H9u2KPfN081xL1ftacpOTNd9EVMZvjW+cP0H
	ecLHKx9v6oOLJfgKIH0BBGqR8e15Hn4nqh6pHgK7HQ+F49SLpB9na+BuAK550YcgmSZUHoiSiRY
	+aC5T1RoMfyOHtkdCnW9ZhvDPEId8U7OtAVQIwfUQCffkuR+mqZfWMcaCdhKkAE8GZrR7uHs2mV
	o6YGU1dl7lb3PdXRFsfoU0PvGFaGWK8aM30zUV6Fn/AbqTcuN6PzIB7V2Ci1XDgaBE8TnAMGmQW
	5x8ejabdoBfyKXC6R+yhf9lzXv8dkDlBCb2nXA6RwpCP/2t1TzK/vG0gw60o1hY0cfX9imrqwos
	FOeJWs6Gy05t/8I0vyvbZ0/oYRwmpm19m5H5Pji1ToAHFG3TBbB0miYGXRCBbGP5ZCKhEExKzd9
	7WB4+h5C3tlU4
X-Received: by 2002:a05:7022:f902:10b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1b5c4727eadmr1745949c88.11.1796184228554;
        Tue, 01 Dec 2026 20:03:48 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm140420321c88.14.2026.12.01.20.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:03:48 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andy Chiu <tchiu@tenstorrent.com>,
	daichengrong <daichengrong@iscas.ac.cn>,
	Troy Mitchell <troy@kernel.org>,
	linux-riscv@lists.infradead.org,
	Cong Wang <cwang@multikernel.io>
Subject: [RFC PATCH 1/2] riscv: lib: Give the scalar memcpy() body a symbol of its own
Date: Tue,  1 Dec 2026 20:03:43 -0800
Message-ID: <20261202040344.1259264-2-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
References: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_200349_625147_B9678E7F 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cong Wang <cwang@multikernel.io>

memcpy() and __memcpy() are about to become an entry point that may hand
large copies to a vector routine. Three users must keep reaching the
scalar code directly: the purgatory, which builds memcpy.S into an image
with no kernel symbols and no alternatives patching, the __pi_ aliases
used by position independent early boot code, and the fallback of the
vector routine itself.

Name the scalar body __memcpy_scalar and make the existing names aliases
of it. No functional change.

Signed-off-by: Cong Wang <cwang@multikernel.io>
Reviewed-by: Troy Mitchell <troy@kernel.org>
---
 arch/riscv/lib/memcpy.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/lib/memcpy.S b/arch/riscv/lib/memcpy.S
index 44e009ec5fef..6f1d3681fecf 100644
--- a/arch/riscv/lib/memcpy.S
+++ b/arch/riscv/lib/memcpy.S
@@ -7,7 +7,7 @@
 #include <asm/asm.h>
 
 /* void *memcpy(void *, const void *, size_t) */
-SYM_FUNC_START(__memcpy)
+SYM_FUNC_START(__memcpy_scalar)
 	move t6, a0  /* Preserve return value */
 
 	/* Defer to byte-oriented copy for small sizes */
@@ -104,7 +104,8 @@ SYM_FUNC_START(__memcpy)
 	bltu a1, a3, 5b
 6:
 	ret
-SYM_FUNC_END(__memcpy)
+SYM_FUNC_END(__memcpy_scalar)
+SYM_FUNC_ALIAS(__memcpy, __memcpy_scalar)
 SYM_FUNC_ALIAS_WEAK(memcpy, __memcpy)
-SYM_FUNC_ALIAS(__pi_memcpy, __memcpy)
-SYM_FUNC_ALIAS(__pi___memcpy, __memcpy)
+SYM_FUNC_ALIAS(__pi_memcpy, __memcpy_scalar)
+SYM_FUNC_ALIAS(__pi___memcpy, __memcpy_scalar)
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
