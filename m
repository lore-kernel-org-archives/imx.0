Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187500;
	b=0eIv/rEfRP3w76uG6QaqKNgJZadsUkiOVJouTK59ufgYLcHXu1j4Dwgunhj8Pv6kjhPn
	 0kYHCD7UbFkx2NKdkcH0GpmGiIn8l5ypv1d+lAgcVQXhypce6a4NTzTEB1ev39IovuH+i
	 WWsV93qssX97heUJ1UCYusoh3TNytWguz0Ebf1khQxNF1/gXnPF0h3GuxJYh034GOyB1d
	 s7BBXh/LZmJ/uUFVA1xC8jWAq+cgs8AMHLc1ws7UBcZd1SCug8a9qln9z57EqMojodkiL
	 c0C9iZmaZPy/o7Rg2R+g8qEI/jDg9/ivutANffw3pelMJrg9/SI8E8557wLC3YcsysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DkCFayHUibsas53DPANVRjZotN+0pxin92ruLxVtxVo=;
	b=dE3wFyGDELL89llItKVYFA9oYEoBTn4GBmqfM5opzGX9gf1glPqBprIbi0JefWBZxg0a
	 mmPvCwTLL7ctcusgeGB83jNWtTh+UWN5r7IJG4K0seEHzNnJDSu9pU5U97jUq1AJppZ6t
	 5JLqlRwSQJ4yBqBY7YgZIrNQ8oabqOENhJq+EgWnfvTw0JMr/YRUhm4qdiKKXpTrGRxD0
	 qhnpT49HhAw9bFUMOCfEBisuQOmGBYNbw7c6kgomhSVwIkSAmKho8SIABMc18D+pxhczV
	 zeou01puLK+S3m5yx0JaytWXlzCH9rLtv+5qNIbWFOGzuXV2DNoA0kxY2f/vwFTsgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RljJt7hh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA81606A31A;
	Fri, 25 Dec 2026 08:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RljJt7hh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6C61F000D9;
	Fri, 25 Dec 2026 08:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187500;
	bh=DkCFayHUibsas53DPANVRjZotN+0pxin92ruLxVtxVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RljJt7hhzOhg+cm7hq8IxOnnO/BxEYs7rmzt1/rEqFt3Gj8ql4mySueMLT1JUy5iX
	 NbmWQHTiiGPxBXaqtEYsyZjJZesn5tFSyieymyfXlxM+3Njaey+AfAugluRbnBQ6pR
	 PYsolgEMeKQ+cdEdcxIN4C3M6FTAQJ0r7lfsWqoWmmpXB6O38OHPzJFTArhITqbnTr
	 ebViBU14FrcaVVoj7K9wVS8gK7Gq41RqQcudk0nKtENdhJg5bzEwH3N2ySjQGXc8p5
	 c9onKHKi8g3iwpWNAXbkISDg4cBrOkl0CvM3z7g5njxikyws59kHGBgvyi3Q13r0gP
	 AlTEaDBboDFdA==
Message-ID: <sashiko-outbox-288068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] ASoC: fsl-asoc-card: Defer machine probe for jack
 GPIO providers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-5-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-5-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:31:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: fsl-asoc-card: missing Fixes trailer for commit
  de27e0cadcce
- [Low] ASoC: fsl-asoc-card: direct access to private gpio.jack field
--

commit fb04cfa77808c68776321efe8aebedac467f024a
Author: Chancel Liu <chancel.liu@nxp.com>

> ASoC: fsl-asoc-card: Defer machine probe for jack GPIO providers
>
> Looking up a jack GPIO in late_probe can defer card binding without
> leaving the machine device on the driver core's deferred-probe list.
> Binding the GPIO provider later does not trigger an ASoC card retry.
>
> Acquire the optional descriptors before registering the card so the
> driver core can retry machine probe when the GPIO provider binds.
>
> Keep jack creation in late_probe and stop detection before DAPM
> teardown. Use per-card jack notifiers and unregister them after
> stopping detection.
>
> Signed-off-by: Chancel Liu <chancel.liu@nxp.com>

[Severity: Low]
This fixes a deferred-probe regression introduced when jack GPIO lookup
was moved into late_probe().  Should this include:

  Fixes: de27e0cadcce ("ASoC: fsl-asoc-card: Move bound-component setup to =
late_probe")

> diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
> index e0153dbc0b17d..3f2228658798e 100644
> --- a/sound/soc/fsl/fsl-asoc-card.c
> +++ b/sound/soc/fsl/fsl-asoc-card.c

[ ... ]

> @@ -1008,32 +1009,26 @@ static void fsl_asoc_card_free_jack(struct snd_so=
c_card *card)
>  static int fsl_asoc_card_init_jack(struct snd_soc_card *card)
>  {
>  	struct fsl_asoc_card_priv *priv =3D snd_soc_card_get_drvdata(card);
> -	struct device_node *np =3D priv->pdev->dev.of_node;
>  	int ret;
> =20
> -	/*
> -	 * Properties "hp-det-gpios" and "mic-det-gpios" are optional.
> -	 * simple_util_init_jack() checks for the GPIO property and
> -	 * does nothing if it is absent.
> -	 */
> -	if (of_property_present(np, "hp-det-gpios") ||
> -	    of_property_present(np, "hp-det-gpio") /* deprecated */) {
> -		ret =3D simple_util_init_jack(card, &priv->hp_jack,
> -					    1, NULL, "Headphone Jack");
> -		if (ret)
> -			return ret;
> +	ret =3D simple_util_attach_jack_gpio(card, &priv->hp_jack, true, "Headp=
hone Jack");
> +	if (ret)
> +		return ret;
> =20
> -		snd_soc_jack_notifier_register(&priv->hp_jack.jack, &hp_jack_nb);
> +	if (priv->hp_jack.gpio.jack) {
> +		priv->hp_jack_nb.notifier_call =3D hp_jack_event;
> +		snd_soc_jack_notifier_register(&priv->hp_jack.jack,
> +					       &priv->hp_jack_nb);
>  	}
> =20
> -	if (of_property_present(np, "mic-det-gpios") ||
> -	    of_property_present(np, "mic-det-gpio") /* deprecated */) {
> -		ret =3D simple_util_init_jack(card, &priv->mic_jack,
> -					    0, NULL, "Mic Jack");
> -		if (ret)
> -			return ret;
> +	ret =3D simple_util_attach_jack_gpio(card, &priv->mic_jack, false, "Mic=
 Jack");
> +	if (ret)
> +		return ret;
> =20
> -		snd_soc_jack_notifier_register(&priv->mic_jack.jack, &mic_jack_nb);
> +	if (priv->mic_jack.gpio.jack) {
> +		priv->mic_jack_nb.notifier_call =3D mic_jack_event;
> +		snd_soc_jack_notifier_register(&priv->mic_jack.jack,
> +					       &priv->mic_jack_nb);
>  	}

[Severity: Low]
Should fsl_asoc_card_init_jack() avoid inspecting priv->hp_jack.gpio.jack
and priv->mic_jack.gpio.jack directly?

struct snd_soc_jack_gpio marks its jack member as private in
include/sound/soc-jack.h, so reading it couples fsl-asoc-card to
soc-jack.c internals.  A public helper, return value, or card-tracked
state could indicate whether attachment succeeded instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D5
