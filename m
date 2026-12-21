Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864222;
	b=uLkPTerPa1C6lANWKX4na5oYAKr0FE8ke6+KTjpl+pHosh12ALuaHn1zcL653I7Ff9qC
	 th16t/CVdHqtjGTJH22sJFv6dFmBDR9IlP7isMRVcpzGYT9Tl8Qpoas9uVBwKkgFdtyYl
	 fc5DAd34YZFqIDyFhB7v55gh3NG3suz92zIt61TSLdrA+PH5cburg4H+XSqR/aujW7jR2
	 z2vcrGkRiyWqoxYoaauUahbYZ7Uve8ww/DNTPiSTNxJBaMro552VS9PRsE2CPSCqz9o2C
	 mWdkrnflo/eptPNjimeGqLrTiVVm5V3X/1EpVgcLeeU3cCUAISYCXZmd0JUrZyrx57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=61ATOuUaSxeOwnSoqj7tQzc4ZaoyhTDRra5GA/EX+Hs=;
	b=GfT+b6rZ9oKEKZBZix2s2T2vWTcgnhiMFIiylJpN1jh0cz2jyAO3ygrK2ho5dxVQPNcr
	 cqGFfdWJouPLNeZCZP/yBsaeALBYh1x4juHDwiUKR4oA97Izk9+jAR9g79w21wvKE0bBz
	 S3uvRjCp4C6DB8pyShpfIa5tv1GvcwCiJaK+lfDz1OZUbraA1b10RPKqhSTCRYZsDQI6J
	 J+2mBv2t0qUEG6wphmcnvaD4zn5yt/DZB7cwFLZXJwzB8JF95G/RCj88n6OC1NtSpOHNP
	 PUWJcJsKnEJbHFRITO1f0q6rnYbxxRGiPbkTGmVtYYfYbjCCdELY2inA2tXICPmeH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Njw+rDoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A65F606A31A
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 14:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Njw+rDoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 961F71F000D9;
	Mon, 21 Dec 2026 14:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864221;
	bh=61ATOuUaSxeOwnSoqj7tQzc4ZaoyhTDRra5GA/EX+Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Njw+rDoWCKyv3/xqS6vmUGceZFKcXhYdW9NkiLFGy+UEdO3rQjDgdUR4+Gt7W4U5s
	 W0AwpOKQ7ZE1i2xY3o9HRqSqJLRNUM6Qfy7TKA5ecr3OHFhsA6w4HbNHY8uRR9Qoyz
	 2Rqb10MIf/UCPKW8hJ0YYWJXxVBr8vP+BaZ5X1mO9G6+ctUcBlwPW7ka1SLXVYjwOX
	 FRCfcSYdokHBIaQxvCo4ryiTxiaQYZB28oNy3Upk5M7BAAr0IhxTsyqnjdxrosR8MG
	 rrUTk3vKdgj5ROjY6dqdu02ZNUYcCC9BtxXKQp3rwG4AS9bmW54OJrryNxivFN1sJJ
	 hU/8rSdQaD9ng==
Message-ID: <sashiko-outbox-281821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] firmware: imx: scu: validate hdr->size in
 imx_scu_rx_callback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261221143017.40278-1-hujt25@mail2.sysu.edu.cn>
References: <20261221143017.40278-1-hujt25@mail2.sysu.edu.cn>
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
Date: Mon, 21 Dec 2026 14:43:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] firmware: imx: scu: unexpected rx_mask bits accepted without
  -EPROTO
- [Medium] firmware: imx: scu: incomplete MU RX drain on >4-word
  non-fast_ipc replies
--

commit 4ec2aee825892eed67e421080234c071be61479c
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()

This commit validates incoming SCU response sizes against the caller
buffer capacity, stages responses in an internal buffer protected by
sc_ipc->rx_lock, and tracks received non-fast_ipc channels with a
bitmask.

> diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-sc=
u.c
> index d879565dc80e7..553b0d6218c13 100644
> --- a/drivers/firmware/imx/imx-scu.c
> +++ b/drivers/firmware/imx/imx-scu.c

[ ... ]

> @@ -130,44 +140,84 @@ static void imx_scu_rx_callback(struct mbox_client =
*c, void *msg)

[ ... ]

> +	if (sc_ipc->rx_mask & BIT(sc_chan->idx)) {
> +		dev_warn(sc_ipc->dev, "duplicate rx idx %d 0x%08x\n",
> +			 sc_chan->idx, *data);
> +		sc_ipc->rx_err =3D -EPROTO;
> +		sc_ipc->max_rx_size =3D 0;
> +		complete(&sc_ipc->done);
>  		return;
>  	}
> =20
>  	if (sc_chan->idx =3D=3D 0) {
>  		hdr =3D msg;
> -		sc_ipc->rx_size =3D hdr->size;
> -		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
> -		if (sc_ipc->rx_size > 4)
> -			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %=
u\n",
> -				 sc_ipc->rx_size);
> +		dev_dbg(sc_ipc->dev, "msg rx size %u\n", hdr->size);
> +		if (!hdr->size || hdr->size > sc_ipc->max_rx_size) {
> +			dev_warn(sc_ipc->dev, "Invalid rx size %u (max %u)\n",
> +				 hdr->size, sc_ipc->max_rx_size);
> +			sc_ipc->rx_err =3D -EPROTO;
> +			sc_ipc->rx_size =3D clamp_t(u8, hdr->size, 1,
> +						  SCU_MU_RX_CHAN_NUM);

[Severity: Medium]
Can clamping rx_size to SCU_MU_RX_CHAN_NUM leave wrapped words undrained
when the SCU sends an oversized (>4-word) reply in non-fast_ipc mode?

SCU MU responses longer than 4 words wrap modulo 4 across RR0..RR3 (as in
imx_mu_specific_rx()), so stopping after 4 words leaves words
4..hdr->size-1 in the MU registers where word 4 on RR0 can spill into the
next RPC as its header.

Because imx_mu_isr_th() re-enables RIE0 as soon as imx_scu_rx_callback()
returns for word 0, word 4 on RR0 can also re-trigger rx0 before rx1..rx3
finish, hitting the duplicate rx_mask check and completing with words 1..3
still undrained.

> +		} else {
> +			sc_ipc->rx_size =3D hdr->size;
> +			if (sc_ipc->rx_mask & ~GENMASK(hdr->size - 1, 0))
> +				dev_warn(sc_ipc->dev,
> +					 "unexpected rx mask 0x%x for size %u\n",
> +					 sc_ipc->rx_mask, hdr->size);
> +		}

[ ... ]

> +	if (sc_ipc->rx_size) {
> +		expected =3D GENMASK(sc_ipc->rx_size - 1, 0);
> +		if ((sc_ipc->rx_mask & expected) =3D=3D expected) {
> +			sc_ipc->max_rx_size =3D 0;
> +			complete(&sc_ipc->done);
> +		}
> +	}

[Severity: Medium]
Should unexpected bits in sc_ipc->rx_mask set sc_ipc->rx_err =3D -EPROTO
instead of only logging a warning?

If stale words from a previously timed-out 3-word RPC arrive on channels
1 and 2 after a new 2-word RPC arms max_rx_size, rx_mask has
BIT(1) | BIT(2) set and rx_buf[1] holds stale data.

When channel 0 then arrives with hdr->size =3D=3D 2, the completion check
only tests (sc_ipc->rx_mask & expected) =3D=3D expected, ignores BIT(2), and
returns success with the stale word copied into msg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143017.4027=
8-1-hujt25@mail2.sysu.edu.cn?part=3D1
