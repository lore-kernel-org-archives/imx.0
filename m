Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913408;
	b=HxiSgjsaOZGvT6oX16lWrtkl4wUPI2nIqg1yyDg7eUqt3QD0uwe1Dcy5AqQqEYupulag
	 Mm+pcLOVKwOUhsSAdxZ677vaZu6ibn+eHpwmphjgS4K6kWAIuWALQGDCR4qwGBQXMJNDu
	 hd1HVmvC/vVl0v+7D9OHo/SFuF9cttwO208U4fvZsmMG/dKqPRxkTxrXuCCN+or4kF9vj
	 cuAs1pL51O7CSwFZvJZscYk5C+qwB8NEJDJN6W3DcvP25o5g17UZwGVwUtURC6iQcxu53
	 Q2FzGBisa3ppHGEjOJG4ksJyIKtyPuKl7DTdziZShDeVh7O5SCdFHab6hrHsP8Pj6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xDICcxZIaPUYCwbL/VJwyAVdjbmfRZgabKWLAMD2qPM=;
	b=tNB573PxS5UJ/j/gjqiRD7Xi/eKuQSz/2mfWMWI4e+82uEDtymbLEABEQ1UmrdZ3b0ra
	 nmPigvvb/lLDudrinThczRRquG18oMdjvmQkMn/K9gSEQFuiFwLlF/cK9zEuhbAV5pa1H
	 hBXoc04F8l9yWgk2XwmztbN05YWKYScR17nzBL7DGX2upjkkXJUvpHcgGNsglqoV5pVIZ
	 pQSoUz1sFV2Rkx9vCw0rMY3r9565fBdIwaVoyI8+4tkqxufO6yLSy3b2NHtUiAyxFYHwX
	 o0P8z5L/hhnuDULsKTOH15GOTbKT2cO5Wauqij2ZrY795D+aSGqoToUngA2hzB9FW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6ZXj9Du;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8612606A325
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6ZXj9Du
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A211F00A10;
	Thu, 10 Dec 2026 14:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913408;
	bh=xDICcxZIaPUYCwbL/VJwyAVdjbmfRZgabKWLAMD2qPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G6ZXj9DuC/kgxN2e6TuXG3nDWTGBpfvLosGQ9Pv/mQwKeCDjsS//Re7daAUxl3QU3
	 M3iI5XSfWVujiyJXwSEmhCF990o95fhGHGmCtuPZq/8mhcnawhwz8aVcFTJUp3lL5J
	 31XWejELPk5rNTwUmgnBn9qzVED/GJ6VwCz7OeIGfGD9DsLZ7CDbdtmDsRZ80AB/CE
	 Sx/XTNP+o5gYBD1rk901OJQbo+jASPWhTxrf6gaRGoNfT6kIXv/sFBm4nSKzYDEq30
	 nz63oBFLu4dS/VRrE5md6H2xPyZ08x+ZN/9Lx9Do8J1ZxWUoyn157MDYTvN2P5Lll2
	 3LYXYb4BGsYtQ==
Message-ID: <sashiko-outbox-261313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] ptp: netc: Clear TMR_OFF when reinitializing the
 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261209143615.312548-1-stefan.ghetu@nxp.com>
References: <20261209143615.312548-1-stefan.ghetu@nxp.com>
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
Date: Thu, 10 Dec 2026 14:36:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ptp: netc: duplicate netc_timer_offset_write() calls in
  netc_timer_init()
- [Low] ptp: netc: commit message references non-existent resume path
--

commit b0098b33da4ae22f69dda699d1a504755433075a
Author: Clark Wang <xiaoning.wang@nxp.com>

ptp: netc: Clear TMR_OFF when reinitializing the timer

This commit adds a write of 0 to TMR_OFF after programming TMR_CNT in
netc_timer_init() so that the timer clock domain refreshes its internal
offset copy after a warm reset.

> netc_timer_init() writes TMR_OFF before reprogramming TMR_CNT, so the
> stale internal copy is not refreshed. This can bring the PTP clock back
> with an old offset on reinitialization paths such as resume.

[Severity: Low]
Is the reference to resume accurate here?  netc_timer_driver does not
implement any suspend or resume callbacks, and netc_timer_init() is only
called from netc_timer_probe().  It would be clearer to describe the actual
reinitialization paths, such as probe after a warm reset or driver rebind.

[ ... ]

> diff --git a/drivers/ptp/ptp_netc.c b/drivers/ptp/ptp_netc.c
> index 1a327a7561e39..0cf34ec01d39c 100644
> --- a/drivers/ptp/ptp_netc.c
> +++ b/drivers/ptp/ptp_netc.c
> @@ -787,6 +787,7 @@ static void netc_timer_init(struct netc_timer *priv)
>  	ktime_get_real_ts64(&now);
>  	ns =3D timespec64_to_ns(&now);
>  	netc_timer_cnt_write(priv, ns);
> +	netc_timer_offset_write(priv, 0);

[Severity: Low]
Can the earlier netc_timer_offset_write(priv, 0) just before
ktime_get_real_ts64(&now) be moved here instead of leaving both calls in
place?

Nothing between the two calls reads TMR_CUR_TIME or depends on TMR_OFF
being zero, since the PTP clock is not registered yet and interrupts and
FIPER channels are disabled.  If the hardware actually requires two writes
bracketing TMR_CNT, a brief comment explaining why would help.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143615.3125=
48-1-stefan.ghetu@nxp.com?part=3D1
