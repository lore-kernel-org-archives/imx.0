Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921879;
	b=TnWwMTng4iNCDmqKjchNTiS1nBqlWe3mLM8CXu5l4Qgd3wuGZMLvvOhkdSyTU+7keg6W
	 ZXDyPen8ECNb1Stf7qiNWYtEBeW0gSPvij/shKugz7E9W0XQB+swHDlhSJpmWtWOKkUpr
	 FBn0F5C743FUSAykr40sZFYl1o/wT9SAk4azbi/aV6BUhjk4BRXR2ESzQF4KXHjUf5S+C
	 Z4ROtgRdXHNSgz6moEvMP+wvm4kqZstU+cmyZFE5GLLHxrr54vDL7R1iziDchcFENJ83h
	 bgyf5zYBGqxruLigo6keT68Nazujq/IJOL8lNYacH6VPoYpHLVgyzRQQ4ChvnfCEBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
	b=wke8qadpkzmC31c3HJT4KcCz2Gx5BO1vXUUy9wdBqi0cvgf7vpWjA2eJ4pxeNErAHWsR
	 xRL/JrrMPughNOCP3dAUyJC+XlrInEfGsctpCH1+j5ztKgTeSegGuMNYZpvBXtYIgA/hV
	 NQ0vpwyXCOyRvimFcrdPLyS1fNrEj3uJoqwjMmgneDOFq+b981aE2PkfJ/iBTCs/rcWdg
	 NsRj8yX+5VDoQEPmLANqCblfPmRE3tzxpKnGIod12AlCc2i2jbLDApeY7nOcxOvuG0ucT
	 VEYIwnkdOz9pIGUv8oXqttSBrIONgnKr1+9XhjCrUTfQhWPpAi4a8h3sZbKTGPDGG2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9rE4+Q7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17300606A325
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 16:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17300606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9rE4+Q7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so229115e9.2
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921877; x=1797526677; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
        b=T9rE4+Q7Kdp3azqhKnqk1wnEaVqNSjo0dMjkNfwgMb10FKgQii2FstWSHtTuvYbrnj
         BhGBHTB+YAb4bK4/ElDnFKQdMAIxCa8LpgN4bL8BtC3fMUuP6Id4iC8oSdk0N2kSRm1/
         OSdtzFvkYzIfTElp7PxeimbG3wEXG0uGmx271N+EJZMOrhOosjuBo6AX83wHXwzPJ/4B
         bOKoX2WnLbltz+WSowpxclrhJtJIr8eQG61un6/8ybJuvwK4dIK815IYGEag7gxPdzCo
         tw3Orj8zP24u2RaXmDnSR/+vNKterG5sxwVmrMHiSWZxhdmEg0/2wEd7Wr/9HgNmw4aO
         auKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921877; x=1797526677;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
        b=0uHwFUGBqiVExB+Ny4a6Yns+wzli1JZDkktBlEqlOzBBocxFjLG678Kl+UTegUCH1l
         gCx26FvqShsZCSZvlIABn3q0clL3mtutoHcUzYNoHJOjP4yDVVNsYZICuyMO9l0CvAHN
         z3g1o7mZe2xAKce4bi4xSzaeQsoo1B9sXPtyYV+e3aB6F9Oe7DAFEOq+KNyyyVSgHaSN
         NBOgFuWif9+vwawtpG30ztQU4bU/FULaBB+7KRHLzZPEatWQceS/BuahUFy8xwKSn8SR
         rslqxPCE6z6sPk18wRhyCYsJiKwAZBkUsq37iZGCjP87+NUeqiPKIZ5sZx7s68iICtOr
         nOvA==
X-Forwarded-Encrypted: i=1; AL+hErGZlrl+GHE1K3Efb7pSW+AqswqEfGX5CpmxBHZy1grMYNsZcFG6/qEUcswMC4kuKbulikE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/mizyXaj7TxyfazIl8evGXYwxx0Kwh/YWE1KGs7JhpQuZfzUu1
	H7jw8dhK3FhC1cG+FItLb7Tt7n/B/lSbqhyssIEJG3GeJ+7ZgGe8pRSS6/6UIBu1
X-Gm-Gg: AZFdTZfio9cFZaOGg5o2rnLnuLNx4VBDeZ+SiaRQKQpovXsfrStkbUL3AkMacwkO3n9
	ElQX8FzoxdMqZhv5z+4YpAfL2VcYxn7UlSU4UMBG+HRPvwqsJk6PsAleCzCxFkR2MQsCb6ZjoZx
	ZGSB7zNfYzleMyW5+PSkxrMUWvwdy0HgxAHhdJl8uae3Fqe7rvnbXvRkRjykbLBIOPyld/g3624
	qjTCdA0fvgz7U6egrbK3L4kZHmQTKs4Ox1EUE9xpiXZjsDp9sf/4rIWC5Kd7xtN+UnZ7WFdLwXx
	pLfN+TuxF3XnyiAJbbeS7qE4Xd0XKB/S3aWZ6oknpbBUP6dg3cXdayjljONZVGbV7PyNRli//SO
	p2Al8shDwWF6uJGSNQfIPAnHfjfX6fc772TG9V8tPdTIseiw/ck373AzReVpVpHtUOmv9VpjCIk
	Djm2Rj209I3QC3ImoJODkFGEGsIFBctax6YzhBnyhOmmFmKbnvtefdHtvTVQ1zgM1Xm3fnwqKnj
	1DDGlNnXab8pfTJEtkqf/Fw8ys9VS1S8/4EHesR+s0kDYlrQ2Cn5I99e5hgKEKFN6ADrrzBa7mo
	z3j+avuEdd8yG0/Tfmt2AgT9/c3mXYTDGefeB2qDty7+CNJinAcrTgyOM+OoyVkRFoFgvB0ESwJ
	k62pB70ppQAn0IpkRbHc3bskyZ4xd
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr91728825e9.5.1796921877044;
        Thu, 10 Dec 2026 08:57:57 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2728498dsm1833555e9.15.2026.12.10.08.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:57:56 -0800 (PST)
Date: Thu, 10 Dec 2026 17:57:55 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: imx8m{m,p}-verdin: Add camera
 connector nexus
Message-ID: <ztvxjg2kyrrt3igtotouch3nrubbdtqz4dvbz6irkdpvg72km6@m3q6v4dwidpe>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-2-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261578@kernel.org>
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
In-Reply-To: <sashiko-outbox-261578@kernel.org>

On Thu, Dec 10, 2026 at 04:16:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: camera-connector-0 breaks fw_devlink GPIO supplier
>   resolution
> --
> 
> commit 0abee0ad8aca800f34f61fd609e1dbfa7d013330
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
> 
> This commit adds a camera-connector-0 GPIO nexus node to the Verdin
> i.MX8MM and i.MX8MP carrier board device trees, along with labels for
> each module's CSI_1 receiver, capture engine, and I2C_4_CSI bus.
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > index 3d0b149681310..a09e8e8b178b7 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > +++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > @@ -4,6 +4,23 @@
> >   */
> >  
> >  / {
> > +	verdin_csi_1_connector: camera-connector-0 {
> > +		compatible = "toradex,camera-connector";
> > +		#gpio-cells = <2>;
> > +		/*
> > +		 * CAM_1_CON_RST       (pin 11) - Verdin GPIO_5_CSI (SODIMM 216)
> > +		 * CAM_1_CON_PWRDWN    (pin 22) - Verdin GPIO_6_CSI (SODIMM 218)
> > +		 * CAM_1_CON_IC_DETECT (pin 23) - Verdin GPIO_7_CSI (SODIMM 220)
> > +		 * CAM_1_CON_PWRCTRL   (pin 24) - Verdin GPIO_8_CSI (SODIMM 222)
> > +		 */
> > +		gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
> > +			   <1 0 &gpio1 11 GPIO_ACTIVE_HIGH>,
> > +			   <2 0 &gpio1 8 GPIO_ACTIVE_HIGH>,
> > +			   <3 0 &gpio1 9 GPIO_ACTIVE_HIGH>;
> > +		gpio-map-mask = <0xffffffff 0x0>;
> > +		gpio-map-pass-thru = <0x0 0xffffffff>;
> > +	};
> 
> [Severity: High]
> Does adding camera-connector-0 with a compatible string break fw_devlink
> supplier resolution for GPIO consumers referencing verdin_csi_1_connector
> (here and in the other seven carrier dtsi files)?
> 
> Because toradex,camera-connector is not in of_skipped_node_table,
> of_platform_default_populate() instantiates a platform_device for
> camera-connector-0 that never binds to a driver.
> 
> In drivers/of/property.c, parse_gpio(), parse_gpios(), and
> parse_gpio_compat() call of_parse_phandle_with_args() instead of
> of_parse_phandle_with_args_map(), so fw_devlink links consumers to the
> unbound camera-connector-0 device rather than gpio1 or gpio4.
> 
> With default fw_devlink=rpm and CONFIG_MODULES=y,
> device_links_check_suppliers() defers overlay consumers with -EPROBE_DEFER
> until deferred_probe_timeout expires (10 seconds by default, or never if
> set to 0), and no supplier link is created to the real GPIO controller.
> 

See my reply on patch 1, should be fine.

> Similarly, gpio_shared_of_scan() in drivers/gpio/gpiolib-shared.c calls
> of_parse_phandle_with_args() and skips targets without a gpio-controller
> property, so shared GPIOs routed through this nexus are ignored.
> 
> Core OF fw_devlink GPIO parsing and gpio_shared_of_scan() should resolve
> gpio-map via of_parse_phandle_with_args_map() before consumers use
> verdin_csi_1_connector.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=2

Regarding the gpiolib stuff, here Sashiko did find a gap that a
follow-up might want to address.

We're not affected, because we don't share the GPIO routed through the
nexus, but if people do start doing that,this gap needs to be closed.

Kind regards,
Ernest

