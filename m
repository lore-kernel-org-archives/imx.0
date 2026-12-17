Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512680;
	b=a7QF5jGq2UJygyUh9h2YeFt4I+sopulkYVtqi58wTTlPPUq8KWcjyZoP8gL75b+HjPRh
	 wpNP8XyS5BBFAc6UpPYtz036boxKEry4TaDEmhWTnXnT0/7326nj1lnDqWHev755iCFf8
	 nbdQmPBIzQcpnzIedDNYTjP9+WouuHCybKkETWX1Gvro2zNX46O2IvV1dJb00AiIi8zM9
	 qGylLGs/Q5QTLSaZuatmICp9h7ki3PScHNeJuI+XEvIptoLV3xufQ8nyVVUS8M28YD5E8
	 6as3T/LanRc3aXENdN15FOrHKNg5OaJH7MJRvlFZqZFDeWBpLB4pG/lYW9zeVR4I5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D+1UY5qxNe2pA5fXEjAkxkCnbJ5cmaCuoSSkly8NIaU=;
	b=rGm4M1uz2SDGxcAw7LCJh2tSJjShMrZJBRyoIK1dzc9IexmpJ/NYCk6dBYCkESSsoKQa
	 X7dY3AAIidlAlQ8vdnNepebEQOgjE6NU8gm186Lmp+3JzwdBGT5PKnFLW1coud6skAnZv
	 SKy/rb74bm/SWw5vmpKs2byPKO/agBre7Ch1mB+2uAyMNMx3nOiFEW+QEHNQm6jR0JHMy
	 bah+H+7djXQEQHdDTTP/1HPXDVbVuO2ooN44VwkU4lzKNjwXG3LZxG1UhGViY1me6LfPz
	 H+DTDN6sZGLAGk6AyPcap5BGP7sfTJstFuJz+aMoEk/FcSp7mSY3fjy0+nfmyuHkA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSFgtlo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6C5606A32D;
	Thu, 17 Dec 2026 13:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSFgtlo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED681F00936;
	Thu, 17 Dec 2026 13:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512680;
	bh=D+1UY5qxNe2pA5fXEjAkxkCnbJ5cmaCuoSSkly8NIaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XSFgtlo5ttRTHdtkqu7ZxY5a3OQu65hdh7VkOZL9VLKYpujsxxJmbOQuloFxvwMMs
	 ZXhX55chPoDY2ljUY1W2uP5BxgvNDCANPweAx2jgHReGoyp+O5r6HUmJs9f4cP134S
	 AjZ2uBOZiTsc/YGaMTdDBXj1iU7//ajBZJlrDfHwmW8LKskjffd6UObkQxZ/jh6GD7
	 QPuaXUDuSyqzlcWBERQp/oM3VBiZUSCD3CL2C7MRoHS6VQGsVtNvuRNx1BzEjBZ/GC
	 Zzy9/rQnZP3466yn+0Ch2QxoCVMoLGKeBUFjEKxUqIHhk++qUjGFLyA0kIPGehZqeY
	 YU1cEmUuxpu9w==
Message-ID: <sashiko-outbox-275290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/19] ARM: dts: imx6ul: Add DART-6UL on
 VAR-6ULCustomBoard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <363568c7c52aea1c762ad191bef27f6ae2552c4f.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <363568c7c52aea1c762ad191bef27f6ae2552c4f.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:04:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: dts: imx6ul: unused reg_gpio_dvfs claims and drives
  gpio4 13 high
- [Medium] ARM: dts: imx6ul: pinctrl_enet1_gpio on fec1 probes after
  fec2 mdio
- [Medium] ARM: dts: imx6ul: usbotg1 and usbotg2 omit
  disable-over-current
- [Low] ARM: dts: imx6ul: usdhc1 omits vmmc-supply for reg_sd1_vmmc
--

commit a04761a241113305c075c961ff0083cb9c14c24a
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add DART-6UL on VAR-6ULCustomBoard

This commit adds devicetree support for the Variscite DART-6UL SoM with
eMMC and microSD on the VAR-6ULCustomBoard carrier, along with the shared
i.MX6UL/i.MX6ULL DART-6UL and carrier .dtsi files.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomb=
oard-sd-card.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcu=
stomboard-sd-card.dtsi
> new file mode 100644
> index 0000000000000..f6cec58f5a4e4
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomboard-sd=
-card.dtsi
> @@ -0,0 +1,31 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +/ {
> +	reg_sd1_vmmc: regulator-sd1-vmmc {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VSD_3V3";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +	};
> +};
> +
> +&usdhc1 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_usdhc1>, <&pinctrl_usdhc1_gpio>;
> +	cd-gpios =3D <&gpio4 19 GPIO_ACTIVE_LOW>;
> +	no-1-8-v;
> +	keep-power-in-suspend;
> +	wakeup-source;
> +	status =3D "okay";
> +};

[Severity: Low]
Is vmmc-supply =3D <&reg_sd1_vmmc> missing from &usdhc1?

reg_sd1_vmmc is never referenced anywhere in the devicetree, leaving it
orphaned while mmc_regulator_get_supply() falls back to controller
capability bits and a no-op SDHCI_POWER_CONTROL write in
esdhc_writeb_le().

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomb=
oard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomboar=
d.dtsi
> new file mode 100644
> index 0000000000000..db5fe20154331
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomboard.dt=
si

[ ... ]

> +&fec1 {
> +	pinctrl-0 =3D <&pinctrl_enet1>, <&pinctrl_enet1_gpio>;
> +	/delete-node/ mdio;
> +};
> +
> +&fec2 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_=
mdio>;
> +	phy-mode =3D "rmii";
> +	phy-handle =3D <&ethphy1>;
> +	status =3D "okay";
> +
> +	mdio {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		ethphy0: ethernet-phy@1 {
> +			compatible =3D "ethernet-phy-ieee802.3-c22";
> +			reg =3D <1>;
> +			clocks =3D <&clks IMX6UL_CLK_ENET1_REF_SEL>;
> +			clock-names =3D "rmii-ref";
> +			reset-gpios =3D <&gpio5 0 GPIO_ACTIVE_LOW>;
> +			reset-assert-us =3D <10000>;
> +			reset-deassert-us =3D <100000>;
> +			micrel,led-mode =3D <1>;
> +		};

[Severity: Medium]
Can ethphy0 fail to reset or probe when pinctrl_enet1_gpio stays on
&fec1?

In imx6ul.dtsi, fec2 precedes fec1, so fec2 probes first.  During fec2's
MDIO registration, fec_enet_mii_init() -> fwnode_mdiobus_register_phy()
probes ethphy0 via get_phy_device() and then mdiobus_register_device()
requests and toggles gpio5 0 before fec1 has probed to apply
pinctrl_enet1_gpio (SNVS_TAMPER0 -> GPIO5_IO00) or enable
IMX6UL_CLK_ENET1_REF_SEL.

Because imx_pmx_ops does not implement .gpio_request_enable, requesting
gpio5 0 does not mux the pad.  Unless the bootloader already muxed
SNVS_TAMPER0, released ethphy0 reset, and enabled the reference clock,
the reset does not take effect or MDIO detection fails with -ENODEV,
leaving fec1 unable to attach to ethphy0.  Moving pinctrl_enet1_gpio to
&fec2 (or ethphy0) ensures the reset pin is muxed before ethphy0 is
registered.

[ ... ]

> +&usbotg1 {
> +	dr_mode =3D "host";
> +	status =3D "okay";
> +};
> +
> +&usbotg2 {
> +	dr_mode =3D "host";
> +	status =3D "okay";
> +};

[Severity: Medium]
Should &usbotg1 and &usbotg2 set disable-over-current?

Without disable-over-current or an over-current polarity property,
usbmisc_get_init_data() logs "No over current polarity defined" on boot
and usbmisc_imx6q_init() clears MX6_BM_OVER_CUR_DIS, enabling hardware
over-current detection on unconfigured inputs with bootloader-dependent
polarity, which can trigger spurious over-current shutdowns on the host
ports.

All six i.MX6UL pads capable of USB_OTG1_OC or USB_OTG2_OC (GPIO1_IO01,
GPIO1_IO03, ENET2_RX_DATA1, ENET2_TX_EN, SD1_CLK, and SD1_DATA2) are
already muxed to tsc, fec2, and usdhc1 on this board, so neither port
has a hardware over-current pin connected.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arc=
h/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> new file mode 100644
> index 0000000000000..415154c8e19d1
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi

[ ... ]

> +	reg_gpio_dvfs: regulator-gpio-dvfs {
> +		compatible =3D "regulator-gpio";
> +		regulator-name =3D "gpio_dvfs";
> +		regulator-min-microvolt =3D <1300000>;
> +		regulator-max-microvolt =3D <1400000>;
> +		regulator-type =3D "voltage";
> +		gpios =3D <&gpio4 13 GPIO_ACTIVE_HIGH>;
> +		states =3D <1300000 0x1
> +			  1400000 0x0>;
> +	};

[Severity: Medium]
Should reg_gpio_dvfs be removed or properly muxed and wired up?

No consumer references reg_gpio_dvfs, and it omits both pinctrl and
gpios-states.  When gpios-states is absent,
of_get_gpio_regulator_config() defaults to GPIOD_OUT_HIGH, so
gpio_regulator_probe() unconditionally claims gpio4 13 and drives it
high (selecting the 1.3 V state with no consumer to switch back to
1.4 V if firmware muxed the pad for DVFS).

Because imx_pmx_ops does not implement .gpio_request_enable, this also
leaves pad muxing up to the bootloader, keeps gpio4 runtime-PM active,
and conflicts with RAWNAND_CE0_B on MX6UL_PAD_NAND_CE0_B for NAND
DART-6UL variants that share this SoM .dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D8
