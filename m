Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D57606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YaGsOhex;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=0f4mOhhR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-Id:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UisrZUaFKTs9hvgLbxF31hHnmw/DTbNrjLNygTNDQvg=; b=YaGsOhexGOXeyriMZuGMRuI40s
	KlNEXur7iLMwoAWnwRG62DInbCcoiza2lsNKTy/84gRVKHqbulYUoVmxfgPImx52keHNY3qtcuw11
	rtGrgngs2dcNo2GPjmm3Mt7nwBb+7XaCeORE15W3BUAdXA3yb2KONTcpEYIBIDXdOYPKSg8+ohDPm
	Fx/cYKuVIlrOEWI/En3vbNi/XxMNyrw8YqWSYtkUiNZzJOD62WlVp0RYOXWs3LYrLdG7+thdcXmhM
	CGSCxUHA9XIZ07kHQPQIy31XG5JoufYtLAxS/ieMUwEWu9210KsDdpfLJTRdPq2rnoMvfxuOPNX9S
	oprL0H8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUkF-00000009PTZ-2nL6;
	Tue, 01 Dec 2026 20:46:35 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xSs12-00000001aLt-1Cjg
	for linux-riscv@lists.infradead.org;
	Mon, 16 Nov 2026 08:24:41 +0000
Received: from mse-db.zte.com.cn (unknown [10.5.228.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jSgrd4R8Wz5B17d;
	Mon, 16 Nov 2026 16:24:33 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1794817473;
	bh=N0NdiKv+Fy5j35Vr2TJujUaTH6LyttgdteR+TV6ffEE=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=0f4mOhhRbefSY5NNdtIvw1DVYk5XQK2+Rbzzgb1HwrGMyfk8sl79doLDGgL+zf9/5
	 TZx0viM9kOUXmEyI2hByf68HLA6UFbUvQp0TMEhM0moDP7Rz52r6LEWN5m7/LNwZiB
	 xDJU8wniE2JxRtdTHUQZtz35sPBCQtOYIUX6fAc9myAJFo677hoNHlEZET4P1M8tXn
	 dnkWyVkTUpqKKm8v2S4IttloWW+LFVT9pFH+09lxITFxIUmn0NHqTTk3VGxESk3gTZ
	 AJHSHk+S1TcVK5Oa+yugiuVWJyCSc48Nw99FeiJbJB4JK66X7KmGiKg38I1mzb2jOM
	 gJBH+2cglq8QQ==
Received: (from root@localhost)
	by mse-db.zte.com.cn id 6AG8OXL4051238;
	Mon, 16 Nov 2026 16:24:33 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Message-Id: <202611160824.6AG8OXL4051238@mse-db.zte.com.cn>
Received: from szxlzmapp04.zte.com.cn ([10.5.231.166])
	by mse-fl1.zte.com.cn with SMTP id 6AG8GMN1074362;
	Mon, 16 Nov 2026 16:16:22 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Received: from mapi (szxlzmapp03[null])
	by mapi (Zmail) with MAPI id mid16;
	Mon, 16 Nov 2026 16:16:24 +0800 (CST)
X-Zmail-TransId: 2b056afabbd8e45-0504e
X-Mailer: Zmail v1.0
In-Reply-To: <20261116160310759KXBV_Mm-mVT-XuE_01dgU@zte.com.cn>
References: 20261116160310759KXBV_Mm-mVT-XuE_01dgU@zte.com.cn
Date: Mon, 16 Nov 2026 16:16:24 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <lv.yating@zte.com.cn>
To: <lv.yating@zte.com.cn>
Cc: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>,
        <alex@ghiti.fr>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
        <rdunlap@infradead.org>, <linux-riscv@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <liu.qingtao2@zte.com.cn>,
        <he.yilin@zte.com.cn>, <ye.zhihao1@zte.com.cn>,
        <zhang.cheng35@zte.com.cn>, <hu.shengming@zte.com.cn>,
        <linux-doc@vger.kernel.org>, <wang.yechao255@zte.com.cn>
Subject: =?UTF-8?B?W1BBVENIIFJFU0VORCAxLzJdIHJpc2N2OiBBZGQgTGVhcFJpc2UgVGVjaG5vbG9neSB0byB0aGUgdmVuZG9yIGxpc3Q=?=
X-MAIL: mse-db.zte.com.cn 6AG8OXL4051238
X-MSS: AUDITRELEASE@mse-db.zte.com.cn
X-TLS: YES
X-ENVELOPE-SENDER: lv.yating@zte.com.cn
X-SOURCE-IP: 10.5.228.131 unknown Mon, 16 Nov 2026 16:24:33 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6AFABDC1.000/4jSgrd4R8Wz5B17d
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261116_002440_649729_0E0BA8FA 
X-CRM114-Status: UNSURE (   6.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
