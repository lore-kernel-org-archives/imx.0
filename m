Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806749;
	b=LI1Fb/Cys7iiWfE6ufkKQ0E6dztFYX8fq1cqc5AbwrgNrSh/WNc9pKlH1grfMEfiP6jT
	 8jj2vmoIhStRnmu/tOwaDp++M/IN1+ntPcRpaTHWi2ZjNd8t62yoTN2YLZrwLP6HZAEqe
	 B4JIWxYo2+rvqLhblPTU0xvNIXF2CHEi2d6x/FtMbJ+98pO7WuLdzPJbsH741c47EqlKh
	 xIBluBcCkddxzNYAcijzdyd3WPLBGL1vRxWkHDymTSftIwGkJIdV/lKXp+JWvsEcT98fd
	 /iMueWF9BP9Ss6miEst2BmSoOtV10/owH8Dt0Hs0CUEV+DdWCMKg43ho8Xb2zjlzaIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806749;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=n9IyQOqeCp1yNIa9RKA0FIGYddEgu0+vEfb8tm8zM/M=;
	b=gfsyf1EwEObkA/svR0ZOPORIaMcsRjh9yT3fVFbSpMVGBr/Q1K54Z+ZIFC7s5bvF5+R4
	 zk/Xntu8dIUrIUpIqpfHi4vo89ct5QE+KmMKO6epPJRcX2Y/FUDGB2NtGx/CMcvgFtixp
	 rCmgggw4lWKmcEqTP34G9t1X3SUr+uG0qKag0zNGQ+LTwE8H6A+a/93mIHpaF7aIrmXou
	 OVsGoP7UTL/OLlMVrzMmiPVZDbSssH1cwqpo7byiubx+zJ5rXAO5c4FAJJHVrqwvdbPWs
	 e/uVv5kLAelx9oA7z2oXmhSxQOvi8PKw/BHsaeN+Z0dBAsnzgrwpZsCttQjQlGVCvUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QVL7j0FS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2B8606A336;
	Wed,  9 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QVL7j0FS
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:ef1a:41a8:a6d8:b6b1])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2306D20003B;
	Wed, 09 Dec 2026 09:59:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796806746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=n9IyQOqeCp1yNIa9RKA0FIGYddEgu0+vEfb8tm8zM/M=;
	b=QVL7j0FS1JSHplgpksZS+0KOy+M57IQLCyoVF/2Nwt3hEmWCC3mzKHQHCz2YP0bDVoo50F
	Lo7QK81wplal8vnjvkxzs/Nc9I8EmIjofFTwmOJ4Iwcrs4JPbr3kqD2F6ruLqAgIZ5b1Mq
	V4/dSOtBUYnIycED7jVXKKQVBD6qK1Vo61OAbgEnqC+SF8PK2TjXSxPo4N7EOOuk/Z+1HS
	UBZ1SCHPUn1u6bfJTWQ8M1CYkHBisDDxl3v3c3d2MZW4Cg9ySCHEeJJYu67lZmTQBogbvE
	f08hdMnRWZaqIZjsYzx0hDA0TYR5HkHcNin3ZAjBvcTbSzl8GEV27Ts4ddmYMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796806746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=n9IyQOqeCp1yNIa9RKA0FIGYddEgu0+vEfb8tm8zM/M=;
	b=KJI9FTL6exyzjFiVGL4kJoSqa23B5/AnuEsUadU6gBa4py/TNdlqz0miJGykG4VBsLSCzo
	5uNgHgMGnF+AuNf0SSCUX7ZMMGAkntjZ/YlM5G3RfgcSgkA+mAsmJgPB1zEqRZyc4Zbgr8
	AcefJb3QpZrVnQbqanbR4QUrzMh7JfwC/qOybEttmhAMo123ohL6srXMpoMoCgEc01305Q
	JHT+BcK5KWSYp20KoZwOLyuKm+HurxoSD24bL842l1felr6IiKPvuLPJ15QNmQ21qJKhza
	ETBK/lhwg/62dkZg2HrRwTWKnrXcUFP2aQ4wf41P1x/+62ndAMqn1Yw2oTo5YQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796806746; a=rsa-sha256;
	cv=none;
	b=fBH4XI19hghR0/OP9S3uIDt782ksYql82GYs0kvWAEzR506c2IhOIUMPR59O20QrA6ujjY
	2hkABq8bHE9aAKpCEArc7dJlKNQkfTJ85l5NjGI/qYG+zMou0vb72K1PEYg8/g+YqUOdGY
	IPMPvxicWSGbXCSIYctOkXtfguTg/shGgnFAWIggl9f0FXH0hV3xofP2QCQn2pABigQPvg
	jpbuvAsEJQWQcI5aiK+37BO90sIr+V3WX0qUXffc4R3L+q7hMqOzdUxYsF0bgWGexdLYrM
	eSwlpV70BbeRdP8kxMzV5GdLBv36H8CCOOBomZrrqTHWBxLbl97MHExQ91+2MA==
From: Freimut Diener <f.diener@pengutronix.de>
To: Frank Li <Frank.li@oss.nxp.com>, sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: freescale: imx93-11x11-frdm-common:
 Describe PCAL6524 supply
In-Reply-To: <87jym2mtzm.fsf@theta.mail-host-address-is-not-set>
References: <20261123-imx93-frdm-fixes-v2-0-dd97c7fca4b1@pengutronix.de>
 <20261123-imx93-frdm-fixes-v2-2-dd97c7fca4b1@pengutronix.de>
 <sashiko-outbox-229145@kernel.org> <awRmrCk8tOd_F8MG@SMW015318>
 <87jym2mtzm.fsf@theta.mail-host-address-is-not-set>
Date: Wed, 09 Dec 2026 09:59:00 +0100
Message-ID: <87a4meq17v.fsf@theta.mail-host-address-is-not-set>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Freimut Diener <f.diener@pengutronix.de> writes:

> Frank Li <Frank.li@oss.nxp.com> writes:
>
>>> arm64: dts: freescale: imx93-11x11-frdm-common: Describe PCAL6524 supply
>>>
>>> This commit adds a fixed 3.3 V regulator node as a proxy for PMIC BUCK4
>>> and wires it to the PCAL6524 GPIO expander's vcc-supply to avoid a circular
>>> probe dependency between the PMIC and its interrupt parent.
>>>
>>> > diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
>>> > index b3dfe516b1d55..e81b2342c50dc 100644
>>> > --- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
>>> > +++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
>>> > @@ -49,6 +49,19 @@ button-k3 {
>>> >  		};
>>> >  	};
>>> >
>>> > +	/*
>>> > +	 * PCAL6524 is powered by PMIC BUCK4, but the PMIC uses PCAL6524
>>> > +	 * as its interrupt controller. Model the supply with a fixed
>>> > +	 * regulator to avoid a circular device dependency.
>>> > +	 */
>>> > +	reg_pcal6524_vcc: regulator-pcal6524-vcc {
>>> > +		compatible = "regulator-fixed";
>>> > +		regulator-name = "VDD_3V3_PCAL6524";
>>> > +		regulator-min-microvolt = <3300000>;
>>> > +		regulator-max-microvolt = <3300000>;
>>> > +		regulator-always-on;
>>> > +	};
>>> > +
>>> >  	reg_usdhc2_vmmc: regulator-usdhc2 {
>>> >  		compatible = "regulator-fixed";
>>> >  		off-on-delay-us = <12000>;
>>> > @@ -207,8 +220,7 @@ pcal6524: gpio@22 {
>>> >  		gpio-controller;
>>> >  		pinctrl-0 = <&pinctrl_pcal6524>;
>>> >  		pinctrl-names = "default";
>>> > -		/* does not boot with supplier set, because it is the bucks interrupt parent */
>>> > -		/* vcc-supply = <&buck4>; */
>>> > +		vcc-supply = <&reg_pcal6524_vcc>;
>>> >  	};
>>>
>>> [Severity: Medium]
>>> Should reg_pcal6524_vcc be added to the Devicetree when no separate
>>> fixed regulator exists on the board?
>>>
>>> Devicetree describes the physical hardware topology rather than encoding
>>> workarounds for Linux driver probe ordering or dummy-regulator log
>>> messages.  Modeling BUCK4 as a standalone always-on regulator-fixed node
>>> misrepresents the board's power tree in the DT ABI and instantiates a
>>> redundant platform device duplicating the regulator core's dummy
>>> regulator.
>>>
>>> In Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml, vcc-supply
>>> is optional, and other i.MX91/i.MX93 boards with the same PCA9451A and
>>> PCAL6524 topology (such as imx93-11x11-evk-common.dtsi and
>>> imx91-11x11-frdm.dts) omit vcc-supply on pcal6524 until the cyclic
>>> dependency between PMIC IRQ resolution and expander supply lookup is
>>> handled in the kernel drivers.
>>
>> Look like you just need remove vcc-supply property.
>
> This would mean dropping the entire patch and keeping the warning about
> the dummy regulator:
>
>     pca953x 1-0022: supply vcc not found, using dummy regulator
>
> Is that preferable?

I dropped the patch now for v3, leaving the warning to stay.

Would you prefer another approach to handling that issue, or do you
think a harmless warning is irrelevant enough to just persist?

Best,
Freimut
