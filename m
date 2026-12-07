Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646289;
	b=vvZwiNZKMcuIab4AMEp1fhxD1lgwao+uNLg+Oaqlkhb3ciqEOHrMMYeSDNeTcl7deJ6R
	 UEo2TFZUeM8oTqheDx+J1Ekxf7tUT0QxNOhSd3wBscuLlDsJJHYgVbmgTFtodfOMvLzON
	 wxwOMUdFaU5WSzsqx5NMlC7ePHQSuMZX3o6+F18G4qRWqaz6dL486vCG4HLN5PsOs/Kji
	 EXBY+fDD1L7MdMiT7G4Lj1n6ryd6uAnzrW08+y6a3FqrBk0hEDEdSd30N6B7iF+XLAZTJ
	 esZDQmTtx6DUtQS2zFQzG2o7Pv/GU0GyaetnNah4/9BbrDdess9+0gM3pAkp9KKpF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M/roAnWhgwGWP6mRTSG9iUTgNbH7mDbYmD+e68xy1I8=;
	b=jPDqu1DIeTGhP9EgtmLwmU1MV5fQxSHAAHiUHUydvldzE41YZVO0l9R1spjGt6icZlrM
	 o1yLUOvoeMKPJ+cYwXa2YuTcc5mQzzb8IZfucIby91sXRVVvR8ohxq7bGV7UdbQs/LF6+
	 Kz3KGQiulQLTGiVdThFGCeP3FjKMjg63QXAukKSAr8Ct8tdsNwDGa/96QLa9Q0RDNgxqf
	 fe/xfzWdIl9ORIRpjnmd9zsaMlDq7zsDHFEwLB0JuiSXZ/fJeeHYHTcdtIEogOHPUJtRt
	 AIIL4z1I4dlFzVq6eeBrMfBWjk0w9ZYRJlLTq+aMq05eQ93nRsMvxSiKRH6g6IROEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpKP3sE7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309FC606A31D;
	Mon,  7 Dec 2026 12:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpKP3sE7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F051F00A07;
	Mon,  7 Dec 2026 12:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646288;
	bh=M/roAnWhgwGWP6mRTSG9iUTgNbH7mDbYmD+e68xy1I8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jpKP3sE7ujZBeE0LKDolpCLwDemZXSE5R0f8a8KfvcL0qUAA+c8HeKIM2Xf6Rozop
	 raSnHrFJqxCoycYBO7qUegpyQjgv0xgkPgUs2orzICfGjQTQhG9HsFMHNHX2QKkvpJ
	 hG0dyynjyQ+8OvgQoU2pQalgmflbjVAECX6p5E7VBoqa4a02x6CXuU3LmwiOrMYDlc
	 Vsj7kdvXvMkixaFwckNEr5XQhHX35HgkzfD6usSNTL2+ao3DMMP4wUkXwHmcpccmc0
	 ucK9Azh8YHNKKjQDMK27iD9xIvEIfhBZnOSabHx59Yvpo3WuKBD58VR/ZcE5boQ2V4
	 nSLT357wKsmCA==
Message-ID: <sashiko-outbox-254011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: dts: imx8mp-verdin: Add Toradex
 Capacitive Touch Display 10.1" DSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-2-2b083c472ba6@toradex.com>
References: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
 <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-2-2b083c472ba6@toradex.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:24:47 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8mp-verdin: missing CTRL_SLEEP_MOCI# supply in
  DSI overlay
--

commit f078f92e289e33d6a7daccdf76bdf7aea8efb69a
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI

This commit adds a device tree overlay for the Toradex 10.1" Capacitive
Touch Display on the Verdin DSI_1 interface and combines it with the
Dahlia carrier board device trees for WiFi and non-WiFi SoM variants.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitiv=
e-touch-display-101inch-dsi
Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-displa=
y-adapter

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-to=
uch-10inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel=
-cap-touch-10inch-dsi.dtso
> new file mode 100644
> index 0000000000000..93eac76a06a79
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10i=
nch-dsi.dtso

[ ... ]

> +&i2c2 {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	status =3D "okay";
> +
> +	bridge@2c {
> +		compatible =3D "ti,sn65dsi83";
> +		reg =3D <0x2c>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&pinctrl_gpio_10_dsi>;
> +		/* Verdin GPIO_10_DSI (SODIMM 21) */
> +		enable-gpios =3D <&gpio4 28 GPIO_ACTIVE_HIGH>;
> +		vcc-supply =3D <&reg_1p8v>;

[Severity: Medium]
Can switched carrier power be cut to the display on Dahlia because no
node in this overlay holds a regulator on gpio4 29 (CTRL_SLEEP_MOCI#)?

bridge@2c uses reg_1p8v, backlight_pwm3 uses reg_3p3v, and
panel-lvds-bridge has no power-supply.  Neither reg_1p8v nor reg_3p3v
controls gpio4 29, and imx8mp-verdin-dahlia.dtsi disables
reg_force_sleep_moci, leaving only reg_pcie and reg_usb_hub on that GPIO.

Without a PCIe card, imx_pcie_host_exit() disables reg_pcie.  If
onboard_usb_dev is not loaded before regulator_late_cleanup() disables
reg_usb_hub, gpio4 29's enable count drops to zero and CTRL_SLEEP_MOCI#
goes low, cutting power to the bridge, panel, backlight, and touchscreen.

Defining a DSI_1_PWR_EN regulator-fixed node on gpio4 29 and wiring
bridge@2c vcc-supply (and panel-lvds-bridge power-supply) to it, matching
imx8mp-verdin-dsi-to-hdmi.dtso, keeps the rail enabled on Dahlia.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-verdin-imx=
8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com?part=3D2
