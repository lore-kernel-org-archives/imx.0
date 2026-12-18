Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581323;
	b=whQDFsoV5FuR3wmS73rH4WyDG3mQp+120fUQKemvyzX0HVzzlq6JWV5boWkQ/LQRYMJk
	 WxhSDPyYpPLMniNzS8tS9JIT4bezm6HjP+nsI8iLhSr6uoj9ATy7riKaVyPSIAeYGNLKp
	 zWmcuylCzj7/apPbt847EeG8ayM1uyMt8ezDU6CyHT0dqVgqJ2h6Cc42CIjEAHE2ckVKM
	 rx7HWdy988dZK6oLiIpV1gIwGUx9rcGqMIXQyAlnqcF2pE5YNlMBaTvTC3HXAGC1H3eXw
	 dVET7kCxUVaR5kC8eet2bDmdUvvPJvEaTVyUEC/hB5ctBnrCFLrTYf8zWQU+BCbL37g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DF+D3e4Y3EUG803TTLz2/ROq8SfQYtU5K+MIpxxt+r8=;
	b=n9oeP/Q0hH9EOzDnMoY1mnevASojWyLgSfFF7yB+Yh0p2C49089ipCQK8mGWCrZi/+Dp
	 YkNTiatc6fxFIoSYjco2XKfSkg8yYDx2oSSgkUM7EzLp1JZ2V87qxVJeonFnkGNz5JSxO
	 Dd22Wg2DYcVXnTsJaER6YDjeA25c1Rm/Dehoit3DMfwqkXfwEIcWmUVTZTyVVMiN2Z0gG
	 MgpUVTTa2sx2QRBDpRxVYAHelQEo3F69NIlSW6ILrurqqGJCuN3dJxu8/OHV3czJ1DHdV
	 xC1hirSvqORgkD8vQcHZ9H6B1TXfnS5QscbSepTu7PI9F9gUljjahyHPz8mGUXSmmmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4L8wRo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AFC606A32D;
	Fri, 18 Dec 2026 08:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4L8wRo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C821B1F000DB;
	Fri, 18 Dec 2026 08:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581323;
	bh=DF+D3e4Y3EUG803TTLz2/ROq8SfQYtU5K+MIpxxt+r8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4L8wRo1QWIAnrRy0yULKjYnjbHenlVumh2eEyhtooxn4o1focqndQiBAzLCJsB37
	 hI3XfdT/1JW23yIj9yAAiszns1Yy1V9H7wVKNQlwpBCcYRrkHYyNPr1PFyDbOLIBAC
	 Uzra+cEux26JXTHikj5lVzYoA6EvmjzlS6LCuoYuPdHHG4WUiuWzNWALserhiyNJSQ
	 yXijZxzqnDs2wJRBlJAII6uvPgm1WOzM36cSeA0+ZANme2XYZrgRLSD0Z0tUDg2DAT
	 lpAgkCsfsrCGV1dv4YIHBdwfQPfKRu3Jh2UMpmIbagDT4k4JXPc5xjN4IoCPmeq4pf
	 WJK03anD4czdA==
Message-ID: <sashiko-outbox-276967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key
 E connector
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-imx8-m2-v1-3-f7607dc37f5c@nxp.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
 <20261218-imx8-m2-v1-3-f7607dc37f5c@nxp.com>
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
Date: Fri, 18 Dec 2026 08:08:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx8qxp-mek: m2-connector breaks PCIe without
  pwrseq-pcie-m2
- [Medium] arm64: dts: imx8qxp-mek: w-disable1 toggles cache-only
  pca9557_a in noirq PM
--

commit 26f6c9e96e6e6cca753912fea2171113005b7119
Author: Sherry Sun <sherry.sun@nxp.com>

arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E connector

This commit adds a pcie-m2-e-connector node to imx8qxp-mek.dts, links it
to pcieb_port0 and lpuart1 via OF graph endpoints, and removes the
reg_pcieb regulator, legacy PCIe supply properties, and static lpuart1
bluetooth node.

> diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts b/arch/arm64/b=
oot/dts/freescale/imx8qxp-mek.dts
> index eb994f3e28729..f7f1a0e99d245 100644
> --- a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
> @@ -40,6 +40,37 @@ memory@80000000 {
>  		reg =3D <0x00000000 0x80000000 0 0x40000000>;
>  	};
> =20
> +	m2-connector {
> +		compatible =3D "pcie-m2-e-connector";
> +		vpcie3v3-supply =3D <&reg_3v3>;
> +		w-disable1-gpios =3D <&pca9557_a 2 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Can toggling pca9557_a pin 2 via w-disable1-gpios work during PCIe noirq
suspend and resume?

Previously, vpcie3v3aux-supply kept reg_pcieb enabled across suspend and
resume, so pin 2 was never toggled in noirq callbacks.  Now
imx_pcie_suspend_noirq() and imx_pcie_resume_noirq() toggle
w-disable1-gpios via pci_pwrctrl_power_{off,on}_devices() and pwrseq-pcie-m=
2.

pca9557_a uses gpio-pca953x, whose PM ops run in the regular
dpm_suspend() and dpm_resume() phases.  pca953x_suspend() calls
regcache_cache_only(chip->regmap, true) before dpm_suspend_noirq() runs,
so _regmap_write() silently drops the I2C write when
pwrseq_pci_m2_e_pcie_disable() asserts W_DISABLE1#.

On resume, dpm_resume_noirq() runs pwrseq_pci_m2_e_pcie_enable() and
dw_pcie_wait_for_link() before pca953x_resume() restores the expander in
dpm_resume().  If pca9557_a resets or loses power across suspend, pin 2
stays unconfigured during link training and dw_pcie_wait_for_link() can
time out.

[ ... ]

> @@ -696,8 +718,10 @@ &lpuart1 {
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
> @@ -732,9 +756,6 @@ &pcie0 {
>  	pinctrl-names =3D "default";
>  	/* This property is deprecated, use reset-gpios from the Root Port node=
. */
>  	reset-gpios =3D <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
> -	/* This property is deprecated, use power supply from the Root Port nod=
e. */
> -	vpcie-supply =3D <&reg_pcieb>;
> -	vpcie3v3aux-supply =3D <&reg_pcieb>;
>  	supports-clkreq;
>  	status =3D "okay";
>  };
> @@ -749,8 +770,12 @@ &pcie0_ep {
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
Does replacing the direct PCIe supplies with an OF graph link to
m2-connector break PCIe whenever CONFIG_POWER_SEQUENCING_PCIE_M2 is not
built or loaded?

With a port node under pcieb_port0, slot_pwrctrl_probe() enters the
of_graph_is_present() branch and calls devm_pwrseq_get(dev, "pcie").
CONFIG_PCI_IMX6_HOST selects CONFIG_PCI_PWRCTRL_GENERIC without selecting
or implying CONFIG_POWER_SEQUENCING_PCIE_M2 (which is =3Dm in arm64
defconfig while CONFIG_PCI_IMX6_HOST=3Dy).

If pwrseq-pcie-m2 is absent or not yet loaded, pwrseq_get() returns
-EPROBE_DEFER indefinitely, so pci_pwrctrl_power_on_device() keeps
deferring imx_pcie_host_init() and pcie0 never probes, even for
non-wireless cards.

Deleting reg_pcieb, the legacy supplies on pcie0 previously kept by
c4dad11102b3 ("arm64: dts: imx8dxl/qm/qxp: Add power supply properties to
Root Port node"), and the static bluetooth node under lpuart1 also breaks
DTB backward compatibility with older kernels.

Removing the static bluetooth node also stops UART Bluetooth from probing
on current kernels for any M.2 card not listed in pwrseq_m2_pci_ids[].
These regressions contradict the commit message claim that this change
has no side effects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-imx8-m2-v1=
-0-f7607dc37f5c@nxp.com?part=3D3
