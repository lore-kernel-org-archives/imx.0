Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675080;
	b=G7EPFnBeUgg7xkNQWK2kSlLly/aUpEmtfqrZ5EmkdSWVP4w01l+m2TFjS1N0FF1rT6Zy
	 BH8uoCA1iVh1eo1Dee1o64PrV8fSW0CR2hsxgvhOtvlsZOpT/T2h7V7kkZSyQG4k0d3lc
	 A7SwBK0n5Z3dtqG2CweApD1rU1mlNeM/k3cgX92asA+AzFH1hnx6k/pOhAVY/saMbUy8G
	 qf10UzQlFEFeudPTHtgSAixPY5ax1QRWckBrlCoNAUFOAvz1AtrvNHokk1ltSrvR6aQfe
	 KypUgCeVsspNLTseHP/FXmIa4fOy/DlX7TlR60hMunNsNdCDui4rFF1XVXjTV7fXH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pLHAjHhP9prx4c49hgKnrmd4YZAEcnO+VRSbq9p4nOU=;
	b=lrIikmC37WCbd/SonCnLyc6IHSsGsyYM2fPfa+lN9BC18lmEDgpVFJkVk3dG2t5KIcYV
	 4qhcS07EDFtUeq9KAvlJJ0FD7uIUrriuFW0hGEJEpOlS9lfpe6HLwSUpNP1a3ATVuojaD
	 U0bhWmMohvc89CpMfMaCUpzrhBljR1FAtLsxSYsrm6D7hmtm5juK2hzl/hhr9LFM7/Kxz
	 y17vSV83gn6zdX6r8ApuGsJXUPuT7c4/6DIt/Unskcx3GzhCfR2la1TAypvYZPgIh75Pn
	 vJXi+xBYU+r4nXdf4hPsmWgGknyhCF0ECDrKK5i7TeWWMmxvi6M6EC6VOoEo7KdY+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNbYzbm4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64922606A31C;
	Mon,  7 Dec 2026 20:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNbYzbm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0EF31F00936;
	Mon,  7 Dec 2026 20:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675080;
	bh=pLHAjHhP9prx4c49hgKnrmd4YZAEcnO+VRSbq9p4nOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lNbYzbm4bMG0K0TqPD75jM7kqad0q1tWwexlgJPupdsThyc6RUtUMx4sI7wxK7AS6
	 gQFq/GPZfyhMBdYrJStLWO75T+9tMSEkglCh0dmn2bMmA++ICkyM6DGZg2yIUv+hS0
	 NA0TY6AP0Tf07NTNggnxfXc/Bm2TzEkXet4lWoiGmD4NizQceUWUOfMcI80mWPuTur
	 6zlBMXmREEYcpwsCQcppeie4xmQr3qMEa6xDGwjByh+nADg8DCu4krXQ2t0Ee5GGAM
	 GpojRgWWQPL7v39ubnZ5+OdEh3cv337JU8mkec0UhilKHM2oy7xbEIlYe7X0xROC9a
	 3KpFsH1+kIugA==
Message-ID: <sashiko-outbox-255010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/13] ARM: dts: imx6ul: Extend Variscite support and
 add a DART-6UL board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <0ab8f912c9780cc000acd791342ae3336e85cbea.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <0ab8f912c9780cc000acd791342ae3336e85cbea.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:24:39 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: dts: imx6ul: usbotg1/usbotg2 omit disable-over-current
  on DART-6UL
- [Medium] ARM: dts: imx6ul: unused reg_gpio_dvfs drives NAND_CE0_B
  GPIO4_IO13 high
- [Medium] ARM: dts: imx6ul: pinctrl_enet1_gpio attached to fec1 instead
  of fec2
- [Low] ARM: dts: imx6ul: usdhc1 omits vmmc-supply for reg_sd1_vmmc on
  DART-6UL
--

commit 51d1f557f52c77e845cf4e845aa74d1253f89696
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Extend Variscite support and add a DART-6UL board

This commit adds the shared DART-6UL module and VAR-6ULCustomBoard
devicetree files, updates the VAR-SOM-6UL ADC reference and SNVS pin
definitions, and moves the LVDS panel node into the shared LVDS option
file.  It also registers the first DART-6UL board target with eMMC,
microSD, and WM8904 audio.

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
Should usdhc1 set vmmc-supply =3D <&reg_sd1_vmmc>?  Without it,
reg_sd1_vmmc has no consumer and mmc_regulator_get_supply() leaves
mmc->supply.vmmc unset, falling back to controller capability bits and a
no-op SDHCI_POWER_CONTROL write in esdhc_writeb_le().

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomb=
oard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomboar=
d.dtsi
> new file mode 100644
> index 0000000000000..acb6ff31af480
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-6ulcustomboard.dt=
si
> @@ -0,0 +1,240 @@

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
> +			clocks =3D <&rmii_ref_clk>;
> +			clock-names =3D "rmii-ref";
> +			reset-gpios =3D <&gpio5 0 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Can ethphy0 fail to reset cleanly if pinctrl_enet1_gpio stays on fec1
instead of fec2?

In imx6ul.dtsi, fec2 appears before fec1 and probes first.  During
fec_probe() -> fec_enet_mii_init() -> of_mdiobus_register(), fec2
requests and toggles gpio5 0 for ethphy0 before fec1 has probed and
applied pinctrl_enet1_gpio.

Because imx_pmx_ops does not implement .gpio_request_enable, requesting
gpio5 0 does not mux SNVS_TAMPER0.  Moving pinctrl_enet1_gpio to fec2's
pinctrl-0 ensures both PHY reset pads are configured before the shared
MDIO bus is registered.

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
Are usbotg1 and usbotg2 missing disable-over-current?

All six i.MX6UL pads that can mux USB_OTG1_OC or USB_OTG2_OC are already
used by tsc, fec2, and usdhc1 on this board, so neither controller has
an over-current pin configured.

Without disable-over-current or a polarity property,
usbmisc_get_init_data() logs a boot warning and usbmisc_imx6q_init()
clears MX6_BM_OVER_CUR_DIS.  That leaves hardware over-current detection
enabled with bootloader-dependent polarity and can trip USB host ports.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arc=
h/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> new file mode 100644
> index 0000000000000..f7190f6d50b59
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> @@ -0,0 +1,207 @@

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
Does reg_gpio_dvfs unconditionally drive gpio4 13 high without any
consumer or pinmux?

Because gpios-states is omitted, of_get_gpio_regulator_config() defaults
to GPIOD_OUT_HIGH, so probe immediately drives gpio4 13 high (selecting
the 1.3 V state).  No consumer exists to raise it back to 1.4 V if
firmware muxed the pad for DVFS.

The same pad (MX6UL_PAD_NAND_CE0_B) is also muxed as RAWNAND_CE0_B by
imx6ul-imx6ull-var-nand.dtsi on NAND DART-6UL variants, where this
unused regulator still claims gpio4 13 and keeps gpio4 runtime-PM active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D6
