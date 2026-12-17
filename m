Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534249;
	b=kydlVF3GA5UYQer+zaBnS12LmNy/VbU/mWEXgZ/SZZQIxiQx9j1r7bYEylmsqtxmAMtg
	 N0g+HoHi9zJ/ig2oHL+PwnvLlp89KjQIrCOyKcv7xSjX9slDKbh+xz2qwc3Y/Hl4AAt5O
	 dQt3nVqRpSMJJVeljsTg2ar/HuCXswK7wPOKqDBl57cLCiSaeb1SOW5fYImBI2FrR0ENg
	 qRZ0/TZ3V8ecRP0YX6CvqB28d48op9YpH0HY5+CvmnoqlbOafWCiyzw3WcCRZc8z3CW4f
	 aKE5ARZmh8DpqJ2UrLeIEfByM3MUCG8wkVvfoQLgsqyGC8XPEMnKS+aWR7ZGTVAzCkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jp4Zni4pAmg/z8MIM3SAtGoDotYGFBo033do80xggVs=;
	b=UveFGp2rDhKv9BEu17XXjbdE93428Z4UtEeAVi5/6VF0mfg7pbzPqF4OYlonUOIaqJll
	 MH0oCbueMR/SL+uc7yZ4wbJktmyd8w1FhceV9dWubGk/ocKAUK1tf3W4Q+Ro4AVctRdCk
	 /CGnBygasFaJbdqxDxR4Jwa8V1w63OqM2UgQWJNzIsVMmo1WtmM1j9AD3lO5BCbNRAUX1
	 AU8jqCjqCnKBi61JLE0VH5uSBQOuq5rPzyoIbitsluWXV6bDSIMFyy8XnMl6gSffJmd87
	 AFCAPcknkXQXddmym8z5HIkSyL6iMI1OvLPrC9vGiEknNwdXJQeRmBFj0lfvY53fOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Plj0yhJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7152E606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 19:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Plj0yhJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315611F000D9;
	Thu, 17 Dec 2026 19:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534249;
	bh=Jp4Zni4pAmg/z8MIM3SAtGoDotYGFBo033do80xggVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Plj0yhJqzFpSWBwC3oPV7Fv9yEyD2n6RV1Y4vI+7JYIOlezBzI/dZeeHkvmqr3xg0
	 93ZNLj9GZpgalnGGNc/ivxjTVS5DKIVrdstu52kXw2Hn/I/bIhnWUmJTIslHB3K959
	 s2fTMYJSFFMDHXxORWjhhCI5nAfzo8+I7u+c8phZoBsbjj4uMNUmvI0a6f4ZAmZU8z
	 DRfs2Z+5tnU3UU9/nrr3K6h4/lGqDIA2sBbQf9N4EIdX2JOmWamWTUr2JZs9RpMuyD
	 JCMTBVPdAcRZFQMJXbmLy7KIEHTfMIiElHqYlTz69gj1WgHyNThWNAOzzD1dUediRc
	 6ILXu7ZoFKqQw==
Message-ID: <sashiko-outbox-275980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] firmware: imx: scu: validate hdr->size in
 imx_scu_rx_callback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261217184931.27026-1-hujt25@mail2.sysu.edu.cn>
References: <20261217184931.27026-1-hujt25@mail2.sysu.edu.cn>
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
Date: Thu, 17 Dec 2026 19:04:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] firmware: imx: scu: imx_scu_rx_callback() bounds exceed
  caller stack buffers
- [Medium] firmware: imx: scu: non-fast_ipc rx desync and OOB in
  imx_scu_rx_callback()
--

commit a1cea25e4fc6275adc9d22d153b9f6bb8db52791
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()

This patch validates hdr->size in imx_scu_rx_callback() for both fast_ipc
and non-fast_ipc modes, recording -EPROTO and completing sc_ipc->done on
invalid sizes.  It also adds sc_ipc->rx_lock to synchronize RX state and
sc_ipc->msg cleanup between imx_scu_call_rpc() and imx_scu_rx_callback().

> diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-sc=
u.c
> index d879565dc80e7..9a3bc41ba89f6 100644
> --- a/drivers/firmware/imx/imx-scu.c
> +++ b/drivers/firmware/imx/imx-scu.c

[ ... ]

> @@ -129,24 +133,41 @@ static void imx_scu_rx_callback(struct mbox_client =
*c, void *msg)
>  	if (sc_ipc->fast_ipc) {
>  		hdr =3D msg;
>  		sc_ipc->rx_size =3D hdr->size;
> +		if (!sc_ipc->rx_size || sc_ipc->rx_size > IMX_SC_RPC_MAX_MSG) {
> +			u8 rx_size =3D sc_ipc->rx_size;
> +
> +			sc_ipc->rx_size =3D 0;
> +			sc_ipc->rx_err =3D -EPROTO;
> +			sc_ipc->msg =3D NULL;
> +			complete(&sc_ipc->done);
> +			spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
> +			dev_warn(sc_ipc->dev, "Invalid rx size %u\n", rx_size);
> +			return;
> +		}
>  		sc_ipc->msg[0] =3D *data++;
> =20
>  		for (i =3D 1; i < sc_ipc->rx_size; i++)
>  			sc_ipc->msg[i] =3D *data++;

[Severity: Medium]
Can this copy still overflow caller stack buffers?

imx_scu_call_rpc() does not take the caller's buffer size, and every
in-tree caller passes a smaller stack-allocated struct of 2 to 4 words
(for example, struct imx_sc_msg_timer_get_rtc_time in
imx_sc_rtc_read_time() is 8 bytes, and even the largest callers such as
imx_sc_misc_set_control() pass a 16-byte struct).

Allowing up to IMX_SC_RPC_MAX_MSG (32 bytes) in fast_ipc mode, or up to
4 words (16 bytes) in non-fast_ipc mode below, still lets an oversized
SCU response write up to 24 bytes (fast_ipc) or 8 bytes (non-fast_ipc)
past an 8-byte caller stack buffer.

Properly bounding RX writes requires passing the caller's buffer capacity
into imx_scu_call_rpc() or staging RX into an internal buffer and copying
at most the caller's size.

[ ... ]

> @@ -155,9 +176,17 @@ static void imx_scu_rx_callback(struct mbox_client *=
c, void *msg)
>  		hdr =3D msg;
>  		sc_ipc->rx_size =3D hdr->size;
>  		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
> -		if (sc_ipc->rx_size > 4)
> -			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %=
u\n",
> -				 sc_ipc->rx_size);
> +		if (!sc_ipc->rx_size || sc_ipc->rx_size > 4) {
> +			u8 rx_size =3D sc_ipc->rx_size;
> +
> +			sc_ipc->rx_size =3D 0;
> +			sc_ipc->rx_err =3D -EPROTO;
> +			sc_ipc->msg =3D NULL;
> +			complete(&sc_ipc->done);
> +			spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
> +			dev_warn(sc_ipc->dev, "Invalid rx size %u\n", rx_size);
> +			return;
> +		}
>  	}
> =20
>  	sc_ipc->msg[sc_chan->idx] =3D *data;
> @@ -166,8 +195,12 @@ static void imx_scu_rx_callback(struct mbox_client *=
c, void *msg)
>  	dev_dbg(sc_ipc->dev, "mu %u msg %u 0x%x\n", sc_chan->idx,
>  		sc_ipc->count, *data);
> =20
> -	if ((sc_ipc->rx_size !=3D 0) && (sc_ipc->count =3D=3D sc_ipc->rx_size))
> +	if (sc_ipc->rx_size !=3D 0 && sc_ipc->count >=3D sc_ipc->rx_size) {
> +		sc_ipc->msg =3D NULL;
>  		complete(&sc_ipc->done);
> +	}
> +
> +	spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
>  }

[Severity: Medium]
In non-fast_ipc mode, can completing immediately on an invalid rx0 size
and relaxing count =3D=3D rx_size to count >=3D rx_size desynchronize the n=
ext
RPC?

imx_mu_startup() registers a separate threaded IRQ (imx_mu_isr_th() ->
imx_mu_generic_rx() -> imx_scu_rx_callback()) for each of rx0..rx3.  When
rx0 fails fast with -EPROTO, trailing rx1..rx3 words from the aborted
response can still be pending and land in the next RPC's buffer:

Caller (imx_scu_call_rpc)         rx0 / rx2 (imx_mu_isr_th)
                                  rx0: invalid hdr->size
                                    rx_err =3D -EPROTO; msg =3D NULL
                                    complete(&done)
returns -EPROTO, unlocks lock
next RPC: msg =3D &new_msg (2 words)
                                  stale rx2 from aborted RPC:
                                    msg[2] =3D *data  <-- stack OOB
                                    count =3D 1
                                  new rx0 (size =3D 2, func =3D 0):
                                    rx_size =3D 2; count =3D 2
                                    count >=3D rx_size -> complete(&done)
returns 0 (msg[1] missing)  <-- premature completion

Because sc_ipc->msg[sc_chan->idx] is written without checking
sc_chan->idx < sc_ipc->rx_size or deferring until rx0 validates
hdr->size, a stale or out-of-order rx2/rx3 overflows a 2-word caller
stack buffer before rx0 can reject the message.

Without a bitmask of received channel indices 0..rx_size-1, count >=3D
rx_size completes the new RPC as success while msg[1] was never received,
returning stale or uninitialized stack data (such as msg.time in
imx_sc_rtc_read_time()) and leaving the real rx1 in flight.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184931.2702=
6-1-hujt25@mail2.sysu.edu.cn?part=3D1
