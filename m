Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005207;
	b=VRKAcmkIe9mcpHHLZnLZuL7f5kRoXUvU7JVRUzrQtIAAQknAwIHJ9tZL8ERTFsn891nE
	 ypza+bCTAHBqvon9jT4CFTCctL9pPWsoZdDEYIQBOQsI5d84FyD/V6tS5Cm5yWiojt+wE
	 RcPixEuFEIgYXC6uFbSiVesygcRrjcaLMJchJ8rfBuQd0ExfMT3CwWt4D6cn2vQe0bHZo
	 Sx4lRrIUeRJrPYYnE0v7VlgeA39B8S6/YOBcmbfhNdS1f5RCS1/MHCPmocReFB0m6h3vP
	 kLMG8DhC46/M7GY9tEWno6ZWhC/bRGI09I1WYct5P/Oppz7YQIetJID/6DudFNpOK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005207;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=6Ic//i2wdNkeCnGLTj7Sa6dpSM5JYpBb0s4RcBUkX0I=;
	b=LU7bll4ZKv/KfenawmZA2H9DswHQeqlseNni9qd2CYUCztCX9GKjY3Ovi39QzcJglJw9
	 DpFRF8xfhrJmwsbRsYcpsRmFLVhbA0PWx5gll/lC8KwhSy7YUrBx6dUouEZMp9GbySauB
	 qijVs4sM3k4D4vDeN2qTvIoKCWLeq/nLPNZpRzoyuSTbMXFW0mVJxMaHNUgt/vlKoq8lt
	 SNaXo5pSxj1regj3f9hynpOFa3pVw/NOmztlTjHOLoHIGTNf7M6bnXaEX4ZKInsxUJwD0
	 G9NOzu8JMahyeDyGL4PSXB52GKZqLR/qSRdSNZItdnjcQMFlzgE0O62jhdq/JJnlBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=S69iO87y;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A15606A31A
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 16:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=S69iO87y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1797005201;
	bh=gUYqLGr9OQmDOjvHMHaHX9heC6z/z1wi/hpFBK4sBg8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=S69iO87y2iy7Q7aqXUf8++dIcLm9u4d8Ez4MMZp8AxdEMUOMGdrYGtMfpT05H9wJm
	 erAfI4te6lym84VN/KXHz6EfcpNwBQ1R9XuGTz05WILB2cHHA/Ej4izCPunz0rW5gg
	 RnWm1KCzvSRGL58TkzEVc3ANBizHlY2VC0BoEoNKrSgXZKd2Q1Ngm+50oDzN+CJu5H
	 3yBADrdxw4hgnfg4omaan5X5sHGn+9nob6GJYNtuJx3dUPF7FFeXzNXpiRICyOCRfS
	 F9qhHZW7yeswKItWS3bWNPSOKNMOgyh3Tm4aoFAMWxB1GcfyPz3hRvrnK3qwv8fsUw
	 1wT6e9VxkMnlA==
Received: from bat.kanata.rendec.net (unknown [172.21.6.1])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 8D12E1C01DE;
	Fri, 11 Dec 2026 18:06:38 +0200 (EET)
Message-ID: <e5f8f1994ed233e7b9a8566f3032739dd74c0760.camel@rendec.net>
Subject: Re: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
From: Radu Rendec <radu@rendec.net>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha
 Hauer <s.hauer@pengutronix.de>,  Pengutronix Kernel Team	
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Date: Fri, 11 Dec 2026 11:06:17 -0500
In-Reply-To: <axwLkS5ZadCC4ElF@SMW015318>
References: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
	 <axwLkS5ZadCC4ElF@SMW015318>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 08:41 -0600, Frank Li wrote:
> On Fri, Dec 11, 2026 at 08:08:11AM -0500, Radu Rendec wrote:
> > Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
> > property") added a root port node, including the "reset-gpios" node,
> > which is now present in both the pcie0 node and its nested root port
> > node.
> >=20
> > With more recent changes to the GPIO core, the pcie0 initialization
> > fails. Because the same GPIO pin is referenced by two different nodes,
> > the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
> > which fails with -517. The error is propagated through the return path
> > of the whole initialization stack, making the pcie0 initialization fail
> > too. For the record, this is the (failing) call stack:
> > =C2=A0 gpiod_find_and_request
> > =C2=A0 devm_fwnode_gpiod_get_index
> > =C2=A0 devm_fwnode_gpiod_get
> > =C2=A0 pci_host_common_parse_perst
> > =C2=A0 pci_host_common_parse_port
> > =C2=A0 pci_host_common_parse_ports
> > =C2=A0 imx_pcie_host_init
> > =C2=A0 dw_pcie_host_init
> > =C2=A0 imx_pcie_probe
> >=20
> > Remove the legacy "reset-gpios" node immediately under the pcie0 node.
> > This breaks compatibility with older kernels.
>=20
> I think we have to go through this way.

Thanks, Frank! Sashiko's reply [1] suggests that if the GPIO proxy
driver (controlled by CONFIG_GPIO_SHARED_PROXY) is available at the
time when the PCIe controller probing occurs, the device tree as it is
today (with the duplicated pin reference) should work.

I don't know anything about how GPIO proxy is supposed to work, and I
haven't had a chance to look at the code yet (will do tonight and
follow up here). But if that's true, making the GPIO proxy driver a
prerequisite for this board on newer kernels may be less horrible than
breaking backwards compatibility.

By the way, can someone please educate me as to why Sashiko replies
only to a subset of the email addresses in the original message?

Thanks again,
Radu

[1] https://lore.kernel.org/all/sashiko-outbox-263497@kernel.org/

> Frank
>=20
> >=20
> > Signed-off-by: Radu Rendec <radu@rendec.net>
> > ---
> > I'm sending this as a RFC because I'm not convinced it's the right way
> > to fix the issue. Clearly the "reset-gpio" was kept in its original
> > place to preserve compatibility with older kernels, which is now broken
> > by the fix. But I don't have a better idea.
> >=20
> > One thing that comes to mind is that perhaps the GPIO core should not
> > set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes where
> > one is a descendant of the other. But that sounds more like a hack and
> > it can easily create confusion and/or problems when that scenario is
> > intentional and the GPIO pin really is used by both nodes.
> > ---
> > =C2=A0arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
> > =C2=A01 file changed, 2 deletions(-)
> >=20
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/=
boot/dts/freescale/imx8mp-evk.dts
> > index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b4989e49=
85e187d7a2406f5fa 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > @@ -819,8 +819,6 @@ &pcie_phy {
> > =C2=A0&pcie0 {
> > =C2=A0	pinctrl-names =3D "default";
> > =C2=A0	pinctrl-0 =3D <&pinctrl_pcie0>;
> > -	/* This property is deprecated, use reset-gpios from the Root Port no=
de. */
> > -	reset-gpio =3D <&gpio2 7 GPIO_ACTIVE_LOW>;
> > =C2=A0	/* This property is deprecated, use power supply from the Root P=
ort node. */
> > =C2=A0	vpcie-supply =3D <&reg_pcie0>;
> > =C2=A0	vpcie3v3aux-supply =3D <&reg_pcie0>;
> >=20
> > ---
> > base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
> > change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
> >=20
> > Best regards,
> > --
> > Radu Rendec <radu@rendec.net>
> >=20
> >=20
