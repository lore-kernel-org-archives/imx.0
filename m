Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032464;
	b=ujbdv5Ie+pTegNDkSQ6X5zt3PgQVLgtBRSZlGNWXXjz3/sRm0biwWqGTzrvKRzlOJ3v4
	 0l/3M26ltQRmuXPHvULy1RjjOsvoIVN8yv76hLVGRogI86AEDQeY64vXyyREYLa4ZcTrk
	 XCT4kgbGaelXvf9K3FEml3oG9OOUBITREvRqeaguWkMKt824CNRAgZGwmGF3GeYV4IC1W
	 EEBNe4p3OIE7ZLkgR5wFY29wvEDSj/xUGlKkL/MQbZPV5JYZAlfysplDoX9XT5VKEr6N2
	 1B9SN97W5vJ5GiidNCw15fCVmZ2ri33Zhy4vwEcowyqUgRqz33s/Q0gECBZgk3rjmVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OAGy6SBO98QCyKR2g1vzAnk54TA3b3HN/6hfuUiNL2c=;
	b=Xg4MslTPJm/9XniCoiUS5eGR+NhApWLIlCv2TpPfduKunAiJJ4c8d6nTDVnsXnrsUQlJ
	 B3HJkZBE2c1vTnsxr8yJMDNn781FnAzTynsXKi3n+4VKXMZFoBH5GEhhvo29ynohmjIwO
	 P6x04hhRZsRu52kh4zZ/ufn+SVWZeO47R7PqATARu8p3hZBKPsUu1PvGEQoEYDeOUBSki
	 iYiYo3QiNbDL5CNbQqRyNNIgAvBpP+sPls//HUksUohyOXvhNV1VSAJXNfmYsXNdON5yF
	 ydlDqraz1fonHBBNnkjCs8Jooo7X8Hzu7wZorhxOIRrW9wlFDi+NdwwjsBDT67iP82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3TKNZd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705A5606A31A;
	Fri, 11 Dec 2026 23:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3TKNZd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A48B1F01562;
	Fri, 11 Dec 2026 23:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032464;
	bh=OAGy6SBO98QCyKR2g1vzAnk54TA3b3HN/6hfuUiNL2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B3TKNZd3LGRLhAch8LQlVTfclk8Hn9DpF+PmsgkzqvCMisBhXnCtx5ftl8P2/Iz6R
	 vj8l9OaZzbJ3MlpGzGIBhI3N5x7JtYcHyOBX3P7Rl9WYHQ242/MV+DYMnubQigUbnf
	 M+Xrg0/z3JMhTlZQfueyVBtJu4O9KeLGp9R2kF9pN1+rqpLOwg5fZbKUkRWsYwyg/3
	 bzkhKX3hUtXLS/CnJKdFwzUvfybt+vw7qAadeMDArl9X0JYDczHkz9Lur/Xt+b0lk6
	 AwWSxcXfrT/zQ1/3dQ9nNvamt+JPyrAx7afxtOFkCzAxK41zO6xLbvP74QXVhXa/Y+
	 h5obgfl//5uLw==
Date: Fri, 11 Dec 2026 17:41:02 -0600
From: Rob Herring <robh@kernel.org>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
	imx@lists.linux.dev, conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <20261211234102.GA2438715-robh@kernel.org>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
 <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>

On Thu, Dec 10, 2026 at 05:56:25PM +0100, Ernest Van Hoecke wrote:
> On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
> >   nodes
> > - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
> >   meta-schema
> > --
> > 
> > commit f71219e77617983b4e772f46312d56eb51c457d2
> > Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> > 
> > dt-bindings: connector: Add Toradex camera connector
> > 
> > This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> > connector, modeling its sideband reset, power-down, identification, and
> > power-control signals as a GPIO nexus.
> > 
> > Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> > 
> > > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > new file mode 100644
> > > index 0000000000000..27fee3defde7e
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > @@ -0,0 +1,81 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> > 
> > [Severity: Low]
> > Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> > 
> > Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> > the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> > keyword validation).  base.yaml# is reserved for generic common
> > consumer/provider schemas, whereas concrete bindings use core.yaml#.
> > 
> 
> with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
> dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
> gpio-controller, so it can only use base.yaml.
> 
> Since the binding has been discussed before and was Acked by Conor, I
> think we're ok here.

Congrats on figuring out how to bypass most of the meta-schema. You must 
use core.yaml and that will need to be fixed if it doesn't work. I'm 
adding handling of gpio-map now.

Rob
