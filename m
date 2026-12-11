Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995387;
	b=sT3eRfha06cpMhdlLMLiB9MC2ua74xkPryMhBrxKtOO7Q4XG14PBdOyqNZu3J1tQjpe7
	 t9P14/3Mx8ybNO/lBRCcChcR0J/P7x+z00PSzUAEvyheXneZe8OO7CNPV1gcU1hYWkneM
	 72sVC9ntDfnaA8yC4K5R2o/BfUjIuAjcE5QN3WqIz6ZZgZwEV8W9eSXbPPhaidvDnEdlz
	 8lHrn8xoFIxf5iLt1auNrEnyUvARh8myb+9/2BQkbksDn8i+QWKzussOGhVAGt0qtlLRW
	 6lItV8DZcSYjEYdgebEwv8c8tLot8cNz9wcjvN9WpEI0YReahDGkYFkwyciU4cNjNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pw6JnflO25/kUOKJo7TIUcMMxlMCPwMlxtjHgXprCoo=;
	b=KRs6FG1tD2vKuWemYS9tLbkF1FY+4iyao7UlCMaNSUXS+xWEW2cgXHQ/y1Ju12DEYzkD
	 eZpvmtxr8fABvFRIVIyrD9Rd/xoF1aJ/eA44F1gnYHzQ0l2sYjMYyf5LpcK8daxqTo1Kp
	 kRJzyc6G/rKj696C8bMOrirr78eIxjkdOQzkto8nYUW3kx0Xyl8xuBkTCdLlW6Mb9Gc4n
	 RMC9VLfxeAM3Q0GNmBRBBLsl2+qL1r2VOyZWg9aXYKVouhKpK38Rqnoch9UPJ/RWJGqqm
	 p9QE4mFoByNXzRP8qI7FDTsKfbjqZKOjPUGqQQdy/uPUuMFVfT1BgmwZu+QuygeYLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0sLHFaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3299606A31A;
	Fri, 11 Dec 2026 13:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0sLHFaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57DB91F0092B;
	Fri, 11 Dec 2026 13:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995387;
	bh=Pw6JnflO25/kUOKJo7TIUcMMxlMCPwMlxtjHgXprCoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c0sLHFaUMkw2w2YSOI4TRagemKiEpW6MnKEE3n8+b5CXkWPOPPZNWoOWVikZiZqGi
	 ApkDUZpEOpS6M+o/g8jr8v+yy/OG+i4L7oP/kjwNzj4QWc+W+M/5dGNJ/udc08YMg0
	 Z7hSY5TtEMQRj9BPpAFiTaBC8kLMSF04q1NOE2kxnkmBMvHJ7Rkowe48dK2H6RnUEc
	 n4KS3Ao6nPu3ijuVhD7HoCiWCl6VbCmhvJaR+yPTscRlQDmGf1SF/J4RTL7N3PQDLi
	 j5ZBVUQCuiZpIIhes5vBNYS4HGehHJl3kbTbbCozMPfxT0IFwq7jGcsiQLgeINmNod
	 Rb+fqjkYei1Lw==
Message-ID: <sashiko-outbox-263497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Radu Rendec" <radu@rendec.net>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
References: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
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
Date: Fri, 11 Dec 2026 13:23:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx8mp-evk: removing pcie0 reset-gpio breaks
  old-kernel DT ABI
- [Low] arm64: dts: imx8mp-evk: missing Fixes trailer and inaccurate
  property name
--

commit 04211e9ae227c85e7cc320ecec0d12742779e0bf
Author: Radu Rendec <radu@rendec.net>

> arm64: dts: imx8mp-evk: Fix pcie0 initialization on newer kernels
>
> Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
> property") added a root port node, including the "reset-gpios" node,
> which is now present in both the pcie0 node and its nested root port
> node.
>
> With more recent changes to the GPIO core, the pcie0 initialization
> fails. Because the same GPIO pin is referenced by two different nodes,
> the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
> which fails with -517. The error is propagated through the return path
> of the whole initialization stack, making the pcie0 initialization fail
> too. For the record, this is the (failing) call stack:
>   gpiod_find_and_request
>   devm_fwnode_gpiod_get_index
>   devm_fwnode_gpiod_get
>   pci_host_common_parse_perst
>   pci_host_common_parse_port
>   pci_host_common_parse_ports
>   imx_pcie_host_init
>   dw_pcie_host_init
>   imx_pcie_probe
>
> Remove the legacy "reset-gpios" node immediately under the pcie0 node.
> This breaks compatibility with older kernels.
>
> Signed-off-by: Radu Rendec <radu@rendec.net>

[Severity: Low]
This fixes a duplicate GPIO reference introduced by commit 396fbe9a028d
("arm64: dts: imx8mp: Add Root Port node and PERST property").  Should
this include:

  Fixes: 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST pr=
operty")

Also, the commit message refers to a "reset-gpios" node under pcie0,
whereas the diff removes the singular reset-gpio property (the plural
reset-gpios property is under pcie0_port0).

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/bo=
ot/dts/freescale/imx8mp-evk.dts
> index 7bdd641292fb6..8986a0e2d7270 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> @@ -819,8 +819,6 @@ &pcie_phy {
>  &pcie0 {
>  	pinctrl-names =3D "default";
>  	pinctrl-0 =3D <&pinctrl_pcie0>;
> -	/* This property is deprecated, use reset-gpios from the Root Port node=
. */
> -	reset-gpio =3D <&gpio2 7 GPIO_ACTIVE_LOW>;
>  	/* This property is deprecated, use power supply from the Root Port nod=
e. */
>  	vpcie-supply =3D <&reg_pcie0>;
>  	vpcie3v3aux-supply =3D <&reg_pcie0>;

[Severity: Medium]
Does removing reset-gpio from &pcie0 break PCIe initialization when
booting this DTB on kernels older than commit 250eea5c06f5 ("PCI: imx6:
Parse 'reset-gpios' in Root Port nodes")?  Those kernels only look up
the reset GPIO on &pcie0 and ignore &pcie0_port0.

The -517 error is -EPROBE_DEFER from gpio_desc_table_match() when
gpio_device_find_by_label() cannot find the shared-GPIO proxy chip.  On
arm64, CONFIG_GPIO_SHARED is always y so gpiochip_setup_shared() routes
the pin to the proxy, while CONFIG_GPIO_SHARED_PROXY defaults to m.

Because CONFIG_PCI_IMX6_HOST is built-in in arm64 defconfig, the proxy
driver is not registered when pcie0 probes.  Addressing the shared-GPIO
proxy Kconfig or gpiolib handling avoids breaking old-kernel DT ABI
compatibility on this board.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-imx8mp-evk=
-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net?part=3D1
