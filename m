Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333564;
	b=zli5rrbfQtSupwF06HqolBfjpKiJMcnGAJMXQ6J9ywM4fbCy0unWzBb31kVno+7MuoGp
	 Criuq9zbfBOk0OcLUWXmuv/66Xp6LG5mWIo9JN2PbQcK+ZLMvirBLlGtAgVikz7JGZt2J
	 vKvt2o5A+tH4ZU31CoruHNb0DCF5cjLFvNDxNSKxzvV3Mw7zBdcqBNl8wtwrbv7lNgi8f
	 MbLlOyw8NcgMFYnffAUGfjnGMAoBDY5N3gEkrJHaRc3XH0dJlWi75DP00/riV1ysl3Oyb
	 lExnHjcEhfHj78TAnWWGJOXYPUboUFph3nBPEGgpAzHdq2cH0ml+0bh260LhNLuAx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oJQj0/v2Wx2/Snn4qEhOtS2vh5ONKZb7Y8ab6V3m2IQ=;
	b=4H24Ftam8AeArsXP1s3XmP/hwZ158zi8c9m+Wrqs/AmGzdMPyC5t1+1tZOhsqexITgbh
	 D8k223yTSUc8w8GOJkiMOpucOVRSZ4wkmokslaRlWga5Di3XZA/NGPXmv45O1F0km1HDp
	 Qm8qUPZ8Dz1nzOpTbaiC5BgRg1pfh9vNN0/tOgRsuvNDhD4wrmaWMAAUUbtNgvl+fYdwL
	 xzD9n2Bv8JCVU+mjBwshHFuCfPfhimwhG/8AILNE9ybh91cKh9T6Sb8zQ5oYNoKKpVYlG
	 xrVXntW9V03Oh2cuOO77E6mLjEnkcbLIuyYqjRsUQu6FV1Jfg8OveEiprH4o42C6+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0UpEDcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEE0606A31F;
	Tue, 15 Dec 2026 11:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0UpEDcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6071D1F00936;
	Tue, 15 Dec 2026 11:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333564;
	bh=oJQj0/v2Wx2/Snn4qEhOtS2vh5ONKZb7Y8ab6V3m2IQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W0UpEDcrm6H4G5qW58llj1RP3nvdWg8F2bMMsV5v+AABxdU/yK/ApJknaf9ThCxp7
	 zBKZnm7sT5yRNQ4/vO8Wel8MIsKSvBBa/hpOxFMqDe9q1LBDiJGVVQfosNwSRpTBMe
	 WVSKL05ZoUt7jGrJ5+WODjZ/r/swvP43oX2bclL7GPIniiVy7JoMaKlTZTZKDzN+96
	 C1xHVqVO07rVO808l56MhvINjxBa68qtoGCoLHaFcjrvgJGwVgcmOhLtPWpBIv/L2Z
	 vbfVQiIBQkSdAJPuEPEwpCR+cmos3TH0brkFs9qNi8P4sGIy6Ip/S9I6ktJIC7umw/
	 unRKHSXPmrpDw==
Message-ID: <sashiko-outbox-270474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: dwc3: imx8mp: set needs_full_reinit as true
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yang" <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215111009.3748103-3-xu.yang_2@oss.nxp.com>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
 <20261215111009.3748103-3-xu.yang_2@oss.nxp.com>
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
Date: Tue, 15 Dec 2026 11:19:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc3: imx8mp: unlocked child dwc3 write races with
  unbind (UAF)
- [Low] usb: dwc3: imx8mp: needs_full_reinit write is no-op and lost on
  rebind
- [Low] usb: dwc3: imx8mp: unlocked bitfield write to needs_full_reinit
  after probe
--

commit 2421a4e2ae45999a4311fa6e23b8c1a55914f636
Author: Xu Yang <xu.yang_2@nxp.com>

usb: dwc3: imx8mp: set needs_full_reinit as true

This commit sets dwc3->needs_full_reinit to true in dwc3_imx8mp_probe()
after populating the child dwc3 platform device.

> diff --git a/drivers/usb/dwc3/dwc3-imx8mp.c b/drivers/usb/dwc3/dwc3-imx8m=
p.c
> index ad1d6442bbf98..2eb919935759b 100644
> --- a/drivers/usb/dwc3/dwc3-imx8mp.c
> +++ b/drivers/usb/dwc3/dwc3-imx8mp.c
> @@ -267,6 +267,7 @@ static int dwc3_imx8mp_probe(struct platform_device *=
pdev)
>  	}
> =20
>  	dwc3->glue_ops =3D &dwc3_imx_glue_ops;
> +	dwc3->needs_full_reinit =3D true;

[Severity: Medium]
Can this write to dwc3->needs_full_reinit race with a concurrent child
unbind and trigger a use-after-free?

of_find_device_by_node() pins only the child platform_device, not the
bound dwc3 driver or its devm-allocated struct dwc3.  Since dwc3_driver
allows sysfs unbind without taking the parent device lock, a concurrent
unbind can free struct dwc3 before the write executes:

CPU0                              CPU1
dwc3_imx8mp_probe()
  of_platform_populate()
  dwc3 =3D platform_get_drvdata()
                                  sysfs unbind (dwc3)
                                    device_unbind_cleanup()
                                      devres_release_all()
                                        kfree(dwc3)
  dwc3->needs_full_reinit =3D true;  <-- use-after-free

Holding device_lock(&dwc3_imx->dwc3_pdev->dev) across the drvdata lookup
and struct dwc3 accesses, or passing the property before probe, would
avoid this race.

[Severity: Low]
Does setting dwc3->needs_full_reinit actually take effect on dwc3-imx8mp?

Every consumer (dwc3_suspend_common(), dwc3_resume_common(), and
dwc3_xhci_resume_quirk()) checks (!device_may_wakeup(dwc->dev) ||
dwc->needs_full_reinit).  Only the parent glue device is marked
wakeup-capable here, so device_may_wakeup(dwc->dev) is always false.

This post-probe write is also lost if the child snps,dwc3 device is
unbound and rebound, since dwc3_probe() resets properties to
DWC3_DEFAULT_PROPERTIES.  Conveying it through dwc3_imx8mp_swnode and
parsing it in dwc3_get_software_properties() would keep it across rebinds.

[Severity: Low]
Is this unlocked bitfield write a data race against concurrent readers of
sibling fields in struct dwc3_properties?

needs_full_reinit shares a byte with skip_phy_init and a 32-bit bitfield
word with other property flags in struct dwc3.  By the time
of_platform_populate() returns, dwc3_core_init_mode() has already queued
dwc->drd_work, so __dwc3_set_mode() can read sibling bits concurrently:

CPU0                              kworker
dwc3_imx8mp_probe()
  of_platform_populate()
    dwc3_core_init_mode()
      queue_work(..., &dwc->drd_work)
                                  __dwc3_set_mode()
                                    dwc3_host_init()
                                      if (dwc->skip_phy_init)
  dwc3->needs_full_reinit =3D true;  <-- data race on shared byte

Because this performs an unlocked read-modify-write on the shared
bitfield storage unit, it triggers a data race.  Setting the property
before dwc3_core_probe() runs avoids mutating struct dwc3_properties
after activation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215111009.3748=
103-1-xu.yang_2@oss.nxp.com?part=3D2
