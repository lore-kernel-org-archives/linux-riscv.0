Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C7B606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 09:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wS+5s/Q6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6mfXrP5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IITKyI0H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8FpAwzWm7eJD8VMFsnX5HQTtMErEvC1fWhOnsB4Y9Rk=; b=wS+5s/Q6owbSrh98Jdo1HuEQmA
	v8LUdQdg+8E539WBJKUVb78WBOtOb4BzFKMy8Bl5cD+CagqktU1PWhQnfru9xvqCfu30H7fv5g0A5
	oPKenyTTkWji5/pzTtP3JJR5WkxE5ySECKn2K5DL9+WlD8ujv1T46HwC/L9eeLB7UbGMnKMlSsjat
	9wN947RTa0BKT7PuB1tCyCP7yB/J9UL45hHe1Q7rRTwl/yPwLnL059rDyhpYZ1ttOl4Ur2ZwgYek2
	3aZ+9wD6M7NPTrwAZfYWWotYBeIRgtz0n34PQd6SfTJ+jRqNALuxfXSwQO8LKYQ2CNpUSR/0ga/MQ
	aAujaauA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbZr-00000001mwu-1RDF;
	Sun, 29 Nov 2026 09:52:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbZp-00000001mwX-0qNC
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 09:52:10 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4JHDE2451255
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 09:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=; b=d6mfXrP5E28Iw8mm
	fE3VUWtQCHWUIy4300BQZ9eB2ItlEFWFteOsL3yy9BBqubYZXyb4Sl7g7F4goumU
	22U8h9Xa1uS0ba8jTfnHgI3l0sxjNwvG2dGd7AXMjKrMZRqwU49v0YJJASJmp2+V
	w22U939MBpNcc9gC8DjrWkCLAlsMD7GFMiLe9bkcQfLmy8YY/8ArCEbZQ8UwQjcQ
	WDjndtZ/yxxgaaxXAcILF29Xgn378nHyFMd86F4AhGxRmjYNeeA3crcj0YKVslUs
	98bPzMFcrF0Qx+LAubWVH5sUcZEA8K1yKaMK7xkJciiDHKk1CPMsvKz2h6QpyYiH
	G2o1aQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7anjf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 09:52:07 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so177855521cf.2
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 01:52:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795945927; cv=none;
        d=google.com; s=arc-20260327;
        b=g1B+4WZupW0qbR2KfNJvTGBjzkY1O+dfF3tpZuLJOF6qVlXcyV5aku9/6LoAooc3gw
         nWfUtnGvzc3Ts64Ltanwlb9FXl8DvhgSoCEa7KpaPdj9cYbj90AiU3CLqacQW3nSIX1v
         XKyLCPxwA0z/urdxRjLxXwv9ik07tmAiXZNbEzQZFss3gh+m4X9eV50d++58gli9eoBc
         9d2sgfeFEE3iF8F/1YoPhJ2uPo6AJzoHxoPntYC/6po5vqPKeXSnjKdsV59cO1RSZKzJ
         DQFJaM6F2uivQughZstD5dHLXRnb3qFW9UsYrIICcfHK+ttB3oBvFeNMIFedhjX6ShdG
         sLpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        fh=KvRYQvt0j8M6OS8M3Et/5UZmADixkui11q6jGz8ibew=;
        b=ie0T7TKqJTTKdCBAytP/GjIB/E6yZ6ifuG1nuq6k3e4TV1afoyMtliGe1bPonIJZOa
         JYid4TWH3cKdxXiEbWEqcYVWF+G7zgprjc+7twQPyWYUG0aeGxFf0658c/Xx0JeJnlA7
         ehUdSQTV8eNrVuIzz8G/2VQjqYlI74NnUP+4WpU+oNPsnIvV0xyUBKN7fyC+QT89r7kc
         VKUbPKzFsgoyWQYXsCC/3W1I7FxUZVxoptnHwyKAalYS4xIUct9INByRoGMDPeV0nMyJ
         ZAuKMOVEcVX+WzxVyQuLdeUQbpZbtnTJiATfSVuVK8Oxb/22r+pLPQq1j0WWPdvCaGWZ
         q+ag==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795945927; x=1796550727; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        b=IITKyI0HSpzIFwf0ZXz0psJsXMu+6ZWvp1N6Mshm2FiMXObuegdQgZFdDPObfot5Up
         uusiXbFBhUymFywowIDRtTY5czKTlAx7mV/hNkIMVql8DZKvXyRq/6kfJEvoHGJLnSvS
         iL5tMXdP3rlvY8FZHCXa2LPTr4r4x5hGmMGvTSxoW0hPevpKNC4uHYDbk7d8ipyT9Isj
         rmh3Rs9AOza4ELLRparW5p5eRJqR37ufwc/mbtmIqJO1zcxfgZ3uE4HEN3EK1dez9+xY
         vasW2iO3tpo9t677OMhO2Qv6r6RN5/+ioSjnv4QiAOq5vOWznFJ4eQC5Mwpiq56VaTmO
         329A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945927; x=1796550727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        b=gbaqbXZUbWlYWZSukNY/CmkOE88Bj83P8YE5ldaAmKxUYuXTGYrXPyEevLdqaJTg4U
         p9V1RSaq5UvSUarPPO5Zud1VkDTO5AXIBej2mRFPble6YvaJwTsFPRXPyyWP/2TKm1Lk
         /Z8JIV2HzSfFT5R3vSu7XGBT9ABa6T5/9amJCWYtBfDkjw7d8rcPASnWy33smajyRWHP
         QSJPkFOyU7vf5guCuBvZz5e+Rq7TrPB4vU5vfDj7T9B2h60q1boPa2s1K7M5CTJoz1Np
         8wxyNDlFq4oaBiSUNSVfUzAjTgqpJHZyUu2CRdHfsCOVxxXqJ1A1qtPVeoF5Fmkaxpq+
         Dg6w==
X-Forwarded-Encrypted: i=1; AL+hErG8C7fK7s23OFfBjVAdrPJ8JzF9u4L6YAu/1grYKh7qaKSSpVXP6qFCnI1AaWJ7/gotBSrelUgTpa/ong==@lists.infradead.org
X-Gm-Message-State: APuU4Z/5rbR8RUmn7zCYu6LlFyCi6R7YsblhXI3wguGwqXQ0y31FpX4m
	T+fHzxN+bX78+zoYZSHSoqsN+gsy64STrZM4iKKCWakBepVSyvRBdYU1+brK3QgKkpUc3VoUA5I
	ifvS8tCdn1Ztlagswig2aN7o5ONFpeDjRI8U2iIqhwsGtFC04thJ++udjusrzQcwtIsYHlQ6gUO
	pIdFKbOMOYAj1ILguIFTOQxlS60nXoDBr620Zr26UUjpY1eA==
X-Gm-Gg: AZFdTZeNazrh+opZK54G7qgq1S6bmtN7c+8MSGIYvdPjcKb+ETQnwrsTHafKbhM9Z6D
	pcP9H+hRZzcwY2lIzUwjYphtT1gng4VpNt5k/MBXoU2x4SCgsw/05hCaj2C5jpbmEziQRMMnaIt
	64o6FofO44RxBKfr7IpgDR1/n/1lxtpUPxYKEaONQK62ZuPF+r3lcY6CMmqxbQL84cpVZPsmf/P
	nnmRzjsRcNViu+ATw==
X-Received: by 2002:a05:622a:181a:b0:55d:3219:352f with SMTP id d75a77b69052e-55d76993d68mr594096551cf.9.1795945927310;
        Sun, 29 Nov 2026 01:52:07 -0800 (PST)
X-Received: by 2002:a05:622a:181a:b0:55d:3219:352f with SMTP id
 d75a77b69052e-55d76993d68mr594096371cf.9.1795945926841; Sun, 29 Nov 2026
 01:52:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:21:56 +0530
X-Gm-Features: Aa3M54pTWff1q6c5mYTXoCISwJ5AeGtr2xSvfH5BYaX9zxknhErO1tdM5KP0C_g
Message-ID: <CAFR3w35Keh=KQUQafZQxHs_nmcVzoL5oZu7F5tuJsKx=_CjYCQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to arch/riscv
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
X-Proofpoint-ORIG-GUID: YS-eg9Kj6mHgubJXVtuw0V63RA3wBmEP
X-Proofpoint-GUID: YS-eg9Kj6mHgubJXVtuw0V63RA3wBmEP
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0bf5c7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=x-BgSH5_jc_cY81l3U8A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX/RIUaJPgYJFc
 HBxXf5jDLPEkH+MPhGUDfebGwRYBCA/9KIZTq5oqEH30pwSjobLNXUNC3Z7uLWctnu7uXV00u+Z
 5g4CS9qT6BBcK1Hwv309O3haqE/lqEw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX0l7jeOTxGnbB
 F3sD1S24dZlx3B/+hJme9fPuwDDOoaBilVT6KDHVxtU3btioHBK8JG7fHLJiGt4+8XKwJ0I1JED
 a5ftWicqqmUPkjFhDTQqsHCHx30dblSDr6SN6D9ZwIq/DXGKg15LHfChYqX4F3diUOfI5M8e2YD
 Bp/+YiDQU+vemN4H19zJdPhQkq+Cytb/LxPdpd1e+OPltExwdCXqsRaTvHYylUjyyV1r/0X6dDk
 6L4hrphzDc8fy9h5lb1+5oqp13uJmh2JleVOLYJlun9ZA4C5atKDb/GKNVSEd6mBRtsNjOfwXXv
 u/ETgttrFq42KpdT0Jx1ONrrrJp+sD0BkQsYDRGa0fY4Yq9ZmHSIgXJusn+tdG+hHt/a4OKY3Kz
 XxXn9Im2kJ0MTobX0TPLqFlYbS0KU6XZTonNMlvCxV85EzbB/BDW5+R0m8X6FeKfVvCt0LeuglC
 wj436uaKaV6qCDTwdPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_015209_357934_FF91799F 
X-CRM114-Status: GOOD (  14.23  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMTYsIDIwMjYgYXQgMTA6NTfigK9BTSBBbnVwIFBhdGVsIDxhbnVwLnBhdGVs
QG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhlcmUgYXJlIHVwY29taW5nIGtlcm5lbCBj
aGFuZ2VzIChzdWNoIGFzIFJJU0MtViBFSU5KIEZGSCBzdXBwb3J0KQo+IHdoZXJlIHRoZSBNUFhZ
IGNoYW5uZWxfaWQgaXMga25vd24gYnV0IHRoZSBMaW51eCBtYWlsYm94IGNoYW5uZWwKPiBpbnN0
YW5jZSBpcyBub3QgYXZhaWxhYmxlLiBGb3Igc3VjaCBjYXNlcywgdGhlIGtlcm5lbCB3aWxsIGRp
cmVjdGx5Cj4gZG8gU0JJIE1QWFkgY2FsbHMgYnlwYXNzaW5nIHRoZSBMaW51eCBtYWlsYm94IGZy
YW1ld29yayBhbmQgc2hhcmUKPiB0aGUgTVBYWSBzaGFyZWQgbWVtb3J5IHdpdGggdGhlIExpbnV4
IFNCSSBNUFhZIG1haWxib3ggZHJpdmVyLgo+Cj4gVG8gc3VwcG9ydCB0aGUgYWJvdmUsIG1vdmUg
dGhlIGNvbW1vbiBNUFhZIGhlbHBlciByb3V0aW5lcyBhbmQKPiBNUFhZIHNoYXJlZCBtZW1vcnkg
bWFuYWdlbWVudCBmcm9tIExpbnV4IFNCSSBNUFhZIG1haWxib3ggZHJpdmVyCj4gdG8gYXJjaC9y
aXNjdi4KPgo+IENvLWRldmVsb3BlZC1ieTogSGltYW5zaHUgQ2hhdWhhbiA8aGltYW5zaHUuY2hh
dWhhbkBvc3MucXVhbGNvbW0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IEhpbWFuc2h1IENoYXVoYW4g
PGhpbWFuc2h1LmNoYXVoYW5Ab3NzLnF1YWxjb21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBBbnVw
IFBhdGVsIDxhbnVwLnBhdGVsQG9zcy5xdWFsY29tbS5jb20+Cj4gLS0tCj4gIGFyY2gvcmlzY3Yv
aW5jbHVkZS9hc20vc2JpLmggICAgICAgICAgfCAgODYgKysrKystCj4gIGFyY2gvcmlzY3Yva2Vy
bmVsL01ha2VmaWxlICAgICAgICAgICAgfCAgIDIgKy0KPiAgYXJjaC9yaXNjdi9rZXJuZWwvc2Jp
X21weHkuYyAgICAgICAgICB8IDM0MCArKysrKysrKysrKysrKysrKysrKysrKwo+ICBkcml2ZXJz
L21haWxib3gvcmlzY3Ytc2JpLW1weHktbWJveC5jIHwgMzg2ICsrKy0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tCj4gIDQgZmlsZXMgY2hhbmdlZCwgNDYwIGluc2VydGlvbnMoKyksIDM1NCBkZWxldGlv
bnMoLSkKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGFyY2gvcmlzY3Yva2VybmVsL3NiaV9tcHh5LmMK
PgoKTEdUTQoKUmV2aWV3ZWQtYnk6IFJhaHVsIFBhdGhhayA8cmFodWwucGF0aGFrQG9zcy5xdWFs
Y29tbS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2
Cg==
