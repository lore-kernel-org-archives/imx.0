Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581277;
	b=DtRpiDDjan1l0TManFBhKcsqIkQdmLNxItljtP7bZ8dsL7gqisI/OzIjo6F5UbAkDOkL
	 ltj4RqKw0RedKkjoM+63KicwgqSjN/FLP0TnZ/QxrZHYL/CdNsXkjWv9M2iGtOeELG0QB
	 f2tD5fxUOCGcyJWG1ZB3YzZ2KLGMXN3b0yZyQY0QNC2dtuWqqdWwRlec4Q0QzuRRAj2j4
	 BJwPSYVhY1Z2YDP123lVr1tpQt8RiKw+GePUZYS1XEt47jRtf1xUKaLIFIM8+zyLnw0iR
	 +ZzRT4o2GhciJVeI06Ow5KQGtjHRIRVdrNSFSA+sOmbRmssH7c1xjed8hajhXQSoNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e0rYo0TlcWIKFilNzoEbXve9e7puT5ksJ9bdeRsAta0=;
	b=SzH46vB32unqOJwmjRsSVFe5aGITm8xwDEiS2KOEYqU2ZCtrdJfqvwZsryI+qDYNPRuP
	 ZroNZbqrmu07eR+0lGfDkZICqIY33n+q4T+vBoJqvPeV969kYMb0Ac77Etl4xFpYcBiXY
	 uNDA9yMELgtj1J3yb7ebrhORrK7XgW7uAyefMdLC3aYsZNwcWLX9DYSm8KbuyAUaeYsB9
	 Xu/ifuwz+Ad3+8k4gAPm6ICjG8Zg8TP3KxMlSmUGYY+sdCDwIWCMvtLHUaaobk1ZJq1Vo
	 kXMytGPnJMmnYQ5d4kGMqsNrs2ML/iWd9pU8obGC8o7FLynZx9gpsD2xVY5JRS4/8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcqCqhil;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB3F606A32F;
	Fri, 18 Dec 2026 08:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcqCqhil
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25871F000DB;
	Fri, 18 Dec 2026 08:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581277;
	bh=e0rYo0TlcWIKFilNzoEbXve9e7puT5ksJ9bdeRsAta0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YcqCqhilcnuhCM1bNd/RJW0xJwEE2a81si4ryjynpFkvzK/hPYfzv3uJxQtxnvGvI
	 gNp678CFKCTCdJ75FTtgf0unApS8gTFExpvgHOEPdz4Cgn1PYEX33jLuGMBNiot5tm
	 y2zMXmqP/CjZSxq8GVH4rKYJaynCs3qzx5A+tzQsH2obdjTOnIL/plDBvunsa/SABd
	 C98gRKr2MW5U7KGtWshBCtlJGLXAgOshpZjP9+ky0fSI70yy0/MrCDvU9ppa0G2YuL
	 Oi08aA5xcRjQ7BS2dpu4ZesKUDoH4/JaDdQRhpHMWP/+zFqoFwEJRqqCNi7xl0PH78
	 cU3Q0mLY7nMDw==
Message-ID: <sashiko-outbox-276965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key
 E connector
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
 <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com>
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
Date: Fri, 18 Dec 2026 08:07:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx8dxl-evk: PCIe defer without pwrseq-m2 and DT
  ABI break
- [Medium] arm64: dts: imx8dxl-evk: W_DISABLE1 GPIO toggled on cached
  pca953x in noirq PM
--

commit faf366058763c97d6240a4ce8e180670383a2cfc
Author: Sherry Sun <sherry.sun@nxp.com>

arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector

This commit adds a pcie-m2-e-connector node for the i.MX8DXL-EVK M.2
Key E slot, links it to pcieb_port0 and lpuart1 via OF-graph endpoints,
and removes reg_pcieb, the legacy PCIe power supply properties, and the
static bluetooth child node.

> diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts b/arch/arm64/b=
oot/dts/freescale/imx8dxl-evk.dts
> index 71eff3efa6d32..d2dd83cd60001 100644
> --- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> @@ -42,6 +42,37 @@ memory@80000000 {
>  		reg =3D <0x00000000 0x80000000 0 0x40000000>;
>  	};
> =20
> +	m2-connector {
> +		compatible =3D "pcie-m2-e-connector";
> +		vpcie3v3-supply =3D <&reg_3v3>;
> +		w-disable1-gpios =3D <&pca6416_1 13 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Can moving pca6416_1 pin 13 to w-disable1-gpios cause W_DISABLE1# writes
to be silently dropped during system suspend and resume?

pca6416_1 uses gpio-pca953x with normal PM ops, so pca953x_suspend() sets
its regmap to cache-only before imx_pcie_suspend_noirq() runs, and
pca953x_resume() runs after imx_pcie_resume_noirq().  Previously
vpcie3v3aux-supply kept reg_pcieb enabled across suspend/resume.

During suspend_noirq, imx_pcie_host_exit() ->
pci_pwrctrl_power_off_devices() -> pwrseq_pci_m2_e_pcie_disable() toggles
w_disable1_gpio while cache_only is set, so _regmap_write() only marks the
cache dirty without an I2C transfer and leaves W_DISABLE1# unasserted.

On resume_noirq, deasserting W_DISABLE1# is also cached.  If pca6416_1
lost power or reset during suspend, W_DISABLE1# will not be driven in
hardware before PERST# deassertion and dw_pcie_wait_for_link(), which can
break PCIe link-up.

[ ... ]

> @@ -623,8 +645,10 @@ &lpuart1 {
>  	pinctrl-0 =3D <&pinctrl_lpuart1>;
>  	status =3D "okay";
> =20
> -	bluetooth {
> -		compatible =3D "nxp,88w8987-bt";
> +	port {
> +		lpuart1_ep: endpoint {
> +			remote-endpoint =3D <&m2_e_uart_ep>;
> +		};
>  	};
>  };
> =20
> @@ -677,9 +701,6 @@ &pcie0 {
>  	pinctrl-names =3D "default";
>  	/* This property is deprecated, use reset-gpios from the Root Port node=
. */
>  	reset-gpio =3D <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
> -	/* This property is deprecated, use power supply from the Root Port nod=
e. */
> -	vpcie-supply =3D <&reg_pcieb>;
> -	vpcie3v3aux-supply =3D <&reg_pcieb>;
>  	status =3D "okay";
>  };
> =20
> @@ -693,8 +714,12 @@ &pcie0_ep {
> =20
>  &pcieb_port0 {
>  	reset-gpios =3D <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
> -	vpcie3v3-supply =3D <&reg_pcieb>;
> -	vpcie3v3aux-supply =3D <&reg_pcieb>;
> +
> +	port {
> +		pcieb_port0_ep: endpoint {
> +			remote-endpoint =3D <&m2_e_pcie_ep>;
> +		};
> +	};
>  };

[Severity: Medium]
Does replacing the direct supplies on pcieb_port0 with an OF-graph link
break PCIe probing when CONFIG_POWER_SEQUENCING_PCIE_M2 is disabled?

With an OF-graph port present, slot_pwrctrl_probe() calls
devm_pwrseq_get(dev, "pcie") instead of requesting supplies directly,
returning -EPROBE_DEFER indefinitely and blocking
pci_pwrctrl_power_on_devices() in imx_pcie_host_init().

CONFIG_PCI_IMX6_HOST selects PCI_PWRCTRL_GENERIC without selecting
POWER_SEQUENCING_PCIE_M2, and POWER_SEQUENCING_PCIE_M2 has no Kconfig
default, so existing configs updated with olddefconfig leave it disabled.

Deleting reg_pcieb, the legacy supplies on pcie0 (retained in commit
c4dad11102b3 ("arm64: dts: imx8dxl/qm/qxp: Add power supply properties to
Root Port node")), and the static bluetooth child node on lpuart1 also
breaks DT backwards compatibility for PCIe and Bluetooth on older kernels.

Even with pwrseq-pcie-m2 enabled, Bluetooth serdev creation is now limited
to PCI IDs in pwrseq_m2_pci_ids[], contradicting the commit message claim
that this change has no side effects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-imx8-m2-v1=
-0-f7607dc37f5c@nxp.com?part=3D1
