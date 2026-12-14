Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255255;
	b=RB7B0LbWsZMjR92g09wk90hnL0OIT73pR15onH3QLndyqdmWcUXnCC6ZnmHESkP81voG
	 a+FGV3z4KmsxuLE2eaa5vQlvRYv70pnTPKcJyolEFU0UHF0KiBwtwifQpQUiJVgQgHgkr
	 DDbnw3HjvwV4iVO033FaLB9yK1gSYam7sJGUf4jPe92XgmgcmMnP9lQ1X7vBPgUXQs7rq
	 9sJrdh7txK8zqsspY9QQK6HizswcJffb3JKGn/0na8a0zJgnZCI2Tfqjt7HAxsxYHXAmp
	 qtq+8jLC2xrgRk+Aq6UXB7+Ztm3MTPzXsar7QFFzRuZgGbUKdv0KH3LpiZkkVCJ8PIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wn7Jv/76ve3iCkHomIZneCqw5z3z/MFyap4Dul4egSQ=;
	b=dgrYzXBvzFOQck2pzsd6YKcCfpH1bgb4l6ILavxjXxzYSrsj0aLjNtg3wjmcSGvSDDM2
	 CVb0B3UKTOzog48D5dWStnNEkNvUa/JVJz/d1O6G6ICv/sT4XbdbYFiq9Z6nZHgHE56kh
	 8KcQl3V1gKjl0N7+5OuU3KGxI0aCvS0cq17vZuVzavHSqv1NRxQrCt9c85TIMoUW5Va6z
	 uXkI4ctqD9TXHwCFfSCZm+YNZmSYgHhfgXsv4SweIlGVGvmiJ7Fw7bfnTBefRkn12UNpv
	 KcppdCy9qPAk78BJKgxawlVDBuNJ7Hm4wc5cBzAAhUpHVdUTKmuHtCnv/ZSbbyaDN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAesq9os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4304606A32C
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 13:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAesq9os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1231F01564;
	Mon, 14 Dec 2026 13:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255255;
	bh=Wn7Jv/76ve3iCkHomIZneCqw5z3z/MFyap4Dul4egSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAesq9osIC6Go38LBVYYQ50Avz4m/L7+QgRHVO9Z0TjNdcGOpF8ecTmCMYU/xnG58
	 nohTDKGwHMftlBtUVyv4J9mK/khvoRXGf9xtVgvsq9hi7C6B4YXvIJmAPWWze2OKjl
	 Y84Z9rR+oIM2mAIvyb6ZhMLukXjAem/aQ4dLsWRz/3j1rFGM36okhuiwEz6MSGTlxt
	 qC/STaYDdc/+BFU8AUbXWQm9r6airk9hr7N6rtYARcsa4bViHzP2ddd+0JHc4HMwtD
	 de2JT+wjOMh3R7p9NUr/+I4cB2mKlfNXrdTOJoSk89jL3iI/xDYYJc9n4JDnsyBOOo
	 U3CzfIWiOGggQ==
Message-ID: <sashiko-outbox-268609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] firmware: imx: scu: reset rx_size before sending a new
 RPC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261214132251.2110038-1-stefan.ghetu@nxp.com>
References: <20261214132251.2110038-1-stefan.ghetu@nxp.com>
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
Date: Mon, 14 Dec 2026 13:34:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: imx: scu: rx_size and count reset after publishing
  sc_ipc->msg
--

commit bb388a50daca60a5bf0f17acc603f6496ba874b1
Author: Dong Aisheng <aisheng.dong@nxp.com>

firmware: imx: scu: reset rx_size before sending a new RPC

This commit resets sc_ipc->rx_size to 0 alongside sc_ipc->count in
imx_scu_call_rpc() before sending a new RPC request.

> diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-sc=
u.c
> index d879565dc80e7..49e527b6dab5b 100644
> --- a/drivers/firmware/imx/imx-scu.c
> +++ b/drivers/firmware/imx/imx-scu.c
> @@ -233,6 +233,7 @@ int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void =
*msg, bool have_resp)
>  		saved_func =3D ((struct imx_sc_rpc_msg *)msg)->func;
>  	}
>  	sc_ipc->count =3D 0;
> +	sc_ipc->rx_size =3D 0;
>  	ret =3D imx_scu_ipc_write(sc_ipc, msg);
>  	if (ret < 0) {
>  		dev_err(sc_ipc->dev, "RPC send msg failed: %d\n", ret);

[Severity: Medium]
Can imx_scu_rx_callback() still observe a stale sc_ipc->rx_size here?

imx_scu_call_rpc() calls reinit_completion(&sc_ipc->done) and assigns
sc_ipc->msg =3D msg before resetting sc_ipc->count and sc_ipc->rx_size, wit=
h no
lock or barrier shared with imx_scu_rx_callback().  Since if (!sc_ipc->msg)=
 is
the only gate in the callback, a delayed RX word can race with the reset:

CPU0                         CPU1
imx_scu_call_rpc()
  reinit_completion(...)
  sc_ipc->msg =3D msg
  sc_ipc->count =3D 0
                             imx_scu_rx_callback() (idx !=3D 0)
                               if (!sc_ipc->msg) -> false
                               sc_ipc->msg[idx] =3D *data
                               sc_ipc->count++
                               count =3D=3D rx_size  <-- stale rx_size
                               complete(&sc_ipc->done)
  sc_ipc->rx_size =3D 0

When a delayed RX word from a timed-out RPC arrives after a reply with
rx_size =3D=3D 1, the callback matches the stale rx_size and completes
sc_ipc->done early with corrupted data.  If an RX channel 0 callback runs
instead, sc_ipc->rx_size =3D 0 clobbers the new size and causes a timeout.

Resetting sc_ipc->count and sc_ipc->rx_size and reinitializing sc_ipc->done
before publishing sc_ipc->msg, synchronized with imx_scu_rx_callback() under
a spinlock, would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214132251.2110=
038-1-stefan.ghetu@nxp.com?part=3D1
