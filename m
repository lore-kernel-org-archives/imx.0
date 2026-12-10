Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919413;
	b=Zc+IQzGs4qy0jsExoeWJAa0Eggd5RmIDbtPSJhP8INJP1pos6jnX3XmXl78RczlgR38l
	 fMsn6y74Ql8pkRuo+28TYJMMHh0nlC2JpkVSLefe71RPQK2p/kXyOfVKKKe6W8rbfXY3/
	 mwpFPpHbchN1/Q6eNMG1r7LzH4V1Ps7hKZlmFOyRHFDTrI60QGUOVSE+ju6bpb7s8dnR2
	 J/t+rftTD0iEBj6yrruqj3FGoz8ZT0PxX7w7KDHBhB0yy6LaRiMrhZWIWW0DOasq+wavT
	 N/4S/kJjs0EAaVhytKigNUP5hFilWEQ1tYVmz59+i2G0x/pZe45HWphxzzJhCZK3FPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CvqvTWkFT25wQL5sCqdG4vtTSDDNKHjTn8sH4BkD3iw=;
	b=NB2u/25VHtAySjCV5QKSJPfnTQSihr/by+etsotZ1Q46Qd1lgK2Kir87BAfAl5QW+RnU
	 GbUkGPyelUO9kfpZ5SUmPmE8bcPNwuEj+DW1a5iO9aBRhF86/3Bje2wHSHOtujc6xJifv
	 HgsQzVrbqkIM/t3M522gV9eiYskEplrK8a9w2v8LO9JFgyioOIZ3GvQHDeAGoNmJgvnlg
	 7uXKsJV7ud1tAjjgQZrvcT6Jzq/BqiVTraxyzZmOrF1BJcdHo6foVp1A8BV5YsrO2fwAP
	 02O7lt8tXZe9jtTDB6O+uAJsLAm4H/Kolder82yHKEGddRey09vvyh2WXyi3qAGtzJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoxE6+sl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A17606A31A;
	Thu, 10 Dec 2026 16:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoxE6+sl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1C61F00936;
	Thu, 10 Dec 2026 16:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919413;
	bh=CvqvTWkFT25wQL5sCqdG4vtTSDDNKHjTn8sH4BkD3iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VoxE6+slvRgJSBzKPWN5XjgSyzUKcicZBDUDuvMqGFxvfFBOcK7+xsUJ5dt9VqzOE
	 9xYmtxEgqFOYqJVs2M4oVFRE4UlymI4y1FUXNwx+homwDKYr/cFgpDx2tHUA52dI61
	 zt3EMT0fsAZEwxObVCe+EIAuUv+Ft6pOO4LP6DjPJJXl1MATGyByVUoQTiBXHiRfqG
	 jKaCdzB/fil3qqGarVoC8bItzO5XChS3XU639V+ADdyXmLkTXiJgeZhy4eBjPagvc8
	 SbrLsuSFxgYWaV47cFpGQDHVa4zz9w6ccwNZrDKMX09WCssGnnckt1IUgSv3DadcT/
	 eKOwlFRSRRDnQ==
Message-ID: <sashiko-outbox-261578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: imx8m{m,p}-verdin: Add camera
 connector nexus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-2-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-2-cdd99c8793e2@toradex.com>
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
Date: Thu, 10 Dec 2026 16:16:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: camera-connector-0 breaks fw_devlink GPIO supplier
  resolution
--

commit 0abee0ad8aca800f34f61fd609e1dbfa7d013330
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus

This commit adds a camera-connector-0 GPIO nexus node to the Verdin
i.MX8MM and i.MX8MP carrier board device trees, along with labels for
each module's CSI_1 receiver, capture engine, and I2C_4_CSI bus.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi b/ar=
ch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> index 3d0b149681310..a09e8e8b178b7 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> @@ -4,6 +4,23 @@
>   */
> =20
>  / {
> +	verdin_csi_1_connector: camera-connector-0 {
> +		compatible =3D "toradex,camera-connector";
> +		#gpio-cells =3D <2>;
> +		/*
> +		 * CAM_1_CON_RST       (pin 11) - Verdin GPIO_5_CSI (SODIMM 216)
> +		 * CAM_1_CON_PWRDWN    (pin 22) - Verdin GPIO_6_CSI (SODIMM 218)
> +		 * CAM_1_CON_IC_DETECT (pin 23) - Verdin GPIO_7_CSI (SODIMM 220)
> +		 * CAM_1_CON_PWRCTRL   (pin 24) - Verdin GPIO_8_CSI (SODIMM 222)
> +		 */
> +		gpio-map =3D <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
> +			   <1 0 &gpio1 11 GPIO_ACTIVE_HIGH>,
> +			   <2 0 &gpio1 8 GPIO_ACTIVE_HIGH>,
> +			   <3 0 &gpio1 9 GPIO_ACTIVE_HIGH>;
> +		gpio-map-mask =3D <0xffffffff 0x0>;
> +		gpio-map-pass-thru =3D <0x0 0xffffffff>;
> +	};

[Severity: High]
Does adding camera-connector-0 with a compatible string break fw_devlink
supplier resolution for GPIO consumers referencing verdin_csi_1_connector
(here and in the other seven carrier dtsi files)?

Because toradex,camera-connector is not in of_skipped_node_table,
of_platform_default_populate() instantiates a platform_device for
camera-connector-0 that never binds to a driver.

In drivers/of/property.c, parse_gpio(), parse_gpios(), and
parse_gpio_compat() call of_parse_phandle_with_args() instead of
of_parse_phandle_with_args_map(), so fw_devlink links consumers to the
unbound camera-connector-0 device rather than gpio1 or gpio4.

With default fw_devlink=3Drpm and CONFIG_MODULES=3Dy,
device_links_check_suppliers() defers overlay consumers with -EPROBE_DEFER
until deferred_probe_timeout expires (10 seconds by default, or never if
set to 0), and no supplier link is created to the real GPIO controller.

Similarly, gpio_shared_of_scan() in drivers/gpio/gpiolib-shared.c calls
of_parse_phandle_with_args() and skips targets without a gpio-controller
property, so shared GPIOs routed through this nexus are ignored.

Core OF fw_devlink GPIO parsing and gpio_shared_of_scan() should resolve
gpio-map via of_parse_phandle_with_args_map() before consumers use
verdin_csi_1_connector.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-verdin-imx=
8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3D2
