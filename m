Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187546;
	b=CmiUduzxuN0hj5bOfujLMJoluEOU26WAPy3BzgG1WSll1pNxsqEUqEidDfb9m6IqJ5S8
	 tOYBkuBtTyouY/DUnc7satxXsffLi5x27yfNaJMmJZKgmyPh6NXLNqt6pEbpoam46fCXT
	 sP15BCCAERfhL7lK1ZVZtC+H0m+CJlzg9tlE2tQ5RvodmJmKTQ4ZZOfdZrfwQ3xdB/Hda
	 Znl2YEjHT2Yd8zHLP5ZHksbPO9WmsgQy32C3bv2ch+B4WeaO5f8R11BjZZ1dzU1G5EgBo
	 3TH2RxRdV7xxjqhOQI4gU7uEM5A9HNqN35fKajdBupuWPT1n+p+agVME+QDiNb5/ARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ThAP6W63JNwhG5n/a9TTBy4to1Dm2D+zhOnFSr6fz6I=;
	b=lPPACjpUcBSOJdjS6S7p61TJ5HgO8vorkvJMWzKY7mDBBtnuJg7ahQFYF3PLOt3lQwwD
	 jfFGG4og7Yge/DXSLc9wfLAX3BzoHZkscvs7KlQ9XdWqrlw3uO8QQcKz0GJVVmLTI5J6H
	 e4R0fve3QTN2d62rOGRNypHF6cdhbdoE4e28gey8UMhclzcFZyux4Sb9FKtMt6kDZEqGr
	 CizdTKvdKGaA/U67WLQzSZYpdKIzJUJdi44tcLfxvB1UKJzwYoUYhju9Ou4xhhBnyll6w
	 +ZMG1yS+pA1BhoqBo8o3bGVQfJztDUBvqUfQMNp8LO2RqQSXkdjtid1uc4B1U49hBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVEVFPd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F62D606A31A;
	Fri, 25 Dec 2026 08:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVEVFPd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53761F000D9;
	Fri, 25 Dec 2026 08:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187545;
	bh=ThAP6W63JNwhG5n/a9TTBy4to1Dm2D+zhOnFSr6fz6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GVEVFPd0CEwLkVOoWCcfess7FXgfNPtSHVGfRLvJCCXE7c7uZz449h40AdyKiXISP
	 9j2o4+m/j7QS0JMjaWzycHfLUtMK9sicvhmCQLDcQBBvGuEwJFZEWL9T+GFCsPVCzJ
	 xS/e9YovgZfo093JgGwJvFMvtabg5CjyIDfFWN4eHxl3li0q+8JImUghXFfOYtTRNd
	 twTuE5p+rM7t5xN5irlbjBP4A+Ca4NfLegzaXVg/ozBWU0fo+E5sVtBSB6463Ia8YU
	 +oLyWKHD63RcH1g3I6XrPEe77C+6DmWhQpF8toLbSUH1IeXhs1jVilylT8d2ZmQoSG
	 yPmeeOfkWYVzw==
Message-ID: <sashiko-outbox-288070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] ASoC: jack: Support detection on borrowed GPIO
 descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-3-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-3-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:32:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: jack: snd_soc_jack_attach_gpio() requires setting private
  desc field
--

commit 9896419ca1d124904347218eca7b431b124eddc4
Author: Chancel Liu <chancel.liu@nxp.com>

ASoC: jack: Support detection on borrowed GPIO descriptors

This commit factors out snd_soc_jack_attach_gpio() and
snd_soc_jack_detach_gpio() so callers can enable jack detection on a
caller-owned GPIO descriptor, and reuses them in the existing
GPIO-owning helpers.

> diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
> index dede41f7a1198..b307574cab6d3 100644
> --- a/sound/soc/soc-jack.c
> +++ b/sound/soc/soc-jack.c

[ ... ]

> @@ -302,6 +320,70 @@ static void jack_devres_free_gpios(struct device *de=
v, void *res)
>  	jack_free_gpios(tbl->jack, tbl->count, tbl->gpios);
>  }
> =20
> +/**
> + * snd_soc_jack_attach_gpio - Start detection on a borrowed GPIO
> + * @jack: ASoC jack
> + * @gpio: GPIO with a descriptor already acquired by the caller
> + *
> + * The caller must zero-initialize @gpio before configuring it for the
> + * first attachment and set gpio->desc to an already acquired descriptor.
> + * The caller must serialize attach and detach calls for the same @gpio
> + * and call both from sleepable context.
> + *
> + * After a successful attach, the caller must detach the GPIO before
> + * tearing down the card's DAPM resources, including on bind failure.
> + * The descriptor remains owned by the caller. The descriptor, @gpio
> + * and @jack must remain valid until detach returns.
> + */
> +int snd_soc_jack_attach_gpio(struct snd_soc_jack *jack, struct snd_soc_j=
ack_gpio *gpio)

[Severity: Low]
Should callers of snd_soc_jack_attach_gpio() be setting gpio->desc
directly while it is marked private?

In include/sound/soc-jack.h, desc is in the /* private: */ section of
struct snd_soc_jack_gpio and omitted from its kernel-doc comment, marking
it subsystem-internal and hiding it from generated documentation.

Moving desc out of the private section and documenting it, or passing
struct gpio_desc *desc as a parameter to snd_soc_jack_attach_gpio(), would
keep the public/private boundary consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D3
