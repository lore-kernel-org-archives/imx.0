Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461492;
	b=rtFUrt8fdxy3/a8LUhxY1OITFg/2vfV7t2nzDwBUfUmm6n9tXH2DGeBXq4GxND/aQ+5B
	 qV+TnKpmAHLYjXyYt2+8gh5lGpb//OSUyUFpjG8lPIVPfKy8L9RClmT+uaY1lr4ZF5CLr
	 H/ArwRroiJKezZOPlv1xwBlXYsII2piS2W8KV4kj7RK2NlPp5k6sIXh33U/F73M4zmhGX
	 aYMoLC6JG5OHvsP5wAGO917TUrJ+RmPSzHRkoOJfgUvheLeS/XptCcSJh4gxQ5vAlPF9I
	 S4F0Fe3iykkaECm0UjF/kCyUkNF2Ye9wtrl+S4C2yCSqLVL1J+5K6rljNqvzoEP0HHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uxVlcdu/SUeRGKq1ksfG5NwcgyjTHsizpKKRGR5EBkA=;
	b=K/eQl57m0/cUKUHOToUXe78VXlM0YWE5c4R0w1aOkBfa4koq6AhoellPqNAVqP14HIXh
	 iu7A3caValrhstFOGPTZdRxiM+a+4iBR4EO6WAua9fsZo2LZ1GgubEHVdBG0e6Ro+MgH4
	 1zVNT9mgz6H+uADU4VRFtMDzFZl4+3xjwI+0b9xjthDJyB/aijmtIt8lLK2j5T8+ilBfe
	 f3rXb6dc2kJ2zwLlKZsGm7cIhqZ4nUowLvIUCnxok/QFE91laCl/QyFCp5FvereL/N3Jh
	 D7kP5MQAfzfJsqeIMEssEMMghdGqV+uRBpgyIEfmxYlziG3dOuKC1oiyYQnGJlKNGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnAKTuh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4594B606A31D;
	Wed, 16 Dec 2026 22:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnAKTuh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D191F00936;
	Wed, 16 Dec 2026 22:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461491;
	bh=uxVlcdu/SUeRGKq1ksfG5NwcgyjTHsizpKKRGR5EBkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jnAKTuh1GisAx8cR3eqeYrLDRsM5u+HiwbXTgJh0Rk5R7ZetGWgRd1+aJD01jxOtA
	 UN4JCwNMFV31f52XgdWefutIzALJR+h6GSJkyD4e4BMAZz1plMNUnGnXDs6O0DSklp
	 uVNqkJIG3bwKCe0qe0UYlHW0wLWMdge5PGowp4tQBb6ttEaYRsh/G074JYCupjjwdz
	 B8rYIZLxIQRtCSlZBJZnGQ1x8Q+cI2S3iuOTViZIS3VtJLNgxTkq8hIKTY/447sMXt
	 xwG6H5tD4ZAK9CaKytAdRQqC9+TMlQoncsocnLeKOQXiR6ou3qbj3ME8sBniit5i2B
	 qVPGZfi602Wtw==
Message-ID: <sashiko-outbox-274139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: SOF: probes: serialize probe point changes
 with stream shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?yJh0ZWZhbiBHaGXIm3U=?= <stefan.ghetu@nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261216223911.2511883-3-stefan.ghetu@nxp.com>
References: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
 <20261216223911.2511883-3-stefan.ghetu@nxp.com>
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
Date: Wed, 16 Dec 2026 22:51:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: SOF: probes: priv->lock held across copy_to_user() in
  debugfs read
- [Medium] ASoC: SOF: probes: spurious teardown_failed on uninitialized
  shutdown
- [Low] ASoC: SOF: probes: missing Fixes trailer for shutdown race fix
--

commit 8b02639e85546e74d6a180d29413bd7b24adfc0e
Author: =C8=98tefan Ghe=C8=9Bu <stefan.ghetu@nxp.com>

> ASoC: SOF: probes: serialize probe point changes with stream shutdown
>
> The probe_points and probe_points_remove debugfs writes check
> priv->extractor_stream_tag and then send the points add or remove
> IPC. Nothing orders them against sof_probes_compr_shutdown(), which
> removes all active points, sends the probe deinit IPC and resets the
> tag. A write that runs while the extraction stream is shut down can
> pass the tag check and then send its IPC after the probe has been
> deinitialized, or leave a point connected that shutdown has already
> enumerated and missed.
>
> Add a mutex to struct sof_probes_priv, hold it in shutdown from the
> point removal until the tag is reset, and take it in the points read
> and both debugfs writes. User input and the read buffer are set up
> before the lock is taken, so only the tag check and the IPCs run
> under it.
>
> Signed-off-by: =C8=98tefan Ghe=C8=9Bu <stefan.ghetu@nxp.com>
> Reviewed-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
> Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
> Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>

[Severity: Low]
This looks like a bug fix for the stream shutdown race.  Should this
include:

  Fixes: 3dc0d7091778 ("ASoC: SOF: Convert the generic probe support to SOF=
 client")

> diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client=
-probes.c
> index 9a7be4083758f..25c001e5e6bef 100644
> --- a/sound/soc/sof/sof-client-probes.c
> +++ b/sound/soc/sof/sof-client-probes.c

[ ... ]

> @@ -94,14 +96,16 @@ static int sof_probes_compr_shutdown(struct snd_compr=
_stream *cstream,
>  	ret =3D ipc->deinit(cdev);
>  	if (ret < 0)
>  		dev_err(dai->dev, "Failed to deinit probe: %d\n", ret);
> +	/* the host ring may still be written by firmware if deinit failed */
> +	priv->teardown_failed =3D ret < 0;

[Severity: Medium]
Can priv->teardown_failed be set here even when ipc->init() never ran?

In sof_probes_compr_set_params(), ops->set_params() allocates the host
ring before sof_client_boot_dsp() and ipc->init().  If
sof_client_boot_dsp() fails, closing the stream runs
sof_probes_compr_shutdown(), failing ipc->deinit() and setting the flag.

With commit "ASoC: SOF: imx: add SOF probes extraction client (IPC3)",
imx_probes_compr_shutdown() then skips dma_free_coherent() and sets
s->retained, leaking the DMA buffer and failing later probe opens with
-EBUSY until reboot even though firmware never got the ring address.

Tracking whether ipc->init() succeeded before setting teardown_failed
would avoid this.  Also, priv->teardown_failed is not mentioned in the
commit message.

[ ... ]

> @@ -265,6 +272,7 @@ static ssize_t sof_probes_dfs_points_read(struct file=
 *file, char __user *to,
>  	pm_runtime_put_autosuspend(dev);
> =20
>  exit:
> +	mutex_unlock(&priv->lock);
>  	kfree(buf);
>  	return ret;
>  }

[Severity: Medium]
Should priv->lock and the runtime PM reference be released before
simple_read_from_buffer()?

simple_read_from_buffer() calls copy_to_user() while both are still
held, contradicting the commit message's claim that only the tag check
and IPCs run under the lock.

A stalled userspace page fault (for example via userfaultfd) then holds
priv->lock indefinitely, blocking sof_probes_compr_shutdown()
uninterruptibly while soc_compr_clean() holds card->pcm_mutex.  Since
buf is local and already populated, both can be released before the copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216223911.2511=
883-1-stefan.ghetu@nxp.com?part=3D2
