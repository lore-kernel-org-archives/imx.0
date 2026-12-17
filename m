Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527497;
	b=zas3CnVBT49DGgBhMy/2YD5LYDygpRFSl4sZDQwcvgYzM5xkLpBLolZZxrCoGZ798U+g
	 4JSMB4bnes9TTqpsSoKlqZfdLXQr9n66YyODn8AjUiPN+9ZtSN4vUZS08wgUVm6htfUvu
	 KbCyv+BBb9UrxDUF+M+JiKAPUaITdc63PpsS9LwC1XW0TTL2cN6w9rz5+s76DaDhrNW9o
	 93lyGofWVbI2HAJHnlWnE7q4N/OWfX/nPj2NfQLYGvPGM+/wn33Yh5VDECIKdgxgMrd4A
	 9m1B4uHG3j/SkaXxChOLvN84/KC2oCENA0ctOeulRQPQ48ANR/YkQdKOb4AamII/04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s8FoYfaS+8S4rOTH0owh7A/FZ8iwAXvfD4Wu6V5nnzw=;
	b=yrZc3Xlg2SaEyeEeVJQOMYgiStvufQckxwFXpS/rIVDeffjDM8aNqc2s2jUsaDrEKjt2
	 KDcxknGlWCm9vjDig/A/CbG6ffBGkOB3vOgfBEvREbqvszbN26+wH4Hm1pn3yLD+cIpQ4
	 biI7oJb6B6LLMUtaeYGj5vy4DvK4MAhyP1xnhcxa9uck1S/pmIzoHHbjnFd2A4C5qOCAB
	 L2YEa0feVsiqQ4sr1dm2SebYGqqwcp6bXbX+mwq7OtZr8GyupyX1M5q4KvDUlG2r0zlr6
	 7hrV79iNBdEYc4KAQ3elr4+hpzpzwTuvxHZxf3hdLx2+l06XyOzjjpuL3Rc5fuC3dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsEajPd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6931360A2628;
	Thu, 17 Dec 2026 17:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsEajPd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE5051F00AC4;
	Thu, 17 Dec 2026 17:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527497;
	bh=s8FoYfaS+8S4rOTH0owh7A/FZ8iwAXvfD4Wu6V5nnzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hsEajPd07AFuBI3bhMkfsZVGowFteBq07s2y2bn/Ry2hVLYEEXlQnZ07ywkgD4UOx
	 QuD7bBtPN7k8zdyU4m1m+Ls01B8+4/0SccI0BL38qchJDSLF3WOrR2S/p4KiVZCd/q
	 nnfHho+f16MNsKAzcQSz03C9arv8YcQnnX60Zk13agpqiVjCRaf4oMg1mNofPyq9iD
	 pKnp04r0hA4jXPZn9ULDMjiSPXDDVBrnHHf4qaSKSIgLST6hnZ35i4cZGeOwdJG7PR
	 I6DoaEQei4zk1C76PMLRlHIqag37W7bi32WSGtcBuaEUsf1il0BMnV5bCVsIRiuSrS
	 wgkqAlx6Tr3Lw==
Message-ID: <sashiko-outbox-275739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ilko Iliev" <iliev@ronetix.at>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261217170004.835405-3-iliev@ronetix.at>
References: <20261217170004.835405-1-iliev@ronetix.at>
 <20261217170004.835405-3-iliev@ronetix.at>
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
Date: Thu, 17 Dec 2026 17:11:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: imx93-rnx-smarc: shared PHY reset GPIO on eqos
  breaks fec ethphy2
- [Medium] arm64: dts: imx93-rnx-smarc: wrong edge IRQ trigger type on
  pca9451a pmic@25
--

commit c733ed923f24f7c5b0a70989b6c8cbe6ba9f3581
Author: Ilko Iliev <iliev@ronetix.at>

arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC

This commit adds the device tree for the Ronetix RNX-iMX93-SMARC SoM and
RNX-SMARC-CARRIER board, enabling the debug UART, eMMC, SD card, dual
Ethernet, USB, heartbeat LED, and carrier RTC.

> diff --git a/arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi b/arch/ar=
m64/boot/dts/freescale/imx93-rnx-smarc.dtsi
> new file mode 100644
> index 0000000000000..91f561ef55850
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi
> @@ -0,0 +1,322 @@

[ ... ]

> +&eqos {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_eqos>, <&pinctrl_eth_rst>;
> +	phy-mode =3D "rgmii-id";
> +	phy-handle =3D <&ethphy1>;
> +	status =3D "okay";
> +
> +	mdio {
> +		compatible =3D "snps,dwmac-mdio";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		clock-frequency =3D <5000000>;
> +		/* Resets both PHYs, ethphy2 on the FEC MDIO bus included */
> +		reset-gpios =3D <&gpio2 29 GPIO_ACTIVE_LOW>;
> +		reset-delay-us =3D <15000>;
> +		reset-post-delay-us =3D <100000>;
> +
> +		ethphy1: ethernet-phy@1 {
> +			compatible =3D "ethernet-phy-ieee802.3-c22";
> +			reg =3D <1>;
> +		};
> +	};
> +};
> +
> +&fec {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_fec>;
> +	phy-mode =3D "rgmii-id";
> +	phy-handle =3D <&ethphy2>;
> +	fsl,magic-packet;
> +	status =3D "okay";
> +
> +	mdio {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		clock-frequency =3D <5000000>;
> +
> +		ethphy2: ethernet-phy@2 {
> +			compatible =3D "ethernet-phy-ieee802.3-c22";
> +			reg =3D <2>;
> +		};
> +	};
> +};

[Severity: High]
Can attaching the shared PHY reset line exclusively to the eqos MDIO bus
break ethphy2 on fec?

fec precedes eqos in imx91_93_common.dtsi and the two MAC drivers probe
independently with no shared reset coordination.  If fec probes first while
gpio2 29 is asserted, __of_mdiobus_parse_phys() logs ethphy2 as missing and
returns 0 instead of -EPROBE_DEFER, leaving ethphy2 permanently unregistere=
d.

If ethphy2 is initially out of reset when fec probes, eqos later pulses
gpio2 29 active for 15 ms in __mdiobus_register(), resetting ethphy2 out
from under fec and wiping its configured RGMII delay and PHY state.  If eqos
later fails registration or is unbound, mdiobus_unregister() also leaves
reset-gpios asserted, holding ethphy2 permanently in reset.

Should this shared line be modeled with a shared reset controller (such as
reset-gpio) referenced by both PHYs instead of an eqos-only mdio reset-gpio=
s?

[ ... ]

> +	pmic@25 {
> +		compatible =3D "nxp,pca9451a";
> +		reg =3D <0x25>;
> +		interrupt-parent =3D <&pcal6416>;
> +		interrupts =3D <0 IRQ_TYPE_EDGE_FALLING>;

[Severity: Medium]
Should this interrupt use IRQ_TYPE_LEVEL_LOW instead of
IRQ_TYPE_EDGE_FALLING?

The PCA9451A INTB line is active-low level-triggered, and pcal6416 supports
IRQ_TYPE_LEVEL_LOW in pca953x_irq_set_type().  On initial probe,
pca9450_i2c_probe() requests IRQF_TRIGGER_LOW | IRQF_ONESHOT, overwriting
the mapped virq trigger type to IRQ_TYPE_LEVEL_LOW.

If the driver is later unbound and rebound, i2c_device_remove() clears
client->irq without disposing the irqdomain mapping, so
irq_create_fwspec_mapping() rejects the DT IRQ_TYPE_EDGE_FALLING with a
type-mismatch warning and returns 0, disabling PMIC fault and thermal
interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170004.8354=
05-1-iliev@ronetix.at?part=3D2
