Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594811;
	b=tvRIYvA9//D/2dbZHQETaEMrmhkfizQHwXaBw2pwLgTcqq6AaMi35J6IsOlmhKA2kpS6
	 AeP03EfZpb3m6+dwCahbalXV4MFXGkalOfVUEt0mqb5d6RkAiJBIvsthTTwBj7r2do4Ix
	 72zVUe6hwDkOdEWTlLISl4JKv4+tsHw3wg/emNYX9JFFj8PPx6jJBJX1BFzjYGp5Vio55
	 1UqkjvMp18yOio1nHqxOKRzaYzsPbeU26C0cB6Xx/21GCa/qb06obIsougrBcgAHZHGDE
	 ewtM3Ee7Xe3lclocuzXWP6IpM0FugWWAQPWkRU1adAbYaOJwLx8RHwZYMsEaIqXSOQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h46gx38BgmE1h/YyX9iR5m9OpsBe6nExBSOIsNHi3lE=;
	b=q6Wg3lLCLEk7eVln/S5SOlbIvXG/PGoMvomf3oHz04m2YpbUYuxsJ6JMeUVr3Bm9zGYk
	 JYjPmKadvK4rlE+yTJp5zTNYaEPGyvIkgp94JAgn6YIC7IZGQaD+9J8xJxi+4jGWTPUNy
	 WE6Uzwl8jhLmgEDM38T30ZHaTly5kG5CMEP3E1xqXs2PGHHlo+CMNLCLIBipCTsWw+zoD
	 JcLNBffTtz2XQEYLwQYUvY6mpx9NKq3+9lFHc9EltGxA7J/8OAu8J8Tj5ICTzzgFFBG0I
	 J7Ty3WQfor5j55OCQEGLP15jmdAUf0zeUhuYdkuvNR9Ly98ohu9Abey2PI4lx/jJ5TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIwagfZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD89606A31F
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 22:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIwagfZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A061F0092B;
	Sun,  6 Dec 2026 22:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594811;
	bh=h46gx38BgmE1h/YyX9iR5m9OpsBe6nExBSOIsNHi3lE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIwagfZ5J7nCvxSZLJK0F5KS5eGCzQDSHC7TjUF/iZul49YAbM/e9loMXuPlYQSNP
	 jqseYPqB5XZzmPa8PJsxdsHf78QG86I+Y4NiefkAApu79DtnoWJhrV1ieC3bqncwly
	 QHlz96XoyOgeVTX2o3ljPNt7nnNwW5zvpBXUAdvbaBwHE4yW2s8YZTBx2bsnM+T/9o
	 0z9/eHAvUBHaxPYZIDfteCI3GaF3U5Ql3qjHsVCsjCSJevL/Ippa8b9MkmaJphUSIk
	 uRgaPAk8CFyCFppQ/v951+6zl2fLzPcQUwy+r/SrZ9FimDkLkTEyi8Bqh9g4XeOOlX
	 k171Z8tR50gxg==
Message-ID: <sashiko-outbox-252946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] irqchip/imx-irqsteer: Use the implicit irq mapping
 disposal on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Radu Rendec" <radu@rendec.net>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-irq-rm-mappings-v1-2-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
 <20261206-irq-rm-mappings-v1-2-47f61a6ef487@rendec.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:06:50 +0000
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
- [Medium] irqchip/imx-irqsteer: pm_runtime_put_noidle() runs before
  child IRQ disposal
- [Low] irqchip/imx-irqsteer: data race on domain->flags in
  imx_irqsteer_probe()
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] irqchip/imx-irqsteer: unhandled zero mapped IRQs in
  imx_irqsteer_probe() [1]
--

commit 7e35bdc926f01f31b0d06577085983655d5da0fd
Author: Radu Rendec <radu@rendec.net>

irqchip/imx-irqsteer: Use the implicit irq mapping disposal on remove

This commit sets IRQ_DOMAIN_FLAG_RM_MAPPINGS on the irqsteer IRQ domain
in imx_irqsteer_probe() and removes the open-coded child IRQ mapping
disposal loop from imx_irqsteer_remove().

> diff --git a/drivers/irqchip/irq-imx-irqsteer.c b/drivers/irqchip/irq-imx=
-irqsteer.c
> index d005edf1d80e7..09800267dbce2 100644
> --- a/drivers/irqchip/irq-imx-irqsteer.c
> +++ b/drivers/irqchip/irq-imx-irqsteer.c
> @@ -252,6 +252,7 @@ static int imx_irqsteer_probe(struct platform_device =
*pdev)
>  		dev_err(&pdev->dev, "failed to create IRQ domain\n");
>  		return -ENOMEM;
>  	}
> +	data->domain->flags |=3D IRQ_DOMAIN_FLAG_RM_MAPPINGS;

[Severity: Low]
Can setting data->domain->flags here race with concurrent readers?

devm_irq_domain_create_linear() publishes the domain via
__irq_domain_publish() before returning, exposing it on irq_domain_list
and in debugfs.  A concurrent caller of irq_create_fwspec_mapping() or a
debugfs reader in irq_domain_debug_show_one() performs unlocked plain
reads of domain->flags, creating a KCSAN-detectable data race with this
plain read-modify-write.

Passing IRQ_DOMAIN_FLAG_RM_MAPPINGS through struct irq_domain_info to
devm_irq_domain_instantiate() would set the flag before the domain is
published.

>  	irq_domain_set_pm_device(data->domain, &pdev->dev);
> =20
>  	for (i =3D 0; i < data->irq_count; i++) {

[Severity: High]
This problem wasn't introduced by this patch, but can this loop [1]
let imx_irqsteer_probe() succeed when zero parent IRQs are mapped?

If irq_of_parse_and_map() returns 0 on the first iteration because the
parent interrupt controller has not probed yet or the devicetree lacks
valid parent interrupts, the loop breaks and probe still returns 0.  The
IRQ domain is then registered with no chained handlers attached, leaving
child interrupts silently unserviced.

> @@ -290,9 +291,6 @@ static void imx_irqsteer_remove(struct platform_devic=
e *pdev)
>  		irq_dispose_mapping(irqsteer_data->irq[i]);
>  	}
> =20
> -	for (unsigned int hwirq =3D 0; hwirq < irqsteer_data->reg_num * 32; hwi=
rq++)
> -		irq_dispose_mapping(irq_find_mapping(irqsteer_data->domain, hwirq));
> -
>  	if (ret >=3D 0)
>  		pm_runtime_put_noidle(&pdev->dev);
>  }

[Severity: Medium]
Does deferring child IRQ disposal to devm_irq_domain_remove() allow
ipg_clk to be disabled twice during unbind?

Previously, imx_irqsteer_remove() disposed all child IRQ mappings while
pm_runtime_resume_and_get() still pinned the runtime PM usage count.
Now pm_runtime_put_noidle() drops the usage count to 0 before
devres_release_all() disposes the mappings, while runtime PM is still
enabled and child IRQ descriptors remain live:

CPU0                                CPU1 / kworker
imx_irqsteer_remove()
  pm_runtime_put_noidle()
                                    disable_irq()
                                      imx_irqsteer_irq_bus_lock()
                                        pm_runtime_get_sync()
                                      imx_irqsteer_irq_bus_sync_unlock()
                                        pm_runtime_put_autosuspend()
                                    pm_runtime_work()
                                      imx_irqsteer_suspend()
                                        clk_disable(ipg_clk)
devres_release_all()
  devm_irq_domain_remove()
    irq_domain_dispose_mappings()
  pm_runtime_disable_action()
  devm_clk_release()
    clk_disable_unprepare(ipg_clk)  <-- unbalanced clk_disable()

Because use_autosuspend is never enabled on this device,
pm_runtime_put_autosuspend() queues an immediate runtime suspend.
imx_irqsteer_suspend() then drops ipg_clk's enable count to 0 before
devm_clk_release() calls clk_disable_unprepare(), triggering an
unbalanced clock disable warning in clk_core_disable().

[1] https://sashiko.dev/#/bug/linux-abc11afc-ed41-41b7-b628-82536ab4bba1

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-irq-rm-map=
pings-v1-0-47f61a6ef487@rendec.net?part=3D2
