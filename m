Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A951A606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HLUdtrm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AajDSAzE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pqNjO/rXQiJr1C1lO5BhQEHEaPFIiRzWEvS6Efdi65U=; b=2HLUdtrmgEFD4QV65g912CN26F
	hYa1W6xA8Jy4JReh7krBiOn1+cd4pQjynCvLyie5nW4f4mKGZk6w+zai3lQDet59RqUMGDEWZlG3I
	IW3/ajCBwsedAvZWQt/qk5eP0F+1uoQ3P9xsL9AX6qxgMG4BwRdG3/M8yGWsC1dAPvA/5tTgwds30
	HeGWgwfMEksdikWALg0+AwVAatshuVX62Q/+ABf5U4W1J657NK6ICCXi5Y1Q4uW0UcL6udp/ukf7l
	5X9tRhj5NVINm7BRWF3scoIZBt1FMFyQMT3sp9PKE5DTtZgfCmmj65MSm9vJTQzhaLVKZGCQQ3y3C
	rBU5/mLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCr-00000006H0E-2viS;
	Sun, 20 Dec 2026 13:44:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCm-00000006GwT-0bRU
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 13:44:08 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9qlU84183191
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 13:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=; b=P6SARzV4+xzcUe/B
	xOna2SNdPDJ9INNA9NKJizXQ5wRUI0uhf9vQh791LHpZKF++yjwCve7jnIk9txmP
	t+jFZRUXFGyBoCyUsiJvZgOsKuv/GAF0uFwnzt5GbNmgO5MJ6xMsjIJ9ypiyiMHT
	RfdWczP+f9KDEky+lwifYQOIsl/epMfe+yWlpxfJHOczYMiVjTJC/0ONBO4yW9ut
	LZJz3UvKC2vrYFtaAT1B4gotigk3VW+/dqhbQWra1wsrOYMuZ9mso+49NKQwFzgB
	a9BIIEWPoCMNatSfR/G2zjOgGqU57H3LjAsLCLQf9qVMVC5kmdi9C+tzlKL46qml
	Uy/Xrw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 13:44:03 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b37869f851so54433257b3.2
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 05:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774243; x=1798379043; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=AajDSAzEneFy0akz9/4s24h9Jf6novc6CL3yIsy1IVyFxyMEts5RH0M8YTG9Sf0FzE
         W+Qr0zfjq2qTm4/drNpkvO0OBHjzQFVVxQKHzqATXOvE3WkSYNzwz6PIyrLNObCyMKBh
         gvSHt9TbuLqD+KBxhWBJAK6QDb8HI1CT5ptfPaoiC0B6bHUqRZIU/5ebZWMSEIiMr0M2
         UFqTXVhxj8cIbwlzYm3DA5bHCkZbGAd7WM2pzdJbGu/K+cgk6zTWX30VI9Pa/ksXHC0+
         ZbQHpX3o9h8XFJ1zzUzp5Tl5Ah+2+gwLfJVBgubtAZ4/SaiZavHR4lX0L/B04qtIRU6V
         ZNJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774243; x=1798379043;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=KCsWqnBNPJGRJ3XKM5/E6j+0GPZRiaFdD7Lty0qd/3xrFEYDnmFyYcL6W5QQLemEEf
         /5M0HMQ7s+QPdmaMdNuaL4V0iVysW0G7nXwVFPQ5uAFsRMa5OUHOgp2gr5YENd7rFY/k
         s+AVFFbUHwe1UKpF20W9wB+2C4SlGHeMoDImh25khrnExqfMGa4uXFEP3m7X/KPrEbvW
         qS/uI+kt+yYUYW9Tu9WdAvuujTw0dNpXo6/cILkfrgg9RnAS9MpSe9wO1OkkrJYBUy+b
         I0WhSpA+Q8lrNbzJlrHzNq8BzSUb7acWpvxqE7V7VZm/LHo5n/qeTiBHmiTWnS6N0tRl
         qagA==
X-Forwarded-Encrypted: i=1; AL+hErH4Lhwj2QpUZwXFQZa6tAkRGyOaz1+pLoKD6t9p2ypQKK/T3o3L46MQN9qmmDe4t7ZwHO0N6QPtsYMMWg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE6c4BXRQIwZV9ak8v9DnYMYKKRut7KzfGViLEukwSsNNcHYJ4C
	9H+6V2dzhH8WoI+VSmmGBR0ZNCLhoC+WqtE39pzh1Zlsjl1n2r/k5j/LyjYjRq2wBKghzwtS85G
	dGDgkhJK6rj2JuURr4V05rT/dO6w40235jkYFIEVufyDT4YNHShYj5nzcXEs6lvcQsUDxzl4=
X-Gm-Gg: AZFdTZeT13E/cnA9XTCorS3lcCFmABydj122S+nfkULE7VMcrMXS+En+lL8dufHftIJ
	Ooq3bENj3BlASUoOoq90dSPpbEjmLN5xVY/P1A7RlaJdm4NWsX6p2N3Smw3mYl6gZI0+NhdTFyv
	K+0AzCNRkJiHOwpsrqY74Z+3WJw2l3FAAnAsVlUjp+8uWu1VD2KyfpNzXuerloBLejWDDt9z676
	Sc8kPnEkXTRuARjcR3rvzHuaqMDlkFA0ep5KEPFZAfXwgIgRztkp8wvJqbHByh4VEynSF0LGiv/
	ZnJbK3t2cEaE7f3zHZz9oMaegJ6Qe6l9m3KRlkTo+h89R9hiHfi/fpuO2F0B3yIUxV2rYsY9Lfo
	C7gpS39KvsYpUKar8h/+DSZUY1qcjpe4PH+Nt02s7f/rh2FhHErIRnrohv8kBfe0takYCKr5RgN
	9szgFTMWxn5H98N1NesJcr
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298217b3.61.1797774242036;
        Sun, 20 Dec 2026 05:44:02 -0800 (PST)
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298077b3.61.1797774241384;
        Sun, 20 Dec 2026 05:44:01 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm21056427b3.24.2026.12.20.05.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:44:00 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:08 -0500
Subject: [PATCH 2/2] riscv: defconfig: enable ACLINT_SSWI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261220-riscv-aclint-sswi-v1-2-74488c884a39@oss.qualcomm.com>
References: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
In-Reply-To: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=iWL87hoHq/+eZ1oy6koppVbCGcaR8MRhdhpFFsP7q5A=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1273Bx2Z2v9j6+PDVXDvlU8nX64WC1x744c/at7St6
 8LfXZxhHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRPVUM/2xNTY7FSOx8Pfmz
 qyDf9ovdkU56K/t+M229pnL0v3Kz8BqGf8odm5f/a1r7i+tyAtsK/fLv9Z8eH1Iv2ZUzb0KP3kL
 7P5wA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX8PPh+1aRPjKj
 4PXzZapeBGUIpXbEnyCLGXpSjIdHt0N2J1lNKYepBRGy2CbgAVG4Zw03nb/hDMF/ecykaoXm31X
 cnXPngnGqA0B5NiGm28DMiGk3h3h0rFQv+RFSM68DXk2CfOi+GoyW03fC34RXxdS0cHyqRqKZl5
 qyDi6aqXLmltum57BsJjxUJjH+Oj4mL0ZE/jkvnTe7SzP/JsC9gd2uoqqVk0awNf5GJ0fOdhn0A
 Zp5qFX1/Lbk/11GK2eK19NRF3ktNWaZgZWGLmhcoySd9BVPujdJdL0WLL29Gu+RzhWgOXGInYYS
 k+mfqsTAMrVh9nsGYm+wwPkAx1lW6H7JjDnWNWp48wtyvmaBcthbSy8j8PwhePDhagqi26OekfY
 A615XRGIwySS7fRjq9n4n4F2TvjoJsPFfRcodwGE00+Fevzt6zs+m43yzEU0o9Agr2gRlTkxDZe
 +i2L/mJUdisIfuRGvsg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27dba3 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AxKWgsLTJUqlUM5ksJoA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: nYxJtpywobsjtX7riSJHelDD0jzeDNyw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX18Of8wjxlvwx
 IH/mxrU7PmnJa6mV3kjfyvUI2oiHCVxuefgyaXk+7qGp9H/mPZICoIFJcMAfMwJK34c/yH99mSR
 7EGtw4qKOROoa0kkqwwXIDV0JkR+0jA=
X-Proofpoint-ORIG-GUID: nYxJtpywobsjtX7riSJHelDD0jzeDNyw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_054404_318289_D3B10A67 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The defconfig lists the ACLINT SSWI driver under its old name,
THEAD_C900_ACLINT_SSWI, which has had no effect since
commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option. The
driver is not built, and Sophgo SG2044 and Anlogic DR1V90 send each IPI
with an SBI call, which traps into the firmware, instead of a register
write to the SSWI device.

List the option under its current name.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 25b1b8f885ebf..da005f9d2cb5e 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -260,7 +260,7 @@ CONFIG_PM_DEVFREQ=y
 CONFIG_IIO=y
 CONFIG_PWM=y
 CONFIG_PWM_PXA=m
-CONFIG_THEAD_C900_ACLINT_SSWI=y
+CONFIG_ACLINT_SSWI=y
 CONFIG_PHY_SUN4I_USB=m
 CONFIG_PHY_STARFIVE_JH7110_DPHY_RX=m
 CONFIG_PHY_STARFIVE_JH7110_PCIE=m

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
