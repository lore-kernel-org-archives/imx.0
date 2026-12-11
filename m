Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000243;
	b=5HKdwLO3Bzigp16XAVzHEHD30LxqCLnDcQrzKkQT/1mxr4+mV7R+KK/jrN1OVWNbAtpt
	 47FJGa0WqyX3tJo2NwYoOz744PdZVEJUUOoM0y4bQVpaBpFHPsGQcFlGGpY4lpoKVELgN
	 2PDdprhxkGkesOM/udrnJPgiEoEb0/KDKC/U/MBc/SwHDFyifYuwzriweY4MjeHc56TsB
	 N/hll9oz0eJ1GLRK9ZWDQvrIZDUiDysBqSd0DZ+bCewpaQZNfvVs/Jm9Rsgnlq9cn4eCX
	 i2UQY1ffMCYtduljC0Z+6oRcHscA+QvxOQx9ObvGdD70W2+2mWggmQJJz7MkPuxOBgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
	b=neQhYFL9ReBjcMOJgGLTz+WQCLtYQsH5z3pMI4Mh0XvsGOlZsF9QzZjKXw3lWbNlXcSp
	 334e1hOLQ7YlHjsxiSbkKnpMgrm2gGYV9UOa/UHCIyfvzOpxEhThpZV8dU40r01YTXLBq
	 QaYJhpT4EjJcc5Kxto0G3q0mf7xqe3Dhx/QvrLq4j3F7ciWpMqvR67edeZDfEwmOeUz0b
	 WCwiiLujgr1RPVzU2EsQSHiRHmISMfFeTThu6UiVi5IDqtHGbGrsAxFXD8UI0yqS792lw
	 SEAl5FVfQuWQy83RTRuTL8yZfHvutbCBT4gU4GSMzbxYnJ5NMQVWP1uUQAZ9vbIJPuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hQovXONz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5292F606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 14:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5292F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hQovXONz
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4ea3c5afaso6884807b3.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000242; cv=none;
        d=google.com; s=arc-20260327;
        b=reeJEHFHmUzXymyEIYyzT2S3oryCY/7oYVVm04XfzPzopS981wwzdn1dh4kncLwjxJ
         KrxOpO879OZtZ2D8wQmAUEACcAYz4p2CX1H2ZII35PqxpmB5BHzy7HvWQKYCYfuJsH6y
         2VE4EyTpz7Dsr/Tu/czqtfa2qoGaV1ENZGO5jer4U+aKSY6btBm1aYpf/5lwfCpyaCft
         Yl0VWIvp0Ld4v/UgUsuMrFtrF7hKVgS26fivLqvj72b3MAMAGYhSqvg7BrlASH8bbwRF
         nYj9MJowQpJqn/VhTeAmEvsrWe5Ihm0IvZfc3VjIQQBTtejIB4XQWH18H5T6DjVcOXhW
         oPNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        fh=KLKmr/6Bv9pTOrvVQJ39qwXVcP+Z83omKVU7zK2vO18=;
        b=ISonN170OkiYNCNHIQl2BKCBsOa8nmKPbExGR+Lb2M9LDj0ftnL7vZWkJsIo7qckzj
         qA30+myGuwjSWO23EOrFdpJabfWGeHo3U6hrIM/EgFh38i6Rc+A2LquYG8+2481QuRtr
         4VSX22OVHK5u11VIN/3WLeSbwxdtPQv46zjm244wZzf6k+yJhn4dfT81XsXH20LAhtYL
         AOTYI4reg0RM8Zq5sezXDWRH5lVO3ZKNLwzPYnvVjmhAcC0emTJWIG/ZLrw7puzyv5jt
         IkmTvsRYZV6bN3ucA0Ruvwe0emEttsC2MdVsI7cjgw7yxQbBPkRlJb1SnjwkvE3Ep7CZ
         kJZQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797000242; x=1797605042; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        b=hQovXONzDu+Fk7qL8SlDHIeMP3Srvi+hiMJbXX9MA2YajHwHqlYMkZdb46ewM1NO7J
         O1NqTQCNU0oievbffewWeyv+SKjeBbUTuOJCFmfF2F00cTgw29LRKxhgEPA4ZsFhZOAQ
         o57KN85bar04/QZrIHrLdnOalO0OIP7Js9Fl0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000242; x=1797605042;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        b=knHVcsWcW3VRn3to/0/UWSKbvGxMbWIu6A3K4Lw9e6x4VsVkV1EvYgCRnI3KLChT4O
         VGZRVjtzBlNWhAYDRcygXVtVR8SilRbk9DtKI7jBYMAdt4wPbjt/K0O0NdOV45XkEDdC
         cmL4iZ0upuvnnMBEJuZgFiOm9eZIKwTY7V6RV5/XmEeYqpAF8/H3/+BIPziK8Kkx0MXb
         O8QKhdyuQ5EO2jpWH377zhCjT1xZU5odTn37sZ8WFwfvfBhRWAVwH5CEvNuz7edMw3Av
         +UgQpG+8n7m8bCh0427GfDhQ6yz6qxX1C/glItk8op+cnO7Mjdv+/gnxx510NxfUtFUs
         fEjA==
X-Forwarded-Encrypted: i=1; AL+hErH29JhCbz/1ankoNa3796Ebby60QuYuqs9AFo2I/uvFUV1m/Q+eYaawnWUJbACidzshbfE=@lists.linux.dev
X-Gm-Message-State: AB4q+uE0g5tkBxJgUK35m4sNTE4N/bcTijISic0Mslb2FT5DNMKEy/cd
	75BQFBanPfKo0woFRPIqYUw+lpTZoCniE2lkY73dvYFs82RY+dslIS9+oZeimcu+yOBtvm6rFEQ
	HzqYw++ZW+3Dy9XVCTLuqaUyRH1aCF+2xN51lsVf95Q==
X-Gm-Gg: AZFdTZerPaRJlL3gHu5PEfwj3DrwKPWL72ZMPs4LbWBQnZPug0itNMuZnPx1Kpj9g94
	Nv8PhJrFxOj5DMychpDmgrnL7CmavaHn64fo/WwPYxQDcbwTtKEJut4NUehlorLLu63QbxK5Ljc
	Cfd/oZRx+5qdrppzJz5P7RPapNM30CXutt65YldJLuHhBWZ02/v8Y0k6H9KClJOt2SA8A8Pwknn
	qlm+vI63dXSiV7accuDffw82kEBEZV4Z1Aa2Ogw4c+bmTrTsLQkh+aKlour4qETSxj39992V3az
	4bPxiRbrRsJWRLXkyokgsTI8XNYfx5ypuIMr8Ot7Bpy+EHKCs7IuXRRh9LnN+DujNZXJADloE8L
	V+UbcPeNJhVFtmGRoEpZHlTxeLTNsFHtpJIXLGFVVuCUWAN+arie6r9PY8B2v/FZLYVQuJhRt4u
	5q31xIInqR0cNf
X-Received: by 2002:a05:690c:4cae:b0:8b4:d2c9:6e31 with SMTP id
 00721157ae682-8b75eb76669mr12523287b3.109.1797000242350; Fri, 11 Dec 2026
 06:44:02 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com> <axlyHTzqvNwrLoRA@houat>
In-Reply-To: <axlyHTzqvNwrLoRA@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:43:49 +0100
X-Gm-Features: Aa3M54oSvkWA0qlDwpCtrX4xZTki97himKy7AMpWjSjAdFJ_KHx8NKmS-vY_TYU
Message-ID: <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> Hi,
>
> On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> > +     /* The clock rate is rounded and may not match the one of the mod=
e */
> > +     if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsf=
b->clk,
> > +                                                      mode->htotal,
> > +                                                      mode->vtotal,
> > +                                                      &pixel_clock))
> > +             return -EINVAL;
> > +
> > +     mode->clock =3D DIV_ROUND_CLOSEST(pixel_clock, 1000);
> > +
>
> Why do you need to round things down here? the helper above should make
> that unnecessary?

You are right, a plain division is enough. Dropped in v3.

Thanks and regards,
Dario

>
> Maxime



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
