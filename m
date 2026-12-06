Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39D1606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 01:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BIGKJig3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXvmgGvR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRqVxk/6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zxPA+JFANIeKWXoYyb6Yz8nCPTxWSdd33RsJmDkd+CU=; b=BIGKJig3A2KHLJP5VpDbrrYYzE
	ziJQ8zcpn/ovZIAKhZXp4ufq8kIW89GIP8PZQEMmD7XhI96Kbk4kLU5TNyMd/O9w/unhBezaKFFUW
	gO98z3Rz0HVFYzTOztpBO5WSBWhNE5rZ6KEAnJCrSLFFTEdy9VAUvJY6l3WUlO04a+OdlCjLZwfL+
	TeAWsHCpiwkaYen5pVJLYQ/lCFsEQ3FeEZiyTy7JeFkNNsHi4o93OQUZ4utcmRaCIfLHqIfqLmT+V
	WYzhWk2DlwqGWy+p1lgB2x/n6OWIqaJoPETqditGeY67tJux5s7ZUTfTLgbHbHD9cfQ4lOrwl1A5Y
	zpO8UhRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1Ix-000000036of-20q7;
	Sun, 06 Dec 2026 01:44:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1Iu-000000036oI-1MC6
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 01:44:41 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NaDvi612933
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 01:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=; b=OXvmgGvR5/m3I1E9
	D1h4z3LqpuQvUqsOGM1Np5h090JzIJaGSfqwuQIm8x8DjW0T8VqqlWI6MBA4JwPx
	6O94nn7tcJTLRNtXrJp6swfYp1/7ZRJgKMfQKMPhMy041W13avPAKOWOc1cwCLYo
	OKaF+XEiE5bHk18N/nPw5j1Vs8DYOwG6Z9VcKa2u351hLUBfX79VelDXMVWSolYt
	WS20tzJlNafVYQNlT4mLvTAQg/ZeP5Wz+CHMTzjgbYPVV0V5tFPhogU1pNuugTKr
	p7WIJzedd1bNUyhWVqruav4sP6xbhnUN7mRlpUOfnYj31PiiIBEVFRuvcJa6+Cbx
	2UkO6A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr2gn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 01:44:38 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0e878f574so35858687b3.1
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 17:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796521477; x=1797126277; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=;
        b=QRqVxk/6Sguf0RA97/oXIGmRkr9tlqIlLc+gTi2QYa/jiT3OjIVBUoKiYz3+AsgD2K
         yLyg7N+GER084cNf2iXEUpCZikiXsuOqs841QN0GOe3eV9yT4Av/qS6Vlvxk/pNOwPPd
         l6mT+HrbT+iZCCyB+9Nu4VzaLcWKjkC9dxq13JZiLdSPVI04JRX4MRsHiHsiJ5Ef+d1/
         25EJBBxDiHMoHO9W40cwoZQ8x3cSSJ0SjaS5QJWxZXfbclm+ibfo52LsYnqGu0vA9EQp
         ULKAI03Olr9cQW4sk19IMMCauOKltaZmTxZvbIr3op9G1ZAZd+9UzXl0oqQ9a7zgxXfd
         xJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796521477; x=1797126277;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=;
        b=VRlGCEj5kRnIR6vL3vzNvICN1L0qkUBw+9Pr6hoMzgk7T11R9agPuf9CBfxNyUkEzc
         7dRNYJA+O+d159bokUoYP1GqsIqQI4+Ai8H1WYnoE6dplq4Z9hh41g1Q+1GhA5ADcR1w
         3kvG6CLMqrr04P959NtA7MEeBKWNqWy4m4RfBluiqK8NI2JpEhejOfvX0KWUJV0IKQV8
         ov1syacnLoRj+Rd5rDX8DUDjn0AkQ5G0dralKZWYA8b/Luq5r5wF3jf6c5mxV3aNWO7K
         xjWUW5kSD1ZTDpHgT2CC5JNoTUiPJwjZTd2kHZ+Ifd4cRrcoRKUhrf5ek12MxVSxpqmS
         UDaw==
X-Gm-Message-State: AB4q+uFJbHkoWXOkZ7zixybgHo4x8utlkeIQuHTsL9sYs2hd9LK0+KSo
	lMXz5fPeOlNJo5/jpiytwJK2U6tFTyjJJu5LakxBl6RkX9295O5WpwZh1QymuOHDkML7PC2hjF5
	vUrFMM6tbtvnxHuKwClcGlMuGnPHPMDUDFdkFn2rDqKZLmnCWfhi4jqIG6vlUedpc/36V5iI=
X-Gm-Gg: AZFdTZdO/9fBocvbd929DfF4Ry/VV7C13A8H9//wgnSSrQb4XJeEKgx/OYJMoQKVCDM
	FJ9pDQYZX/Oys2AfY3MclaGCbAFuQ57ga7IBWW1jM2hzMT/uacZw8aZxk3C+Xkk/irmO+t3awoG
	I+HJWUVaqqbA+vm/LPJKzMYqzFFJmCYz6yJZc48tL5QePYEGYJV2NGvjB9IJF6AFPToqs2LJe07
	xNrFswXuhqBoRQwp6mNT1SgyUYyQnh95f+zjoaetkvpTKAjezuS2L6rXIxD4YiZtxqTOACzb9ov
	IfytNEISrGmZqjkzPnWiy/u29NvvAy8qQ7tq9By4C/CHG+v+YYxN4eSHs7NX9kqEaJlDBC6TLQb
	2CKnYzMPwbfsZ5JDr4S47Q8ASJLfg02Kkm3kf0GjsVPXuL1zI+8QZOeiI7ROOjciHf+/h8B6LGj
	/+u3Ll2v9VIw==
X-Received: by 2002:a05:690c:87:b0:8a8:8945:c41a with SMTP id 00721157ae682-8b5f596dd5amr44264167b3.3.1796521477387;
        Sat, 05 Dec 2026 17:44:37 -0800 (PST)
X-Received: by 2002:a05:690c:87:b0:8a8:8945:c41a with SMTP id 00721157ae682-8b5f596dd5amr44264137b3.3.1796521476867;
        Sat, 05 Dec 2026 17:44:36 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d57031sm28174207b3.18.2026.12.05.17.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:44:36 -0800 (PST)
Date: Sat, 05 Dec 2026 20:44:33 -0500
Message-ID: <dfb0571716996d88db4c6fd0528c262f.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH v2 1/6] riscv: hwprobe: Report FP extensions only when available
In-Reply-To: <20261110175048.82208-2-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-2-radim.krcmar@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: ni9MGHmagDBOqyA-mBU-0wt6jvC-zMRZ
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b14be06 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=t9496tuAAAAA:8 a=EUspDBNiAAAA:8 a=yKTjZOk7vXKTgSIRYZQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNiBTYWx0ZWRfXwQKHCP0Yo6NZ
 H3WMmEp7d++VKK9KfPUiP7ydPlDovyAU9BP6ehcBdAJgFxpK6HOHcjLHqyM1E58LwWfAMPJpmjR
 ISFl8KvegipPJ+41GBltBL3axl06e+qHWCQDLKDbufvWUOV5H3CcrcpL2JacG3WfBxe2HhrZa76
 ditbVUHqVKcaxAQ5vTneIwaq7AJwC/fDUMuezgQBEEhAAM3ko2oXHNVVDOuZCrSh4VzNiTdx/Yd
 NBYGTUZjCjzR0s4MZLEy8a19bNX7qSyC0FFTFsXnaETxwZKZ4U2iiwt/f8aCAS3Cevan6rq2Zz4
 t8MIQaSLrdpy6MnT5sEHIddgNWKC0b+ju+deGPUGL9jmBYX4ruCzJMPKMzQhq8tNj49au7EjkZk
 BfNwhlfxL7FE09pjlWet/NI62yIvtEI2eBwdreZUdeg0v2d308csHl6+bUdAxyiC5hD8W5hYt6Q
 QI0oQoKJ+JnblBCdpuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNiBTYWx0ZWRfX1yB1kNLvXzxo
 nEPqJ2R2+nofZFcwQ7RlW/5Q1FtLRo9Oc8hTcYL6GmwrRuVqLfOmKj0TOXn6S0RjEZES/laR3is
 2OfR2jjp0LQByAxD5jvGZlft+CxIwlU=
X-Proofpoint-GUID: ni9MGHmagDBOqyA-mBU-0wt6jvC-zMRZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_174440_482975_F744784B 
X-CRM114-Status: GOOD (  12.54  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUmFkaW0sCgpPbiBUdWUsIDEwIE5vdiAyMDI2IDE4OjUwOjQzICswMTAwLCBSYWRpbSBLcsSN
bcOhxZkgd3JvdGU6Cj4gVXNlci1tb2RlIHVzZSBvZiBmbG9hdGluZy1wb2ludCBleHRlbnNpb25z
IHJlcXVpcmVzIG5vbi1PZmYgc3N0YXR1cy5GUywKPiB3aGljaCB3ZSBzZXQgb25seSB3aGVuIGhh
c19mcHUoKSAoQ09ORklHX0ZQVSBhbmQgRCBvbiBhbGwgaGFydHMpLgo+IFRoZSB2ZWN0b3IgZmxv
YXRpbmctcG9pbnQgZXh0ZW5zaW9ucyByZXF1aXJlIG5vbi1PZmYgc3N0YXR1cy5GUyB0b28sIGJ1
dAo+IGh3cHJvYmUgZ2F0ZXMgdGhlbSBvbmx5IG9uIGhhc192ZWN0b3IoKSAoQ09ORklHX0lTQV9W
IGFuZCBadmUzMnggb24gYWxsCj4gaGFydHMpLgo+Cj4gQ09ORklHX0lTQV9WIGRlcGVuZHMgb24g
Q09ORklHX0ZQVSwgYmVjYXVzZSBWIGV4dGVuc2lvbiBpbXBsaWVzIFp2ZTY0ZCwKCk5pdDogQ09O
RklHX0lTQV9WIGlzIENPTkZJR19SSVNDVl9JU0FfViwgaGVyZSBhbmQgYWJvdmUuCgo+IGJ1dCBo
YXNfdmVjdG9yKCkgb25seSByZXF1aXJlcyBadmUzMngsIHNvIGhhc192ZWN0b3IoKSBkb2Vzbid0
IGltcGx5Cj4gaGFzX2ZwdSgpLCBoZW5jZSB3ZSBjYW4gYm9vdCBvbiBhIG1hY2hpbmUgd2hlcmUg
YWxsIGhhcnRzIGhhdmUgWnZlMzJ4LAo+IGJ1dCBub3QgYWxsIGhhcnRzIGhhdmUgRC4KPgo+IGh3
cHJvYmUgY3VycmVudGx5IHJlcG9ydHMgdGhlIGV4dGVuc2lvbnMgZnJvbSB0aGUgcGVyLWhhcnQg
SVNBIGJpdG1hcHMKPiBhbG9uZSwgc28gaXQgY2FuIGFkdmVydGlzZSBleHRlbnNpb25zIHRoYXQg
YXJlIGFsd2F5cyBkaXNhYmxlZCBpbgo+IHVzZXItbW9kZS4gIFJlcG9ydCBjb3JyZWN0IGVudmly
b25tZW50IHRvIHVzZXItbW9kZS4KPgo+IEZpeGVzOiAyZTJjZjU1ODFmY2MgKCJyaXNjdjogY3B1
ZmVhdHVyZTogYWRkIHZhbGlkYXRpb24gZm9yIHpmYSwgemZoIGFuZCB6ZmhtaW4iKQo+IEZpeGVz
OiBkZThmODI4MmE5NjkgKCJyaXNjdjogaHdwcm9iZTogYWRkIHp2ZSBWZWN0b3Igc3ViZXh0ZW5z
aW9ucyBpbnRvIGh3cHJvYmUgaW50ZXJmYWNlIikKPiBGaXhlczogNWRhZGRhNWU2YTU5ICgicmlz
Y3Y6IGh3cHJvYmU6IGV4cG9ydCBadmZoW21pbl0gSVNBIGV4dGVuc2lvbnMiKQo+IEZpeGVzOiBh
NDg2M2UwMDJjZjAgKCJyaXNjdjogaHdwcm9iZTogZXhwb3J0IGJmbG9hdDE2IElTQSBleHRlbnNp
b24iKQo+IFJldmlld2VkLWJ5OiBBbmR5IENoaXUgPHRjaGl1QHRlbnN0b3JyZW50LmNvbT4KPiBT
aWduZWQtb2ZmLWJ5OiBSYWRpbSBLcsSNbcOhxZkgPHJhZGltLmtyY21hckBvc3MucXVhbGNvbW0u
Y29tPgoKUmV2aWV3ZWQtYnk6IEd1b2RvbmcgWHUgPGd1b2RvbmcueHVAb3NzLnF1YWxjb21tLmNv
bT4KCkd1b2RvbmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
