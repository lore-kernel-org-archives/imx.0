Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652886;
	b=jd9IvmVecV1WhguZCVagcXDUQblnZxJKBYPWE4QsA9c/raNzid8ayMo8qADIzwlFwRP3
	 RuG0+PTaa4vQEEI1lntN+qsGLvM0Y3h+4lRaW8LHr6WDnWY4yusr9KvmG0VM2tD2Lwwz3
	 /Ro23jJRhhKhFZke8sFnGA3nm2p13vTl5cMzYDuWp8zAw38b29YgPV9dUJ4kuXUYIluvn
	 J+CJKqibRqLU7cSpAm87Nll12oHlu3l/ZSqwrz+HWtPpHU5TQa1hFGECN/q29iAfXUc3B
	 +fHG92Z5lhLOc/zYKDssq18Piv5CuHl8vX1iKy9cfSJWyPTyNv/hZW9wKFycYvfwqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
	b=tFXVEUNsscrtRBWL479WiMkdESgeh7zCczmrkK3vTcbE6FmVog/SWIilW6suK+JWsPay
	 uKVN+4uMTfj4XKCKQx6mhHBPQ7oEasATBkE/CHF5OlytxurJmvvUAKMDUjXrIKsHj5uaF
	 ogFGbGs0knPhT1NVNSm7A9j2bURJ1zaTEzcVoEVYR4kFkd7XAKaUWGVvimxxnIs/k8X5l
	 AqKGAplQYGRKqiWtq1ixzsd7TJKixGFcUTkRlFqN8b/iARjbD60ixeLADzGJMkO8NyNrn
	 CyY4J40/DfCF1QZN2F5a0c7qkJr/EVLAfkwrimHSLSMGmsxyT3XnmM5gpLdm9FnEf+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KVdwNKR/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD0C606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 14:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdwNKR/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so23049335e9.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 06:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652884; x=1797257684; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
        b=KVdwNKR/80JYkD1PqnfyTDLo93sNBL4OSDsBxizER8b2on0ZUOOKDb72BgH+xosthi
         l3XhCmoBZ2GXqD1b1o1hE/iS9AiwK8AY+zFtP/2NeIEezJo/G4uewh72SG1Oty+xQRbn
         LW8vTB8+C7L60U5s4GbaXtoXIiOZzKTmGg2EFCcAcmfBwd1Idpp2XlUI9c4/z0ufrHer
         sszvVUvOLw7s02fzsjaOdoVBlyAZwJcUQjBOV+IJZxn2z6U7IguIkIJjT1+1FENF7Dol
         Uue1PtwZbaM+hDNmhMwP1n67agXiDKICUD/9Ie31fynUh8c32rwXG4YlCovPmawLlO7Y
         0SvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652884; x=1797257684;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
        b=XdbrklwsbWy4VehVHgrBiqaghXa+XHrxpo9mUnKwqZY2fR1i+4DGI/JbqMMtBMXIt6
         qTRice00vHp+hHbr6HCPP08Z+HGs3HuTCS+AM2FtdcMCSY+ztN+GcNFfQ8LWbo3r3kcM
         PQqBEu9Fe5W2Wlg/1OaNO9tqnjY5Zm4CiV72H51YYYRR+hrh7MNzT9rb91OzKtqCpvDJ
         MdUeaVqIVCFYCZuGS+BhTM9LTnSmjTsdWcPqQnlbpjtQ/wfXg8YttyG8PLkXTLCcHdsT
         kCTmpeclIfN+d3YuoHj+7HRsNl7FITJtWFb2tQhauHlc3T1ZoL7OkOfRADYmS07IslLh
         IfFQ==
X-Gm-Message-State: APuU4Z95VcOqA3JTDn16eRi8wKjT4i8bHdC2Sw76Rgx7RYksH5JdzQeh
	3Ts7RbogacbZgTmTMfecUZggzZcdObqVGgCTbwlQXaLNHVACMGcUSFsIQ0KRPKD1
X-Gm-Gg: AZFdTZdQ6Ph/3/HbDvM29iK9x+yUKNOpJ4e+R0hL7LVH/851qE+ZiLRRVMy65Xg8fef
	1AbQBaG12L5LoDEoqp0nDIYpHJ5Leh3jAMB8g9QOaPyBdVcQ5IybfuIBR4PZMeO7mQixU30U5Jm
	WMyY8VxUfLSp+sBbgClm4/wOvDPKKh871oT32cL/GE7QPEMUrlqBPNtUjb/qdsf26uOK0jkdidO
	Rjz7Avg/XGKRktc3TQAntlHia/7IwSQf6ROZjhJyUvX2lRMjg6FO0AmuaWYtOzdOOiShvr62rQ/
	rud8X1ct6p1VB4SMIrSf6Ohbqf88IKEEo5sWgLS1Vknw3dkyP9+NwnEgjhhr/fjwNx94n4ztRTH
	tpgSXRv/pDchLgbl+g7VX4kOoV75ROCBpxnICTDBOJAKaTGeAb0OTp2tVi1HCeyuvCG4xZO2FwS
	0SRzFXwZrjz33zGng6gBbbLdNNOeUY6N1jAdHnbjSWg+uFSLHM1pzh5vXd4U8HzRGnbCbg9RI+o
	ti/HehJvLtJKzq/RnYhrSUg+wCCpnR9TzEmQJiwbewtlucAGCInQKtjgHIi93mzyLaHu04rBRIq
	7OqdJeJLKHTu+t117e/VLm2UsIZzlTSusgAD4RoQCq1QTXpwmwe58y8QGhUe0KIAALaUllJko9P
	4HBVwRfElIrW/R9mnT9Q87EHAo8q/2LdGW//7YlsknOyFy1LY
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr224888115e9.7.1796652884093;
        Mon, 07 Dec 2026 06:14:44 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm19537689f8f.4.2026.12.07.06.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:14:43 -0800 (PST)
Date: Mon, 7 Dec 2026 15:14:42 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: dts: imx8mp-verdin: Add Toradex Capacitive
 Touch Display 10.1" DSI
Message-ID: <mqsxp5k324qrb2tto2hj2ztupnmp3rbvij3rvdtfbrzm7b66s6@hy7cmbke3any>
References: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
 <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-2-2b083c472ba6@toradex.com>
 <sashiko-outbox-254011@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-254011@kernel.org>

On Mon, Dec 07, 2026 at 12:24:47PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: imx8mp-verdin: missing CTRL_SLEEP_MOCI# supply in
>   DSI overlay
> --
> 
> commit f078f92e289e33d6a7daccdf76bdf7aea8efb69a
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI
> 
> This commit adds a device tree overlay for the Toradex 10.1" Capacitive
> Touch Display on the Verdin DSI_1 interface and combines it with the
> Dahlia carrier board device trees for WiFi and non-WiFi SoM variants.
> 
> Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-dsi
> Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
> > new file mode 100644
> > index 0000000000000..93eac76a06a79
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
> 
> [ ... ]
> 
> > +&i2c2 {
> > +	#address-cells = <1>;
> > +	#size-cells = <0>;
> > +
> > +	status = "okay";
> > +
> > +	bridge@2c {
> > +		compatible = "ti,sn65dsi83";
> > +		reg = <0x2c>;
> > +		pinctrl-names = "default";
> > +		pinctrl-0 = <&pinctrl_gpio_10_dsi>;
> > +		/* Verdin GPIO_10_DSI (SODIMM 21) */
> > +		enable-gpios = <&gpio4 28 GPIO_ACTIVE_HIGH>;
> > +		vcc-supply = <&reg_1p8v>;
> 
> [Severity: Medium]
> Can switched carrier power be cut to the display on Dahlia because no
> node in this overlay holds a regulator on gpio4 29 (CTRL_SLEEP_MOCI#)?
> 
> bridge@2c uses reg_1p8v, backlight_pwm3 uses reg_3p3v, and
> panel-lvds-bridge has no power-supply.  Neither reg_1p8v nor reg_3p3v
> controls gpio4 29, and imx8mp-verdin-dahlia.dtsi disables
> reg_force_sleep_moci, leaving only reg_pcie and reg_usb_hub on that GPIO.
> 
> Without a PCIe card, imx_pcie_host_exit() disables reg_pcie.  If
> onboard_usb_dev is not loaded before regulator_late_cleanup() disables
> reg_usb_hub, gpio4 29's enable count drops to zero and CTRL_SLEEP_MOCI#
> goes low, cutting power to the bridge, panel, backlight, and touchscreen.
> 
> Defining a DSI_1_PWR_EN regulator-fixed node on gpio4 29 and wiring
> bridge@2c vcc-supply (and panel-lvds-bridge power-supply) to it, matching
> imx8mp-verdin-dsi-to-hdmi.dtso, keeps the rail enabled on Dahlia.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com?part=2

Unlike the DSI to HDMI adapter, the Verdin DSI Display Adapter used with
this display does not connect DSI_1_PWR_EN, and its power rails are not
switched by it. There is thus no need to define a regulator for it.

Ernest
