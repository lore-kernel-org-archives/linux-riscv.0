Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5965F606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 02:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3FbYVCm2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdoLwRX3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeNH3zDt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=saParMCXKSQ9eCVt1vQGPAoeQeevasGBTzAY8R1DM30=; b=3FbYVCm2p5FyYYhP4j4PREGnEC
	2sH45h66FDw8iKzPv1DUVuE2h2JybUGmOOrM60ktfSjZxw0+TInRvfqeCAIQtzXTXosNaEWz2eyn8
	zdNS7up92JDOH3n8Z26bundCeqmkueZy+LE563SBOeKzP6BzRTXo2JRRs3ch9UxJ8gzwwmX16/jZK
	hDZ8nKO5Ailtjchh9sk6QnZGmMzccxrfUrnbKd70bBoD8AX/awdq2GfXLG3QZIlzsgGL4yp70WANl
	3AIzEvqTBreFFZkn18J01DpuKENivqkASQZ5FRIQ1Bs7G/QvWY5jTbxtEPP9y9jJuUEDdAnn+J6KD
	+Eg4s2pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1l1-000000037ZW-2GAw;
	Sun, 06 Dec 2026 02:13:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1kz-000000037Yd-2j9V
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 02:13:42 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NaADS3929181
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 02:13:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=; b=mdoLwRX3Vk74w9PV
	Gmlk1NsEbPkFoa7S5tT39kcnFiXCgEiP+6AoxuUiISb8jUTaYpAo3vUsNTfmGShX
	cwjFnJbSBLaF/5aozVzy1esChM//NksA4/1nLnRPiuyXtBn6PYoValmqqbHwXq8P
	zCZBfxQO3WMEFif5y7lmBE2xUjY9RntfCRxqEVJ11RcgRmFzGPLw+lgpcsgrAzlS
	tni3NVuaK15vD9bkK2IvVkQ2+N/JYZ+ej6LNe+l1rrVYDK/102IUDMJMRC19+sJp
	S7MIzvL2CaWNgydhkf9q6U3a2meHPENyOaKBwj4jDrfptJD1kEV8wBsjtsZTEPxE
	62plUQ==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwtnkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 02:13:40 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67be4f2f42eso3441631d50.0
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 18:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796523220; x=1797128020; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=;
        b=IeNH3zDt6+7CVmvPrwPDG7mU4xAFkOUsBh0xIGLfA8YUuD6yy49LcIfqMltDg00jwx
         waGOugVyMBvJkp2MXmCblH2IKGSktFqOGF6YlOebWsJ7pGpJ1o0hgiNa8OsfJZUTbJXt
         BehBXJLMctRtYLNDuJQlO6+uI/Ht5tMTaBuBH4eeaf9GMX/w4b4d0yof7AxVvGfevVA2
         7RBfC5Zox+JmUeMseBJFjO52rUyKSNl0Uc6QhTpMreTqy7Ky1NcWollxzmxR+4V2we9z
         lG31XVuWnBZOp9ZWiL8CWwcuAdKlUoSq4ToSjxZq4y1jNwttvKxQEMocusqdH8p95UIo
         cF9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523220; x=1797128020;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=;
        b=kQ8zHUN5hhxdcdiuRvWVWi4m2lcNFwGOUtGuRnNSsLRUUoNjTCwGX4WhTa1ngTAoVX
         8jK0Wh4xGSiXQUu/srwz7UN2azyGWLxijXB96aY+4NHVmPU4LXLZdgfORuIhj3FeQsgt
         DnmJat3cLi/g0skfyl5eO7+fpyzW9tJZSQ3VbOuKCrj4gVwf5aHmRgcP7g5ijcckTIB4
         fGzeDW/BwUrCeH0UM0BgsINYDQanAK0neIVNhaPFMtCmHaQlvuGiv15caCOdQpLkc3dx
         i6Y1aCJaPf7AfYJA8DnAFz/Ocm3vwCr037UbALTNdW5POaTql7wHuteqDcVAFdeb7lks
         FbOA==
X-Gm-Message-State: AB4q+uGpqS6uzFUXFc8uMzItl8lLbMuLtRc77zm2Q0r4vud5mumWG06w
	yT2w7hsZw0nTa9fNJZDTiarqzF63fGOrmqOPd9oB3p3PHb/4KbGorgmPWgM6YyWtGR0XULsSvpC
	FeJel3UrzTmIIE/ChAJ9dATitGphyyA3Nu4nKsskVUWXQyDzbVLbsDdJB3/geibglaXukgWo=
X-Gm-Gg: AZFdTZdsMqqoiLyadVlOMaOJPJLi8HdaVwpWnC2qsIuWMpf1vs9HNTEhCUZJbdBCUjG
	YXd1djai/hRQv3IMGTWa+pOToqw98K/m3p7EltbZh+YgX/4AwtHvDvZGbnzAXKGxhDzFGojWHYE
	cbS5VfsmoGaXpO7Se/UMyhhApiX9/Mk8dJf1HpryLISu3+ArY2onRDdDSvY0Bb9u7LK0XiN0OSb
	5Yz3dlw6icwgsQbQ1lnm2UBKanBlHqiFehlMUKQrSq4YfE34wRFblXfHReX4W8S9WiI4Kf1bVCM
	GPxAhoJT9hnt/PJKv2W7DFWVnXTAcjsjQFZaYpZxumC6tBIzKi6ymfF/nfF+jESIW23JDAxCom8
	0xi76U3YyCEsFynpM6j0iMEhNzo0KoGjnNust7JchNANEMLZMXxCzjotAM4yVibnqWM2vu9VJxF
	9Jpq4bPA89aw==
X-Received: by 2002:a05:690e:13cf:b0:67d:b3b0:e040 with SMTP id 956f58d0204a3-67f72437f76mr2424018d50.28.1796523219760;
        Sat, 05 Dec 2026 18:13:39 -0800 (PST)
X-Received: by 2002:a05:690e:13cf:b0:67d:b3b0:e040 with SMTP id 956f58d0204a3-67f72437f76mr2424006d50.28.1796523219186;
        Sat, 05 Dec 2026 18:13:39 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c084800sm2862923d50.6.2026.12.05.18.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:13:38 -0800 (PST)
Date: Sat, 05 Dec 2026 21:13:35 -0500
Message-ID: <a6fb27659c36013a522d171ca70f1211.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>
Subject: Re: [PATCH v2 0/6] riscv: hwprobe: do not report disabled extensions
In-Reply-To: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: XzPCqKUP617VwEt94v51witLptRojdX6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwOCBTYWx0ZWRfX6k95q7Gkd8/9
 gIn+IlrWEx8gQhJM56j/BVAszLgAjQ1Z3nwQy7cwq+rj70wEiEBCNsbUv2h9se38d/uWRUhpERX
 HXMlTQFChFUUbb6+C0duG5iOeRzjlbc=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b14c4d4 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Lj4mkhC8-jEZD33ur6QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwOCBTYWx0ZWRfX+QaJYbkBh7Tu
 xm6Ik3qXCl96RKzUimWX0qhuiaYA26TtyA6KH68JlFp1JYJihSWeglcOXeNmsP3au3Sqwk/JuLv
 LzPFXLexDEm4zhsuU1vgClfu90bYbTVP4KHixEeXQMr2a4UvAFkseOnzghZlObHmzuBUmCewz8U
 DNnLMAyH2LIinGBp8KxGuud1AA0shSQL3/8waws0QAQxh6/3bRQI/ptqDYJySFl3kxTC/+aUNzh
 xQ08pMl+AA2fn/hUVtPD9zt7a0lsLn9WZKTyyUBpL7bhufZCeJJXHzS47pc2nJeKa6ZHG7ocjox
 IR/+IH7CuTmrA/aUi2ytqQKlTMbAXW8cI1xV46h/1ygSOXsJruk/PGmQ78zfzLbHuuh+LTggnXs
 Z0q4R4Jk6OKdj8CRRQd9SblB44Rdge8aX7VzQliRx6BdWtm3s3A4j1u8zEh1dutamP4NKQcB1H3
 nejQQnwp7GeH/n40p4g==
X-Proofpoint-ORIG-GUID: XzPCqKUP617VwEt94v51witLptRojdX6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_181341_828080_857B2D07 
X-CRM114-Status: UNSURE (   8.43  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.5 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUmFkaW0sCgpPbiBUdWUsIDEwIE5vdiAyMDI2IDE4OjUwOjQyICswMTAwLCBSYWRpbSBLcsSN
bcOhxZkgd3JvdGU6Cj4gVGhpcyBzZXJpZXMgaW1wcm92ZXMgdGhlIHNpdHVhdGlvbiBieSBvbmx5
IHJlcG9ydGluZyBleHRlbnNpb25zIHRoYXQgdGhlCj4gaHdwcm9iZSBjYWxsZXIgY2FuIGFjdHVh
bGx5IHVzZSBvbiBhbGwgcXVlcmllZCBoYXJ0cy4KClRlc3RlZCBvbiBRRU1VIHZpcnQsIHY3LjQt
cmMxIHdpdGggYW5kIHdpdGhvdXQgdGhlIHNlcmllcywgdGhhdCBod3Byb2JlCmhpZGVzIHRoZSBl
eHRlbnNpb25zIHVzZXIgbW9kZSBjYW5ub3QgdXNlLgoKUGF0Y2hlcyA1IGFuZCA2IGFyZSB2ZW5k
b3Itc3BlY2lmaWMgZXh0ZW5zaW9ucyB0aGF0IFFFTVUgZG9lcyBub3QKaW1wbGVtZW50LCBzbyBv
bmx5IHRoZWlyIGh3cHJvYmUgcmVwb3J0aW5nIGNvdWxkIGJlIHRlc3RlZC4KClRlc3RlZC1ieTog
R3VvZG9uZyBYdSA8Z3VvZG9uZy54dUBvc3MucXVhbGNvbW0uY29tPgoKVGVzdCBwbGFuIGJ5IG1l
OyB0ZXN0IGV4ZWN1dGlvbiBieSBBSS4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcmlzY3YK
