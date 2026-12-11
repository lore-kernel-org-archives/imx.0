Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985960;
	b=1a51vJXSfhiwzpC/Zl5s9CvKDjzcg36ySYBm9MlM6fgyrlVJQHOumhF7zCbwYxGeCZfx
	 oVPr7jk+9rQZZZWPH/521G8DMNUu7glTNv6QSO/ySQMs2jUSl5GAur1fHuAWrpooDjwk3
	 FqO3O0ttDNQyJ7Zd7hsvzO+YAWzyE5FqLk+NF+RxjotJdB4niNfQ5xBXfHsNmA14fGi77
	 eT1k1YGeXR7UdXf6mfxNU/pBHwa9SKfwPPT368GivaM4kZbpG9BuKyxb2bPdnLUXCRbZG
	 Hg56Ey/5rpcjZH32QNOHLJ+x2POr/jXncZClvPWl7rFwD8MbvKbyqIJM0hpMGMioxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1XfNkWZCJmcHfR+cIxXVgSdqInqIU8ZCcpz/zM2YPT8=;
	b=XZe5DegdXpmX+UadVF0Ee0ZyezJ6skwl3XM/6Pb2busoGWvIVC9uR0exl0V1ktKSml/I
	 Y2IIqfw4+hajX8MqT9zM0S3Ji5uP7bZKk1s6vIqP1uVcPjfTpEXKRwKuupFiiue9D8im9
	 ipWbbwRWZZANLjyoVaYfFbhlCz2k33BiggfRX8ORXFWpDlgclS+kHr1zfUhQG1fyC7YlV
	 96y2TKXl38QTrnrvldR3XhUd8+0wGb6ReHJFSZXuAyVodpe3YXThtHDsID/cfamgxHgrS
	 l5xGcV14rlmqI5gprwT/4MmHg+e123bpFOhUkvUpmrQyW8xYFVMViPxIW7yzqOLKTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ3ZLIP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2FB606A31D;
	Fri, 11 Dec 2026 10:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ3ZLIP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114481F0092B;
	Fri, 11 Dec 2026 10:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985960;
	bh=1XfNkWZCJmcHfR+cIxXVgSdqInqIU8ZCcpz/zM2YPT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CQ3ZLIP8JiGCSm7ZAf/ybUmTmyOlTuaK6ktnkdAGZzrO1LgRP4oa11RccL/jKiqaM
	 FoNnjYPOnboyKw5HmV+T0A+3PJMqDGEjM3yb3OCqeRF2kRrnaFtF/PglsY149jjjpy
	 6oYtqwMwlReneNd/8iuKqr1yXi41VgjowqtMEaQTbcCwMvh+vgDS0D7blfTLDIcDRx
	 mB2RV2ZPnn1z/qgWTYXAlm8Rsg6O9cnfItVsPw1iDg/ej7/mh5nuJw5e3DMcYDr0bx
	 Tgf+x4zWtFO1wlLMSMm7vhJqss4azB8Usmxih13D9LRJQ0ZiePbtENwHHQ33oDonNN
	 RpXE99uh9cMkQ==
Message-ID: <sashiko-outbox-263145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel
 reset polarity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211101618.1473593-3-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
 <20261211101618.1473593-3-dario.binacchi@amarulasolutions.com>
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
Date: Fri, 11 Dec 2026 10:45:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: panel reset polarity flip breaks DT ABI and
  cross-tree merges
--

commit 2c3f999b10f449d6b8101a6c16b96d31f79aa856
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

This commit changes the panel reset GPIO polarity in the
imx8mn-bsh-smm-s2 display devicetree from GPIO_ACTIVE_HIGH to
GPIO_ACTIVE_LOW.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi=
 b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
> index 98dec3c420604..5e4c3f00412fa 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
> @@ -96,7 +96,7 @@ panel@0 {
>  		backlight =3D <&backlight>;
>  		dvdd-supply =3D <&reg_3v3_dvdd>;
>  		avdd-supply =3D <&reg_v3v3_avdd>;
> -		reset-gpios =3D <&gpio4 29 GPIO_ACTIVE_HIGH>;
> +		reset-gpios =3D <&gpio4 29 GPIO_ACTIVE_LOW>;

[Severity: High]
Does flipping reset-gpios to GPIO_ACTIVE_LOW break DT ABI compatibility
and independent merges or stable backports of this DTS change?

DTS and DRM patches normally go through separate trees, and this commit
carries a standalone Fixes tag for 33f1be2df81a ("arm64: dts:
imx8mn-bsh-smm-s2/pro: add display setup").

If it is merged or backported without commit "drm/panel:
synaptics-r63353: Fix the reset GPIO polarity", the older driver drives
the reset pin physically low in r63353_panel_power_on(), holding the
panel permanently in reset.

Conversely, of_gpio_try_fixup_polarity() in drivers/gpio/gpiolib-of.c has
no polarity quirk for sharp,ls068b3sx02 or syna,r63353, so booting an
existing GPIO_ACTIVE_HIGH DTB with the updated driver (or bisecting at
the driver commit) also holds the panel in reset during power-on.

Adding an active-low quirk in of_gpio_try_fixup_polarity() alongside the
driver change would keep existing DTBs working, and this DTS change
should not be merged or backported independently of the driver patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101618.1473=
593-1-dario.binacchi@amarulasolutions.com?part=3D2
