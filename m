Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350999;
	b=hy5pPj9MV4kvEzBtxpu1wTtHAkPv9ZH7i5xew30jL15+pDhIPdESX7Tgx5dtCgo+8dIq
	 hl/qhmOGz7WKIuVy09mHTYZtfL+GXMjAuQSlr726uuYd+KJlU6Mcs0qBwOvlRthez6HwZ
	 JqnaVqjAxk2jRPgG2rmQNQOmVuL5QA90t3OGORQFhRnKh6qlBvnfuqTFyhPEBVhpnH/nF
	 G1eeV02D294DxY9gPnPPQbFUwihFv3JQF92Kr44tQsNqCQAP05B5toWKzM0Q61pMPehkV
	 YLlzFXa/ePu8cY+0dhsZLTt6aaJfa6Ej9uS0s3MaFHH3TDu4TmiK7DHKc5cQlHVCFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q65RZ7NjK7Gt/VwBpdgd7pmPEwLRe6rG2RpINTnItI0=;
	b=RV/I+Cg8Xl8h/Tug9S//5jzpVEeRezQ/5CVcUTHDKt0GBncVM3bZCz3kDU/7oqpQrwgS
	 NWh1nXAnLt8prb8oeOe9hB+wzOAcwXcLToKu70DE1T0iG7+Z//FJHPxVNx6QoWZ4pqLlR
	 XiNTzhd3Z4mOkDA+QC1/pQbKYN9uT1JlF/xO719B6ynEDjt2CiEC+yTKcgDXeoUWhaXnM
	 62yHlxVnYxlBXq49HrCytpo3R/nFsp8OnNZ8HoTh8cWT5k+6WR7I62nQUYDPizc8PNrgO
	 AYJUHs1CCMp7Djr0mnfSvkXSrruzGTB7S1U/nb10GW/OYEyHpidgVd9Ma1wNgrVqiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekeJ3J8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA2B606A329
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 16:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekeJ3J8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0341F01564;
	Tue, 15 Dec 2026 16:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350999;
	bh=q65RZ7NjK7Gt/VwBpdgd7pmPEwLRe6rG2RpINTnItI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ekeJ3J8yLbmBxWNhHHEWJVBwHE8nq15yr7EedxxA7tsUos2aqFX8VZdYQM/FkiioK
	 Xe6ztua9tjcel1VHmrTblP5pwBF5/lBNa1qNxICLF1Qb0QwCVa1laAXXsGNetzVQaH
	 q574P9dTHpSXaOyUpkNEHA59gICHVmmNgqEA+dXRgPx6J5lfDWGrz6mFGWhuNWzn3b
	 M2U1dvmmLQutH44TahTmW8jVEUq4DUx5cqgJNcDubL9QonTGVJ/+86MoKoNPzLACKS
	 2xWBwrTMSUsQJevYAg0ghTSmivCdsGfGBKGl3wiBKZvOAXmq6X5SpkejgavEHKoFAW
	 sC5WsuY008sfQ==
Message-ID: <sashiko-outbox-271050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] firmware: imx: scu: validate hdr->size in
 imx_scu_rx_callback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215155956.95861-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155956.95861-1-hujt25@mail2.sysu.edu.cn>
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
Date: Tue, 15 Dec 2026 16:09:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] firmware: imx-scu: early rx_size returns cause 3s stall and
  stack UAF
- [Low] firmware: imx-scu: commit log overstates fast_ipc OOB as 255 vs
  31 words
- [Low] firmware: imx-scu: missing Fixes tag for fast_ipc commit
  f25a066d1a07
--

commit 5e886618b73325bb6b97275e882707ab8b4ba264
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

> firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()
>
> While imx_scu_ipc_write() validates that outbound hdr.size does not
> exceed IMX_SC_RPC_MAX_MSG (8 words), imx_scu_rx_callback() trusts the
> 8-bit hdr->size returned by the SCU firmware in fast_ipc mode and copies
> hdr->size 32-bit words into sc_ipc->msg[] without bounds checking. A
> malformed SCU response with hdr->size > IMX_SC_RPC_MAX_MSG triggers a
> slab or stack out-of-bounds write of up to 255 words.

[Severity: Low]
Is the 255-word upper bound accurate for fast_ipc mode?

sc_ipc->fast_ipc is only enabled for fsl,imx8-mu-scu, where
imx_mu_specific_rx() in drivers/mailbox/imx-mailbox.c rejects messages
larger than sizeof(struct imx_sc_rpc_msg_max) / 4 (31 words) with -EINVAL
before invoking mbox_chan_received_data().

> Similarly, in non-fast_ipc mode, rx_size > 4 only emits a warning and
> continues processing.
>
> Reject invalid fast_ipc rx_size values (0 or > IMX_SC_RPC_MAX_MSG) and
> abort early on oversized non-fast_ipc rx_size values.
>
> Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>

[Severity: Low]
The fast_ipc path modified in the first hunk was introduced after
edbee095fafb ("firmware: imx: add SCU firmware driver support").  Should
this also include:

  Fixes: f25a066d1a07 ("firmware: imx-scu: Support one TX and one RX")

> diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-sc=
u.c
> index d879565dc80e7..9681b05a04578 100644
> --- a/drivers/firmware/imx/imx-scu.c
> +++ b/drivers/firmware/imx/imx-scu.c
> @@ -141,6 +141,11 @@ static void imx_scu_rx_callback(struct mbox_client *=
c, void *msg)
>  	if (sc_ipc->fast_ipc) {
>  		hdr =3D msg;
>  		sc_ipc->rx_size =3D hdr->size;
> +		if (!sc_ipc->rx_size || sc_ipc->rx_size > IMX_SC_RPC_MAX_MSG) {
> +			dev_warn(sc_ipc->dev, "Invalid rx size %u\n",
> +				 sc_ipc->rx_size);
> +			return;
> +		}
>  		sc_ipc->msg[0] =3D *data++;
> =20
>  		for (i =3D 1; i < sc_ipc->rx_size; i++)
> @@ -155,9 +160,12 @@ static void imx_scu_rx_callback(struct mbox_client *=
c, void *msg)
>  		hdr =3D msg;
>  		sc_ipc->rx_size =3D hdr->size;
>  		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
> -		if (sc_ipc->rx_size > 4)
> +		if (sc_ipc->rx_size > 4) {
>  			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %=
u\n",
>  				 sc_ipc->rx_size);
> +			sc_ipc->rx_size =3D 0;
> +			return;
> +		}
>  	}
> =20
>  	sc_ipc->msg[sc_chan->idx] =3D *data;

[Severity: Medium]
Can these early returns stall imx_scu_call_rpc() for 3 seconds and leave
sc_ipc->msg dangling for a stack use-after-free?

Both new error branches return without calling complete(&sc_ipc->done), so
imx_scu_call_rpc() blocks in wait_for_completion_timeout() for the full
MAX_RX_TIMEOUT (3000 ms) while holding the global sc_ipc->lock mutex,
stalling all SCU clients.  When the timeout expires, imx_scu_call_rpc()
returns directly without clearing sc_ipc->msg:

drivers/firmware/imx/imx-scu.c:imx_scu_call_rpc() {
	...
	if (have_resp) {
		if (!wait_for_completion_timeout(&sc_ipc->done,
						 MAX_RX_TIMEOUT)) {
			dev_err(sc_ipc->dev, "RPC send msg timeout\n");
			mutex_unlock(&sc_ipc->lock);
			return -ETIMEDOUT;
		}
	...
out:
	sc_ipc->msg =3D NULL;
	mutex_unlock(&sc_ipc->lock);
	...
}

Callers such as imx_sc_rm_is_resource_owned() pass a stack-allocated
message buffer.  Because imx_mu_isr_th() re-enables the MU RX interrupt, a
subsequent RX interrupt enters imx_scu_rx_callback(), sees a non-NULL
sc_ipc->msg, and writes into freed stack memory.

In addition, sc_ipc->msg is updated under sc_ipc->lock in
imx_scu_call_rpc() but checked and dereferenced without locking in
imx_scu_rx_callback(), so merely clearing sc_ipc->msg on timeout still
leaves a TOCTOU race.  Synchronizing sc_ipc->msg and an RX error status
with an IRQ-safe spinlock (or copying via an internal buffer) and calling
complete(&sc_ipc->done) on invalid rx_size would avoid both the stall and
the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215155956.9586=
1-1-hujt25@mail2.sysu.edu.cn?part=3D1
