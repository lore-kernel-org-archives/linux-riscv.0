Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB26F606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BUbvbI83;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=GrNPvs8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-Id:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UisrZUaFKTs9hvgLbxF31hHnmw/DTbNrjLNygTNDQvg=; b=BUbvbI837qDEKdgllsU+BKScc1
	7giuUNCbhGO8lesMV8GqZ07DfUpZbK+lh9dkr+rziL/YHWNeg2YSa3S2TOIjlI7tE9/EvIiyqttwz
	AByuVa0g7GdcaEXTSqMJSuQ8B3jBX1kbMdGMJ1tuko50CTR7OhSAbd3MQNwN0h7ire5TgcchoAjqy
	S4Xx+gce+aA16nxaEcIs6A5ogOi2P32Qep77FBIJDjo53L5Waf/KCXWjdXByale0kIU0jDu8TqnpT
	pVOnzJoQ4Fpn/k0ursoncuMhh9Wpmd+93NAN8b+f//bxg3Ah1ReVFCt9Ea+TitlXhtVGdc1BHGDpw
	/WAi8IDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUkB-00000009PKp-2HUu;
	Tue, 01 Dec 2026 20:46:31 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xS8Pl-0000000FZVm-2qop
	for linux-riscv@lists.infradead.org;
	Sat, 14 Nov 2026 07:43:13 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jRR1c0LDKz5B0yy;
	Sat, 14 Nov 2026 15:43:00 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1794642180;
	bh=N0NdiKv+Fy5j35Vr2TJujUaTH6LyttgdteR+TV6ffEE=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=GrNPvs8fH1l6EXxodo0uQbX9Eu7u+nReTyf+qYM5MedMvl2wqHlkpj7mxVMMSz08Q
	 1kbTlXQLXJoyNWgYsR6CeXnQ7wyBV9fv7iHqrR3yHyZel0mnpZtrbSVMcW9zjuwmX9
	 xqvJrREq1kSEYbmVQLp/5jUqEEjFXI7+TOjNa+azIuNly6a2ZSk+5yU7g/j7nLNbSN
	 YVzwMlcm7Fb/8lqhjs26hroNRqyBoQDc8bO1wzJGb8lha/MpYY3aS6q33iKtwJg2Oy
	 fz1tePuvGD8kReyCYbS4Wi2H9siIWZjNzvW9Lrt966AqhYm1WwmtB5R+JIpG1hx2mS
	 7BA0Nnww1u3lg==
Received: (from root@localhost)
	by mse-fl2.zte.com.cn id 6AE7gvSS003252;
	Sat, 14 Nov 2026 15:42:57 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Message-Id: <202611140742.6AE7gvSS003252@mse-fl2.zte.com.cn>
Received: from szxlzmapp01.zte.com.cn ([10.5.231.85])
	by mse-fl1.zte.com.cn with SMTP id 6AE7CYhk085745;
	Sat, 14 Nov 2026 15:12:34 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Received: from mapi (szxlzmapp03[null])
	by mapi (Zmail) with MAPI id mid16;
	Sat, 14 Nov 2026 15:12:36 +0800 (CST)
X-Zmail-TransId: 2b056af809e45c4-784e3
X-Mailer: Zmail v1.0
In-Reply-To: <20261113171814934o6LPuMlJany05GJxxk6Er@zte.com.cn>
References: 20261113171814934o6LPuMlJany05GJxxk6Er@zte.com.cn
Date: Sat, 14 Nov 2026 15:12:36 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <lv.yating@zte.com.cn>
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>,
        <alex@ghiti.fr>
Cc: <linux-riscv@lists.infradead.org>, <liu.qingtao2@zte.com.cn>,
        <he.yilin@zte.com.cn>, <zhang.cheng35@zte.com.cn>,
        <ye.zhihao1@zte.com.cn>, <liu.xuemei1@zte.com.cn>,
        <hu.shengming@zte.com.cn>
Subject: =?UTF-8?B?W1BBVENIIDEvMl0gcmlzY3Y6IEFkZCBMZWFwUmlzZSBUZWNobm9sb2d5IHRvIHRoZSB2ZW5kb3IgbGlzdA==?=
X-MAIL: mse-fl2.zte.com.cn 6AE7gvSS003252
X-MSS: AUDITRELEASE@mse-fl2.zte.com.cn
X-TLS: YES
X-ENVELOPE-SENDER: lv.yating@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 14 Nov 2026 15:43:00 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6AF81104.000/4jRR1c0LDKz5B0yy
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261113_234310_237377_3898ED44 
X-CRM114-Status: UNSURE (   5.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Tue, 01 Dec 2026 12:45:58 -0800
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lv Yating <lv.yating@zte.com.cn>

Beijing LeapRise Technology Co., Ltd. has been assigned a JEDEC
manufacturer identity: bank 0x12 with final byte 0x66. Per the
JEP106 encoding used for mvendorid, with the parity bit dropped:

    mvendorid = (bank << 7) | (byte & 0x7f) = 0x966

Add LEAPRISE_VENDOR_ID to the vendor ID list as groundwork for
follow-up patches.

Signed-off-by: Lv Yating <lv.yating@zte.com.cn>
---
 arch/riscv/include/asm/vendorid_list.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/include/asm/vendorid_list.h b/arch/riscv/include/asm/vendorid_list.h
index 7f5030ee1fcf..2d0a8a2e4a67 100644
--- a/arch/riscv/include/asm/vendorid_list.h
+++ b/arch/riscv/include/asm/vendorid_list.h
@@ -6,6 +6,7 @@
 #define ASM_VENDOR_LIST_H

 #define ANDES_VENDOR_ID		0x31e
+#define LEAPRISE_VENDOR_ID	0x966
 #define MICROCHIP_VENDOR_ID	0x029
 #define MIPS_VENDOR_ID		0x127
 #define SIFIVE_VENDOR_ID	0x489
-- 
2.27.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
