Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225405;
	b=BjF2B3Uc0Zv7tSYmvIlElEF5UkSLM0tuBkFjZUTC1gKTGHY3R2/8fIxziZgRWdDfN6g4
	 voC3STq/si+eQK18LIl39jiUACAXgd5ZJJGDI+TQfAuilXmiZKe5f6zbB6sDmu2220iQ7
	 ahnolOeAk0Jwd14UopMlGsOULRY7DSKA0Q9NvlP+9jnS+aCTcz8Q8b8kcmYrnLppXTpeJ
	 DJB8DHnbTjhbwxlot1FdLETn9B2LMCHhUO57Gq1BCtg+EfQL1NK1C1RkDWbVztf2uTMqz
	 PtP8NqZbo6S+Td/iE0ER1XdzElgnhgG1TZrGEHVSjS+QYGLQ4U3WiOsqjYOILFRj+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RUE0qgWTSpj+Ik8QAcb/xnoDFIB3o01aMIzTfqI7esw=;
	b=yEmv2V9Z6M4Ewz60Kmh0x59tG6H8cTP0T9hwXHhS/NYfkwj7DUgsDFpDcrHOiYDvjrkG
	 jxn3hXLKtHjWG+ek+mT7fylQyya1UumpnwI5omrU3wf1/vQECOotihMnGR+MKZlYwNM4G
	 nrfj/zGyXAWNfugDu6EliKcbeQvnqSnurRJbkqYOYNsY1W5xkZQNXBitr+k0v+WhOrtio
	 QUaLfcMDh7pk5NrUaWi9MWBGvJ5yNKjefA2tQ6ghkDvuxFjmI18snWQUbtVYP1BdQ9vPq
	 3Qz2LmhTDKyW5wARquP4MWqkOJUzenlD6t1CrfF0zZyVI2I1SpNNERDx0ASyweOAhCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANOrk3QX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33991606A325
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANOrk3QX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A6D1F00893;
	Wed,  2 Dec 2026 15:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225404;
	bh=RUE0qgWTSpj+Ik8QAcb/xnoDFIB3o01aMIzTfqI7esw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ANOrk3QXfN0EweKOZyCWotgR6nBcIpjGMspCtkiSTgXkZhhwG44Xd1vNNwcMsQ6hH
	 gyOLVl7eKnD96XGWHpZHo5imIClA+AHgSq/+9yrco19yD6l084WNZmVzifrn99sdp9
	 SqX5Tq5pSJxBuC63+dCogZA2PbDzaMXv5+rdcuyZtGRNIrATW/oA2UxXNuHODGjnWV
	 wksVA6hZkHHoF1JsWg36KYGVZ9vnccA92k1hWJzrC5sw6AROAevx8XrO8femIEBreH
	 SHBYjr3RAh5YMtf86AyFRsgI2JJQxUO+AUo7D+Wxp4pO59q3wOYGok6XTIXT2K8K7H
	 O0GqDcqshgRFA==
Message-ID: <sashiko-outbox-246105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mmc: convert sg_miter user to SG_MITER_LOCAL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnd Bergmann" <arnd@kernel.org>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261202152437.664948-2-arnd@kernel.org>
References: <20261202152437.664948-1-arnd@kernel.org>
 <20261202152437.664948-2-arnd@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:30:03 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mmc: mxcmmc: operator precedence bug in
  mxcmci_transfer_data() flags
--

commit a258d24bc3cd5f55b4dfadc025c7f77a315cd363
Author: Arnd Bergmann <arnd@arndb.de>

mmc: convert sg_miter user to SG_MITER_LOCAL

This commit converts several MMC host drivers to pass SG_MITER_LOCAL to
sg_miter_start() so they use kmap_local_page() instead of kmap().

> diff --git a/drivers/mmc/host/mxcmmc.c b/drivers/mmc/host/mxcmmc.c
> index 16d3b91fd4725..4487e3a8e9ccc 100644
> --- a/drivers/mmc/host/mxcmmc.c
> +++ b/drivers/mmc/host/mxcmmc.c
[ ... ]
> @@ -597,7 +597,7 @@ static int mxcmci_transfer_data(struct mxcmci_host *h=
ost)
> =20
>  	host->data =3D data;
>  	host->datasize =3D 0;
> -	sg_miter_start(&sgm, data->sg, data->sg_len,
> +	sg_miter_start(&sgm, data->sg, data->sg_len, SG_MITER_LOCAL |
>  		       (data->flags & MMC_DATA_READ) ? SG_MITER_TO_SG : SG_MITER_FROM_=
SG);
> =20
>  	if (data->flags & MMC_DATA_READ) {

[Severity: Medium]
Does the flags expression here need parentheses around the ternary
operator?  Because '|' has higher precedence than '?:', the condition is
evaluated as (SG_MITER_LOCAL | (data->flags & MMC_DATA_READ)), which is
always true and passes only SG_MITER_TO_SG to sg_miter_start() (dropping
SG_MITER_LOCAL and using SG_MITER_TO_SG even on PIO writes).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202152437.6649=
48-1-arnd@kernel.org?part=3D2
