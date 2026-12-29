Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574701;
	b=4kouDCWff0ICBbetUmfEt4pgnuc0KIiQHtI9GeyYFqzDgYZlktgaglUbUFkBz258XXvi
	 9WpgMM2EgkCNwZR+M7XiKj0dHV4nGwD1tJq4y9XCojThyVxS5ZyGWw9WNbm4tFw3SulHg
	 FyrR6wsA3NbuqeSBGq60KgwZ8qSS3xNXph/Sens5offGDKIwYn6JHuBYrxdWgMPL9GUG3
	 MP+vIKkRrcq4NTpcYBtv0UXegh37dj1b6iSWefk4DIWJ7915cIcpMkU3ZRBZKRjoto/zd
	 WWAUDI08cyFxecDeWJIjjNdoG+5dht42tWStuVJ05J8FhNjb19mvMCck8+h+YI8p6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574701;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=62MlN+dTnXIlkvyflcUlRaJuZ/+BnDr24Bu64MUJfhg=;
	b=b8s1XrNRCaW43siJH7s7oVCTFBCEhjWTvhKaQMfnyyKC2l3Xgnx4tm9kCEckd2YCUHrP
	 ipOZN/Zt1DpSPHb1LnT5K7bhnClywFqO59qCktwd7DWgvDYxNyCnJEhrDB6I/x1+qlzMz
	 Rwqu50Mp4minvdh0364o1FlsU9QtBPDCI/3SqGh1rDwt2WuF767cEgiqAWU1iA3G818Qy
	 /9pSkETO+qkkORh+f2kGRvl2MhN9y/VnNvGI0uoQym4+pR8p4wx1+67XPtjLY4nyXaaCX
	 3m+eJUQ0YMIPArzCkl+cbCovwVOAgL/H4B5LbB+hhHlYiUn3jhKKHm/lsrF3+SGXiAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F2kAEgSp;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E412606A335
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 20:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E412606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F2kAEgSp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9979B4E41B2A;
	Tue, 29 Dec 2026 20:04:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 59852604CB;
	Tue, 29 Dec 2026 20:04:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BFBBE11550051;
	Tue, 29 Dec 2026 21:04:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798574692; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=62MlN+dTnXIlkvyflcUlRaJuZ/+BnDr24Bu64MUJfhg=;
	b=F2kAEgSpLr283PJN3+0X3v2bZ7+6umAqv77x3FkLmZf763SSq8oOfmQeuhjFHntHl0vvlw
	BcvcpHLonVZf8I8CTZ+GdvDMLRQEbC955hfsZ8HXA/mlilEwJIecs3bL3NBbcdBSSt8ULA
	LkHeSC47jFCtnAonPJzfCZbTF20NbBosEcAu5Wa3n7WYqYSbeF7ikYxTPuWrUTSAb6nsl2
	cyo2h3yTqHoLTsCWRq7s/L+lOzoDi8TRaAmxr3ZZoqXOChbURkdW064kH2PN5g+z4hy+B+
	TpY1dK5yKo+Etlphw+DlknwbBWOK7BTqfQ3f5Z4x8JvZW6vvBsXNhXOlxSmkGQ==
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
Date: Tue, 29 Dec 2026 21:04:48 +0100
Message-Id: <DNXHIL8FG3KL.1WNHF19D7QUD4@bootlin.com>
Subject: Re: [PATCH v4 30/32] drm/bridge: shutdown encoder and detach
 downstream bridges on bridge unplug
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>, "Maxime Ripard" <mripard@kernel.org>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Javier Martinez Canillas"
 <javierm@redhat.com>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-30-822722850492@bootlin.com>
 <sashiko-outbox-233990@kernel.org>
In-Reply-To: <sashiko-outbox-233990@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Nov 25, 2026 at 7:28 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] drm/bridge: UAF of shared encoder-bridge container in
>   drm_bridge_remove()
> - [High] drm/bridge: TOCTOU race and NULL deref on encoder in
>   drm_bridge_remove()
> - [High] drm/bridge: cross-thread stack tmplist corruption in
>   drm_bridge_detach_from()
> - [Medium] drm/bridge: bridge left on bridge_list during detach in
>   drm_bridge_remove()
> --
>
> commit ed101139b3ca92ec58e58cfca1356ce33f6b56c4
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> drm/bridge: shutdown encoder and detach downstream bridges on bridge unpl=
ug
>
> This commit shuts down the encoder pipeline and detaches the removed
> bridge and any downstream bridges from the encoder chain when
> drm_bridge_remove() is called on an attached bridge.
>
>> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
>> index d82e81b26ace2..d942c776db1a9 100644
>> --- a/drivers/gpu/drm/drm_bridge.c
>> +++ b/drivers/gpu/drm/drm_bridge.c
> [ ... ]
>> @@ -547,9 +548,17 @@ static void drm_bridge_detach_from(struct drm_bridg=
e *bridge)
>>   * it won't be found by users via of_drm_find_and_get_bridge(), and add=
 it
>>   * to the lingering bridge list, to keep track of it until its allocate=
d
>>   * memory is eventually freed.
>> + *
>> + * If the bridge is currently attached, also shut down the encoder pipe=
line
>> + * and detach this bridge and the following ones.
>>   */
>>  void drm_bridge_remove(struct drm_bridge *bridge)
>>  {
>> +	if (bridge->encoder) {
>> +		drm_atomic_shutdown_encoder(bridge->encoder);
>> +		drm_bridge_detach_from(bridge);
>> +	}
>
> [Severity: High]
> Does detaching the bridge in drm_bridge_remove() cause a use-after-free o=
f
> the encoder in drivers that embed struct drm_bridge and struct drm_encode=
r
> in the same devm_drm_bridge_alloc() container, such as tidss and meson?

Embedded both these structs in the same struct (single allocation) is not
supported anymore. However it is not creating issues until bridge hotplug
is used.

So, considering a conversion of all the affected drivers (about 6 or so) is
not realistic, I think the only option is ignoring this reported issue:
when users of one such driver will need bridge hotplug, they will first
change the allocation strategy.

Adding a warning if hotplug happens while allocations are in the same
struct would be nice, but I'm not sure it can be implemented in a simple
way.

> [Severity: High]
> Can concurrent calls to drm_bridge_detach_from() on two bridges in the
> same chain corrupt the stack list head in the upstream caller?

For this and the following issues I am queing various changes for v5,
mostly involving taking bridge_mutex and encoder->bridge_chain_mutex to
serialize code that might observe an inconsistent status.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
