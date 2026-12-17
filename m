Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513952;
	b=CEEkKh7fJ66hNO+YE2/pincRbYBjKAw/f3VpXD6kjTLO40LP6J2V7o7/hjNFphh7Dqgi
	 xElzlzjb+ZyON51/kJp+a9neGfbQGeqgrVGY6svJsTxIknJ1sSAyqHvUljdz/PyeRAnln
	 VdYVaXa3oH6atMElDnMFDkUXuD0Ewl+P44UUN/vIMdOGXug3G651U+qOOWq2d4AmT8uqI
	 Qanj9x0q4AQs1Rhpfr3Fpfa9GvYitDy8TorCcqY0QkQa5p1azUrDqwAdUKrnaTbHBWG5H
	 ViMyBz7KHv6nXxLgOKrg4+F3cJmNqz6QXTlOPuYQu2kZQEON2Meyw4356gjEtAHoFPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
	b=sd0swu8pzAtEQDk0vYWBMDFGhnDaX6Cb5jEIyDGvnuiPRX4DJuf2MjjYRj8LrmW6wZfd
	 /A6AnoibUvs+42SzewFVHjW5WBuXmrSh7B/ERVdw1L85bOObfpyKIGBAgQhTc+Cc79ADi
	 v4zLlXrkSab0salz9aNzsKpHO+wquvVUg8LCbtZZMt4COICncjj7uUX12XVaFNZ+xdKZX
	 R4UZyh2/dJsnQMFw9ygPbprd0FJDJsDt3vaB4Gz7N8zMkeVERIVOnB01E+p0BtW3gT73R
	 F6OOY2wduJvf3zIo6J3h6IrEkeqQRFlcn/Yi5jXW1JiT9iiD8kPxpHrB5CG1pEzyFNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RrjFAPXZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8B3606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 13:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8B3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RrjFAPXZ
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680bbcc9b6dso558602d50.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 05:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513950; cv=none;
        d=google.com; s=arc-20260327;
        b=snsjm1JMVTC3Dqu1TS3MJUCjlsRihKmA8nCVf+NRCESYLbzSGO2hwr4YoIJ97tQy9S
         TknlAFrweCrnDFQpvY6+t0/8E9pHPrhbGCPL/sXVD4pgoAiYYFpgwuV5ngW8smVlKQBv
         D+7GdlMWGgN7Ea5Z2mHB537niD6GKqeIYmAgIiornuLOjY9dkK+zLfUoOTSUkN/ctcV0
         YlpyL2bBse7xXSVqA2dzDO80RqR0offzQuczA05FOi76Ltv+sr6UXhNt4uGZHAGLmFii
         lMGQKM30KXNd2uAXv6BG5loCLeqMlWPXN4E5iqMhKaGMDnbwmq1hcPi5WWZ4gUxdSTE5
         wVqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        fh=8VO27kIf/fHgA2EIcaRWZZziG4fkzU3B8LlrBZ5gKWE=;
        b=cscMN7hMtqneI3Cozz0kPVjv3zK/wtN2/JtlHBTsirk5VrS5QSt2M3RgOdv2VmFQ37
         G3rweYWE3fKJMBRfemzKr65fy3f8051h1XavNMvmXmKqYudHSKziHdWN7EGneSqVBmqO
         uBLe/+0loM52U3ZjJC3En2CHt4dSavQ1f5z5p3cx/nW6OqlcGoYSPyIt7xMTCD/ui2j9
         F3sIKC54pS+t0fEeygt6r3AYEsSU6AAUTND/KCaSmOIxS3kAUhWWgVNUYcnwlJHN+seG
         5IwvSwNh6x+eJyDD18MWgmfgsiPk78R+GYzF3//rzWF2Afg7gbpZheABdUWW/DFQsoOJ
         W+vg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797513950; x=1798118750; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        b=RrjFAPXZlIyQsaLe2C87WTjSjIfVM+6fohF3FqRBO0VxNuDiA8CVOnMqivDmHKf0T0
         2XNH7pTpUstKhzHky8exji+osUuGkqAqqidp2IAvmOMGpktJtNYJAYeKz9CqRBhoTHDp
         hqaG3huhvbeHjWBbQ+yGuYmWrwVzmlo75bVrU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513950; x=1798118750;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        b=kfOe7NVf3CAWTZstUIDfanRnALD07XCxRxExWhmSLKsUtHEbD8I14SZavoN7FRQgBz
         Z2KhJ1YRhSEDqbnr8m3eQ17bGrIMVH4AEcqaeOALQfibczsywtiprrv42/EvIlPA4DRv
         bMJro+1wLAe6EGYcASZvMYUW1zXj9oKzZoLpEUi38zzVkKlh8i62t/5UveFMNtvnXrYj
         k12gIwCVY+4HyxjVn5edPpiCf3CK8DcbpgZ6/WXWT82jK7FoAnHpqrg+g4hICT33kF17
         uEKQthiPOOxiHjJqv0lJ4Oe3/HuAWhuO40gk6KlJ4TFBEzMXKntKmOnpBF7w3A/nD3em
         yxuw==
X-Forwarded-Encrypted: i=1; AL+hErErld9WmU6K3jPrylPg5VGpk0LW2x4qApvgwKqLgAfw4IXclUEZzEolOiQ5jXuzgTQ+wus=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBbQb3zKLU5InI1aPM3zCysOzO9bmZHCYbWFnRGiezeLol2DRU
	R1Ra3wEYUCxznCQhgyNfmLRLzMDNv77TBvW1zcrHNjNH6iK7gCTn+PUjIfpCQ8/nc9EJeQyCuxZ
	Qa4J1oibxmOniXT+/LtfEMtPTpNYL7qAv9VBhJgCpLQ==
X-Gm-Gg: AZFdTZcUWwQjcC5U5eYCcD71J1BIm9iYoEY5dKZHxsVyycGf4BpA1V3YeM6Qfg32pdE
	Yse7yjUXH6q3bBf1cIeeByB/zurOL/sDdfXkEV/hJ5WavrxzcbEosuQkY4nf2Edi9MaJVEpQXFE
	VcXEDGQUj+OJVCfXHh7JqxT5Hrg9+GB9iRDI0xBCD4soadW5MjrlLXeBQFpOjSjsZPEK+hBGMGb
	xyAjpSsVtafkSMAlIZnNS3PI/Y5BDFdsXykFkhaFR746raiuIKzBuoiIybNdfetrFycSRJNwP6a
	sX7/3M2LKwWK3g+9LbacYFayGjyg6+8fMxUHDRjFAdxrj7ApOVIwGt+Qe2bZXA2Nxx5HfaQyblz
	XTWbxwQ9LY7Zet6DgRhxTjOzFsCjctf8Vgj/HOetblYWIho8Ewmq/nq/BtXTbwHBt9H84Sk4c3p
	lCmczyG/IQ+TtP
X-Received: by 2002:a05:690e:4510:10b0:680:95b3:5fe5 with SMTP id
 956f58d0204a3-680bd5abe83mr477860d50.30.1797513950152; Thu, 17 Dec 2026
 05:25:50 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com> <179732852525.298758.15646485013440395581.b4-reply@b4>
In-Reply-To: <179732852525.298758.15646485013440395581.b4-reply@b4>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Thu, 17 Dec 2026 14:25:38 +0100
X-Gm-Features: Aa3M54rRRQBsd2ADBOgTEsUOprZIFJ0zFDHXNXT0RCmxvVqYjmvBsa6wRJhN8FU
Message-ID: <CABGWkvpkJf58W5N1kEYr-yNKBRoPbi5JidjSr=YrRL=AYSLg7g@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
	michael@amarulasolutions.com, 
	=?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luca,

On Tue, Dec 15, 2026 at 10:55=E2=80=AFAM Luca Ceresoli
<luca.ceresoli@bootlin.com> wrote:
>
> Hi Dario,
>
> On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> > The state readout of a connector is implemented by the bridge
> > connector helper.
>
> Even if you didn't need SRO, this patch would definitely be worthwhile! :=
)
>
> > Use it, as the LCDIF driver already does, in place
> > of the connector each bridge creates on its own.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >
> > ---
> > The bridges used with this driver have not been checked one by one
> > for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.
>
> Thanks for clarifying that. I'll be glad to add by R-by when that is done=
.

Done. As far as I can tell from reading the code, all bridges
connected to this driver
in the in-tree DTs handle the flag. I only tested the BSH board
(samsung-dsim and a panel).

I built the in-tree dtbs of the SoCs using this driver, overlays
included, and followed the graph
from the LCDIF. Here are the results.

Forward the flags to the next bridge:
  - lontium-lt9211
  - lontium-lt9611
  - lvds-codec
  - nwl-dsi
  - samsung-dsim
  - tc358762
  - ti-sn65dsi83

Don't create the connector when the flag is set:
  - adv7511
  - lontium-lt8912b
  - simple-bridge
  - tda998x
  - ti-sn65dsi86
  - drm_panel.c (all the panels)

Requires the flag:
  display-connector

This shows the relevant lines:

  git grep -nE -A1 'drm_bridge_attach\(enc|& DRM_BRIDGE_ATTACH_NO_CONN' \
      -- drivers/gpu/drm/bridge drivers/gpu/drm/drm_panel.c

I will update the note in v4.

Thanks and regards,
Dario
>
> Thanks for converting yet another driver to the drm_bridge_connector!
>
> Luca
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
