Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699705;
	b=WpDEp/V03D4dItF1DlKoC4dRSAQ3MPoigyZdmwT91n9DdEZBTtSyZG3u2glELyKd/pAs
	 ABjB3NybkniHuC6FQTCntoXAVZVaEqKkSGeNPZK49SZfjS8Z40t5fElgPOlkEiRS3GZ5r
	 3kg7V0hzbfdg8a2WubiaLYPeBD+d8JsZ97dGkwMC08/DTFgtdL45m5g1YTdItsRFhzKkE
	 YCRes3MsWDVg1RiJcvFz8lfMN4afaiKDdFa4ocrpQewgJ69swWFgItzB+Hi2rtIcDu9sy
	 fki2hCckZzTExf/Gr6e8mkmg2ipQW6Lw0CvigJeFjUb2Wp5XqZ3Zuy8iUlvoewPsEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2mORgCJm/9m8kaoImkiZMyYMhOWWsg7AvE+X7lB0qZU=;
	b=PlX0uahMIoeCJASm8G2oF1SZSfEHVaIDMfkFzZctUGO34Z4SAPuMkY4A7qnh0k5Cg3Kc
	 +D5e5yL04hcRD12s675CDH6P5Kj2x/QtdUuKcF+gbeVtZgB3JloSRPQFlTzv/Pn/JjwIb
	 w9FcvQDAweWjB3un6OLs4E/LBaCnLNep/48vTuO8T7qVpyjda7mh6A37o/IGRmGnSGxyw
	 3NZLO5N3jBNNEAyXAvGWQXrMD7xEd4uj5UwJSH5hAIfjQ7fiquoOO6ciueBU+DDR6HbsH
	 ijim3LesC8VbAah2halNuNOgJj9RDy5WdOylqRVxMSVq3rGtXhnHUE0jvq/KI4SMDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gt8tuG11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610F1606A68F
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 06:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gt8tuG11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212751F000DA;
	Thu, 31 Dec 2026 06:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699705;
	bh=2mORgCJm/9m8kaoImkiZMyYMhOWWsg7AvE+X7lB0qZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gt8tuG11vwQ3V/p9BCPbXYUyuA2HMMN0WhImYNBG0Q+rrsly7IbpzgXYwk54ykdFi
	 wFeoJBZdpXV9AWnW1YMpqHztTl3gvKvBGKoLskQGLpfQC6gDtRLX3vbz+UdJRflZWS
	 JUbpNu9syCYnsjnNce2FJDdrOySfVEeSnhYxrB6S8ViD9yx3I/NM2xIgEa+r9VVh10
	 pfbkcjiGgRK3/4PQyV5MHOtynIapCUaqQl+x/32JS/bnrjv5nNrduYADxfHo3EKDT8
	 4ga0xU0JD3vnQh0pS8EJB87AGtS89ASCpZowPCcVZlsyzsMTn4nzDq7CE0yYdrA9h3
	 WtM2Mb1Iz57Pw==
Message-ID: <sashiko-outbox-293646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iio: adc: imx8qxp-adc: clamp the FIFO count in
 imx8qxp_adc_isr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maoyi Xie" <maoyixie.tju@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
References: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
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
Date: Thu, 31 Dec 2026 06:48:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: imx8qxp-adc: clamping fifo_count leaves FIFO undrained
  in ISR
- [Low] iio: imx8qxp-adc: missing Fixes trailer for commit 0fc3562a993c
--

commit 1b73c2e775d18f8fd2d239f753edfea89bac6ef6
Author: Maoyi Xie <maoyixie.tju@gmail.com>

> iio: adc: imx8qxp-adc: clamp the FIFO count in imx8qxp_adc_isr()
>
> imx8qxp_adc_isr() reads the 5-bit FCOUNT field of the FCTRL register
> and stores that many RESFIFO entries in adc->fifo[]. The array has
> IMX8QXP_ADC_MAX_FIFO_SIZE (16) entries and is the last member of the
> private data, so a count of 17 to 31 writes up to 60 bytes past it.
> This needs an ADC that reports more than 16 entries.
>
> Clamp the count to the size of adc->fifo.
>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

[Severity: Low]
This fixes the unbounded adc->fifo[] write introduced by commit
0fc3562a993c ("iio: imx8qxp-adc: fix irq flood when call
imx8qxp_adc_read_raw()").  Should it include:

  Fixes: 0fc3562a993c ("iio: imx8qxp-adc: fix irq flood when call imx8qxp_a=
dc_read_raw()")

> diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
> index d7cc9774359e3..b5ef5cc6a87c8 100644
> --- a/drivers/iio/adc/imx8qxp-adc.c
> +++ b/drivers/iio/adc/imx8qxp-adc.c
> @@ -269,6 +269,7 @@ static irqreturn_t imx8qxp_adc_isr(int irq, void *dev=
_id)
> =20
>  	fifo_count =3D FIELD_GET(IMX8QXP_ADC_FCTRL_FCOUNT_MASK,
>  			       readl(adc->regs + IMX8QXP_ADR_ADC_FCTRL));
> +	fifo_count =3D min(fifo_count, ARRAY_SIZE(adc->fifo));
> =20
>  	for (i =3D 0; i < fifo_count; i++)
>  		adc->fifo[i] =3D FIELD_GET(IMX8QXP_ADC_RESFIFO_VAL_MASK,

[Severity: Medium]
Does clamping fifo_count before the loop leave unread entries in the
hardware FIFO when FCOUNT is 17 to 31?

imx8qxp_adc_fifo_config() sets the FIFO watermark to 1 (FWMARK =3D 0) with
the watermark interrupt enabled, and the ADC interrupt is level-triggered
high.  Stopping after 16 RESFIFO reads leaves the interrupt asserted
after complete(&adc->completion) wakes imx8qxp_adc_read_raw():

CPU0                              CPU1
imx8qxp_adc_read_raw()
  wait_for_completion...()
                                  imx8qxp_adc_isr()
                                    reads 16 of N entries
                                    complete(&adc->completion)
  pm_runtime_put_sync_autosuspend()
                                  imx8qxp_adc_isr()  <-- IRQ re-enters
                                    adc->fifo[0] =3D ...  <-- data race
  *val =3D adc->fifo[0]
                                    complete(&adc->completion)

The re-entered ISR races with imx8qxp_adc_read_raw() on adc->fifo[0],
posts a spurious second completion, and can issue MMIO reads while
pm_runtime_put_sync_autosuspend() gates adc->clk and adc->ipg_clk.

Draining all fifo_count entries from IMX8QXP_ADR_ADC_RESFIFO while only
storing into adc->fifo[i] when i < ARRAY_SIZE(adc->fifo) would keep the
FIFO empty in one pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-imx8qxp-ad=
c-fifo-count-v1-1-ca11d576d67d@gmail.com?part=3D1
