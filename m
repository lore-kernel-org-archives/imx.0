Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919632;
	b=1aIam2bgGnj6I6TBnYObFwWm5w7/xVF5rsl4iFdbFXP+Xb/UhGGSuk3fRMjuc+UoISOR
	 wT+7Px6NCGBbPM2Plujks0tTv2UsvWlfm+FthZP4qlKrdhwaXUjIz4mVihSaO+/OMN6PA
	 c3e2vq7RkkKSZoAcZPqzF/wNJBT7Lz9YqYz2gk1/1WLFdHeO+Dww+7wB+j49+eC8dD3BA
	 IgK5Betp44TOPWVd20JhL6sFX6FDYwaaOxrCbdLxmRH6RSxjkM/8c4PYlKMObSAWKtUkP
	 h3ltjJPZfuIOWW2GZi3GOCHSpKXtR5vA/y9uLuO2NKovpWeNngs/f0ZKhhND4FAgTTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5G45bcfT1JDk19fIq/ZXr6Zh+6G3P73st7FwVk3KJzM=;
	b=KTMvB73ZNOVl8JjdsN+kAHT7eOT1ehjNp3dpy9RjnajLZmkUCE9r3MW5H7d3KOFQ9z4l
	 5eiwy2SOoAIpWc2wYhyKV/zmjobDuZRwMqPntxF3HO6/bKSGL3Lr2aDIaEq1JPjxWvLp/
	 H5mOIZF74yzKh3Dowp/HoEFsElG999f3fWkjo0Gv2wBT4Idvj+kuhsfs4hnaVgxZdGaVh
	 vOAHdmNQFRYCsog6XI1dFPNsNYtbYMSmi2XTGZfGxuq6coMZSzt2rbU1A8EPnKXLcCxY+
	 3STOra5UJWTZgwwrCu2OjJwhYyZ69Eob/rWF2hpXGIwfqWLOYbVxi55FPL3652DVawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtjYIa8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66340606A31A;
	Thu, 10 Dec 2026 16:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtjYIa8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83101F0092B;
	Thu, 10 Dec 2026 16:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919632;
	bh=5G45bcfT1JDk19fIq/ZXr6Zh+6G3P73st7FwVk3KJzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YtjYIa8KVnYqqqX5k+bacRVF4iZZYiGVZfJL/ZiEyw7P+aRcRbFxNbfPF+cOo7x6k
	 r4lT+GqEnxx1NZrAxb6O0nrPixN6Wq2/Sm+XjPztSW9i/1OlNex2KHZlK++gghpWD/
	 +UxN9kxzobbDXQ6v00rYclV2dIslNDAXWCQgh6ohA7SFj+CIOj/1vTOp/DkDhfN5uZ
	 7BhnWdeSSYu9PB5W2M19rmjwMObwX2WliAb47bBhWVO342UFH1hMLHNMqcmcADxflZ
	 9EU4t22fHAA4vKbl6SwhBQ2x0f3MPFmmaOKJRJeKEeSRg/9/DygonQfUXIQMBO63Ii
	 MJHhU5GUtE0QA==
Message-ID: <sashiko-outbox-261587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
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
Date: Thu, 10 Dec 2026 16:20:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] of: property: fw_devlink does not traverse gpio-map nexus
  nodes
- [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
  meta-schema
--

commit f71219e77617983b4e772f46312d56eb51c457d2
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

dt-bindings: connector: Add Toradex camera connector

This commit adds a Devicetree binding schema for the Toradex 24-pin camera
connector, modeling its sideband reset, power-down, identification, and
power-control signals as a GPIO nexus.

Link: https://developer.toradex.com/hardware/hardware-resources/peripherals=
/toradex-camera-connector/

> diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-c=
onnector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-=
connector.yaml
> new file mode 100644
> index 0000000000000..27fee3defde7e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connecto=
r.yaml
> @@ -0,0 +1,81 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.ya=
ml#
> +$schema: http://devicetree.org/meta-schemas/base.yaml#

[Severity: Low]
Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?

Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
keyword validation).  base.yaml# is reserved for generic common
consumer/provider schemas, whereas concrete bindings use core.yaml#.

[ ... ]

> +properties:
> +  compatible:
> +    const: toradex,camera-connector
> +
> +  "#gpio-cells":
> +    const: 2
> +
> +  gpio-map:
> +    minItems: 1
> +    maxItems: 4

[Severity: Medium]
Will consumers referencing this driverless gpio-map nexus node stall or
defer indefinitely under fw_devlink?

While of_get_named_gpiod_flags() resolves gpio-map via
of_parse_phandle_with_args_map(), fw_devlink's GPIO parsers in
drivers/of/property.c (parse_suffix_prop_cells() and parse_gpio_compat())
call of_parse_phandle_with_args() instead.

Because a root-level toradex,camera-connector node has a compatible
property and is not in of_skipped_node_table, of_platform_default_populate()
instantiates an unbound platform_device for it, and consumers referencing
it via *-gpios or gpios get a managed device link to that driverless device.

This stalls consumer probes at boot until the deferred probe timeout expires
(10 seconds on modular builds), causes runtime overlays applied after
fw_devlink_drivers_done() to defer permanently, and leaves consumers without
fw_devlink links to the underlying GPIO controller.

Updating parse_gpio, parse_gpios, and parse_gpio_compat in
drivers/of/property.c to use of_parse_phandle_with_args_map() would resolve
the nexus to the real GPIO controller supplier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-verdin-imx=
8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3D1
