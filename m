Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512954;
	b=3CznGwLj+Du1aMB9LhRBPX35pNX1nvI9+ssBnvF8tdOFSMAEQ7FN8rCZz/UR1NmK6YbR
	 460hE8/K2XVRtrB7cHNbURBtgn0o0izWVDnkpRyREkR9IUSPG2qRvHlKTIbJAswRFoNfN
	 aLpI94clzbWkphXcq/CwcbL34lkcv/e3k9YSQYC637oRtUOeorYY6YM6QAbo91DFwmEkn
	 4O4xVVqi24UOzMs+2n712qQiYz8S2IJyLqqYcM6hmsQsId5Fe15/jyRBu2XafDbb/fCt3
	 6UHymmee5iXDz8K1Sbi790EZe9k3Q0LqTIJU1NUBr4u1rZELxss4MGIKQnyrZfD0GNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tCoaAGYo76n/685V1cu9ZsIB0qwITOjsLc8X0uUkrC0=;
	b=3cnOeDGqmuQrwqyy2q6vusn/y/FdaevdsFh+4ozGHko1kLKF6eR4sXgw9ihVR5tPouHn
	 TXQtCJW7jJxqPgyAYEE9ZK7SQQY6z56LzR8GgKpm6vywsUGqfXhNwXqi5euk2Pk9iuIrs
	 mKbA6rTSUfGkWpbKl+Zsfau04iKVf2qx1VIOWVPHD75lSMFtrXI9bcuciqZ3cjt0VoTvw
	 cpY3HVmgxUwc9jEhjUgH3PTDMKZ87c9G2WJj5raR15STMppJRRBufRQPKEj6nHTLGh6JW
	 TM3H86RfY6iDZrzt9S7XvLhf0cezPa3STc1U4t+uYo60YM2EKWIdotqxH4upqw4XYJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blb6icJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6DC606A337;
	Thu, 17 Dec 2026 13:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blb6icJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2427A1F01565;
	Thu, 17 Dec 2026 13:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512954;
	bh=tCoaAGYo76n/685V1cu9ZsIB0qwITOjsLc8X0uUkrC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=blb6icJnI3aTspPIZthgR6OK/9BWVnE3WJmT0ttEdfslqQlCqLFUFcX8sr4H4g8Ke
	 Dnn5TNIXoM2jAeZXrcVbeEHG3DMFiciIBiVvCuXuslmnT1zc4lvgaTP+cAMNFr/DEt
	 ClYQPM7aHMOX0gWQolSyhPZraGeeySEC6tqHzuvl7HSr8CiMYNYqXHL3s7hh3tPVXJ
	 5ImdWIVQJq81iVIVbx5Otsqp0a9Yd14fRd+N4Ty+s2FeE++y+ryTnLN317bwWwBBE6
	 Px94SChAhe2e7VLreHuwZBx5j2qj/ZcXBwLj5G2Ts4pxDRzNsWSJoeQWG2GnGxJ79p
	 kBJPoi7Z4mMEQ==
Message-ID: <sashiko-outbox-275299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 18/19] ARM: dts: imx6ull: Add Variscite i.MX6ULL
 board variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <8b19a75ed06ee30392cd255ff80dcbd73b38db46.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <8b19a75ed06ee30392cd255ff80dcbd73b38db46.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:09:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ARM: dts: imx6ull: inverted TPM reset-gpios polarity on
  Symphony board
- [High] ARM: dts: imx6ul: inverted TPM reset-gpios polarity on Symphony
  board
- [Medium] ARM: dts: imx6ull: GPIO4_IO13 and NAND_CE0_B pad conflict on
  NAND boards
- [Low] ARM: dts: imx6ull: duplicated Symphony peripheral nodes across
  6UL/6ULL
--

commit bddebb7e89407035d31e2c98afb34c451ad3c7a2
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ull: Add Variscite i.MX6ULL board variants

This commit adds the i.MX6ULL Symphony carrier board include, wireless
pinctrl groups for DART-6ULL and VAR-SOM-6ULL, and 29 new i.MX6ULL board
DTS files with their Makefile entries.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-nand-sd-card-6ulc=
ustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-nand-sd-card-6u=
lcustomboard.dts
> new file mode 100644
> index 0000000000000..b63ede97b5694
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-nand-sd-card-6ulcustombo=
ard.dts
> @@ -0,0 +1,21 @@

[ ... ]

> +#include "imx6ull.dtsi"
> +#include "imx6ull-var-dart.dtsi"
> +#include "imx6ul-imx6ull-var-nand.dtsi"

[Severity: Medium]
Does combining imx6ull-var-dart.dtsi (or imx6ull-var-som.dtsi) with
imx6ul-imx6ull-var-nand.dtsi create a pad conflict on MX6UL_PAD_NAND_CE0_B?

Both imx6ul-imx6ull-var-dart.dtsi and imx6ul-var-som-common.dtsi enable
reg_gpio_dvfs on GPIO4_IO13, which shares the MX6UL_PAD_NAND_CE0_B pad with
RAWNAND_CE0_B in pinctrl_gpmi_nand_1.

Across all 15 new i.MX6ULL NAND board files, gpio_regulator_probe() claims
GPIO4_IO13 as an output driven high while gpmi muxes the pad to
RAWNAND_CE0_B.  This leaves reg_gpio_dvfs disconnected once gpmi probes and
can interfere with NAND_CE0_B if gpmi probes later as a module.

Should reg_gpio_dvfs be disabled on the NAND variants?

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-symphony-board.dts=
i b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-symphony-board.dtsi
> new file mode 100644
> index 0000000000000..6e6f0c3e71402
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-symphony-board.dtsi
> @@ -0,0 +1,96 @@

[ ... ]

> +#include "imx6ul-imx6ull-var-som-symphony-board.dtsi"
> +
> +&ecspi4 {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_ecspi4 &pinctrl_ecspi4_cs>;
> +	cs-gpios =3D <&gpio2 15 GPIO_ACTIVE_LOW>;
> +	status =3D "okay";
> +};
> +
> +&i2c3 {

[Severity: Low]
Could the ecspi4, i2c3, i2c4, and uart7 nodes be factored out into a shared
i.MX6UL/i.MX6ULL Symphony include?

Everything in this file except pinctrl_extcon duplicates
imx6ul-var-som-symphony-board.dtsi verbatim, which also caused the TPM
reset polarity issue below to be copied into both files.

[ ... ]

> +	/* TPM */
> +	st33ktpm2xi2c: tpm@2e {
> +		compatible =3D "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
> +		reg =3D <0x2e>;
> +		reset-gpios =3D <&pcal6408 4 GPIO_ACTIVE_HIGH>;
> +	};

[Severity: High]
Is reset-gpios inverted for st33ktpm2xi2c here?

During probe, tpm_tis_i2c_probe() calls reset_control_deassert(), which
calls reset_gpio_deassert() -> gpiod_set_value_cansleep(priv->reset, 0).
With GPIO_ACTIVE_HIGH, that drives PCAL6408 pin 4 low instead of high.

Existing Symphony carrier DTS files (such as imx93-var-som-symphony.dts)
configure PCAL6408 pin 4 as GPIO_ACTIVE_LOW, and imx91-var-som-symphony.dts
drives it high via tpm-enable-hog.  Holding the active-low reset pin low
breaks TPM initialization on all 10 new i.MX6ULL Symphony board variants.

[Severity: High]
Does arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi, added
earlier in this series by commit "ARM: dts: imx6ul: Add Variscite i.MX6UL
board variants", have the same inverted reset-gpios polarity on
st33ktpm2xi2c?

It also sets GPIO_ACTIVE_HIGH on PCAL6408 pin 4, so reset_gpio_deassert()
drives the active-low TPM reset pin low during tpm_tis_i2c_probe() and
breaks TPM initialization on the i.MX6UL Symphony variants as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D18
