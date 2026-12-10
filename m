Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919359;
	b=lNG0k4r5tHVeLtQ/2RnxdTnQAB73DAlOfusyxM0C2dddVJW7tfCuDExTcLk/zlw8Te+8
	 VcdGgT/SmLT/fhc66BPGuAI7MjSMfvZxpCd7a4ogmzKW4wqbdMsAKbIHZgZciAmsB4uU9
	 0zjSkmKgVxAfyCEsX/6xSbutvOzyyL3ZGnkjq+ndK7N0zvJb1Y2FsYEqYLEg9qRecP+qT
	 KIJcJGQlac3xDceJ7+UX7xzRwAHXFDAlTa86hXeWw41alHp5WSYWTZ9TCtWORmAYOAW7u
	 Fqkr5laKZWd9JAGFZ/3O/aMObz/G7wzSeH6KQSfJc85EzVEju258QerZFiqpFuMiLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EfQInIHX4bRqzNKVXNSUdXm8/QK0Or8Wl+ixd/tLcZc=;
	b=P8sjKmkwRIskkzrlz64Yi07jk7X/pgamQtVQ1c0iXT/U6GHDohnPCRfQBBL+PoZd83Qc
	 aB/tE2eV8LLsPsSxrO+choHEO2lpct55fvhw1Aew2AutiiWa0u8F+nTvf8cFnh5ZumZrl
	 gdiF6KkqjClqyMxnSkjtFcPru7Afqo8KdT39gJTFOp+p/KbS+Qyh3lomRghZtdT0Inaal
	 bF8Y0FgFJRHmZ3xRM7pBCrIoQs9ynYZPA0DIXRNhep3jghRl0t5y7EjryMyMPfVg6l6eQ
	 hzyX+GB530ukFtleO6xGjAwFn7NjpFyXzg7TcUKKydDGO5I3vFg8T54JXsG6OrdWnJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/5Dbx6B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F6606A31A;
	Thu, 10 Dec 2026 16:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/5Dbx6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5651F0092B;
	Thu, 10 Dec 2026 16:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919359;
	bh=EfQInIHX4bRqzNKVXNSUdXm8/QK0Or8Wl+ixd/tLcZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/5Dbx6B+/tL+EAuN+RMLTo91BQW+AWXk/Y0vvdKis9dQo9BkouNomJEIKdIEx7pS
	 WiZNrZZxfE02SMu0LGLeKTY8Hg4VihBX8k1mffzhHxW5rXjthdQNxszFdMXb2slat8
	 02VEmE8OHf8pqIBXFEGN+rUGkma0Hfl8pjCcamsA/783faog6ihYuMVpHFVAOq8Ayy
	 2Cw8cdstbaEdJ2Pa1BpZV4dw/w3A6OuDeWPcQaFYo1eJXkVwbvjJXzyDC5IlNAhItK
	 hJFsMoLutYQKpYez5ick0N6bkObvirRKabwI/8ppxsi1+hxwsXkWFzPRJ8CZZsGrTF
	 M01iFZnFGj6Mg==
Message-ID: <sashiko-outbox-261573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: imx8m{m,p}-verdin: Add shared OV5640
 overlays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-3-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-3-cdd99c8793e2@toradex.com>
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
Date: Thu, 10 Dec 2026 16:15:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: imx8m-verdin: fw_devlink blocks probe on
  camera-connector-0
- [Low] arm64: dts: imx8m-verdin: non-generic fixed-clock node name
  ov5640-xclk
--

commit 7a611fbbd12af6b9678230a75b02b8213e8ac5f6
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays

This commit adds shared Verdin iMX8M Mini and iMX8M Plus devicetree
overlays for the 27 MHz and 24 MHz Toradex OV5640 CSI camera modules,
using the CSI_1 connector nexus and media labels, and wires them into
the freescale Makefile.

Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera=
-module-5mp-ov5640-arducam
Link: https://developer.toradex.com/hardware/legacy-products/other/csi-came=
ra-module-5mp-ov5640/

[ ... ]

> diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi b/arc=
h/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> new file mode 100644
> index 0000000000000..1234245f96aa4
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> @@ -0,0 +1,71 @@

[ ... ]

> +&{/} {
> +	clk_ov5640_osc: ov5640-xclk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +	};

[Severity: Low]
Should this fixed-clock node use a generic name such as clock-camera
instead of ov5640-xclk?

Documentation/devicetree/bindings/clock/fixed-clock.yaml expects
fixed-clock node names to match ^clock-([0-9]+|[a-z0-9-]+)$ and marks
other names as deprecated.  Using clock-camera also aligns with generic
devicetree node naming and regulator-camera right below.

> +
> +	reg_ov5640: regulator-camera {
> +		compatible =3D "regulator-fixed";
> +		/* CAM_1_CON_PWRCTRL, pin 24 */
> +		gpios =3D <&verdin_csi_1_connector 3 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-name =3D "V_CSI";
> +		startup-delay-us =3D <5000>;
> +	};
> +};

[ ... ]

> +	camera@3c {
> +		compatible =3D "ovti,ov5640";
> +		reg =3D <0x3c>;

[ ... ]

> +		/* CAM_1_CON_PWRDWN, pin 22 */
> +		powerdown-gpios =3D <&verdin_csi_1_connector 1 GPIO_ACTIVE_HIGH>;
> +		/* CAM_1_CON_RST, pin 11 */
> +		reset-gpios =3D <&verdin_csi_1_connector 0 GPIO_ACTIVE_LOW>;

[Severity: High]
Will referencing verdin_csi_1_connector in these GPIO properties cause
fw_devlink to defer or block probing of reg_ov5640 and camera@3c?

camera-connector-0 has compatible =3D "toradex,camera-connector" and is not
in of_skipped_node_table, so of_platform_bus_create() instantiates a
platform device for it that never binds to a driver.

Unlike gpiolib, fw_devlink does not traverse gpio-map: parse_gpio_compat()
and parse_gpios() -> parse_suffix_prop_cells() in drivers/of/property.c
call of_parse_phandle_with_args() instead of
of_parse_phandle_with_args_map().

As a result, reg_ov5640 and camera@3c get blocking supplier links to
camera-connector-0 instead of the underlying GPIO controllers.  With
default fw_devlink=3Drpm, device_links_check_suppliers() defers both devices
until deferred_probe_timeout expires (or indefinitely with -1).

If either device is added after fw_devlink_drivers_done(), such as via a
late module load or dynamic overlay, the link is never relaxed and probing
is permanently blocked.  Even after a timeout on static boot, fw_devlink
still lacks ordering links to the real GPIO controllers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-verdin-imx=
8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3D3
