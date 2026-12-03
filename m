Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291433;
	b=ZHy8UeHQQzyvqhESwzGftiub1vfnw/FUryeNTGbml412Y6cRPFuTdSTHLIsoAFMlJ+NE
	 PROGmmJYM+Atz6L70ksGqgUB4vYgCsrv0ITvxgRtMNcVJjdpnH9gIdfOz9HshlPEFc7te
	 a0Vsmcw42KPbsHKCtBH2b2Hg96jAS56Pn4cEg30Z9TLoztPis5VxSnKjONx0V0tOlmL28
	 rpp2Fy4XxjSrTTY0Nnrbv7gM6ezeo6NmuC6vaaSoLJh3fnT3tnxlfgQ4aG648nWAiGk+5
	 mMph0Ej3VJczoqHrs/6kpFO81kqh8x07iTdGvfilkPWlS8rAsOr+QZkeh/8YLu0yHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sseRZvW60XUdtptVOXpLcC9/U0Z4QiSzdDHKLHa7MFU=;
	b=RZgkV7a6Gzp78dxv/5BTU/qeABdA5dNqqPWFMGDbeNAjoh0im7CQ/4HZVTbGKGlRtAtL
	 lAzYPhFRrQHqpgIYqQc/prx4l7Ob4NQlu4y1yLJZUCpfV16aQ5vfMrFBO7+IXAhDDCubq
	 uEtB6xJfrkr2+QZzDoeVYXScp+jW8MXdfQ8MsBPyPgpDVThrBhedUdWi2eUuQet+uR/LA
	 vsJzOEbHpmj0sgCBWx6Z/UOn6kZ1wjuKkZXvVbWLXkn3MNOu65BUp3CwNV9jDIKeBfmIj
	 Y6aCfgFnevy9RVdFYpLTqLfsmxa4F+ZhjMbYZIxRdJqWyuRlcMHjLiyWZ7m35evld5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxHOyPjD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6107606A33F
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxHOyPjD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AACCA1F00893;
	Thu,  3 Dec 2026 09:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291432;
	bh=sseRZvW60XUdtptVOXpLcC9/U0Z4QiSzdDHKLHa7MFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxHOyPjDOwFEZCuTl18zP8jUu8ZTUhHW7BiHXNrSmi5HTunuEXy5A0PsN9isBNfCa
	 CE/vPSgVdT1Pr8sUINUTgbxXXeRr94pIwi+7jFUsrO/ziT+3nV0dNmKRbwVd5Of1fw
	 ifz22mqI+tUZ4evfvm4Xu9yKDFtbRjFkD9DimGM+FByVqr8YVPh5qq8fVUhn8gxNVb
	 e2l2TaTN9/ycOqLiJfePvxdCcqaLcT3WGN8T/yA5WU58HLWtkR6LF4wQRb4+xtuj5S
	 XjmwHn2E/Vf4RM46BCvix/VBk2ku/ju3cUEGvE9XVNps6JSGdaBjOMktCLeKfbGQTj
	 4h0DNEPPK/xBA==
Message-ID: <sashiko-outbox-247503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] irqchip/imx-intmux: Fix probe error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261203-imx-intmux-v2-3-a6db1eed3b5f@nxp.com>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
 <20261203-imx-intmux-v2-3-a6db1eed3b5f@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:50:32 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] irqchip/imx-intmux: lazy disable_irq() race in
  imx_intmux_probe() rollback
- [Low] irqchip/imx-intmux: missing CHANIER clear in imx_intmux_probe()
  rollback
--

commit 149da065195934513e17f562f9dd9bf36e9b88d8
Author: Peng Fan <peng.fan@nxp.com>

irqchip/imx-intmux: Fix probe error path

This commit unwinds initialized channels, tears down runtime PM, and
reorders clock enablement with runtime PM setup on the imx_intmux_probe()
error path.

> diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-i=
ntmux.c
> index 3b4eb9bd6678b..06cf75a93373b 100644
> --- a/drivers/irqchip/irq-imx-intmux.c
> +++ b/drivers/irqchip/irq-imx-intmux.c

[ ... ]

> @@ -279,6 +285,24 @@ static int imx_intmux_probe(struct platform_device *=
pdev)
> =20
>  	return 0;
>  out:
> +	while (i--) {
> +		/*
> +		 * Mask the parent interrupt and wait for a handler that is
> +		 * already running to finish before its data and mappings are
> +		 * torn down.
> +		 */
> +		disable_irq(data->irqchip_data[i].irq);
> +		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
> +						 NULL, NULL);

[Severity: Medium]
Can disable_irq() leave the parent GICv3 SPI unmasked here and allow
imx_intmux_irq_handler() to race with the rollback?

Neither gic_chip nor gic_eoimode1_chip implements .irq_disable, and
IRQ_DISABLE_UNLAZY is not set on the parent SPI.  disable_irq() ->
__irq_disable(desc, false) therefore does a lazy disable and leaves the
interrupt unmasked in hardware when synchronize_irq() returns.

Because imx_intmux_irq_handler() is a chained handler, it does not check
irqd_irq_disabled() or set IRQD_IRQ_INPROGRESS.
irq_set_chained_handler_and_data() then clears handler_data before
__irq_do_set_handler() masks the IRQ, with no synchronize_irq() after:

CPU0                                CPU1
imx_intmux_probe()
  disable_irq(irq)
    __irq_disable(desc, false)
    /* GICv3 SPI stays unmasked */
    synchronize_irq(irq)
  irq_set_chained_handler_and_data()
    handler_data =3D NULL
                                    imx_intmux_irq_handler()
                                      d =3D irq_desc_get_handler_data(desc)
                                      d->chanidx  <-- NULL dereference
    __irq_do_set_handler()
      mask_ack_irq(desc)

If imx_intmux_irq_handler() reads handler_data just before it is cleared,
it can also keep running unsynchronized while the rollback removes the
domain, disables data->ipg_clk, and devres frees intmux_data, causing a
use-after-free or unclocked MMIO access.

Setting IRQ_DISABLE_UNLAZY before disable_irq(), or calling
irq_set_chained_handler(irq, NULL) followed by synchronize_irq(irq) before
clearing handler_data, would ensure the parent line is masked and drained
first.

> +		for (unsigned int hwirq =3D 0; hwirq < 32; hwirq++)
> +			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
> +							     hwirq));
> +		irq_domain_remove(data->irqchip_data[i].domain);
> +		irq_dispose_mapping(data->irqchip_data[i].irq);
> +	}

[Severity: Low]
Should this rollback loop also clear CHANIER(i) before tearing down each
channel, as imx_intmux_remove() does?

Because irq_domain_create_linear() publishes each channel domain before
later channels are set up, a concurrently probing consumer can map and
unmask a child IRQ on an earlier channel before a later channel fails.

irq_dispose_mapping() -> irq_domain_disassociate() installs no_irq_chip
before masking, so imx_intmux_irq_mask() is not called and those
CHANIER(i) enable bits stay set during rollback and after probe fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-imx-intmux=
-v2-0-a6db1eed3b5f@nxp.com?part=3D3
