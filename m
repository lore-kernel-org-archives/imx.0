Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513461;
	b=n8Rb3XRflOwdI6WhdXSsUiP2zw+Gb+CKbgcgdWWt+vM7dSStoPF29kvr8N2ggFITOCI2
	 5nTRsylRTdIbPA4h79cs4I8ALtLVUD2vu7QUn6/LiXrRfKb6EPi89n5A6cYn1eXkXp0Aw
	 gdxixbGQ6fL3q0LfHgWrVr8ASilcYKB5yo+qOzSjwaHpwsjd33iwWDMz+PSbTNiCsqlaC
	 ECIb8+f4o7Wi5ytdrBdmpLdg5bWPEVPF6j8w/gMPJ6vn4i00bcRBf7aqRpezchqLTw+al
	 m8otMGeMBAkd/FjvU8wZzKQmTgQlmaBI80s9PO0x6AS/aV04qDrlM8zqcus6XExbWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ye1sOh06GiSGY+RHED8laK8HKTaePO/yy9uXjorMY7M=;
	b=kzCPWAp54enj2KvUUYiUcpB8bP+PtFMLvA21MY2vNofIocTeRLesAg094d+UEj+jC548
	 o0hJaAo89240aKMp3+IPimU8hgUA47YtYWsNhoHNeWjqlTHLeQe2Zfp6YtEou0AlGT8LK
	 dZXAC8IEgwaeH02MnwKMwExCmNotDdgtaQTbzMenff3/+vAkIWtIUHUBWuE7fUOSw3IrU
	 fKMhlolnzkKiV/TmH1EG8HBC8qVd7HXg1ARRAEl0W+Xw4ruyrq1tKrY0vwQXqhhOsjbGU
	 DuTxX+em+YQcUvt/4p01Ke+1Ivhm4x3+3vJ6ftHZOd/lWQldTHbIYE+fbbNtJCXuTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TguiYjHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89FA606A323;
	Thu, 17 Dec 2026 13:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TguiYjHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1813A1F00936;
	Thu, 17 Dec 2026 13:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513461;
	bh=Ye1sOh06GiSGY+RHED8laK8HKTaePO/yy9uXjorMY7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TguiYjHNLJrkJSQSW8hkFVfIaJMRwdbqVVqQPGRdwkEKywwyaTddZvLzYyfU/yq7f
	 16N7ZJDA+PrLyOl2efayJBnGq2QhRWDxCEePoHlcZA6T7rzzR5QHMlHIhzPaNntJCt
	 R96qrqJp1WwxakpEd5I7KxhWam1su18+fQKjny3apgsHl44zR/PcKWlxOpFrMlrRJx
	 DGXSo+6J3b99wcXxNzcl298ytfY3h1D38Aeorma6nmAq6nEw7380h/HhfHtDQMX52C
	 xfgMWFP9jprFHoJGTZmPwg/Yqk+/jBVfRyRLK+1El1SEBA8jXLUndidMOMG7vgcj+b
	 WcvAtdpuVzKjg==
Message-ID: <sashiko-outbox-275321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/19] ARM: dts: imx6ul: Add Variscite i.MX6UL board
 variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <b3047975e34ffe663d43093c0e7d3372b6af5fc8.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <b3047975e34ffe663d43093c0e7d3372b6af5fc8.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:17:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: dts: imx6ul: inverted TPM reset-gpios polarity on Symphony
  board
- [Medium] ARM: dts: imx6ul: DAPM routing cycle between MICIN and Mic
  Bias on WM8731
- [Low] ARM: dts: imx6ul: NAND CE0_B pad conflicts with reg_gpio_dvfs
  GPIO4_IO13
--

commit d1ccb41459c582ff74134292f4115aad94ba1572
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add Variscite i.MX6UL board variants

This commit adds Variscite VAR-SOM-6UL Symphony carrier board support and t=
he
remaining Concerto and VAR-6ULCustomBoard i.MX6UL configurations, along with
shared DTSI files for GPMI NAND, IW61x WiFi/BT, and the WM8731 audio codec.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi b/arc=
h/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi
> new file mode 100644
> index 0000000000000..cc11408dbd308
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi
> @@ -0,0 +1,67 @@

[ ... ]

> +&iomuxc {
> +	pinctrl_gpmi_nand_1: gpmi-nand-1-grp {
> +		fsl,pins =3D <
> +			MX6UL_PAD_NAND_CLE__RAWNAND_CLE		0xb0b1
> +			MX6UL_PAD_NAND_ALE__RAWNAND_ALE		0xb0b1
> +			MX6UL_PAD_NAND_WP_B__RAWNAND_WP_B	0xb0b1
> +			MX6UL_PAD_NAND_READY_B__RAWNAND_READY_B	0xb000
> +			MX6UL_PAD_NAND_CE0_B__RAWNAND_CE0_B	0xb0b1

[Severity: Low]
Does muxing MX6UL_PAD_NAND_CE0_B to RAWNAND_CE0_B conflict with reg_gpio_dv=
fs
from imx6ul-var-som-common.dtsi and imx6ul-imx6ull-var-dart.dtsi?

MX6UL_PAD_NAND_CE0_B is the same physical pad as GPIO4_IO13, which
reg_gpio_dvfs claims at boot in gpio_regulator_probe(), registering a
non-functional gpio_dvfs regulator on the NAND chip-select pin.  Should
reg_gpio_dvfs be disabled in this file?

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi b/a=
rch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
> new file mode 100644
> index 0000000000000..ed9af0a39714c
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
> @@ -0,0 +1,50 @@

[ ... ]

> +		simple-audio-card,routing =3D
> +			"Headphone Jack", "RHPOUT",
> +			"Headphone Jack", "LHPOUT",
> +			"LLINEIN", "Line Jack",
> +			"RLINEIN", "Line Jack",
> +			"MICIN", "Mic Bias",
> +			"Mic Bias", "Mic Jack";

[Severity: Medium]
Does routing "MICIN", "Mic Bias" create a DAPM cycle with the wm8731 codec
driver?

sound/soc/codecs/wm8731.c:wm8731_intercon already defines the reverse
internal route:

	{"Mic Bias", NULL, "MICIN"},

With both edges present, dapm_is_connected_ep() hits the active cycle in bo=
th
directions and keeps Mic Bias permanently powered on even when no microphone
stream is active or Mic Jack is disconnected.  Routing "MICIN", "Mic Jack"
directly avoids the cycle.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi=
 b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi
> new file mode 100644
> index 0000000000000..04868ef8a4259
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi
> @@ -0,0 +1,96 @@

[ ... ]

> +	/* TPM */
> +	st33ktpm2xi2c: tpm@2e {
> +		compatible =3D "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
> +		reg =3D <0x2e>;
> +		reset-gpios =3D <&pcal6408 4 GPIO_ACTIVE_HIGH>;
> +	};

[Severity: High]
Should reset-gpios for st33ktpm2xi2c be GPIO_ACTIVE_LOW instead of
GPIO_ACTIVE_HIGH?

During tpm_tis_i2c_probe(), reset_control_deassert() drives logical 0, which
with GPIO_ACTIVE_HIGH pulls PCAL6408 pin 4 physically low and holds the TPM
in reset, breaking I2C communication.  Other Symphony DTS files such as
imx8mp-var-som-symphony.dts specify GPIO_ACTIVE_LOW here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D17
