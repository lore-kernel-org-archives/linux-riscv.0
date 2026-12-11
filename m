Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF95606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NVDpCiOg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4s06WEi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwDztDuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J9O9qtnFTPGN4KLzYfjuaX4MXYExvMryTycembmy3Ac=; b=NVDpCiOg0c0gTpGVbOU2dpP0KJ
	YST91f/dxd6grNm3CQZxoT+BY7jB5qEdhr4Z/gNtVZOuxEEGNU+3N0/0tnEQ87OjdX/QyfWxTH3Gr
	FS5v3l15vOKy5pUnZK0rHqLf7THh6meFgG2sIphB/xvNKk3HifRd/gCahE+j6ybxMOcIiIXcc4/iR
	io4mKxnYMcRVGT9jewHBRk9n5R1hdiVq2EQ8yE/tlPK/TVJhn6RzWgcD10yoNWrvEqQpM2X6e/VtM
	Pd+3LF9F32CspHP/df6LY37ZPlWQtlsNIoIcQVOoAtkBrv3mMipEeVvey8sdTLkT8k0iKFrmsuPjq
	G6xAluow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc28Y-000000014xj-42IY;
	Fri, 11 Dec 2026 15:02:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc28W-000000014we-1WuN
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 15:02:17 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEveYT2837472
	for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 15:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=; b=S4s06WEibEd7sT9N
	PS0bOjq1gNx5fj7KWR5FUsaDzDd8lDzsXuObGNjLW6eOZOUOSe/q7u/+/igiKqZ0
	Gy8ADhVrQ/aoA3PKs9ai5K94ER/IqM9couZcjaWIDG7Ecf2qCaVrA0w439YCCDUK
	Q1xL2aeXDZGklj1Wds1w26CBGPm6t/qDTU7oy1XW4ti9REcTI9qX2O8t3E9ETZ7l
	ZGPTMxDVrU/UDrofPLt3m+7kupCbCCUxYzeNAqiFC7MKX2jECEglOmoo7zoV6uMh
	GmCw+zx5ysfBUWuOlkvBnR8VtsiLAYUzCerLlo1GCJxYnx2tL6Cc6Os8iONUi3fF
	ioQrIg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1us7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 15:02:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d5f2a49so600693e0c.2
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 07:02:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001334; cv=none;
        d=google.com; s=arc-20260327;
        b=KUyVAZovzejswTzUMy4bP7XSmmPqsR45ISjXePF8erMiZo1KnkmEYtDLjJQzJ7VdLi
         Fw4XdEqvQHeBJwJNxl2Gq05S/frFeyHoozwKsTHFyWKFGN4ecPbTN/tX4iyr1MzcyOhr
         VrhzjOPtFgEEc5eMa5GI4lVYPUK9ePDugk1g82W3sKCW2q9LbwOatK484a+tpI16PzfF
         rotig9USy7q0Vk0hT6HYu5fh7R3XPbcFCLFi3mXHFSxNW0xcw27XNMEluYJeFUw9xO1d
         cH80OvkijKMVV0Y1eJTj8jvuYzmGKnKj1GmDkGHvz5WvIWGpzaWka223qV8yC2QujbF+
         Cwqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        fh=MENO5g21XEnuF/KLIjIfun86jO4gqDCmaz775ZhlwCo=;
        b=SvJiYSadZHOgkSf4CSOvjYFQqR7Js2uEKn+WT5PbbSHV9EM6SLzTwJ7BG44Y84zqW3
         X8/8KkSX5xFJKdCgPE9dTDvWY/4p/eFssJc/meWFRiIvs09HG/mfqlIZ2XrxksA7KNVB
         NoVK/POzks7BL5WLmxMxSoMxCEVMdan+n7Qa8DohTyrqKaU8g2HFB18HYtJXz3Hf1J4x
         JJtsuOFre+MdwJLxQpZVvsvcI+an1fU3lWK5koFork2KDcnMCaeWsx8BDp/6BrwZLKcb
         8fGcx0/qJj1f7MHJq5yl/fssVV4gu54i2JJ75Intcrd0brmi62OJp+zpYhS10EKh6o3h
         xsjA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001334; x=1797606134; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        b=kwDztDuGT2m//2bRn3hXtfC9L0Q9w+SKJdd8X0n62EpQqIGc2rBPG1/LGevUiUS2cD
         6gU8gN7prJ5/IAQ7LaZo636hXx0e0NfmMZ10cGChLJRzlxZ7+BXfruKyQ3I1iYji0tys
         qkEeRZapFBVMM0fOtTSGS4Q0Ajv6hh45IaFL+CGB5k19tA3jjmM4mU0tH12l3e/T9kXR
         EDglEN8TgPx0jyX/5uHda2bpEOy7VXtGUcGjC2wKCMW3aW+P1JyiSTSRInDn9zHgbiQh
         HyjRweLvh/VVCYTflXaFfo6N4nOvvKAVmmbIDlKxwdaZ8wtJruB3pxA2MpHCQ/gJ9Iwn
         wnsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001334; x=1797606134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        b=Sc6xt19Wo8c7rd+9T1KoKXB/ZxntdvwOuRw2+Tjk/YsNYS5xm2bOZW5R0MGlfGudDm
         U+vEZ8s2HRHPUhxGqYiprvZy7aAFsM5tcRxi61V3tkwEWGD5JZY/z4FO+AzPFWa0ynDg
         BWDRkTsHd+2HoSUVS8eUFNiPYI6W3To2o5XU948mcOyM34lJM2xQmQe+XCx6C1n8gT89
         9K8nJGDM0vleCz/DSOj+VW0IDVqWU9lA2r4uW5bw1rzXK4lIFtJhis8adQPygbbyC09L
         o4A6jb8AFVp4pZaN/pxb4ajQC+kElcVdbd/hJoNDl/iBDAEoYeCK3/zIENFCTjM9UMqo
         wmBw==
X-Forwarded-Encrypted: i=1; AL+hErF62wXd4/YWy8/U/ODu7EyKcjK6BcX8P01dGhP4ldLX2cgwXa5Cbdw/ZxMTcv2aV1gh1YHeAY8YYXgL3w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHpJoqmSlnN1XG6OxLX1BwKrjlUGPv56QQc6HXzi/A06tkaJcAn
	MSG8AYwZJL4PLfV5hznh1cR5bvrFEPSlSdhMBJzO4nPftXIT7/DBQKAAQaYs7AkVgl6rC0nN7Uh
	9jkGLxyGuUIyZm5jQMz9/+3bXstrcSclzIzvo4dTDDkPy/mpewBg73n7ewA2ssZIRGfecku3mxK
	8eU+PAJ3T17uuQ+36zT2nw5RHyIU5a1r/PfRcjhRtMbegCuQ==
X-Gm-Gg: AZFdTZcRLQ0TvTMSGPqT4vR3DfYiQZnCWT52P9MwdUBVSgh6czfjkSP04Cs71MTvvPU
	7deogBhxCs/Mrh7Il9DvaB/tgu6mS/S+dRkKetwTKgSpjpXLj1Qh+vF6Lj5S5Oq6XOPMSkMxRlw
	C9+yXmbKO9VqHZ3ex9v2i3uLUMOjuhgyPYVYMcDureDLB7oK5r14hv6iqeIt8s5AwNHpgd
X-Received: by 2002:a05:6122:e230:b0:5f0:460c:c48b with SMTP id 71dfb90a1353d-5f067651e7cmr2709264e0c.18.1797001333898;
        Fri, 11 Dec 2026 07:02:13 -0800 (PST)
X-Received: by 2002:a05:6122:e230:b0:5f0:460c:c48b with SMTP id
 71dfb90a1353d-5f067651e7cmr2709209e0c.18.1797001333359; Fri, 11 Dec 2026
 07:02:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com> <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
In-Reply-To: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:02:01 +0100
X-Gm-Features: Aa3M54p01Z849h-Vzoahq541dwTWykfSGFe1rc23onjixj8qM-AUuhwnGTOzbWA
Message-ID: <CAPx+jO_i0HARuuEkR==9knoNNFYB0A56pVhJZ9PFwQWnbPxB2w@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX1iv2wd30XAJl
 zWx5s0stSZY2oI6z69AoQxtW0+8wkwnZaO4PysTBCPtQBzQI7HUoEfUS6Tn1rfJ+ri4rGR02AnE
 Pzx2SU2IINSeEFVkWTG1XQuJZTxSOrgb/phCmmPIuB2QpoVlAw48lPTOL+2J1zf04t0Dr/AKaCs
 L3KmZaaMjsMqbl9dcmQ+8pr8PsO0OhCwMiGzdIq1iMUtDDJNfcdZYZ/qigBk3eun8DYRjDMPP8V
 +oqT9aZIPgcghVmhBaGchtN6R4VqGgxGsrqdgaDD2zBqg1ufyUg3dmQa3EQn88gASOOPYdJLIyt
 8ORb+bP1pOWLf0jqZEPOHnbBmpkPDd5caID9LfjR5mhVOUaByPdm6P9zTnCTS9ozGGrHMoXItI1
 RsmUIK3aSHz74Ftf0hpw2+5xRSUxSg9aeD8s5n6CBFlue9MN2u8jWkwSpOoeQd9C9bcBykVN5/S
 jr6fPpRH45q+PE6rNRA==
X-Proofpoint-GUID: eNMepuE1iKU7XMnHw2Gtq43ZSnEOBENW
X-Proofpoint-ORIG-GUID: eNMepuE1iKU7XMnHw2Gtq43ZSnEOBENW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX6+iRXfNmz5Al
 YJvxA1vIss2rXWcSS1fgv+m3Ak9e5KH9NjoTOG+vpDktBQTRzU4CQQzWVlIN1LNKR4PzwpI9sFZ
 xRRe128438lhnAdHIkkAlwkdmWsIaQw=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1077 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=lv0vYI88AAAA:8 a=_9tSoPPKc3-H4tdDRPEA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22 a=9qqun4PRrEabIEPCFt1_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_070216_404075_9B2F0093 
X-CRM114-Status: GOOD (  14.09  )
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
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Yixun Lan <dlan@kernel.org>, Paul Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCA2OjUy4oCvQU0gVHJveSBNaXRjaGVsbAo8dHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20+IHdyb3RlOgo+Cj4gSGkgVWxmLAo+Cj4gT24gV2VkLCAy
IERlYyAyMDI2IDE3OjA5OjQ0ICswMTAwLCBVbGYgSGFuc3NvbiB3cm90ZToKPiA+ID4gKyAgICAg
ICBkZXZpY2VfbGlua19hZGQoZGV2LCAmcGQtPmRldiwgRExfRkxBR19BVVRPUkVNT1ZFX0NPTlNV
TUVSKTsKPiA+Cj4gPiBUbyBwcm9wZXJseSB0cmFjayB0aGUgY29uc3VtZXIsIHdlIG5lZWQgdG8g
dXNlIGJhc2VfZGV2IGluc3RlYWQgb2YKPiA+IGRldiwgYXMgZGV2IG1heSBiZSB0aGUgdmlydHVh
bCBkZXZpY2UgdGhhdCBpcyBjcmVhdGVkIHdoZW4gYXR0YWNoaW5nCj4gPiBieSBnZW5wZF9kZXZf
cG1fYXR0YWNoX2J5X2lkKCkuCj4KPiBiYXNlX2RldiBtYWtlcyBzZW5zZSwgYnV0IHRoZSBjb25z
dW1lciBpcyB0aGVuIHVuYm91bmQgZnJvbQo+IGRldmljZV9kZWwoJnBkLT5kZXYpIGluIG9mX2dl
bnBkX2RlbF9wcm92aWRlcigpLCB1bmRlciBncGRfbGlzdF9sb2NrLgo+IEEgY29uc3VtZXIgdGhh
dCBpcyBpdHNlbGYgYSBnZW5wZCBwcm92aWRlciB0YWtlcyB0aGF0IGxvY2sgYWdhaW4gaW4gaXRz
Cj4gcmVtb3ZlLCBlLmcuIGlteDhtX2Jsa19jdHJsX3JlbW92ZSgpIChkaXNwX2Jsa19jdHJsIGNv
bnN1bWVzCj4gcGdjX2Rpc3BtaXggb24gaW14OG1tKSwgc28gdW5iaW5kaW5nIGlteC1wZ2MgZGVh
ZGxvY2tzLgoKT2theSwgc28gaXQgc2VlbXMgbGlrZSB0aGlzIHdhcyBub3QgdGhhdCBlYXN5IHRv
IGZpeCBhZnRlciBhbGwuCgpJbiBwcmluY2lwbGUgd2UgbmVlZCB0byBkaXN0aW5ndWlzaCBiZXR3
ZWVuIHJlZ3VsYXIgY29uc3VtZXJzIGFuZApjb25zdW1lcnMgYmVpbmcgYSBwb3dlci1kb21haW4g
KGNoaWxkKS4gT3IgZXZlbiBiZXR0ZXIsIGlmIHdlIGNhbgpmaWd1cmUgb3V0IGEgd2F5IHRvIGF2
b2lkIGhvbGRpbmcgdGhlIGxvY2socykgaW4gZ2VucGQgd2hlbiB3ZSBjYWxsCmRldmljZV9kZWwo
KSBpbiBvZl9nZW5wZF9kZWxfcHJvdmlkZXIoKS4KCktpbmQgcmVnYXJkcwpVZmZlCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWls
aW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
