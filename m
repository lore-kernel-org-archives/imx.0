Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650279;
	b=x1RCPxMbqQe2TFEguBGSGUgk4pu/tjeWd2o2AvRcwk+yFaWfits3sWA04iazso+MHdR0
	 XKXOtLPrzEUt2lY84WACWIQHqHVLWLl/nmrJZdAt/oGiTxbDfdZIJA3vIyRNcTyZJonFh
	 qfbAGZr6DBNcQXuO+uSYo4d5s/vStgs16HFrhcx/niThS8dV0xjHX+br3+a4aNeSIpjel
	 06osbQaDvK95S8wSHWAVUuJHq1tRGnp16qpiHo9qrBt1ckEd1f5u6qySTggNvvDJjOhSM
	 2VHM3pImuqqLQXZbRup1I1O0ZFRzJcjm7kWtMQHZLRuxSBMTH560yCN1FbZfehqLThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DVU+hE8bZi3SqoyWpgX5gfEdJcBUlXOsZG+0ifUzqWE=;
	b=jkM6VUpii9ib7VkHiTwTEaSc9/nZ3e6a1dNSmvx9KXu90dhc2NEwDiRtLlhIjHKYWysk
	 itb82QW103AjvfrdKwzTGGqoFdtp19BlBf1RR0Uszo5hhPLMORo6hSHBGCHYPeVg4BNch
	 DH1ZJ5B/fDi6na5T5cCd2giS6MIs9UobCYhiMEqPqh65ZHWqdFnaZmdAaRZqXjbaH1+bb
	 EO5ZtE92J0U6JiE9uiSKH9EyCZ8hOCaFz8pJim6TSRroFuUrW1kqP1IoqobAsCzLUti7y
	 BTVdeTSvSs/+Y6BrTd8hVqf1KPA0Cj1jqtlYI3nJ56O55wQBUwpWIVAI1bONDHswhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx+y3aoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6361E606A31F;
	Wed, 30 Dec 2026 17:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx+y3aoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50AF1F000C2;
	Wed, 30 Dec 2026 17:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650278;
	bh=DVU+hE8bZi3SqoyWpgX5gfEdJcBUlXOsZG+0ifUzqWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gx+y3aoh2cNIW5xMc8IhuXTe1OA8hHPociq+Te2j7cij42z8NrJcNPyLpsmTAQuZU
	 sP007Lo5i6sN8v6a6BPuvGj6hj4l8kBv3vaPVZR5yZJgwrHhd3Q1jg9NXWgmHwez+A
	 9FHGXPp0mKJqZ8QrrxNY/o1IoQgIG/qcl1ZYOXH3q9LkhSqR0i0vUTQcoqSbgWV6PD
	 +tTBcMoHSuI4xloixKEKRQaTk4/+ZHw6e/g74d5VrK9mtd4qTXIcG6Q3RKpmkWPFxn
	 2h5cdFXwnMtDXeX400R/HcUCK6xDtgc/ebGFGTeluIoiu0Nn6Xwz/SWbvde7+7oD6J
	 J1i2LbebFA/6g==
Message-ID: <sashiko-outbox-293125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] arm64: dts: imx952-var-dart: Add support for
 Variscite Sonata board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <2b583d7a195f94430a307618d96e2b0387727724.1798555375.git.stefano.r@variscite.com>
References: <cover.1798555375.git.stefano.r@variscite.com>
 <2b583d7a195f94430a307618d96e2b0387727724.1798555375.git.stefano.r@variscite.com>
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
Date: Wed, 30 Dec 2026 17:04:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] arm64: dts: imx952-var-dart-m7.dtsi duplicates M7 dtsi with
  non-generic names
- [Low] arm64: dts: imx952-var-dart-sonata: deprecated LED label and
  unused header
- [Low] arm64: dts: imx952-var-dart-sonata: wrong IRQ_TYPE_LEVEL_HIGH
  for ptn5150
- [Low] arm64: dts: imx952-var-dart-sonata: deprecated ti,* properties
  on ads7846
--

commit 0769a36894e26ad0d59e1704e7b515d1630ba38f
Author: Stefano Radaelli <stefano.r@variscite.com>

arm64: dts: imx952-var-dart: Add support for Variscite Sonata board

This commit adds device tree support for the Variscite Sonata carrier
board with the DART-MX952 system on module, along with a Cortex-M7
variant that configures remoteproc and reserves M7 peripherals.

Link: https://variscite.com/carrier-boards/sonata-board/

[ ... ]

> diff --git a/arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi b/arch=
/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
> new file mode 100644
> index 0000000000000..7353d388d8943
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
> @@ -0,0 +1,68 @@

[ ... ]

> +		m7_reserved: memory@80000000 {
> +			no-map;
> +			reg =3D <0 0x80000000 0 0x1000000>;
> +		};
> +
> +		vdev0vring0: vdev0vring0@88000000 {
> +			reg =3D <0 0x88000000 0 0x8000>;
> +			no-map;
> +		};
> +
> +		vdev0vring1: vdev0vring1@88008000 {
> +			reg =3D <0 0x88008000 0 0x8000>;
> +			no-map;
> +		};
> +
> +		vdev1vring0: vdev1vring0@88010000 {
> +			reg =3D <0 0x88010000 0 0x8000>;
> +			no-map;
> +		};
> +
> +		vdev1vring1: vdev1vring1@88018000 {
> +			reg =3D <0 0x88018000 0 0x8000>;
> +			no-map;
> +		};
> +
> +		vdev0buffer: vdev0buffer@88020000 {
> +			compatible =3D "shared-dma-pool";
> +			reg =3D <0 0x88020000 0 0x100000>;
> +			no-map;
> +		};
> +
> +		rsc_table: rsc-table@88220000 {
> +			reg =3D <0 0x88220000 0 0x1000>;
> +			no-map;
> +		};

[Severity: Low]
Can this reuse arch/arm64/boot/dts/freescale/imx95-var-common-m7.dtsi
instead of duplicating it?

imx95-var-common-m7.dtsi already defines the same reserved-memory layout,
remoteproc-cm7 node, and mu7 enablement, and it uses generic memory@<addr>
node names instead of vdev0vring0@88000000 and friends.  imx_rproc reads
memory-region-names when present, so the non-generic node names are not
needed.

Also, unlike imx95-var-dart-sonata-m7 and earlier Variscite Sonata
coprocessor variants in Makefile, this adds a standalone
imx952-var-dart-sonata-m7.dtb without a .dtbo overlay target.

[ ... ]

> diff --git a/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts b/a=
rch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
> new file mode 100644
> index 0000000000000..5e6d5676c4ae6
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
> @@ -0,0 +1,467 @@

[ ... ]

> +#include <dt-bindings/leds/common.h>

[ ... ]

> +		led-heartbeat {
> +			label =3D "Heartbeat";
> +			gpios =3D <&gpio3 27 GPIO_ACTIVE_HIGH>;
> +			linux,default-trigger =3D "heartbeat";
> +		};

[Severity: Low]
Should led-heartbeat use function =3D LED_FUNCTION_HEARTBEAT (and color)
instead of the deprecated label property?

dt-bindings/leds/common.h is already included above, though none of its
macros are currently used in this file.

[ ... ]

> +	typec@3d {
> +		compatible =3D "nxp,ptn5150";
> +		reg =3D <0x3d>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&pinctrl_ptn5150>;
> +		interrupt-parent =3D <&gpio5>;
> +		interrupts =3D <14 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Low]
Should this interrupt use IRQ_TYPE_EDGE_FALLING instead of
IRQ_TYPE_LEVEL_HIGH?

The PTN5150 INTB pin is active-low, and ptn5150_i2c_probe() requests it
with IRQF_TRIGGER_FALLING | IRQF_ONESHOT.  That driver flag currently
overrides the DT trigger type in __setup_irq(), masking the mismatch on
Linux, but the devicetree still misdescribes the hardware polarity.

[ ... ]

> +	ads7846: touchscreen@0 {
> +		compatible =3D "ti,ads7846";

[ ... ]

> +		ti,x-min =3D /bits/ 16 <125>;
> +		ti,x-max =3D /bits/ 16 <4008>;
> +		ti,y-min =3D /bits/ 16 <282>;
> +		ti,y-max =3D /bits/ 16 <3864>;
> +		ti,x-plate-ohms =3D /bits/ 16 <180>;
> +		ti,pressure-max =3D /bits/ 16 <255>;
> +		ti,debounce-max =3D /bits/ 16 <10>;

[Severity: Low]
Can this new board DTS use the standard touchscreen-* properties instead
of the deprecated ti,* ones?

ti,ads7843.yaml marks ti,x-min, ti,x-max, ti,y-min, ti,y-max,
ti,pressure-max, and ti,debounce-max as deprecated, and ads7846 already
parses touchscreen-min-x, touchscreen-size-x, touchscreen-min-y,
touchscreen-size-y, touchscreen-max-pressure, and
touchscreen-average-samples (with size-x and size-y set to max + 1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555375.gi=
t.stefano.r@variscite.com?part=3D3
