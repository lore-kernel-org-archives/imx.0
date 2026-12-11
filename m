Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005442;
	b=ANTgAEzhcLz+fYC3GhKWGQQMhrflHq9BzfirNZZtz3dvhr18f5i+ijTBDDTDzQJIVTdO
	 xNetq9E0Pp+09/0w0jGEYvb/MAkoS3jwSc88Pe87ov3+o1cZFcALxnN7WkiuKZjpUGT7T
	 a2NxC4SiQpTihRvOkG25ylGj8+IQ+jwMMo0W4Gog3a5m8S3IEh9hndj455xyPyKl9g4Lr
	 j00JYsLZAqvzY2hJlqxlgtIDC3uEADDH1YRSu8ZcTtQAgLrKUUmMpJ2+4lKyguZe6jb8E
	 vTyVRsA78OwzWls+lh/z3hiTFUnGAAvefJcQe2ZSicItt7B6CY8ynxXjJMZ8LJGqa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LCPeJ4jCENX9swesTCXvBIe7kVAuxJku+QUuVG9B5Bs=;
	b=QdQbZLVXV0zffPyal9Ur+6sVPy+6C9muB+hL8uqPqktOQzltJND4l1gnWMgqc4+tNxgE
	 5dTfEBjozgHSiqTwkP1GANOEblYcXu7SxM6y5giegGRDp5m5KwKgLtlzxqS7VJhSUKVZF
	 AnS4gjiD6gnLV5rWdte5zbrs1ulf7KVwpcKKVpIqXmIwllflkr948lS5SEZDVaBmrC5eF
	 aKtwd0P7/9ckfbIDtG4XwnUb9e3jnwfgIbQjHc5nk5J8bkIKZjVQr02jZIJYvk9wYJUyY
	 Hp3CU36Gw2AKJdXuCkKaGzGM3C3arY5IHB+QrxcGMhHkRKaGpinZJYBWKe4SHsL1FUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjAMEpKb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BDC606A31A;
	Fri, 11 Dec 2026 16:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjAMEpKb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AAEC1F01567;
	Fri, 11 Dec 2026 16:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005441;
	bh=LCPeJ4jCENX9swesTCXvBIe7kVAuxJku+QUuVG9B5Bs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kjAMEpKb3N80Tl0LWCNEPW4WOBaZpF3fz7PN4zpuratH216MyFlF0yiwqGRrgHEGw
	 lfX4AEFQzifObUSBK0oZ7A+H6v9bFfETqzhbp3jJkVP4xK3gcw9u3yDvXzz+dCfJZz
	 jSrt6NTRwglXIhloRW7jkKXsQ8igDsJwdQ9vlbhNKiFS9az4IBPQtZK4Y5BUv4Q5RX
	 yiHRHwzSAi7qBNTPj2aWHY8e+eSEx+0wVxxSCtL9NmElY6UAhjWVgE+dfEAHxOGzpg
	 xj1SFflfdcVez9XEt8k+UscWU842bgbuPZ927VpAr2upaanfB4jmTNG6jumGM68NNR
	 HCIn2U70vXivQ==
Message-ID: <sashiko-outbox-263922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY
 addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabio Estevam" <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
References: <20261211155536.916824-1-festevam@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:10:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: imx6qdl: omitting phy-handle exposes fec_probe()
  dev_id leak
--

commit 244aea896ddc139ee8443b6236c8e6fb40361f47
Author: Fabio Estevam <festevam@gmail.com>

ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses

This commit moves the Boundary Devices i.MX6Q/DL FEC MDIO PHY descriptions
into a shared imx6qdl-boundary-fec.dtsi with candidate addresses 4 through 7
and removes phy-handle from the four board devicetrees so FEC attaches to
whichever PHY responds on the bus.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/=
boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> index cebfd622df688..409fc889fbcdf 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi

[ ... ]

> @@ -181,34 +182,12 @@ &fec {
>  	pinctrl-names =3D "default";
>  	pinctrl-0 =3D <&pinctrl_enet>;
>  	phy-mode =3D "rgmii";
> -	phy-handle =3D <&ethphy>;
>  	phy-reset-gpios =3D <&gpio1 27 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Does removing phy-handle here (and in imx6qdl-nitrogen6_max.dtsi,
imx6qdl-nitrogen6x.dtsi, and imx6qdl-sabrelite.dtsi) break PHY attachment if
FEC is re-probed?

Previously, phy-handle caused fec_enet_mii_probe() to connect via
of_phy_connect(), which ignores fep->dev_id.  Without phy-handle,
fep->phy_node is NULL and fec_enet_mii_probe() uses fep->dev_id to pick a P=
HY
on the MDIO bus:

drivers/net/ethernet/freescale/fec_main.c:fec_enet_mii_probe() {
    ...
		/* check for attached phy */
		phy_dev =3D phy_find_first(fep->mii_bus);
		if (fep->dev_id && phy_dev)
			phy_dev =3D phy_find_next(fep->mii_bus, phy_dev);

		if (!phy_dev) {
			netdev_info(ndev, "no PHY, assuming direct connection to switch\n");
			phy_dev =3D fixed_phy_register_100fd();
    ...
}

In fec_probe(), fep->dev_id comes from a static dev_id counter that
fec_drv_remove() never decrements.  Because fec depends on ocotp via
nvmem-cells in imx6qdl.dtsi, unbinding and rebinding imx_ocotp unbinds and
re-probes fec through fw_devlink with fep->dev_id set to 1.

On re-probe, phy_find_next() skips the sole PHY on the bus and falls back to
fixed_phy_register_100fd(), breaking real Ethernet PHY operation until rebo=
ot
or reloading the fec driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211155536.9168=
24-1-festevam@gmail.com?part=3D1
