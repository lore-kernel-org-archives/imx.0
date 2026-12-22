Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933910;
	b=TWsRp5soxFxVBkBgLeay8MeHYcJtXn0vOm7aXKF+4j+0xqkvbp+uKnb6nKAzk2xPMP7e
	 z4v0z7IeMB1MxBMCDWVm4T0FsWBsy5JHQxoNlfvS6etiHdBQHjOejItbbCKTodVmj7uL5
	 Yq1WXvJcf6S2KS7Ult2G74s5TjpGhM/VsifvuUHyTaDEjlZT37+WhddwJbLPX6fsxXO+b
	 oeot1zo+PolLU/9CjzmvYtliSm7gH+QSUSAZq0i2wJqgEXY4OQq0EOXlTsu8GcSN3dXv2
	 htbW4eyDg37PvwuDWN9BbMosWBineIQLVQaw4pe8USBMqsCcwXxS1zUZHserPBCVZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933910;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=1GgDf5AXFRF40YILK7+INMz4bg5OtUlhe3KJwr4ZUG4=;
	b=t/Ucjgjg6v8x67Zc/kc5i2gKrUy9bQN+iyNaKYijRB6Tqtr+lFUT1AzL/Iv+VlayUr83
	 1Te8E9CSroBkN6fYWaLPSHoo6Ksq+b7P7cJxDjKsdTBqgyzms/kbgG6mF4j7joxuv2vu9
	 WusraxHBhTa2BCr2G++WxYdnRXyJyRp5inb8TEUURcD6HMSopgGN8ROH2OIKp93eyWUi4
	 Da3NZTE1jdA9LYYCJYf0MZx4q0pNEa7Y4R4a4zQm3nTTukW3osug9A7Zy7GLC9tUrJbPa
	 YJCOIBApp2r/GYDOlN8qhVj9Fkf89Yo5oQz0zbyt321n9IRDgzLC2L+RJYA0i/tf1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MfIZ+pb3;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E5D606A31A;
	Tue, 22 Dec 2026 10:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MfIZ+pb3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 369751A1BA8;
	Tue, 22 Dec 2026 10:05:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 005F5602E5;
	Tue, 22 Dec 2026 10:05:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 866D5103C1A89;
	Tue, 22 Dec 2026 11:05:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797933907; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1GgDf5AXFRF40YILK7+INMz4bg5OtUlhe3KJwr4ZUG4=;
	b=MfIZ+pb3EIS3WV1K63HkyNOUnivlpTIOVS8QwX9HSMSxw8A0DKoppZjiP4E/Jj4Us/HkN8
	lnv9zvdjiEUUO83cJcxlBtCM1VdlbO82muhnA3I5K8MDPMzFVFE0b/3gOUQBxe7jciU4l6
	lJ3tFp05ZyZ2BZ5xpSxwV6oWV453ktwxz95F0uGhMOsVrnF/5drMzJn2fmi54BbujVS4yo
	GVC0RW6Ejj+N/AgGn1AL7NULqXTil59XJvqCqP+HMm27GAI3gMb6RWPsHQtRCZDtms1LBI
	bMt+ru/xGErPwXppdXtY5kA85SgCWyogr6EPrJBjsDUMMR5UFFZmQ78SbP0xcQ==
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
Date: Tue, 22 Dec 2026 11:05:05 +0100
Message-Id: <DNR6DLQSAO6C.3BCZRA1PGPEUE@bootlin.com>
Subject: Re: [PATCH v4 24/32] drm/bridge: ti-sn65dsi86: implement
 .get_next_bridge
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-24-822722850492@bootlin.com>
 <sashiko-outbox-233960@kernel.org>
In-Reply-To: <sashiko-outbox-233960@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Nov 25, 2026 at 7:18 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/bridge: ti-sn65dsi86: UAF on pdata->next_bridge in
>   sn65dsi86_get_next_bridge()
> --
>
> commit 79f96bd174206efa5c1019cb2a4980bed689b63c
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> drm/bridge: ti-sn65dsi86: implement .get_next_bridge
>
> This commit implements the .get_next_bridge callback and sets
> DRM_BRIDGE_OP_GET_NEXT_BRIDGE to expose the downstream bridge in the
> ti-sn65dsi86 driver.
>
>> diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi86.c b/drivers/gpu/drm/bri=
dge/ti-sn65dsi86.c
>> index 38318113a534f..6dadcd7eb8d18 100644
>> --- a/drivers/gpu/drm/bridge/ti-sn65dsi86.c
>> +++ b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
>> @@ -743,6 +743,13 @@ static int ti_sn_attach_host(struct auxiliary_devic=
e *adev, struct ti_sn65dsi86
>>  	return devm_mipi_dsi_attach(&adev->dev, dsi);
>>  }
>>
>> +static struct drm_bridge *sn65dsi86_get_next_bridge(struct drm_bridge *=
bridge)
>> +{
>> +	struct ti_sn65dsi86 *pdata =3D bridge_to_ti_sn65dsi86(bridge);
>> +
>> +	return pdata->next_bridge ? drm_bridge_get(pdata->next_bridge) : ERR_P=
TR(-ENODEV);
>> +}
>
> [Severity: High]
> Can sn65dsi86_get_next_bridge() pass a dangling or ERR_PTR pointer to
> drm_bridge_get()?
>
> ti_sn_bridge_probe() obtains pdata->next_bridge with
> devm_drm_of_get_bridge(&adev->dev, np, 1, 0).  For a non-panel downstream
> bridge (such as a DisplayPort connector bridge), devm_drm_of_get_bridge()
> does not hold a reference to the returned bridge, so pdata->next_bridge
> becomes a dangling pointer if the downstream bridge is removed and freed.
>
> Even for a panel bridge, its devres release is bound to the child
> auxiliary device (&adev->dev), whereas pdata->bridge lives on the parent
> I2C device and neither ti_sn_bridge_remove() nor the probe error path
> clears pdata->next_bridge.  In addition, ti_sn_bridge_probe() stores the
> result of devm_drm_of_get_bridge() directly into pdata->next_bridge befor=
e
> checking IS_ERR(), so a failed re-probe leaves an ERR_PTR in
> pdata->next_bridge that passes the non-NULL check here and is dereference=
d
> by drm_bridge_get().

These are fixed by this other series:

https://lore.kernel.org/lkml/20261217-drm-panel_bridge-remove-devm_drm_of_g=
et_bridge-1-v1-23-ef065e26b301@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
