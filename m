Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070452;
	b=eA8evbgLQGqipL2C0lUQdMuPJ8/AhsFRwUlQyyYg6inUsNbx+TgLbzAZkIDpYESwpmkA
	 fAlpkiotb8pgdfkTOzBfwmo2sYr7N7HbDDzzHSjoH6bTq3v8PhyLaKHUVRqPC3hkTfWQw
	 oUXrVYgaZhBZyBNw5CGgOvlhF/ALArmpaE3SP5jcW7A1TJr0jyGCdbdTR3CzBKHjekJYZ
	 GQWGGbKDWoKLPjdatJ8E1k/x2TxAWWjjXsrzzIzmD6vdeQJ/B0u0scwf7kbwazWtraUXY
	 VojB2oW99FivDI2s5Ht0VL6nRpnMbLRc3ecGpZazWvBQ6BVOm7t/muNOkkptSJVIcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070452;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EdYFzlxvxopsNqfF+VOX8ZVNPc/WzMtjRjw1sdPsa5c=;
	b=2SBgOipUgH1rw4LicpkZnFpHmgIRdQqL3zqfq6NQPgPpJxX+RdQHrtxV8pSAKb2isudB
	 vHIhpuCQLYWKgIELLUTqk2epVFK0zhpkSbor1dJdkxeMHvIjgV0hSZx5kgyxVMRsYzIhx
	 ciqmxnk840s3lWK+NHbJ+lbMDTI574OkpPIoeQgXLXFbVkDcSdE74bQ8wK8UgPsOyLvSa
	 4GzBCGL2lg7YBKyGZPJZdxNxujmCoJkiAk+9dMjog/E6Gskp7TtLmic+PyumvO8lfU+sU
	 yR5vloUi5JSbRk9HRd5+0o+s6v3iJKVOySFkN+hrIFyuCLmWZwh37eIVQdm2S6v/fXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=KLiwCJqP;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9058D606A31A;
	Mon, 30 Nov 2026 20:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9058D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=KLiwCJqP
Received: from mail.andi.de1.cc ([178.238.236.174])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xY7yD-000000044GD-1vUD;
	Mon, 30 Nov 2026 21:27:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=EdYFzlxvxopsNqfF+VOX8ZVNPc/WzMtjRjw1sdPsa5c=; t=1796070449; x=1797280049; 
	b=KLiwCJqPyBc+TUAaHo0fHAO3NAeCEXauNCqEpuv52/y8cDq7WIyHQAFlPWAfTVrDgLSgTjeNK38
	uYVk6mBVLAavb0F9yk0gXHl2w5hEfbYu8whnQ8AvmGMjqfZ/Yb9/gdmXpwcNvtCi2sYcuzuzEYi3D
	WDRXFCzwrxqIaPj20k20WJrw2/ukDpkWm5yS3Ol5/+yey+eyOlyu6s7ufPFR7iPyPOmrln8HRmmN1
	dJIP9X7y+qNWexnfaB7S4PKWS1poluxviiGL149L3ASN02a3Nr8rpWLyY95xuE4qli0U8apyGjEw4
	xkw4kJjLRv5HeVtVLel+gMhbLDkyeNdwa1Ew==;
Date: Mon, 30 Nov 2026 21:25:09 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
Message-ID: <20261130212509.137eb5d8@kemnade.info>
In-Reply-To: <sashiko-outbox-241910@kernel.org>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
	<20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
	<sashiko-outbox-241910@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 19:32:08 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ARM: dts: imx: missing IOMUXC pinmux for Kobo Clara 2E
>   backlight GPIOs
> --
> 
> commit ebce1ef7c96a74606867ed907a6a2fdadf34c40a
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: dts: imx: Add backlight for Kobo Clara 2e
> 
> This commit adds the fixed power regulator and the two aw99703 backlight
> nodes for the Kobo Clara 2e device tree.
> 
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> > index 6f2deb366e029..6b60c94e21579 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> > @@ -53,6 +53,14 @@ memory@80000000 {
> >  		reg = <0x80000000 0x20000000>;
> >  	};
> >  
> > +	reg_bl: regulator-backlight {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "bl_power";
> > +		gpio = <&gpio5 13 GPIO_ACTIVE_HIGH>;
> > +		startup-delay-us = <20000>;
> > +		enable-active-high;
> > +	};
> > +
> >  	reg_wifi: regulator-wifi {
> >  		compatible = "regulator-fixed";
> >  		regulator-name = "SD3_SPWR";
> > @@ -80,7 +88,18 @@ &i2c1 {
> >  	clock-frequency = <100000>;
> >  	status = "okay";
> >  
> > -	/* backlight aw99703 at 0x36 */
> > +	backlight@36 {
> > +		compatible = "awinic,aw99703";
> > +		reg = <0x36>;
> > +		vin-supply = <&reg_bl>;
> > +		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
> > +		label = "cold";
> > +
> > +		awinic,ovp-microvolt = <24000000>;
> > +		awinic,ocp-microamp = <900000>;
> > +		awinic,channel-mask = <1>;
> > +		awinic,inductor-nanohenry = <10000>;
> > +	};
> >  };
> >  
> >  &i2c2 {
> > @@ -90,7 +109,18 @@ &i2c2 {
> >  	clock-frequency = <100000>;
> >  	status = "okay";
> >  
> > -	/* backlight aw99703 at 0x36 */
> > +	backlight@36 {
> > +		compatible = "awinic,aw99703";
> > +		reg = <0x36>;
> > +		vin-supply = <&reg_bl>;
> > +		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
> > +		label = "warm";  
> 
> [Severity: Medium]
> Are pinctrl configurations missing for the backlight GPIOs in reg_bl
> (gpio5 13, MX6SLL_PAD_SD1_DATA2__GPIO5_IO13) and the backlight@36 nodes
> (gpio2 10, MX6SLL_PAD_EPDC_PWR_CTRL3__GPIO2_IO10)?
> 
> On i.MX6SLL, imx_pmx_ops does not implement .gpio_request_enable, so
> requesting a GPIO does not switch the IOMUXC pad mux mode to GPIO.  Both
> pads reset to ALT0 rather than ALT5 GPIO mode, leaving the backlight
> power and enable pins unmuxed unless configured by the bootloader.
> 
According to page 1101 of IMX6SLL TRM 
IOMUXC_SW_MUX_CTL_PAD_EPDC_PWR_CTRL3 resets to ALT5 = GPIO
Same for
IOMUXC_SW_MUX_CTL_PAD_SD1_DATA2 according to page 1160.

If I would add muxes directly at the backlights, they would conflict,
adding them to i2c parents would also conflict because they
are at different i2c controllers. So I would have to specify them
far away, e.g. at the iomuxc node itself.

Regards,
Andreas
