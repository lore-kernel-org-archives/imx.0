Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921788;
	b=CUKdhkpfOIE1M0nrI7t1UjhZjgwnwiT60ymK/3vnkNJcV1fo1Ef31X4Vixkkx2Sf2TrJ
	 rEHNeExcAVBNwZ1rRYftzUqrgjFGRHlrPZNGyXEkGvuVIXXgMyd6pRN53t1Qh+maoTjRm
	 8Xo82E8g/v2fSRkR399C9s6bl+KFLSzlcF8fwfcMas0ve8l1OBV/17hY5bB2aRuxpnvyO
	 eKEk9XW7x+V6NEpbuKzWwpYek62du8lic6mZF21pORxYLm7QequX7QIRuB2UPk24mkVx9
	 qlUyddMGMeE4kugKXEMQ5v31fMbUZXxVqIIwxGTlfdIVycE5iLlpfp5fVsapA1Wn9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
	b=ttHTl2XmzWJ0upFajU+Te3Wr3OVID9dQ50FSx70XVEwbz0QQArLp7IhJmlVmqBetIdHf
	 mUp7BZkwqi4QtwdP/z+pjcNDEocIwNo/n65Q75ibSstiJzd4EuBEleHBTzxZ5nI0/uck3
	 sZzCR/wPCiN2Yip2Opfq5Ao2b9o7YRzuMuWnwl4VkyL0PDe0zurvvyjKK2VT3YW0CC2V/
	 zrRAQHZ5vgzI9YXH2DbBdiDTpYiKASUaqvAPLy6Sfwg2yxuNJs19iXo5lmOrzazjlERCe
	 ibHbQduFwMoh6m0S2BeO0cWu55FtzmECqblPtVgpRkBTJDN/1Jre4l4io6CdHMJaNsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoIMaDlX;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C383606A31D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 16:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C383606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoIMaDlX
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1988823f8f.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921786; x=1797526586; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
        b=SoIMaDlXY6V/bJx6oMvispXU9kbE4MNsMDc6jCwPL7Rw0rPm5XoCyoL+A9iVx/6cn+
         tOKSwgzZ+UwUJJ1pS8ScDem+hYpkgXhMy6iHynwjMTpq8QeUZpr9ZgjRpo0jCw2MKJBA
         OleCNzmmGWu3YNNaD7D7P8mxcvlpLrQKDo1AlToJpeK7ue+WVD+wehEAeCCqIw31swuy
         JJSjM2L/3/DRca8kn/cCiK3gEVFqpMXhM2RiHS3AUcRs2POnSNiwc6ZjMvrAhRGFtywc
         IBVPMObCdbXTPSVXUOKI76puZmBczggnhBPJ0xffO+TqOkt2K1sCXiC7A6oXsJJXC301
         LBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921786; x=1797526586;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
        b=j4BmZ4byfibSxul3wu3aUkua9tEqYx4OZGxMqaZG08CutMAhs3JR7Kq9NAkjzVgLmV
         8YDDKGLFgqAJZ5nDj3/7JnZQ6oh6UeuEQVpvEZJshgA0VNRPRP3qY8NcfKdehBHGdtl8
         GeTQR87Ima747fm9kGY7R3Qh7l4T65knlvA4FnGrnyCe17MsUKM0rgG/q5SDfczrz1sU
         ux44gAsgWOxX8uPABySgcfq4Bel0OpFmdHRmIN5F8Tc7nBJ/nS8+LKjajADwOqkUdMIA
         dd2OKYDBlLfjj53C/2C9coOwrsFDMVcmDzOJrnIrVtGQv7ttxxW+mabhrRlsWNByANaY
         VZ+g==
X-Forwarded-Encrypted: i=1; AL+hErFy5urqnxMiOBBQsScgb34xw0KW9y+YXrW9k1RZG0psU4VVUyPnDUcwmLL71IojyYZd4ww=@lists.linux.dev
X-Gm-Message-State: APuU4Z+RpURwVicsSs7aOpJ/CcO5R9oX28Gv3138Y7mcE2EJmPKS528B
	XKLGFHd/3NWC5yci6Bp1i0npTUmROmvpoA4J0JdhqPYXVVoRMiZCkuLfKwxKbbF9
X-Gm-Gg: AZFdTZfch3SvKdkFWrmpNKsBSpkynGfmLIRMbSa+JG+3BU4S94mDvgS4WwpnbNVqVY8
	cwVTZnp0nN5zkMGWuZi68PqZhropZCKgUwOYEJ+xxc9IgrEB4M3taGpcbIoabhY1+CMGFutXzdR
	SBQx1vgxVbSt/z8OQC/gk1wAR9fUaSQlCjwBzqlGI7B1rFCZv8iC+mqcoGXJSVYrCGEkBGl8Q1p
	tsET4vIpmApF8+MNKgQ/Wq9caaSbQnetqPv6kkbroYjl3n58l+Sgbf6M/xiKteRw8tfSc76AEiQ
	IkVKjvdT+mty2glELihPCt7ioG7SsVZZLn5ltKmniNkx9htoOybOz7JXuHXcSF0A6r3o4LTS1fY
	jy7UyCXlFpYIpRG3GSoWf0/wxgAjxR90lqGKsSa+DqVmnHcVDiLuK9VmW0KObQpaOdD83uGVcM2
	vsxBrXugZyQThZ/NjYSJsH5U4OaYMc6BJ+8BiQx5dFJPhHdu702iASTbCckbgrQui/x+g9nlQMm
	TMUuAkf049NebhRAeAk9ZP/eVNkEHTyfMak90gCZrHq4HZZVxogF5gQGtat/46F3NtQcET7/jLl
	BjLl1c7gFHuLvTDC2c3bI4zn7E7VkYWhUPMLVu/62hTFRhssXrlb2FFECPdesBnf8GV7TwCOyDT
	ZXqmH1IknjIjy6vZR6DPLopycwrgg
X-Received: by 2002:a05:600c:4f54:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc0ed40223mr127991495e9.33.1796921786341;
        Thu, 10 Dec 2026 08:56:26 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm14692121f8f.39.2026.12.10.08.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:56:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:56:25 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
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
In-Reply-To: <sashiko-outbox-261587@kernel.org>

On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
>   nodes
> - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
>   meta-schema
> --
> 
> commit f71219e77617983b4e772f46312d56eb51c457d2
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> dt-bindings: connector: Add Toradex camera connector
> 
> This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> connector, modeling its sideband reset, power-down, identification, and
> power-control signals as a GPIO nexus.
> 
> Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> 
> > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > new file mode 100644
> > index 0000000000000..27fee3defde7e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > @@ -0,0 +1,81 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> 
> [Severity: Low]
> Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> 
> Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> keyword validation).  base.yaml# is reserved for generic common
> consumer/provider schemas, whereas concrete bindings use core.yaml#.
> 

with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
gpio-controller, so it can only use base.yaml.

Since the binding has been discussed before and was Acked by Conor, I
think we're ok here.

> [ ... ]
> 
> > +properties:
> > +  compatible:
> > +    const: toradex,camera-connector
> > +
> > +  "#gpio-cells":
> > +    const: 2
> > +
> > +  gpio-map:
> > +    minItems: 1
> > +    maxItems: 4
> 
> [Severity: Medium]
> Will consumers referencing this driverless gpio-map nexus node stall or
> defer indefinitely under fw_devlink?
> 
> While of_get_named_gpiod_flags() resolves gpio-map via
> of_parse_phandle_with_args_map(), fw_devlink's GPIO parsers in
> drivers/of/property.c (parse_suffix_prop_cells() and parse_gpio_compat())
> call of_parse_phandle_with_args() instead.
> 
> Because a root-level toradex,camera-connector node has a compatible
> property and is not in of_skipped_node_table, of_platform_default_populate()
> instantiates an unbound platform_device for it, and consumers referencing
> it via *-gpios or gpios get a managed device link to that driverless device.
> 
> This stalls consumer probes at boot until the deferred probe timeout expires
> (10 seconds on modular builds), causes runtime overlays applied after
> fw_devlink_drivers_done() to defer permanently, and leaves consumers without
> fw_devlink links to the underlying GPIO controller.
> 
> Updating parse_gpio, parse_gpios, and parse_gpio_compat in
> drivers/of/property.c to use of_parse_phandle_with_args_map() would resolve
> the nexus to the real GPIO controller supplier.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=1

All the fw_devlink comments are accurate but stale, since a series
fixing these problems was applied yesterday by Rob in his tree:
https://lore.kernel.org/all/20261209173417.GA3758839-robh@kernel.org/

Kind regards,
Ernest

