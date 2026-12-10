Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921947;
	b=eF5IV+NS6vwhlPHd4wmAP8mGQrKv/nj8KFwoUHUvrJZFu7UEZTLHszJDdLijbrPROv56
	 tMGV6Ow/16La6tpB74pGIu99E2+mW5s0zBlyqJdHtPSqnfJghTTs0lcBkwdKTlHDuxx5s
	 R+iCnTbsdWPV9IpkMk14Wk5IBHwxguTqT+xVA/H+QEmYsvLM6MtYzDqEkAMCB69t0qzCf
	 Zcg9NM8N/SAJKpYe6lREDNjxDTEt/At6TszG3e/pcBMUp8VcYqiZMb0sv0ReheTewoCOi
	 Vg8H8YG+n2tWAbC+mL4O9yTp0gEVnfuZyxlapvqHqV0rvzfBC9ZCayNQ2SqKPKctIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
	b=EO1j3Lz1GERMatNlKVKW2GQ/Qy5HaiwQXbObyXL69LNtA1ZI0vPoNUO/AZIZSPuBJ/Yl
	 hY0EPgYsTgMnTYajsIcCDAEmyTbpEZkvRL4730iC/s/dncQkLuS6Syd6HW6Fz/TXshYhS
	 bky9fSEVo7ty74m3zx5z7/0ABruHzr45FgPrN5+IxK/pvpnqRzk78JJ7VPDJ1MBOF5C34
	 sEZ8RURuATFEYAyK5d2IeBelSf1AFcF6HaUGpg5D+NO9KydNNo1lwHIfcSSxmO2DQsR2h
	 TBgE0/4tunGYzNhNmm57ZbFQNQ2+cWFA69RuQSnxuVIKYlWcE6oAtpbETmM20mkmSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOkILcHE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DEC606A680
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 16:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DEC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOkILcHE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so799700f8f.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921945; x=1797526745; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
        b=uOkILcHEh9A5qJF9eh8ScOFCdY9hed0UzmQKAPZqLCMMuwdmfEzpg6ZJVK6lgzfeUk
         oorHONTI7jopzjuZzEd0yd7XZHYToqBxawa4tT5bRWaolicjJRfZPFX5+VHzuxo3KV43
         1SddKK6hak+roYErY+dKkCyT5XA+FHPKcgH5u+JnbIDdPXzVdXegb8Qtm5CVrT3INomG
         CmfixZPQ4ZBLExnUnSfzV2flMNuH/2KdfGngfyxg8J/uDtvn/wb3PwUWNlq6vC1vSAmy
         7+OiwHG8+rv6O7MXNF1s1zytsXfcvy9noH5dYdAzCwR8BuGVsOSi+5bRvQhaZ27RxEj8
         pGCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921945; x=1797526745;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
        b=mDmqcpX+jSSpVbT/vN9LS4V0c5nGQQoGjzPtBfJ/uOnTabYBFSNUcSPx42Y3hEdzqV
         AMhYJCdYAxuhy80ttnEnKTsjEDdjyxugfsVvOvqAxSgN7TviWh7zJ2DmjWeM2oDV0ElF
         W/blVU42w5DXIt5e9u87Y8XZcnLVGNz0gFhideTxdGSxMLA780fqoyT+DISh/90qx66c
         mDgZ5iPBUNjevU2g3mJITR6YQMpzj74bNI2U1RRziP42ZSyjTVM3+UsRuneDo+JBODNL
         5EKx3OmNlVsbVmM269FirdzPngiZMBneS/tlbGcgvxPnIMTxnZNqlRKVjhFxPQenVyi+
         EWvg==
X-Forwarded-Encrypted: i=1; AL+hErHf3e4MURHfLaW3gbmSSNM+dnK3PMabcrCPNMKZMZ4HzUULRp+o6X5f+SUtUehLZN5D0sg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEddyaNXEANI71f9Yxbo7faoH/dD9fvFZuGdTPsqQVW0BY5TKq8
	iMizcx7aDQwbb4KSVVOWK1CcyO5i0GFGpChe4KuCs/AndonwU79jSTlB
X-Gm-Gg: AZFdTZdZxUAfxOHDRm1Rk4mz9+P1/BqAMVBs4y1OnQCmBsN9FeZ00vJ6Zek+ac51rOk
	qN3hgW2JWVJ0LGa+Ojn7itKfaLkia7WlvTDpLzXWRFFolgNT8C5NYM71YatLFDjnn9Va+Oo5Ved
	QnPyYXKrLJAcnppQwwOgnqJYHerV7d/LALmFJ1+/f3dgqX6TLJm1QqYXNSksG0DpHLosoPvrpZL
	4dMSXLm+VEX47m1OvwnVqJe+TndzEh6ATIylJ7I5IHP08Vsf/IwWAgg31xwPNCFwiRIXZysfrBC
	sRZqpvJlaTilZ5spR04zuq6uwR6kD9Vh8Uqx1qGJuRjKnyuS1VG9Ea/MTQS1lDrOCX+Nn5H4azR
	RyP8P1x6+VuAOWFZdXrQRcEp1e/rX9GVXeOKGFMXNmeZER0s9/0sr7+hHgo/9erCesJHIup/Cow
	8BNLXj3jzD5zu4G2ELjihti+5kZEtCGTXGuMFbcLkrvRjjCpnwByZmWyF7eoerFvkK+hIMb4D3V
	p/oYNkx3LYc7Gbip4xQJg6HCqMp1jlAyFv62P2X+xl7IixPaIIL62qPzfaXOStmXSNbnUk/qgtJ
	hbyGnZIeIOcBxwdw5tsC2v4hcy72eA+2vhTALvf1EFM7//4Or40JT8A1kOD+07VYApep3KQ6U5o
	1btmQX66Iw/GwYRTBZa3qVviiTqj2
X-Received: by 2002:a05:6000:993:b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4e04737d7f0mr11191037f8f.15.1796921944987;
        Thu, 10 Dec 2026 08:59:04 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b21aeeabsm2548938f8f.33.2026.12.10.08.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:59:04 -0800 (PST)
Date: Thu, 10 Dec 2026 17:59:03 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: imx8m{m,p}-verdin: Add shared OV5640
 overlays
Message-ID: <crk5xrzrhez4hsbq7rig342drke5cwlf7iqewpk5tf5oak3li7@3m7hbsooglh5>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-3-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261573@kernel.org>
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
In-Reply-To: <sashiko-outbox-261573@kernel.org>

On Thu, Dec 10, 2026 at 04:15:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: imx8m-verdin: fw_devlink blocks probe on
>   camera-connector-0
> - [Low] arm64: dts: imx8m-verdin: non-generic fixed-clock node name
>   ov5640-xclk
> --
> 
> commit 7a611fbbd12af6b9678230a75b02b8213e8ac5f6
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
> 
> This commit adds shared Verdin iMX8M Mini and iMX8M Plus devicetree
> overlays for the 27 MHz and 24 MHz Toradex OV5640 CSI camera modules,
> using the CSI_1 connector nexus and media labels, and wires them into
> the freescale Makefile.
> 
> Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
> Link: https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
> 
> [ ... ]
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> > new file mode 100644
> > index 0000000000000..1234245f96aa4
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> > @@ -0,0 +1,71 @@
> 
> [ ... ]
> 
> > +&{/} {
> > +	clk_ov5640_osc: ov5640-xclk {
> > +		compatible = "fixed-clock";
> > +		#clock-cells = <0>;
> > +	};
> 
> [Severity: Low]
> Should this fixed-clock node use a generic name such as clock-camera
> instead of ov5640-xclk?
> 
> Documentation/devicetree/bindings/clock/fixed-clock.yaml expects
> fixed-clock node names to match ^clock-([0-9]+|[a-z0-9-]+)$ and marks
> other names as deprecated.  Using clock-camera also aligns with generic
> devicetree node naming and regulator-camera right below.
> 

Clearly need to improve my local setup to catch this.. I can fix this
naming in a v5. My classical dtbs_check missed it but it is indeed
deprecated.

> > +
> > +	reg_ov5640: regulator-camera {
> > +		compatible = "regulator-fixed";
> > +		/* CAM_1_CON_PWRCTRL, pin 24 */
> > +		gpios = <&verdin_csi_1_connector 3 GPIO_ACTIVE_HIGH>;
> > +		enable-active-high;
> > +		regulator-name = "V_CSI";
> > +		startup-delay-us = <5000>;
> > +	};
> > +};
> 
> [ ... ]
> 
> > +	camera@3c {
> > +		compatible = "ovti,ov5640";
> > +		reg = <0x3c>;
> 
> [ ... ]
> 
> > +		/* CAM_1_CON_PWRDWN, pin 22 */
> > +		powerdown-gpios = <&verdin_csi_1_connector 1 GPIO_ACTIVE_HIGH>;
> > +		/* CAM_1_CON_RST, pin 11 */
> > +		reset-gpios = <&verdin_csi_1_connector 0 GPIO_ACTIVE_LOW>;
> 
> [Severity: High]
> Will referencing verdin_csi_1_connector in these GPIO properties cause
> fw_devlink to defer or block probing of reg_ov5640 and camera@3c?
> 
> camera-connector-0 has compatible = "toradex,camera-connector" and is not
> in of_skipped_node_table, so of_platform_bus_create() instantiates a
> platform device for it that never binds to a driver.
> 
> Unlike gpiolib, fw_devlink does not traverse gpio-map: parse_gpio_compat()
> and parse_gpios() -> parse_suffix_prop_cells() in drivers/of/property.c
> call of_parse_phandle_with_args() instead of
> of_parse_phandle_with_args_map().
> 
> As a result, reg_ov5640 and camera@3c get blocking supplier links to
> camera-connector-0 instead of the underlying GPIO controllers.  With
> default fw_devlink=rpm, device_links_check_suppliers() defers both devices
> until deferred_probe_timeout expires (or indefinitely with -1).
> 
> If either device is added after fw_devlink_drivers_done(), such as via a
> late module load or dynamic overlay, the link is never relaxed and probing
> is permanently blocked.  Even after a timeout on static boot, fw_devlink
> still lacks ordering links to the real GPIO controllers.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3
