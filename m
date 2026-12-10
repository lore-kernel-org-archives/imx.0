Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919191;
	b=dzDFML1ItX+0bDGrCT1NlU+Zej2KyZ+oaCQmGkFIn72fxqsWqmidb9k78avGxksawgVl
	 U09RecQeab66+X5DI4OB1Dbtpod+Dhzh1LYTBX74z3iN+z1dr+BZqZxrp5dzlBlZ1LFG1
	 zcR0HNWt/PkzkO4/MAYpNeNq4jsHEhSHYuiCK4D+8477enRrflHKk3PS2MGgW1uPNx3dR
	 es+i6l2WC5jn8Rq/r99t3bBmiXCiAvVT6+opyi90WAMOEiqvGNqLfvQJHh6P9S7Ivo+nQ
	 qI6I+trZVK2lkk11mpzHH4FMBcHf/Mpf9U66SkrqszvFPHNjlIIJxuXM5KVeS+olLPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KD87ydIr0OsXUIxF62liJZZUHD8bPL1NwUKzKTSps5Y=;
	b=VRuCG8U0u/EGyTtdkCzi95hjhf+ow8b0okkAzjHm7J5yxvNSlFhVTV/ak/GL+aGIX6vF
	 bl/ustjsbn9OHtA9jUfXLW++ytLZLB4uFP270fQimmzy7fvvbzoGn3PMXF+b5OPA4orcC
	 uzTjNPcmMHNHy12hiTbOVcL09n1bEXkXQUfNWY/dqbXdU7MhLVjfe0Mhjf1mnpJbIii7Y
	 E3JOdCI0lQK5RAsKDaa4obsKSkW9ZBrS1KAAM2+bf/8xAvmt8AxZ/3ldXwtkK3ITFpnGu
	 q8ZmB76f1Kx/NJ7V9B7e1xAvmQXFSd/MsqvYvLcaSFKaKq76sP+pL/EB3PWfrbmTwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/UC2zFu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734B3606A31A;
	Thu, 10 Dec 2026 16:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/UC2zFu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFEA21F00936;
	Thu, 10 Dec 2026 16:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919191;
	bh=KD87ydIr0OsXUIxF62liJZZUHD8bPL1NwUKzKTSps5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E/UC2zFuumLjSbQlXI5Y3D+GPyuFpsKj1Pxz/n/QQQSHuOt1KKIacZMOIE5wvkIhE
	 0ZUz3uONl4Tg6yw9ZeRKNdyZqGuRFdUZnKrBuU6tzpRZouEGh5UWs28WZG9kldVgoV
	 eEcPRsph5dDR1p6Q1tN/DYLrxLieGmR9zU7V3lTb7HOq/HcxTEN1n0bczPzU4W0G2Z
	 LSg3N/dyQb4mQLDI0yqqp0GjXgfB4IHudVfl6KWH/sQtqvPH/oIQxW0tJTDHTYO6kk
	 kTRqpXyQM/Ck9JZ0lLoqjSQQgY2eGbUui/SL4RvGZ2jMB80mxT1en9fzkl5WIvxhP/
	 9jp1b1F7sB7aA==
Message-ID: <sashiko-outbox-261568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] arm64: dts: imx8mp-verdin: Add Mezzanine OV5640
 overlays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-4-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-4-cdd99c8793e2@toradex.com>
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
Date: Thu, 10 Dec 2026 16:13:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: imx8mp-verdin: fw_devlink blocks camera probe via
  gpio-map nexus
- [Low] arm64: dts: imx8mp-verdin: non-generic fixed-clock node name
--

commit 986f5a6fc6f76ba3dfe1b022b60de6b731f6704e
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

arm64: dts: imx8mp-verdin: Add Mezzanine OV5640 overlays

This commit adds device tree overlays and common includes for using a Torad=
ex
OV5640 CSI camera on the Verdin iMX8M Plus Mezzanine, covering 24 MHz and
27 MHz oscillators as well as default and alternate GPIO jumper positions.

Link: https://developer.toradex.com/hardware/verdin-som-family/add-ons/verd=
in-imx8m-plus-mezzanine/
Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera=
-module-5mp-ov5640-arducam
Link: https://developer.toradex.com/hardware/legacy-products/other/csi-came=
ra-module-5mp-ov5640/

[ ... ]

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov=
5640-alt-jumpers.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mez=
zanine-ov5640-alt-jumpers.dtsi
> new file mode 100644
> index 0000000000000..c5352cd651f26
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-al=
t-jumpers.dtsi

[ ... ]

> +&{/} {
> +	verdin_mezz_camera_connector: camera-connector-1 {
> +		compatible =3D "toradex,camera-connector";
> +		#gpio-cells =3D <2>;
> +		/*
> +		 * CSI_2_GPIO_0_RST (pin 11) - JP5 1-2 - Verdin GPIO_1
> +		 * CSI_2_GPIO_1     (pin 22) - JP6 1-2 - Verdin GPIO_2
> +		 * CSI_2_GPIO_2     (pin 23) - JP7 1-2 - Verdin GPIO_3
> +		 * CSI_2_GPIO_3     (pin 24) - JP8 1-2 - Verdin GPIO_4
> +		 */
> +		gpio-map =3D <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
> +			   <1 0 &gpio1 1 GPIO_ACTIVE_HIGH>,
> +			   <2 0 &gpio1 5 GPIO_ACTIVE_HIGH>,
> +			   <3 0 &gpio1 6 GPIO_ACTIVE_HIGH>;
> +		gpio-map-mask =3D <0xffffffff 0x0>;
> +		gpio-map-pass-thru =3D <0x0 0xffffffff>;
> +	};
> +};

[Severity: High]
Does fw_devlink stall or block regulator-mezzanine-csi and ov5640_mezz from
probing when their GPIO properties reference camera-connector-1?

Because camera-connector-1 is a root child with a compatible string and no
matching driver, of_platform_default_populate() instantiates a platform
device for it that never binds.

In drivers/of/property.c, parse_gpio_compat() and parse_suffix_prop_cells()
call of_parse_phandle_with_args() instead of of_parse_phandle_with_args_map=
(),
so fw_devlink links both consumers to camera-connector-1 rather than gpio1
and gpio4.

With default fw_devlink=3Drpm, device_links_check_suppliers() defers probe =
of
both consumers.  Under CONFIG_MODULES=3Dy this delays camera bringup by
driver_deferred_probe_timeout (10s by default), or blocks it permanently if
i2c-imx loads after fw_devlink_drivers_done() has run.

The same node is defined in
imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtsi.  Resolving GPIO
properties through of_parse_phandle_with_args_map() in drivers/of/property.c
would point fw_devlink at the real GPIO controllers.

[ ... ]

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov=
5640.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov564=
0.dtsi
> new file mode 100644
> index 0000000000000..085b10530a8fe
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640.dt=
si

[ ... ]

> +&{/} {
> +	clk_ov5640_mezz_osc: ov5640-mezzanine-xclk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +	};

[Severity: Low]
Should ov5640-mezzanine-xclk use a generic clock-* node name (such as
clock-mezzanine-csi or clock-ov5640-mezzanine)?

Documentation/devicetree/bindings/clock/fixed-clock.yaml expects node names
matching ^clock-([0-9]+|[a-z0-9-]+)$ and marks other names as deprecated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-verdin-imx=
8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3D4
