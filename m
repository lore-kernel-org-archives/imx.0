Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187576;
	b=N2Njka/ZZceCtAwxGOu70vGzsjs3TB9IfyEuaxE84NxC4+kd6hNjfwrUnuN74GORM49f
	 Oo+6BspnYJjxfrkrqAwNnCqqUhV2XFvBfutC95sKowD68lBNkavkyVSMLTU38ItqPng0w
	 5cjoqmkFsagNwHUMjrsg2YKLSuNKqMTXfeSmd9ScYwEC6aPfP6w82HJMyn2v8vBVxd8XW
	 HO8tE4+o3UZNiyUSNruyUzuLBWTHs7t0zVVwW46h6JQAUnUNglszmhhbAYbfWTx+UV6wu
	 Eh2w/INbnKBatnml6uUS/iJJxpGfKJ5wWJUmzqZ/IvjbpAwnJuLWiu7qbDN4JpWOrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QOkhVVXvwvH5/gMze0+slC78EuW9DI6061ai2xAGCcw=;
	b=wyqoxpxlDcGFh6Qqcxaw1Kbint7tuJoITGkuJhT/CtehY7K1/d3D4a7gGitD8arVeyg/
	 r4uLV6oNVjER0KOHoItYlpkP7/CmgAMOEpFW1i3/kf99lCeV7EqIQ/9X4U47u7EpZu5MQ
	 P3ZlYaJ9pVnVcfPqqxoNXu/nrDHQb3eKPYvlKjXce1XSEPyoSL8eMmBIwblB9kYQRCC/+
	 qz9VM340ODLnzRXThhJ+6P5xwVyuZcuEN3XVPHNt+HTIjMG19dplLg27hMzg+xswD3fqF
	 GO0D6lWxi8GELI1FwkWDyP5vPHd6OTu85s2v9+Z/ouAHUeESXYsHVqzerZQ5RtH9+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tq7K9tNx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FC2606A31A;
	Fri, 25 Dec 2026 08:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tq7K9tNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF3A1F000D9;
	Fri, 25 Dec 2026 08:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187576;
	bh=QOkhVVXvwvH5/gMze0+slC78EuW9DI6061ai2xAGCcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tq7K9tNx/U/4GRe4UYC3398aaPGqGbepnJckV2d24KwbQ7WRcxjEADyEr4/DkOQvt
	 HSWF3qkZJLYa9Ioh4/YmKXPfbRWlrKe5JwUm4GQjd40OmzpdGbuGKaEy3ocnu1OQQ5
	 O2jpXRxzwC9dCTOHBeqwDwtPp2Uezg/NnvBOkB9vjK9ASWpTFPBshQodn6b9oK3+7J
	 54aZx4hnnbedyCBHoFjFNkPZmUfp+yjmaCMDDQ6XEJmF/lshH7pgIoeeEfXcrzMFKD
	 lE3CoTCpOnxumAIgnqXmM/VkbEQYdRkKiSm1B7XLdq17i7e47Ls3fVGVDbfp0+SOam
	 DBC5ZBMm6u3lw==
Message-ID: <sashiko-outbox-288071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/8] ASoC: core: Add an early card removal callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-1-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-1-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:32:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: remove_pre() runs after snd_card_disconnect_sync()
- [Low] ASoC: remove_pre() runs unguarded on deferred bind with
  asymmetric locking
- [Low] ASoC: remove_pre() returns int and bypasses soc-card.c wrapper
  conventions
--

commit 0b6a9bdc8c55d0db3e5e5119ea5064fc2ed901c9
Author: Chancel Liu <chancel.liu@nxp.com>

ASoC: core: Add an early card removal callback

This commit adds a remove_pre() callback to struct snd_soc_card and invokes
it in snd_soc_card_cleanup_resources() after snd_card_disconnect_sync() and
before snd_soc_dapm_shutdown().

> diff --git a/include/sound/soc.h b/include/sound/soc.h
> index b8703e4ee66bf..6ad333b9b6f66 100644
> --- a/include/sound/soc.h
> +++ b/include/sound/soc.h
> @@ -969,6 +969,8 @@ struct snd_soc_card {
>  	int (*probe)(struct snd_soc_card *card);
>  	int (*late_probe)(struct snd_soc_card *card);
>  	void (*fixup_controls)(struct snd_soc_card *card);
> +	/* Before DAPM teardown, including after a failed bind. */
> +	int (*remove_pre)(struct snd_soc_card *card);
>  	int (*remove)(struct snd_soc_card *card);

[Severity: Low]
Should remove_pre() return void instead of int?

snd_soc_card_cleanup_resources() returns void and cannot abort teardown
or propagate errors, so any negative return value is only logged and
discarded.

If an int return is kept, calling it through a snd_soc_card_remove_pre()
helper with soc_card_ret() would match the other struct snd_soc_card
callbacks in sound/soc/soc-card.c and include card->name in error logs.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 5cb6d11ce60ca..4f2e8c30c8854 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -621,6 +621,13 @@ static void snd_soc_card_cleanup_resources(struct sn=
d_soc_card *card)
>  	if (card->snd_card)
>  		snd_card_disconnect_sync(card->snd_card);
> =20
> +	if (card->remove_pre) {
> +		int ret =3D card->remove_pre(card);
> +
> +		if (ret < 0)
> +			dev_err(card->dev, "ASoC: remove_pre failed: %d\n", ret);
> +	}
> +
>  	snd_soc_dapm_shutdown(card);

[Severity: Medium]
Can calling card->remove_pre() after snd_card_disconnect_sync() cause a
use-after-free on jack->input_dev?

snd_card_disconnect_sync() calls snd_jack_dev_disconnect(), which
unregisters or frees jack->input_dev before setting it to NULL.

Because card->remove_pre() has not yet stopped jack IRQs or canceled
delayed work, a concurrent jack event can reach snd_jack_report() and
call input_get_device(jack->input_dev) without jack->input_dev_lock:

CPU0                              CPU1
snd_soc_card_cleanup_resources()
  snd_card_disconnect_sync()
    snd_jack_dev_disconnect()
      input_unregister_device(
          jack->input_dev)
                                  jack IRQ / work item
                                    snd_soc_jack_report()
                                      snd_jack_report()
                                        input_get_device(
                                            jack->input_dev)
                                          <-- use-after-free
      jack->input_dev =3D NULL
  card->remove_pre(card)

snd_card_disconnect_sync() also waits for all open /dev/snd/* file
descriptors to close, leaving jack IRQs active on a disconnected card.
Calling card->remove_pre() before snd_card_disconnect_sync() would
quiesce jack event producers before disconnect begins.

[Severity: Low]
Can card->remove_pre() run before snd_card_new() or any probe callback,
and with inconsistent locking?

Unlike snd_card_disconnect_sync() and snd_soc_card_remove(),
card->remove_pre() runs unconditionally.  If snd_soc_card_bind() fails
early with -EPROBE_DEFER before snd_card_new(), card->remove_pre() is
invoked on every rebind retry while card->snd_card is still NULL.

The locking context also differs between callers: snd_soc_card_bind()
holds both client_mutex and card->mutex across cleanup, whereas
snd_soc_card_unbind() holds only client_mutex.  Callbacks cannot take
card->mutex without deadlocking on bind failure, nor assume it is held.

Guarding card->remove_pre() on card->snd_card and documenting the
asymmetric locking and idempotency requirements in include/sound/soc.h
would prevent spurious pre-probe calls and clarify the contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D1
