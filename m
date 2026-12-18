Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576790;
	b=TOsXik2rnQp3oFi3/sf3UkFQm1JI5CWq2EvGpRjSqdvBGT1BB4isJuoF2Qe5vEj0LGpc
	 UrnWk06YbN4TmiUg18qeB9iPQiCqp8QKu79IYS+07Y7bgFL0bwPTYvsUeUuOHyZJlYNTj
	 2ZP7ghoeBZ24MJLx1QrW1jTdi4lnUiTlf0kUmXvQvFIv4NHvi+k0Xn4FMwVgSYpkcCkfZ
	 yt37czMtPHhg1BpRTfz2KcReL65mmLFHLBYfW0/JpHqYOwgM4HyxBpEvUwPBhWiOyHN6K
	 AFQc1+TsNBFR88W2lXJ6tqIpGsx97mD9FuxwYll3DtXE2XnBeCIpVnRzdmxr9OzNYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ln1mVE2vl4b1eIDhvbofasf6Qp9T7JP8UijcgFfvEmA=;
	b=FjF2ZBluv+5VpMXN91G/+8lMsbu+lVEPHzjaNqQwIbmtc3sJm6Jx6ecoZw4/wSSaJbqe
	 mS75bDghzs6BOUUHpc1SpD1bt2Q81y/J6xBGxvOl1kN2A+28t2D8Od6ZV25i+4aDn2QDM
	 +TyXxUw3lBwC3lhAPOJMOWruA9TTgtuv9c20eeY61MuxtKl68QbcqXj0vgusG2OgTLqdV
	 Vp4Sjy8oWR9+fp6qlduetXcjT89SjsBLwB7SKbVY6LZBCi2+TKKri6/xv9h0cqMInus13
	 U1ZxpaXq7TKfi8sf8/E9QTkJAogsuEa326DrXfkVRf7rRDkZv/zJ/2kK1zXhaoF2Dpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LDhJd/hb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D5D606A32D;
	Fri, 18 Dec 2026 06:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDhJd/hb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2281F000D9;
	Fri, 18 Dec 2026 06:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576790;
	bh=Ln1mVE2vl4b1eIDhvbofasf6Qp9T7JP8UijcgFfvEmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LDhJd/hbwXRM3daEdv00zLSKMvsemvSOtrIU9BmIvfIg3/eLh8ymr4cpI9VDMSS4T
	 vpFRV42UIcJMYkHDQ6KMQr9qQWeY90I5gQZNMT4GbHMOAzTdlAY2XQ3JdgKZtXHT6e
	 mDWrE0kx5Bi2a+wSVBfDZ4aIOMYQLBlZudXx96GHB/EbHGafzQnXR+HEPSiOWS+8vo
	 Jn0YdZ9c9I7xoW4Cg5alpvettkZ28Sw2jNJw4q5mMHY9OhRXtUuD2UzL76xrQaHCrD
	 1451wiZa/0EDz/4oWuc3IqXQYHfI95btiheHn87IATVNgXF+ndl4Wu5hnAd4aS9oLT
	 Nda6xRM9/2z4A==
Message-ID: <sashiko-outbox-276855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 06:53:09 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm64: dts: qcom: placing cam_clk under &clocks breaks
  dynamic overlay apply
- [Medium] arm64: dts: qcom: imx577 reset-gpios uses gpio 64 instead of
  65 (FLAT0)
- [Low] arm64: dts: qcom: cci0 overlay claims unused cci0_1 pins
  gpio29/gpio30
- [Low] arm64: dts: qcom: fixed-clock node cam-clk uses deprecated
  non-generic name
- [Low] arm64: dts: qcom: unused sa8775p-camcc.h header in imx577
  overlay
--

commit e3b7bba97c8e24096edfed282b2b4ca76f4ad232
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

This commit adds a device tree overlay for attaching an IMX577 camera
sensor to CSIPHY0 on the Monaco Arduino Monza board, and adds a clocks
label to monaco.dtsi for the overlay's fixed-clock node.

> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.=
dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
> new file mode 100644
> index 0000000000000..36f3235649f74
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
> @@ -0,0 +1,72 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
> +#include <dt-bindings/gpio/gpio.h>

[Severity: Low]
Is qcom,sa8775p-camcc.h needed here?  This overlay clocks the sensor from
the local fixed-clock node and does not reference any camcc clock IDs.

[ ... ]

> +&cci0 {
> +	status =3D "okay";
> +};

[Severity: Low]
Should &cci0 override pinctrl-0 and pinctrl-1 to use only cci0_0_default
and cci0_0_sleep?

As written, &cci0 inherits cci0_1_default and cci0_1_sleep from
monaco.dtsi, which claims and muxes unused gpio29 and gpio30 and would
conflict with another overlay or driver using qup0_se4.  Sibling overlays
such as monaco-arduino-monza-waveshare-8-dsi-touch-a.dtso restrict pinctrl
to the active CCI bus pins.

> +
> +&cci0_i2c0 {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	camera@1a {
> +		compatible =3D "sony,imx577";
> +		reg =3D <0x1a>;
> +
> +		reset-gpios =3D <&tlmm 64 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 =3D <&cam0_reset_default>;
> +		pinctrl-names =3D "default";

[Severity: Medium]
Should reset-gpios and cam0_reset_default use gpio 65 instead of gpio 64?

In monaco-arduino-monza.dts, tlmm gpio-line-names leaves gpio 64 unnamed
and assigns FLAT0_P17_GPIO to gpio 65, matching FLAT1_P17_GPIO (gpio 75 /
cam1_reset_default) and FLAT2_P17_GPIO (gpio 82 / cam2_reset_default) from
commit "arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl".

If gpio 65 is the physical reset line, driving gpio 64 will fail to
release the IMX577 from reset during probe.  If gpio 64 is wired instead,
gpio-line-names is inconsistent with the hardware.

[ ... ]

> +&clocks {
> +	cam_clk: cam-clk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +	};
> +};

[Severity: Low]
Should cam-clk be renamed to match the generic clock-* pattern (for
example clock-24000000 or clock-camera-24m)?  The fixed-clock binding
marks node names that do not match ^clock-([0-9]+|[a-z0-9-]+)$ as
deprecated.

> diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/q=
com/monaco.dtsi
> index a4943cbcc96c7..95f467a333b79 100644
> --- a/arch/arm64/boot/dts/qcom/monaco.dtsi
> +++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
> @@ -29,7 +29,7 @@ / {
>  	#address-cells =3D <2>;
>  	#size-cells =3D <2>;
> =20
> -	clocks {
> +	clocks: clocks {
>  		xo_board_clk: xo-board-clk {
>  			compatible =3D "fixed-clock";
>  			#clock-cells =3D <0>;

[Severity: Medium]
Does placing cam_clk under &clocks break dynamic overlay application?

The /clocks container has no compatible property, so OF_POPULATED_BUS is
never set on it.  On dynamic overlay apply, of_platform_notify() ignores
children of non-root, non-OF_POPULATED_BUS parents, so of_fixed_clk_probe()
never runs and the IMX577 sensor remains stuck in -EPROBE_DEFER.

Adding the clocks label also breaks compatibility with existing base DTB
binaries and is not mentioned in the commit message.  Placing the
fixed-clock node under &{/} avoids modifying monaco.dtsi and works for
both static and dynamic overlays.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-monza_sens=
or-v1-0-b2bc4891c1fc@oss.qualcomm.com?part=3D2
