Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316712;
	b=1ZgQAz9RmpTFzEmY7TsZbvu5tOYDfSxz6BxHqUdXftGgf8eC0mUE7zq0c9HQilQnOXJy
	 NZyakBh++jRlt4QhzSa/b2GyMY2xzw/ZyQzFydECFWPCEiNsvuiB/ZY71hLyiZbUodFgs
	 uqpoBx9HjfbzpFLLGwnM488wWgbxkWbiYrsTPoz94Q1Lf8sz0/RkVX6lKXAa9YC6JHHcv
	 HL/fbg22G/pI0naMVfhmlBytHJN+4+ZSDVec6thTrBD3Yqq1ziDyLlGFmbzJQcg0HysOv
	 S0ZfK9Av2PrPesE1uQgvTwBKjjpmQIqnTfCn0zXIbINngOU4g07So2OgPtrfMuqEsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4djVuX3YfS7PuIaDVSH8HxYyyPV1GggKCG1hMKQtDBA=;
	b=tkktd4opWqxQgiOBUZPL8uox27CppKar1C4K8eZqCUxXY3DxrBJe5jWXP4kWXktrR+8N
	 CTCttXy7S+dI8nDKH2TANX4OXofyoTV8MP4P9QZeefTCfnNclhAbay1dTagVGsIYAaQFE
	 RVN5xlZNDtZXwSzqDp3lC/yvurYIi73rFgMhu4cXW1CFwjO/NT/GwFoSsKUUvhQQZVQr2
	 c9jmeR/hIdAc/v5A70EL2uhdJXg7CRA2Cg22z1m4EuOSxwAOeQDmJ3dBMyx7nAgTHGV6l
	 gAGxJkSlrtA2aWr0WgaWbvezhKAfy8pRDXveZ3r22Uuj/wFpqlbhU+3eKS+HVVha6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfHl+VGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19E0606A31D;
	Tue, 15 Dec 2026 06:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfHl+VGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A871F00936;
	Tue, 15 Dec 2026 06:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316712;
	bh=4djVuX3YfS7PuIaDVSH8HxYyyPV1GggKCG1hMKQtDBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HfHl+VGgWEPKGupTWIiGe9KOneQPvzqmCgpOqZveg4+8Zrt3rKeCz58AwX9O/QO+r
	 Xt3rFjtF9AWCq6hG/+j/JsUY8Qvu9uKzG2pQlPwJ9DAczUdNISWWnYg509PE1Kj9St
	 Mhnh+pVYlRyOrYIVT+qaOp3ffWLMFxcTbINbHTdMBws5SqT5EHfQdbLfD6mOMZMPIX
	 cZJXgQ3trE4VfkezSd/QRJdK0PWu5NFXE0ij+A2HbO9wrsSZptZtM5I1jEWd+jlM32
	 4y+2oVC7FjOZs+goHccBIQgRf8AI5lxWLu8BZb2UyoupTkedIDAsAnuthovzEttc1/
	 ZgQDmVC56FU+g==
Message-ID: <sashiko-outbox-270070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E
 connector
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-8mq-m2-v1-1-8f6f434dd884@nxp.com>
References: <20261215-8mq-m2-v1-1-8f6f434dd884@nxp.com>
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
Date: Tue, 15 Dec 2026 06:38:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx8mq-evk: DT ABI break removing pcie1 supplies
  and bt node
- [Medium] arm64: dts: imx8mq-evk: pcie1 defers forever without
  POWER_SEQUENCING_PCIE_M2
--

commit 4356138807856053386847098e66297faf67c87b
Author: Sherry Sun <sherry.sun@nxp.com>

arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E connector

This commit adds a pcie-m2-e-connector node for the i.MX8MQ-EVK M.2 Key E
slot, moves the reg_pcie1 supply to it, and links it via OF graph ports to
pcie1_port0 and uart3 while removing the static bluetooth node.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mq-evk.dts b/arch/arm64/bo=
ot/dts/freescale/imx8mq-evk.dts
> index fc0303e444338..2c09f12cb6127 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8mq-evk.dts

[ ... ]

> @@ -439,9 +469,6 @@ &pcie1 {
>  		 <&pcie0_refclk>,
>  		 <&clk IMX8MQ_CLK_PCIE2_PHY>,
>  		 <&clk IMX8MQ_CLK_PCIE2_AUX>;
> -	/* This property is deprecated, use power supply from the Root Port nod=
e. */
> -	vpcie-supply =3D <&reg_pcie1>;
> -	vpcie3v3aux-supply =3D <&reg_pcie1>;
>  	vph-supply =3D <&vgen5_reg>;
>  	supports-clkreq;
>  	status =3D "okay";

[Severity: Medium]
Does removing vpcie-supply and vpcie3v3aux-supply here break PCIe1 M.2
power on older kernels booted with this DTB?

reg_pcie1 is a GPIO-controlled fixed regulator without regulator-boot-on
or regulator-always-on, and U-Boot does not enable PCIe on i.MX8MQ-EVK.
Older kernels lacking pcie-m2-e-connector support will never power on
MPCIE_3V3, contradicting the commit message claim of no side effects.

Commit 919519e84ea2 ("arm64: dts: imx8mq-evk: Add power supply properties
to Root Port node") kept these supplies on &pcie1 for compatibility;
retaining vpcie-supply would preserve it since regulator enable/disable is
reference-counted.

Dropping the static bluetooth (nxp,88w8987-bt) node under &uart3 is also
undisclosed in the commit message and breaks UART3 Bluetooth on older
kernels and on cards whose PCIe ID is not in pwrseq_m2_pci_ids.

> @@ -459,8 +486,12 @@ &pcie1_ep {
> =20
>  &pcie1_port0 {
>  	reset-gpios =3D <&gpio5 12 GPIO_ACTIVE_LOW>;
> -	vpcie3v3-supply =3D <&reg_pcie1>;
> -	vpcie3v3aux-supply =3D <&reg_pcie1>;
> +
> +	port {
> +		pcie1_port0_ep: endpoint {
> +			remote-endpoint =3D <&m2_e_pcie_ep>;
> +		};
> +	};
>  };

[Severity: Medium]
Can replacing the direct supplies on &pcie1_port0 with an OF graph port
cause pcie1 to defer probe forever when CONFIG_POWER_SEQUENCING_PCIE_M2
is not enabled?

With a port node present, slot_pwrctrl_probe() calls
devm_pwrseq_get(dev, "pcie") and returns -EPROBE_DEFER until a pwrseq
provider binds, so pci_pwrctrl_power_on_devices() in imx_pcie_host_init()
defers indefinitely.

Neither CONFIG_PCI_IMX6_HOST nor CONFIG_PCI_PWRCTRL_GENERIC selects or
implies CONFIG_POWER_SEQUENCING_PCIE_M2, and it has no default in Kconfig,
so existing configs upgraded with olddefconfig lose pcie1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-8mq-m2-v1-=
1-8f6f434dd884@nxp.com?part=3D1
