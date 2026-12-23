Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007316;
	b=YSkd/zLfinvChKrW6AnmuFVKsJbZa1qhfwqT+HW7tQq82aAQ87OuLhSZ2Bn8j8Cy/I+v
	 mcfc7Jiq3G2Qf0k0GWN6hPkec/W3RRNxWjxB7XBqEhLR/rocyk+plN6yT3G/0OMqFfIT1
	 tycWt/fEfwlAVH6vftfVbF8gN1MoOHzpDtuv8A8HTPffR45A6K8hG65aBqL97sYjWSH3j
	 CaHHOOI7cjinUczsuSuJg1KkD8qPIVwl55LoUVJKvKuqG0gaq9hQfc0m/9QpeGhDOjA3+
	 a3GJ1/Uac8J9jk9DK/GeaFAKZa8b70U/8WRyuOrFzc0Ei+8bI+IImQqy5Vz/48DxSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z+fwfCIQY5BUL7Ugm49gWBr8Iob3veaZjND8BoT3vKI=;
	b=2KqOzOYr4a+U8qNyJwxN5/dRpix4/xianpbvvY38asIdQQHsf3L/xJbsghDWKb6hxvKx
	 yZsb4v5ydXXv8NjS+6b58LFAbxJPv35s9DRljObHnTTxzOyfoZRHp2Z2DeGDV5SgW05IB
	 p8csMSoOURXKcw2mXtC+BUOLAWn+qZPEkQcB9OeqXVJZVPMKZViRPqilD1EAGNkc/JPJq
	 7i2+pRdu1N6BtC9PB7/gS8bKXvw69YhQK7mShMqam3HZ0WDiYVAkt7DjcRzsARju/4Nny
	 1f/tTKx2mflqygm6FrrHFFad1zzS4h/WJOTz03B4SxvrNLjw+j0QPdtuE+Ikd8ns7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNzwfB7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DE7606A334
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 06:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNzwfB7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E181F000D9;
	Wed, 23 Dec 2026 06:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007316;
	bh=z+fwfCIQY5BUL7Ugm49gWBr8Iob3veaZjND8BoT3vKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fNzwfB7woZH4I4o/G2+K5DA6JNcEikEL3k0ulJSi/LnM7f5TT/UdGb7YyVR0w0sul
	 Ybkhwgf+MXwRHzwI8v2S3PK2EkSa+f+PTNcsk0kOb5o5ziq0NlZOsV8vfe5Z05WTYJ
	 bmCpUq7q+K6yqtVvo+i7WncrKXcx+mjDdxOaiW4Lj1jW4j1b+/cSvKbSJWFfnzZjcz
	 Cplw7h194EUq5ik//Rwlr2NsitljfsHvVP9N5JykF9e7sk7DL4SJeHMj5qP5H5nbAW
	 ainojwexfBTpyBgDrfK+UwlMfBu261dNhFnm8kUm9u2PzsERGicCGjx50fJ6sefLE9
	 cOZmWzFHSV4gg==
Message-ID: <sashiko-outbox-285644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pmdomain: imx: gpcv2: Unregister the domain devices
 on errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261223061723.2810326-6-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
 <20261223061723.2810326-6-oss.patchbox@gmail.com>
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
Date: Wed, 23 Dec 2026 06:28:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: imx: self-deadlock in imx_gpcv2_unregister_domain()
  rollback
- [Medium] pmdomain: imx: UAF when imx_gpcv2_unregister_domain() hits
  -EBUSY
- [Medium] pmdomain: imx: resource leak in imx_pgc_domain_remove() on
  rollback
--

commit f8bbbfa51471e36de1031562040e8b4bb0af171a
Author: Yuho Choi <oss.patchbox@gmail.com>

pmdomain: imx: gpcv2: Unregister the domain devices on errors

This commit adds a devm action in imx_gpcv2_probe() to unregister already
added PGC platform devices when probing fails.

> diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
> index f3b805fb11d68..b46074883ce75 100644
> --- a/drivers/pmdomain/imx/gpcv2.c
> +++ b/drivers/pmdomain/imx/gpcv2.c
> @@ -1506,6 +1506,11 @@ static struct platform_driver imx_pgc_domain_drive=
r =3D {
>  };
>  builtin_platform_driver(imx_pgc_domain_driver)
> =20
> +static void imx_gpcv2_unregister_domain(void *pd_pdev)
> +{
> +	platform_device_unregister(pd_pdev);
> +}

[Severity: Medium]
Can calling platform_device_unregister() from probe rollback self-deadlock
in wait_for_device_probe()?

driver_probe_device() holds probe_count incremented across imx_gpcv2_probe()
and its failed-probe devres_release_all() unwind.  Earlier iterations add
child PGC devices that bind imx_pgc_domain_driver and make their managed
fw_devlink consumers available.

CPU0                              CPU1
driver_probe_device(gpcv2)
  atomic_inc(&probe_count)
  imx_gpcv2_probe()
    platform_device_add(pd_pdev)
                                  really_probe(consumer)
                                    device_links_check_suppliers()
                                      /* link -> DL_STATE_CONSUMER_PROBE */
    /* later child fails */
  devres_release_all()
    imx_gpcv2_unregister_domain()
      platform_device_unregister()
        ...
        device_links_unbind_consumers()
          wait_for_device_probe()
            wait_event(probe_count =3D=3D 0)  <-- deadlocks

Because CPU0 itself holds probe_count >=3D 1, wait_for_device_probe() blocks
forever while holding the GPCv2 device lock (and also self-deadlocks on
flush_work(&deferred_probe_work) if imx_gpcv2_probe() is running from
deferred_probe_work).

[ ... ]

> @@ -1593,6 +1598,11 @@ static int imx_gpcv2_probe(struct platform_device =
*pdev)
>  			platform_device_put(pd_pdev);
>  			return ret;
>  		}
> +
> +		ret =3D devm_add_action_or_reset(dev, imx_gpcv2_unregister_domain,
> +					       pd_pdev);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Does reverse-order devres rollback trigger a use-after-free of
struct imx_pgc_domain when pm_genpd_remove() returns -EBUSY?

When a child domain precedes its parent in devicetree (such as pgc_gpu2d
before pgc_gpumix in imx8mp.dtsi), reverse-order rollback unregisters the
parent first.  If a consumer is still attached (for example under
fw_devlink=3Doff), pm_genpd_remove() returns -EBUSY without unlinking it.

imx_pgc_domain_remove() ignores the error, and
platform_device_unregister() then frees pd_pdev->dev.platform_data
(embedding domain->genpd).  Walking gpd_list or detaching the remaining
consumer then dereferences the freed genpd.

[Severity: Medium]
Can back-to-back unregistration of a child and its parent domain leak
clocks, regulators, and runtime PM references in imx_pgc_domain_remove()?

When a parent domain starts off (as with pgc_gpumix on imx8mm, where
bits.hskack is 0), attaching a later child domain in imx_gpcv2_probe()
calls imx_pgc_power_up() on the parent.  That acquires runtime PM,
regulator, and clock references while leaving domain->boot_on false.

On probe failure, unregistering the child only queues power_off_work via
genpd_dev_pm_detach().  Unregistering the parent immediately afterward
cancels that work in pm_genpd_remove(), so imx_pgc_power_down() never runs.

Because imx_pgc_domain_remove() only releases those resources when
domain->boot_on is true, they leak and devres tearing down the enabled
regulator triggers WARN_ON(regulator->enable_count) in _regulator_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223061723.2810=
326-4-oss.patchbox@gmail.com?part=3D2
