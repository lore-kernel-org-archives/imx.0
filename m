Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933527;
	b=jn6zXefv/qyiItXkyHpb/gn6J3O7iXWHd7xK9MKyrUzk/rC01B7fw09ewYnVjSgsSQlr
	 QVFndpmnZWYl2USYOJ3VDgl7AHoPsNjLiAED4MHd1uAxHiDrZP4cd1/DfqEKzN/Lfz58D
	 A2mVFinnoluMlRpP6aZBmxXGc1aE7TFwS7OuiqnKmFHAhcyCr2/DYST+D1wxCmg1Kp/lB
	 pcRqKQEW4FVC4SkPUgKyqV98PkFEz5la6MgQZX6wk66xsAmS/jYbceLxHLkEEWzWORIG0
	 CEt+9AUKZHkdZCDWxSwn6Vn498NAz3NWzOfGKJOYzZd6QAJGtC4ZAqP2YR+jpzKAWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933527;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=2nevblofOipsGHR/DHFAO2CEgpXQeF2GBvKD882HY7A=;
	b=zoW7SOLUI1XrFi6ycRL3fB4f+vCLyaS4qVDLHo7ML6Iprq/Yeu6XEtsw9LHSMwhwRGxT
	 Mxh7iIG/vV6JS04Hae2cKF7+tD+3T0vUf/0jFh5pBy9+84K90vhawPoBrN9QObpPcCDgz
	 nECBhJ7Xty2D5CmiPqfRTuEwDddOF1Fkitfqzhn221rqW/TVhVx4TOXZcQ88drFlY6rTI
	 try/CxLAikczbcJthlPfUoMypcya1xOpUPOqQRowdl5elgf7YNjIWov2mO3aPlvnL+QWr
	 eE05GAFCqt4JjY96j78ykhgzUWO8Nw25bY3I/MKk3c/nYoPixKD+cKfzZmGm4tvkVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EKJm4QG0;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF7C606A6AB
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 09:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF7C606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EKJm4QG0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 31150C07292;
	Tue, 22 Dec 2026 09:58:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A7B9F602E5;
	Tue, 22 Dec 2026 09:58:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 48200103C1A89;
	Tue, 22 Dec 2026 10:58:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797933522; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2nevblofOipsGHR/DHFAO2CEgpXQeF2GBvKD882HY7A=;
	b=EKJm4QG0SlJKAH7evf1TZWJD3tk3Wd4ATLR150Xk4TrIVUAmGQfmSQHcga7/TmlqMEkVC/
	9L3qflXiWpYVWUWfnV8BnLxDoN3IVIEBr4K8KkXh6QjDxf6z/jDCftThh3hi5bW/BDQ/wT
	vAvFMksLWOU+d5avYgca4WtElpWVLXCw+vY8Wh/Kf7ShG6x5X7StHUcyAc457dIZx4kmZT
	5tXDgfAMw6WMDVYZ4D17rlbPrpq5Yin5DL7GIyLpo7lVJu6tCcOvgF+sN2tlM4lS71oq0s
	ESwGxe1epE9E10vgVlLFs1fW2qv1scwDx8QEPmVpl6XuPChaGEZ+2c8S9MIHYQ==
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 10:58:40 +0100
Message-Id: <DNR68OPHHMND.3C8WGL6K9EENG@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 23/32] drm/bridge: ti-sn65dsi83: implement
 .get_next_bridge
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-23-822722850492@bootlin.com>
 <sashiko-outbox-233932@kernel.org>
In-Reply-To: <sashiko-outbox-233932@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Nov 25, 2026 at 7:14 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/bridge: ti-sn65dsi83: use-after-free in
>   sn65dsi83_get_next_bridge()
> --
>
> commit 07f44b5de19c58e65f65432a2a999004dd04f3ae
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> drm/bridge: ti-sn65dsi83: implement .get_next_bridge
>
> This commit implements the .get_next_bridge callback for the ti-sn65dsi83
> bridge driver to return a reference to ctx->panel_bridge.
>
>> diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bri=
dge/ti-sn65dsi83.c
>> index 77ef1613c5f51..9e9cf0dda92d8 100644
>> --- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
>> +++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
>> @@ -295,6 +295,13 @@ static struct sn65dsi83 *bridge_to_sn65dsi83(struct=
 drm_bridge *bridge)
>>  	return container_of(bridge, struct sn65dsi83, bridge);
>>  }
>>
>> +static struct drm_bridge *sn65dsi83_get_next_bridge(struct drm_bridge *=
bridge)
>> +{
>> +	struct sn65dsi83 *ctx =3D bridge_to_sn65dsi83(bridge);
>> +
>> +	return ctx->panel_bridge ? drm_bridge_get(ctx->panel_bridge) : ERR_PTR=
(-ENODEV);
>> +}
>
> [Severity: High]
> Can sn65dsi83_get_next_bridge() cause a use-after-free on
> ctx->panel_bridge?
>
> sn65dsi83_parse_dt() acquires ctx->panel_bridge via
> devm_drm_of_get_bridge() -> drm_of_find_panel_or_bridge():
>
> drivers/gpu/drm/drm_panel.c:drm_of_find_panel_or_bridge() {
> 	...
> 	if (bridge) {
> 		...
> 		*bridge =3D of_drm_find_bridge(remote);
> 		if (*bridge)
> 			return 0;
> 	}
> 	...
> }
>
> When the remote DT node is a non-panel bridge, of_drm_find_bridge() drops
> the bridge reference before returning, so ctx->panel_bridge holds no
> reference.  If the downstream bridge is later removed and freed while
> sn65dsi83 stays bound, drm_bridge_get(ctx->panel_bridge) increments the
> refcount on freed memory and returns a dangling pointer.
>
> Even when the remote node is a drm_panel, devm_drm_panel_bridge_add() is
> registered on ctx->dev after devm_drm_bridge_alloc(), so on unbind devres
> puts ctx->panel_bridge before ctx->bridge is destroyed without clearing
> ctx->panel_bridge; a concurrent holder of ctx->bridge calling
> drm_bridge_get_next() can then access ctx->panel_bridge after its
> reference was dropped.  Acquiring the downstream bridge with
> of_drm_get_bridge_by_endpoint() and storing it in ctx->bridge.next_bridge
> (or releasing it in a bridge .destroy callback) would keep the reference
> alive for the lifetime of ctx->bridge.

This is fixed by another series:

https://lore.kernel.org/lkml/20261217-drm-panel_bridge-remove-devm_drm_of_g=
et_bridge-1-v1-22-ef065e26b301@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
