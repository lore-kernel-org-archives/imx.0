Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931650;
	b=kF5XFi8pD/AsWc/AkjgIcfYpCifCX9cDhTEi1RQccHujmVHS8himqA2TIVb6A8G9Harn
	 ebtpPTfhcCDgOaCFTQWMMuVgleOnNIzWotW9eq2s1TzPkE9NzLtz/M/G5bi6s1L2LXLuh
	 pMfzQynwVx/jfXtSgZe+7zNxq0bfmMbHjdZk5sn4EvU7LkjqlNkk4WOzkmR+s+wqwFAWH
	 h4AfPJn2DSUrjbwbixp9FDFDMDZNH36Jk9uZpOfJXlIoGKsVi4XNfQ0AIUN9dFWRZuTnV
	 4p4hOkQith5F2tZXVWs4SNj7lf9Ef493cGn4IN2rN1pFOyy/ybtGXCGocpNKsps+ywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J+OBfJi3XGeBaL/Z/lgNzllHjKUABGY2ioPbYrAAFWw=;
	b=iKCvd+wNzFgTVYwVayohZ+lN43cOAolBkdF0JKgh5/KNM6TswK94OII48OMWF3Nbv4Cf
	 QKY8RPJ9Q8FqV7YIJFkPFmIyQhw93H0ia9wj9tGijBTGOBN5yEXIFTTMbNoqHaqYHnmeX
	 EkRwAtVq+oXwMgKi6uSXIsu8wbOUdWuKX67HmVubLGTZJTAsI/nUCXZ0ZVFXfJkoRkjuo
	 dwxl9PaXQDaHzrHSj3GLOVfFCueCOKq3+1AVESuHO52UAWox904C5d7PvSRlPirt9uFTR
	 OjVLFlKwq5vFx/zEpDhupLFGEonX9guryM1BRFOWtqj3ScMHPIk8Kn4uA9QpdVlZYaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEYo02n5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9D8606A31A;
	Tue, 22 Dec 2026 09:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEYo02n5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362771F000DB;
	Tue, 22 Dec 2026 09:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931650;
	bh=J+OBfJi3XGeBaL/Z/lgNzllHjKUABGY2ioPbYrAAFWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AEYo02n5uGoV6aF8QVmJKyKLLOLoSghbPd+gP/nglkIq2hj143ux5JonVcIy/mwqK
	 4x+0PcZkZg8txpp+9IAeltWci/YvTt4AiXbuS/HmJM9mvRG8+rvozoPcpmJOHlo5nb
	 SD26HLWcgLoJDlpt1ggmmIy4ejHrDiuUkIZEukcsaW9RHNbmdpB33t6OmSE2ULakbS
	 qAU9xENcC+y82iBU6dnhW2wUbCmowOcC868R+lVNjL0SCYFka6CjPLHD1jWGSa680H
	 L3kpp/s+TMNvaKYDNtlw7XGMpvUTbARaX7kFZbJ5oD4lYmaqgWdVr3VaGjzm37F2cn
	 AzpS7syK0B5/g==
Message-ID: <sashiko-outbox-284072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2
 Key E connector
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261222-imx8-m2-v2-1-32493e4070a1@nxp.com>
References: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
 <20261222-imx8-m2-v2-1-32493e4070a1@nxp.com>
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
Date: Tue, 22 Dec 2026 09:27:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8dxl-evk: W_DISABLE1 toggled on cache-only
  pca953x in noirq PM
--

commit 80baeba079e53758d518a225771340ac3b70dd92
Author: Sherry Sun <sherry.sun@nxp.com>

arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector

This commit adds a pcie-m2-e-connector node for the M.2 Key E slot on
i.MX8DXL-EVK, links it to pcieb_port0 and lpuart1 via graph endpoints,
and moves pca6416_1 pin 13 from the reg_pcieb fixed regulator to
w-disable1-gpios.

> diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts b/arch/arm64/b=
oot/dts/freescale/imx8dxl-evk.dts
> index 71eff3efa6d32..b71988086a08b 100644
> --- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> @@ -42,6 +42,39 @@ memory@80000000 {
>  		reg =3D <0x00000000 0x80000000 0 0x40000000>;
>  	};
> =20
> +	m2-connector {
> +		compatible =3D "pcie-m2-e-connector";
> +		vpcie3v3-supply =3D <&reg_3v3>;
> +		w-disable1-gpios =3D <&pca6416_1 13 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Can toggling w-disable1-gpios on pca6416_1 reach the hardware during PCIe
noirq suspend and resume?

pca6416_1 uses gpio-pca953x, where pca953x_suspend() puts the regmap into
cache-only mode in the normal suspend phase before imx_pcie_suspend_noirq()
runs, and pca953x_resume() only exits cache-only mode after
imx_pcie_resume_noirq() completes.

When skip_pwrctrl_off is false (for example with wakeup disabled),
imx_pcie_suspend_noirq() -> imx_pcie_host_exit() ->
pci_pwrctrl_power_off_devices() -> pwrseq_pci_m2_e_pcie_disable() calls
gpiod_set_value_cansleep() on w-disable1-gpios.

_regmap_write() silently absorbs that write into the regcache and returns 0
without an I2C transfer, leaving the M.2 radio enabled during suspend while
reg_3v3 stays always-on.

On resume, imx_pcie_resume_noirq() -> pwrseq_pci_m2_e_pcie_enable() likewise
writes while cache-only.  If pca6416_1 loses power or resets during suspend,
the pin stays asserted through the 50 ms power-up delay and
dw_pcie_wait_for_link(), so PCIe link training can fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-imx8-m2-v2=
-0-32493e4070a1@nxp.com?part=3D1
