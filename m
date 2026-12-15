Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333299;
	b=wMdw/6diJj4tZ1aKX+oa5R4KzJiGUlyT6bSgZscRKgcQyA3+52KO0m5GByL/FF7stQPH
	 LJt27tRoA/JZQkPxxCZGkQvc4HVJeRh+QAnnwbau/DNIY/8A6pgBbZNUuFYeFbYDseAN3
	 hY7vsBHxJ70LpuyS2cQ5G4nsStGNyb41pwpWy8S8fdgjzuveT5MThrqU3aKDrz54liU4M
	 2N9dn6FSWwy4nKCP0T6lucJYacSdQDphuRRcfA7TH/VbrZGOV88xFLV86WUMBvPl9mf6/
	 Nz6bXzISQJd3nCl2s5bIQCfAJkujiu12Po4VxMdm8FbjPoqN9+HHN+wFbvA0+GvyRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uCHzKN2BBXO4CyUWCCipLBfNrt/k5GoHvQMCb0VEj3s=;
	b=GDGkH7b7ZhEL4wfNG1GcFLnOCwV8oKHlu8tCUGvMqCRhBO8GdNvTFR1BhVdP7hPxR128
	 Khk/NcFWZlNYvKAPPw/Fgv8R8FH3IgWEDLHeTgMOZFZzxeyeHflgerRbpIBWoDjektMm1
	 50s/J/Fs7YHGqzeNEFjrvgkZsd+g+b8EoIrA5HLyu2p6YiN21xFD2RapLqEhkKjPBv3fa
	 nedm+ksKjYZz+1jx7/ZwxkaGruha7zcXq0nynN3xjVnUMEMAjCW7KwOsk942b0h4XuHlt
	 dzitxbMLphZfuCItxXYv7hvrRAFdfkJ3L0Eox5hAJqhZiu0NJBB+WmzzPdgvmJ80a7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWpJ+uwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF4E606A31D;
	Tue, 15 Dec 2026 11:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWpJ+uwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73191F00936;
	Tue, 15 Dec 2026 11:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333299;
	bh=uCHzKN2BBXO4CyUWCCipLBfNrt/k5GoHvQMCb0VEj3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iWpJ+uwGbFByIaggCLCXU0DT52Nd+7wtWfRzqHX704ZkJcPPmubUuHro5ap7hrQXg
	 zXGAwhzdPU0XDIJ+AV+Lsg1GprQ7o96xQyvc4xYnPEoSiCsOj+ciBpn6glIJwbA5Ga
	 493lL8j1FKnvOlwOAiM8oIUcjUAGc9rYcxJY/TN8xcaw+00raHSTTzGkAQ2DcrQa8z
	 Izbkq9Alx29Otic42TMQhDG/IQRZGyxHEFjN4MWxZVoATK00ZyOAaT9vk9SSSRj06n
	 G6fWDIDp6kpCQsDHVKuayRvvJsqRkECFgrMqSr0treW3Fki5yXgDwYoDonTDRwDDAF
	 KCGATJm53vGgg==
Message-ID: <sashiko-outbox-270468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] usb: dwc3: wait for the port to leave RxDetect
 before xHCI reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yang" <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
 <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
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
Date: Tue, 15 Dec 2026 11:14:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc3: dwc3_xhci_resume_quirk() checks host predicate not
  power_lost
--

commit bc219c4ceff5668996cc5018f808acc4ed538dc1
Author: Xu Yang <xu.yang_2@nxp.com>

usb: dwc3: wait for the port to leave RxDetect before xHCI reset

This commit adds a 2 to 2.5 ms delay in dwc3_xhci_resume_quirk() before xHCI
is reset during system resume, giving the USB3 port time to leave RxDetect =
so
a Warm Reset can recover the link.

> diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> index c47a8ed807857..124a959714cb9 100644
> --- a/drivers/usb/dwc3/host.c
> +++ b/drivers/usb/dwc3/host.c
> @@ -83,6 +83,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
>  	hcd_to_xhci_priv(hcd)->power_lost =3D dwc->xhci_power_lost;
>  	dwc->xhci_power_lost =3D 0;
> =20
> +	if (!device_may_wakeup(dwc->dev) || dwc->needs_full_reinit) {
> +		/*
> +		 * The port needs some time to leave RxDetect after host mode
> +		 * is restored. Delay the xHCI reset until the port can enter
> +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> +		 * The following value is tested with i.MX8/9 Soc.
> +		 */
> +		usleep_range(2000, 2500);
> +	}

[Severity: Medium]
Should this check hcd_to_xhci_priv(hcd)->power_lost instead of duplicating
the host-mode suspend condition?

In DWC3_GCTL_PRTCAP_OTG host mode, dwc3_suspend_common() unconditionally
calls dwc3_core_exit() and sets dwc->xhci_power_lost =3D 1 regardless of
device_may_wakeup(dwc->dev) or dwc->needs_full_reinit.

On resume, xhci_plat_resume_common() still resets xHCI because
priv->power_lost is set, but when wakeup is enabled and needs_full_reinit is
false, this check skips the delay and leaves the USB3 link recovery unfixed.

Conversely, if system suspend aborts between xhci_plat_suspend() and
dwc3_suspend_common(), this sleeps unnecessarily even though the core never
lost power and xHCI will not be reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215111009.3748=
103-1-xu.yang_2@oss.nxp.com?part=3D1
