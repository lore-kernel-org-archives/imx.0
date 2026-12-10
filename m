Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904474;
	b=uIibhKYxcCnaMbR82PHw/PnwBTeoNlCg+EimBDwhDHPC1IQbbKOOHl/T9Og9AGifA/Ue
	 kkX5MmSPQrCU0em9RHwpFTAtdyeXw7KfpjYqUXR/DxmEOMIhf/oIVnn3sEmoz0mqW72q3
	 i66W15pMCgiKX3uAQzGljX8BMVQi2trEMALXwM5pEYp0pJar6o8IXdSj6q06xeYkSkTic
	 w1pNxV7FDWc2428nPDzVNFUaTajzsqlPYI3FDnUBGJ7xcTHMWgPgh+6lFRXMzVmYF2+rc
	 b47e7/rbkqJsYeTReHMzTRSnjzETAMWJ9g9ooV54FZIhd0V5zRTfAf6QLWZM/h/6lYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904474;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=6+nZdF8F8kmeU9pGmfQ+BLPe/fIdnSJlbSSELtApIDs=;
	b=Wr42nE5zQgOSt7PD4iCzImTVLqHSmLAee2uQ5+n25cUoEwtxziunLm4N9bEcyWw5Luvk
	 LxNVIpvi1HyWBfzDiwGOLkIJacZR+e+YHxCXzpCK4Fc0hA3cl0oIETaeWkTkhLoGuJGKH
	 NOaPOL7oAJL+1wIK5/5ocb1W81aw4AEs8hbeXIw80y+glKXloy4tL824rIbhEBpf8TcMa
	 P4inOvu0n0pnlc8qchK//bW8QWoLNuGJIoAx9Zr5jSgxkvGci5+xkErba9/+fsQsAYgcd
	 yEEXxtIy15BMbslH++M/IO/Nul1i2BS4k8de05FEnzvmuouHKTaWFlO5DJe3l/VEfpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UFJ1OGcR;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F873606A31D;
	Thu, 10 Dec 2026 12:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F873606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UFJ1OGcR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 79BA94E418F9;
	Thu, 10 Dec 2026 12:07:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45E85604ED;
	Thu, 10 Dec 2026 12:07:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5D13311ED1242;
	Thu, 10 Dec 2026 13:07:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796904467; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6+nZdF8F8kmeU9pGmfQ+BLPe/fIdnSJlbSSELtApIDs=;
	b=UFJ1OGcR/oTVdnF3y1afZWEzIvNkHQEY/Qgx/V6pZqaaAZ0pwpJHIKFkDhqwmJi759wFOj
	ShNzOTJZbpDXMp3TKfZYXF9al+zPXk9IXk2LdbUmVVZ8wXQg4UnjBBb5WrMukVECKJ3WuE
	2hAnMYheTSIKUigH9stsJEEKo3L3X5xqxgyng2/SZxKwEg50HDi5xEBTo6hoU7DNbTsOO5
	l5JkUxwn/qfSZtzHxUNMC4HN9nGJ2pQLEdKghXCrt2b5gVF8uPInUKN2RWodc9cD30SGxo
	Isk/MOza8YQJ9dIFuBePio/wJz8MpAIevXJm6gvb0MJOfQDzfGgDY6yv9JXjsA==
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
Date: Thu, 10 Dec 2026 13:07:43 +0100
Message-Id: <DNH1GYJGW2B4.6O5QWU2DDOYU@bootlin.com>
Subject: Re: [PATCH v4 14/32] drm/bridge: ti-sn65dsi86: protect device
 resources on unplug
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
 <sashiko-outbox-233947@kernel.org>
In-Reply-To: <sashiko-outbox-233947@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Nov 25, 2026 at 7:16 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/bridge: ti-sn65dsi86: release action registered on wrong
>   device
> - [High] drm/bridge: ti-sn65dsi86: unprotected HPD and debugfs callbacks
>   on unplug
> - [Medium] drm/bridge: unchecked devm_add_action() in
>   ti_sn_bridge_atomic_pre_enable()

...

>> @@ -1176,26 +1188,57 @@ static void ti_sn_bridge_atomic_enable(struct dr=
m_bridge *bridge,
> [ ... ]
>> +static void ti_sn_bridge_release_resources(void *data)
>> +{
>> +	struct ti_sn65dsi86 *pdata =3D (struct ti_sn65dsi86 *)data;
>> +
>> +	if (!pdata->refclk)
>> +		ti_sn65dsi86_disable_comms(pdata);
>> +
>> +	pm_runtime_put_sync(pdata->dev);
>> +}
>>
>>  static void ti_sn_bridge_atomic_pre_enable(struct drm_bridge *bridge,
>>  					   struct drm_atomic_commit *state)
>>  {
>>  	struct ti_sn65dsi86 *pdata =3D bridge_to_ti_sn65dsi86(bridge);
>> +	int idx;
>> +
>> +	if (!drm_bridge_enter(bridge, &idx))
>> +		return;
>>
>>  	pm_runtime_get_sync(pdata->dev);
>>
>>  	if (!pdata->refclk)
>>  		ti_sn65dsi86_enable_comms(pdata, state);
>>
>> +	devm_add_action(pdata->dev, ti_sn_bridge_release_resources, pdata);
>
> [Severity: Medium]
> Does an allocation failure in devm_add_action() leak the runtime PM
> reference and comms state?
>
> If devm_add_action() fails with -ENOMEM, ti_sn_bridge_release_resources()
> is never queued, so a later ti_sn_bridge_atomic_post_disable() hits
> WARN_ON(IS_ERR(dr)) in devm_release_action() and skips releasing the
> resources.  Using devm_add_action_or_reset() would run
> ti_sn_bridge_release_resources() immediately on failure.

This is theoretically true, but small allocations cannot fail in the
practice, so I'm not going to introduce more complex code to keep track of
a failure that cannot happen in the real world.

However I'm switching to devm_add_action_or_reset(), because that's a very
cheap change.

>> +
>>  	/* td7: min 100 us after enable before DSI data */
>>  	usleep_range(100, 110);
>> +
>> +	drm_bridge_exit(idx);
>>  }
>>
>>  static void ti_sn_bridge_atomic_post_disable(struct drm_bridge *bridge,
>>  					     struct drm_atomic_commit *state)
>>  {
>>  	struct ti_sn65dsi86 *pdata =3D bridge_to_ti_sn65dsi86(bridge);
>> +	int idx;
>> +
>> +	if (!drm_bridge_enter(bridge, &idx))
>> +		return;
>>
>>  	/* semi auto link training mode OFF */
>>  	regmap_write(pdata->regmap, SN_ML_TX_MODE_REG, 0);
>> @@ -1204,17 +1247,21 @@ static void ti_sn_bridge_atomic_post_disable(str=
uct drm_bridge *bridge,
>>  	/* disable DP PLL */
>>  	regmap_write(pdata->regmap, SN_PLL_ENABLE_REG, 0);
>>
>> -	if (!pdata->refclk)
>> -		ti_sn65dsi86_disable_comms(pdata);
>> +	devm_release_action(pdata->dev, ti_sn_bridge_release_resources, pdata)=
;
>
> [Severity: High]
> Should ti_sn_bridge_release_resources() be registered on
> &pdata->bridge_aux->dev instead of pdata->dev?

Yes, fix queued for v5.

>> @@ -1475,7 +1535,7 @@ static void ti_sn_bridge_remove(struct auxiliary_d=
evice *adev)
>>  	if (!pdata)
>>  		return;
>>
>> -	drm_bridge_remove(&pdata->bridge);
>> +	drm_bridge_unplug(&pdata->bridge);
>
> [Severity: High]
> Are ti_sn_bridge_hpd_enable(), ti_sn_bridge_hpd_disable() and status_show=
()
> still exposed to device resource accesses or runtime PM leaks on unplug?
>
> In DisplayPort mode with an IRQ, ti_sn_bridge_hpd_enable() takes a runtim=
e
> PM reference with pm_runtime_get_sync(pdata->dev) and accesses
> pdata->regmap until ti_sn_bridge_hpd_disable() runs:
>
> drivers/gpu/drm/bridge/ti-sn65dsi86.c:ti_sn_bridge_hpd_enable() {
> 	...
> 	pm_runtime_get_sync(pdata->dev);
> 	...
> 	if (client->irq) {
> 		ret =3D regmap_set_bits(pdata->regmap, SN_IRQ_EVENTS_EN_REG,
> 				      HPD_REMOVAL_EN | HPD_INSERTION_EN);
> 	...
> }
>
> Neither HPD callback checks drm_bridge_enter(), and
> ti_sn_bridge_hpd_enable() does not register a devres cleanup action for i=
ts
> runtime PM reference.  If the bridge is unplugged while HPD is enabled, t=
he
> runtime PM reference is leaked across device unbind (keeping regulators a=
nd
> refclk enabled), or a subsequent HPD disable accesses pdata->regmap after
> drm_bridge_unplug() completes.
>
> Similarly, status_show() in connector debugfs calls
> pm_runtime_get_sync(pdata->dev) and regmap_read(pdata->regmap, ...) witho=
ut
> drm_bridge_enter() and drm_bridge_exit() protection.

Correct, adding drm_bridge_enter/exit() to ti_sn_bridge_hpd_enable(),
ti_sn_bridge_hpd_disable() and status_show() too in v5.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
