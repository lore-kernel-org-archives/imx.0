Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566142;
	b=SBEOk1IPXmJsAjSnrtlu8cHn5Sjc6Y1Fro/Km4dOuaN0eUXX3HoYWP80f0WPueRj009B
	 Eb5tKcwDoN85tdTcrD5QM8b2IOzHcpnFqEA/DYvyLKKvD2vtGBYqzzJRSnkKHeBk4VHX+
	 3SJF+xAbVvF/mLw1RCEY0HBGWirgDfH5pQzgmJdEGRljeKnleNC8/bNPf/Bi+YrylkPAp
	 ujuGE2oW7bUPwOj7CTS4tYS0g6+OJj/uaLFeyBTOAmn+l9DfHpzk3cF5ByFZ3pqoh4y3I
	 CpCRot3E+P6qRpw1ffo2L8K7mvKSE/OIFPul9/L/+pSB1YikP2mvRmtFr6hkEBeA9Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LENhcEWNLlyws5Lb0Z8ei6sorxq1653p0Lic/CWZiUo=;
	b=sBMUbeBGDq0H1n5RzRPi0+99ousGZdvLQbs8iXQgxKlB3E+cP9De4Y9YotN3MSX8Dyse
	 b2+GKn/ThWf69zc9bsooCANukIOCl6fGf84cbJx4/DfoRCS6LgpvzBqVoigsZW1DGBa+/
	 w954MXsniKRourdya2bYzG/gP9rSSCnoCtptOLLMYHcEGh56DM0KXpD2iu+xXz+cvImAx
	 kEgRYeu9imjhq8g2QN56QsvGmtCTDk8DpKjVRg7ppZESdOisw254eTuOxTxBpeZtmUAdW
	 E16eKzX1wmFg3DG9rEVmTaqmwMKDVPj62oFxe2kDTikCJxIseJriM9WS5qhbI94O+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nyj0d9eO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC5C606A31F
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nyj0d9eO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EAF21F000D9;
	Tue, 29 Dec 2026 17:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566142;
	bh=LENhcEWNLlyws5Lb0Z8ei6sorxq1653p0Lic/CWZiUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nyj0d9eOAx0DcKWboy0NubAayIIs7Ctc17PstIZSU/e9AxCfUKgqUV2mKcCtVGH/k
	 cYZFWYTEqrlVCOhEu3UYwuqwLiPW5BdpO4EXIjdQ2Ot0h65/W8mY7q3akJxnnAkvw5
	 R+C4WxfDoZuZdbLoPBinLki3MGKX/hOH3OLpmYbmXLUHQPweUxbHL5pR22lF40QqKw
	 yDAZlIktZ3+WIJgtgQUw4Ub8giu6yJwI4/bCPt9dxD+R/VNMZHgNBFKtcv9SqL7h8M
	 fzT6W+Vgig9pzllJs/x+xthxqfwG+y5dXm7yaaHii3Eh64++9LP5WPvBq3W0O802c/
	 39DNM8m2yCRJQ==
Message-ID: <sashiko-outbox-291919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] pmdomain: imx8m-blk-ctrl: Run the power notifier
 for boot-on domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
References: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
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
Date: Tue, 29 Dec 2026 17:42:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: imx8m_blk_ctrl_probe() checks boot_on instead of
  bus domain state
- [Low] pmdomain: imx8m-blk-ctrl: missing Fixes trailer for boot-on
  domain bug fix
--

commit 25c624e0cc9cab3c671f69c9df2e64838b57d002
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

> pmdomain: imx8m-blk-ctrl: Run the power notifier for boot-on domains
>
> The power notifier of the blk-ctrl runs when the bus domain is powered
> up. A bus domain left on by the bootloader is not powered up at probe,
> so what the notifier sets up is missing until the domain goes through
> a power cycle.
>
> Run the notifier at probe when a domain is found on.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

[Severity: Low]
This fixes a missing power notifier run for boot-on domains.  Should
this include:

  Fixes: 6317c9946a6a ("pmdomain: imx8m-blk-ctrl: Keep the domains left on =
by the bootloader")

> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 4f961dd74c09b..e1990adb05a14 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> @@ -470,6 +470,10 @@ static int imx8m_blk_ctrl_probe(struct platform_devi=
ce *pdev)
>  			goto cleanup_pds;
>  	}
> =20
> +	/* The bus domain was already on, so the power notifier did not run */
> +	if (boot_on)
> +		bc_data->power_notifier_fn(&bc->power_nb, GENPD_NOTIFY_ON, NULL);
> +
>  	ret =3D of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
>  	if (ret) {
>  		dev_err_probe(dev, ret, "failed to add power domain provider\n");

[Severity: Medium]
Can this still miss running power_notifier_fn() when bc->bus_power_dev
was left on by the bootloader?

boot_on only tracks child domains where imx8m_blk_ctrl_is_off() returned
false.  On variants with boot_state_readable false (such as imx8mm-disp
and the VPU blk-ctrls), or when a bootloader leaves the upstream bus
domain on with child clocks or resets off, boot_on stays 0.

imx_pgc_domain_probe() initializes a boot-on bus domain with stay_on
set, so genpd_power_on() skips GENPD_NOTIFY_ON until sync_state runs.
If a built-in consumer probes before then, the bus domain never
power-cycles and the notifier's hardware setup stays unprogrammed.

Checking whether bc->bus_power_dev was already on (for example via
dev_pm_genpd_is_on() before taking a runtime PM reference) and holding a
runtime PM reference during the direct call would cover this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229173236.4579=
52-1-dario.binacchi@amarulasolutions.com?part=3D1
