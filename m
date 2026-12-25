Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187638;
	b=e4GIHv1L4MSegSlZBNGgLbXPt/6dQEzxBbspFv2uXA+v707DmbSHloofM2UM0OKTV4zg
	 hX44bplsuke+T82KFCQOS3TARZjV3PE04JBSxX+ckzjPCbwvbmiK06ssoxBrC8u83t8+g
	 pL2EuvHHGvXBfjf42FcBPz5FcewjSxM4fLXlxJdFlaDalEfHjExqqsiIlNXZCc+lgNhtV
	 pHNDoYG1gtg6u1vQwZIAvxdFF1d96AsyM2A4GxR03WcwJipwLkcscJi94aZPeE4Db/EOH
	 mMRCEZC1mX1eBs1M5RpT7iCK2W+gNg6Jdxb42nQD3AhnZOczIVELYhGBY8JOp6Qgr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tFC4XHgIExscPlDwZUOB8sydlQtTegZx2Jx7tJ5tu8o=;
	b=xArUZzVJPOtsobCVZooA2W8sFoBbGXY4NpX9oB9hS9LVx2RYKf1me9RCEf419CX0ZUuW
	 20TAfjl3emAZDiBEHQM4zLJ5xBCnnn0PsDQoqb5uHHW5YQGcxqphu2MzacadYnhFjZbf9
	 UJglW9gvKtabGAtBZwYbWt+SVYO5IfXCus/HulOlf38NzPSaUK9D8ETkzEnFadreFRPV0
	 NhNFHorZFpcHjHmTvfGuT86WfLfNs73Y5XyZfn7mhWaYTB/bAHHmZu8ArHJDUtvUJN9Kl
	 JxjIDuUTF2LpYgLkYhw339ZFem7W7azPXGLFelKitaHyXkB3qoRbZJKvF50wgU7KP0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8DNprB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E276606A320;
	Fri, 25 Dec 2026 08:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8DNprB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B719D1F000DA;
	Fri, 25 Dec 2026 08:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187637;
	bh=tFC4XHgIExscPlDwZUOB8sydlQtTegZx2Jx7tJ5tu8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8DNprB5fiYv9zsCE83p0s26ut75A7QNaD9ntYavW+OPePu5dv1TQJ2sPoP6RJNU4
	 kRm5+QRmmUwV6mq3QaQdGOwAp2aJQwV29jm0T8a+fgccxUiTmWxsqMONkD/lVG00Ci
	 3+JxMIiU2LXdVp0o6b62jiLNF7IIr34xFxKjMvvgh2oH4HymBlu0GRmeKWrCMlmXo+
	 Bleo5pe4Gc1Vjat6PULFotpPIikXWUdZwd0DL0NmvACn4uItOjC7s9MNJLhJ6qceyz
	 bf7+rUwhY5WwX+zBzm88ijFnlLouu9YCz+b+qedEf5T0HkiD8TClyllX6AiWKy+UvJ
	 /mp3UNVYAI8tQ==
Message-ID: <sashiko-outbox-288073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] ASoC: generic: Separate jack GPIO acquisition from
 card binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-4-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-4-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:33:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: generic: double dev_err_probe() overwrites jack GPIO
  deferral reason
--

commit b84ebfa26ab1d772bdc14b8e20a93e2dab3aa864
Author: Chancel Liu <chancel.liu@nxp.com>

ASoC: generic: Separate jack GPIO acquisition from card binding

This commit moves optional headphone and microphone jack GPIO acquisition
into machine probe via simple_util_get_jack_gpio(), and splits jack
attachment and detachment into card probe and remove_pre hooks.

> diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/si=
mple-card-utils.c
> index 17ef467039a72..2235bf05f7a5c 100644
> --- a/sound/soc/generic/simple-card-utils.c
> +++ b/sound/soc/generic/simple-card-utils.c
> @@ -833,13 +833,79 @@ int simple_util_init_jack(struct snd_soc_card *card,
>  }
>  EXPORT_SYMBOL_GPL(simple_util_init_jack);
> =20
> -void simple_util_remove_jack(struct simple_util_jack *sjack)
> +int simple_util_get_jack_gpio(struct device *dev, struct simple_util_jac=
k *sjack,
> +			      bool is_hp, const char *prefix)
>  {
> +	const char *name =3D is_hp ? "Headphone detection" : "Mic detection";
> +	struct gpio_desc *desc;
> +	char prop[128];
> +	int ret;
> +
> +	if (sjack->gpio.desc)
> +		return 0;
> +
> +	snprintf(prop, sizeof(prop), "%s%s", prefix ?: "",
> +		 is_hp ? "hp-det" : "mic-det");
> +	desc =3D devm_gpiod_get_optional(dev, prop, GPIOD_IN);
> +	if (IS_ERR(desc))
> +		return dev_err_probe(dev, PTR_ERR(desc), "Failed to get %s GPIO\n", pr=
op);
> +	if (!desc)
> +		return 0;
> +
> +	ret =3D gpiod_to_irq(desc);
> +	if (ret < 0) {
> +		if (ret =3D=3D -EPROBE_DEFER) {
> +			ret =3D dev_err_probe(dev, ret, "Failed to map %s GPIO to IRQ\n", pro=
p);

[Severity: Low]
Does the err: path in the callers overwrite the deferred probe reason
recorded here?

audio_graph_parse_of(), audio_graph2_parse_of(), and simple_parse_of() all
jump to err: on failure and call dev_err_probe(dev, ret, "parse error\n").
On -EPROBE_DEFER that replaces the GPIO or IRQ reason in devices_deferred,
and on other non-ENOMEM errors it logs a second dev_err() message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D4
