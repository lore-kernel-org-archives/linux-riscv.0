Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0D9606A699
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=abKVGiBw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRgUrGOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gQAurgokutI7B8nviTfwpM7w0wADMFVWbgNFBO/Huyo=; b=abKVGiBwh/3NqrEIMnxK0CUkTJ
	kCDNnE7sYfqx69gLKYijj6ivkg7p8FmLyJwPMuVT8EYr4uSefI79GcdSFecZiMju2V3cO5heZu4bc
	DEqmKtSC9zrEdLRfHFvHEBRWWWL/jaMXz5iFpfS8cgMVoM34LmJRGFwNxNHcmP0xq4jbHdPm8m560
	N8cf6PK1BcErc0FBv/if02BQC39oVSkrPg66BMCAl8B8w3pof77ZzrqIJPLJdz8FyvQUMgMTH5Ei/
	tMGFrrSOA1B61jQ1qBIfoGWl9DLw9gSfQdANae1vtXdBU5tRy8Uv0OxMmokOA3P/1sFTjCvHTsgqj
	jQK0P5vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadir-00000006wOo-2eYg;
	Mon, 07 Dec 2026 18:46:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadiq-00000006wNl-18y3
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:46:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 897CE437ED;
	Mon,  7 Dec 2026 18:45:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27A01F00A04;
	Mon,  7 Dec 2026 18:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669159;
	bh=8qLrXZ9ymbwk1LkOZFBNLzK58hm1tnaBYXKSscFCVdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VRgUrGOn/Hy440lZAQkIuSGH1pqqJMSU22XFJOobjkyjlwindGdTi21e+yILiaiRJ
	 fIBKWL9Ic41Ii4P+lui0TWUrj3I4y4owhtLfJPuBC3bV9kNcbNCQbzOd2BH2M3+GkQ
	 YaY2hrKxn+lSaGBdNsSoXTj9OCbQos722qkatBUdPwr5Gz/apzlRESVN39w51NpjFI
	 AdWw9F+rBv8QxC9qBrPxmAKcu1MtdPxc0zIp+SeMOy0ICFxxwmdgaOL9gu5B/LtntM
	 AF5qwPrJVLL9SDcF6MAeS1038Uw53Fl5z71HS4xQcfqZVFp/3edWK1OvV3PchGz7D6
	 x2LUvNaQ7+P5w==
Date: Mon, 7 Dec 2026 18:45:52 +0000
From: Conor Dooley <conor@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linmin@eswincomputing.com,
	vincent.chen@sifive.com, luyulin@eswincomputing.com,
	pritesh.patel@einfochips.com, ganboing@gmail.com,
	dongxuyang@eswincomputing.com, pinkesh.vaghela@einfochips.com,
	nick.hu@sifive.com, eric.lin@sifive.com,
	huangyifeng@eswincomputing.com, darshan.prajapati@einfochips.com
Subject: Re: [PATCH 01/10] dt-bindings: riscv: Add SiFive pre-ratified trace
 components
Message-ID: <20261207-hardened-crane-6b0c585493e4@spud>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207173107.GA1256361-robh@kernel.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8359583311592020078=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8359583311592020078==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ys8rDYSY1mvkL7ag"
Content-Disposition: inline

--ys8rDYSY1mvkL7ag
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > From: Eric Lin <eric.lin@sifive.com>
> >=20
> > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > trace components. These implement version 0.x of the RISC-V trace
> > specification and do not support the generic riscv,trace-component
> > fallback.
> >=20
> > A pre-ratified component with an embedded RAM sink can use a reserved
> > memory region for its trace buffer, as the sink registers restrict the
> > buffer to a single 4GB window. Add an optional memory-region property
> > for this.
> >=20
> > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > ---
> >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++=
++++++--
> >  1 file changed, 89 insertions(+), 7 deletions(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-compon=
ent.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.ya=
ml
> > index bb519bc4a163..10660b8ce071 100644
> > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > @@ -16,16 +16,23 @@ description:
> >    The RISC-V trace components have implementation specific directed ac=
yclic
> >    graph style interdependency where output of one component serves as =
input
> >    to another component and certain components (such as funnel) can tak=
e inputs
> > -  from multiple components. The type and version of a RISC-V trace com=
ponent
> > -  can be discovered from it's IMPL memory mapped register hence compon=
ent
> > -  specific compatible strings are not needed.
> > +  from multiple components. While the type and version of a RISC-V tra=
ce component
> > +  can be discovered from it's IMPL memory mapped register, specific co=
mpatible strings
> > +  are used for pre-ratified trace components.

I don't love this rewording, it now reads like specific compatibles are
not needed at all for spec compliant devices. The old wording mentions
that component specific compatibles are not required, but device
specific ones still are, hence the qemu compatible rather than
"riscv,trace-component" in isolation. The new wording sounds like
specific compatibles of any kind are required only for pre-ratified
components. I think the SiFive stuff should come as an additional
sentence here, rather than rewording of anything related to the ratified
stuff.

Cheers,
Conor.

> > =20
> >  properties:
> >    compatible:
> > -    items:
> > -      - enum:
> > -          - qemu,trace-component
> > -      - const: riscv,trace-component
> > +    oneOf:
> > +      - items:
> > +          - enum:
> > +              - qemu,trace-component
> > +          - const: riscv,trace-component
> > +      - items:
> > +          - const: sifive,trace-encoder0
> > +        description: SiFive Pre-ratified Encoder Trace Component
> > +      - items:
> > +          - const: sifive,trace-funnel0
> > +        description: SiFive Pre-ratified Funnel Trace Component

--ys8rDYSY1mvkL7ag
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxb+4AAKCRB4tDGHoIJi
0kbEAQDGOIwx8jiw55R7fdZ+LcNxbc/0RJa9Hdk8oz3ucd30pgEAiwBkGY4m2Ory
Xau+CjUioLOl5521/wWIQYFrRHHubww=
=QTo+
-----END PGP SIGNATURE-----

--ys8rDYSY1mvkL7ag--


--===============8359583311592020078==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8359583311592020078==--

