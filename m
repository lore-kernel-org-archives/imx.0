Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461903;
	b=oAkB+sq4L6fZO9iqlfWB50IkcGEAG3C1H3i2PRHpcw28PSdq7XJsw+57514OrVAvYssd
	 sADp+r8QX0NQEvKu81QDQ3X5LvRpAd9f33Nm27yy5Dqpb8SJNpTwckOXdK3rKe7babVEN
	 irhP/oblZplugkb3bW8KVWaOZU0Kbc9uSuDu+eCq0hNGE021D1SXY0UkXQQ0yVAwz+82P
	 z0beXMHuqAKTnCPSoSyMo+MjVYq36GEAsY/K+7Uqu7PuBKbeSyoRSYmWFsKh8AWfnPbyL
	 PZ1JDsNF++LEamitJoS2nALvOKKpXhVpHZCvfuW1HqIUPpZ5O+Yuroni/iZ3EgyzFUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FCVatBIIEFIRkgXNw86cjdfue75/HP5Kvewv6/u4gnA=;
	b=5XjLNaf01Qc522+OpH8nZjpEOYKpEoCG+UKGoDU8yQKA8jR2+WGJVa1uOw0aJj90psF1
	 fuQ231dvxn8H247bomJ/X0T9Mpdau5GBq2e/kpC9j6YsPNSxT/tF7xjOaaqgbAGRZfRHb
	 Om4PiYvVMkYG9Gm1qybGHEGsuqSqgoPcNtarN1W3sAU5iJrSMpvrGkElOI+Pw+TcsJGTj
	 mSACgyHlKrtoqDqi/TfIaK7o2QZKzdLOfT4kAFD+RLbVmQ+YjGtCVmLAZjStJiPIZGs+u
	 ezw179pfrpD8nGAkc5fmSdz32+YwiokZoKb736XNQWEFjuh922Ypeu4Mq+rc9AXADYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHP1+qz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C56F606A322;
	Wed, 16 Dec 2026 22:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHP1+qz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12411F00936;
	Wed, 16 Dec 2026 22:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461902;
	bh=FCVatBIIEFIRkgXNw86cjdfue75/HP5Kvewv6/u4gnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fHP1+qz+kDtznRcrtUUse/Ca+KgvldvQxgQ2w5Kh601XKzxk6+F5W60wSmLeebJeG
	 HEIkBYU8tnTQfxvmv63iJFxs4CcsbxmcJNPCLxzHzNzlRmTTLfaxy0OX1+HqDF6BCj
	 tRqRqhOI6XzvNSumo85SHTNr52ITHXwR57GLeSOCYzRPGLqhNAU3q/G6tkaU8NC48H
	 FwZJigwGBKRd29vO8+qS/l86TgWEmPMS4IVdHoYzl2UEc/FNSX5DftCTyH9BsPmQ/7
	 /pro5zHFjQD1TyENzKp9Ixpf7JiI/IyEmF54xi6RUY6eq279EC1Fu8RZKBDLpDCgEd
	 tv/2NO2c9TsCA==
Message-ID: <sashiko-outbox-274143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: SOF: imx: add SOF probes extraction client
 (IPC3)
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?yJh0ZWZhbiBHaGXIm3U=?= <stefan.ghetu@nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261216223911.2511883-4-stefan.ghetu@nxp.com>
References: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
 <20261216223911.2511883-4-stefan.ghetu@nxp.com>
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
Date: Wed, 16 Dec 2026 22:58:22 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] ASoC: SOF: imx: DMA ring leak and lockout on set_params()
  failure
- [Medium] ASoC: SOF: imx: 32-bit DMA check misses buffer end crossing 4
  GiB
- [Medium] ASoC: SOF: imx: static imx_stream leaks DMA ring and state
  across unbind
- [Medium] ASoC: SOF: imx: unbounded ring size and missing __GFP_NOWARN
  in set_params()
- [Medium] ASoC: SOF: imx: unlocked read of total_bytes_transferred in
  imx_probes_work()
- [Medium] ASoC: SOF: imx: unlocked extractor_stream_tag write racing
  with debugfs
- [Medium] ASoC: SOF: sof_probes_compr_set_params() frees DMA pages
  bound to HDA/ACP
- [Medium] ASoC: SOF: i.MX8 probes lacks suspend/resume and locks out on
  close
- [Medium] ASoC: SOF: imx_probes_work() risks silent torn reads on DSP
  ring overrun
- [Low] ASoC: SOF: imx: direct priv->extractor_stream_tag mutation in
  set_params()
- [Low] ASoC: SOF: imx: readl() used on non-iomem DMA pointer in
  imx_probes_sync_wr()
- [Low] ASoC: SOF: imx_probes_work() triggers spurious poll wakeups
  every 10 ms
- [Low] ASoC: SOF: i.MX8 probes allocates two coherent DMA buffers per
  stream
--

commit 48cf34de222ba0f11961f08e3b4a84a1e718e07f
Author: =C8=98tefan Ghe=C8=9Bu <stefan.ghetu@nxp.com>

ASoC: SOF: imx: add SOF probes extraction client (IPC3)

This commit adds SOF IPC3 probes extraction support for i.MX8 by
registering an imx-probes auxiliary client with a coherent DMA ring
polled by a 10 ms delayed work, and frees compress pages on error paths
in sof_probes_compr_set_params().

> diff --git a/sound/soc/sof/imx/imx-probes.c b/sound/soc/sof/imx/imx-probe=
s.c
> new file mode 100644
> index 0000000000000..4cabb8a11ae4b
> --- /dev/null
> +++ b/sound/soc/sof/imx/imx-probes.c

[ ... ]

> +static void imx_probes_sync_wr(struct imx_probes_stream *s)
> +{
> +	/* the DSP counter is 32-bit and wraps */
> +	s->dsp_wr +=3D (u32)(readl(s->vaddr) - (u32)s->dsp_wr);
> +}

[Severity: Low]
Should this avoid readl() on s->vaddr?

s->vaddr is normal coherent DMA memory (void *) returned by
dma_alloc_coherent(), not __iomem space, so calling readl() triggers
sparse address-space warnings, relies on an indirect linux/io.h include,
and fires MMIO tracepoints on system RAM.  Reading the little-endian
counter with le32_to_cpu(READ_ONCE(*(const __le32 *)s->vaddr)) followed
by dma_rmb() matches coherent DMA usage.

[ ... ]

> +	if (pending > s->ring_size) {
> +		/* the DSP overwrote data we did not read, skip to the oldest valid */
> +		dev_warn_ratelimited(s->dev, "probes ring overrun, dropped %llu bytes\=
n",
> +				     pending - s->ring_size);
> +		s->dsp_rd =3D s->dsp_wr - s->ring_size;
> +		pending =3D s->ring_size;
> +	}

[Severity: Medium]
Can this overrun recovery and the subsequent memcpy() silently deliver
torn probe data?

Because s->ring_size is a power of two, resetting s->dsp_rd to
s->dsp_wr - s->ring_size places the read offset directly on top of the
free-running DSP's active write offset with no margin.  Since
imx_probes_work() never re-reads the DSP write counter after memcpy() to
check whether the DSP overtook the copied range, overwritten bytes are
silently committed to s->produced and passed to userspace.

> +
> +	/* never overwrite data the reader has not consumed yet */
> +	used =3D s->produced - rtd->total_bytes_transferred;
> +	n =3D min_t(u64, pending, rtd->buffer_size - used);

[Severity: Medium]
Is there a data race and missing memory ordering on
rtd->total_bytes_transferred here?

snd_compr_read() updates total_bytes_transferred under stream->device->lock
immediately after sof_probes_compr_copy() runs copy_to_user() on
rtd->dma_area, while imx_probes_work() reads total_bytes_transferred with
no lock and no acquire barrier:

CPU0 (read)                       kworker (imx_probes_work)
snd_compr_read()
  sof_probes_compr_copy()
    copy_to_user(buf, dma_area)
  rtd->total_bytes_transferred +=3D n
                                  used =3D s->produced -
                                         rtd->total_bytes_transferred
                                  memcpy(rtd->dma_area + dst, ...)
                                    <-- can overwrite unread slots

On weakly-ordered arm64, imx_probes_work() can observe the incremented
total_bytes_transferred and overwrite rtd->dma_area while copy_to_user()
is still reading from it, corrupting capture data.  On 32-bit COMPILE_TEST
builds, the plain 64-bit load can also tear and underflow used.

[ ... ]

> +		if (copied)
> +			snd_compr_fragment_elapsed(s->cstream);

[Severity: Low]
Does this cause spurious poll() wakeups every 10 ms when fragment_size is
larger than 10 ms of probe data?

snd_compr_poll() only reports the stream readable once avail reaches
runtime->fragment_size, so waking runtime->sleep on every tick with any
copied bytes forces userspace to wake, acquire the compress and PCM
locks, and go back to sleep.  Checking whether unread bytes reached
rtd->fragment_size before calling snd_compr_fragment_elapsed() would
avoid the extra wakeups.

[ ... ]

> +	/* only keep a ring the firmware could have been given */
> +	if (priv->teardown_failed && s->vaddr) {
> +		/* firmware may still write the ring: stop polling, keep it until rebo=
ot */
> +		cancel_delayed_work_sync(&s->work);
> +		s->retained =3D true;
> +		return 0;
> +	}

[Severity: Medium]
What happens if the system suspends and resumes while a probes stream is
open?

sof_probes_client_drv has no suspend or resume callbacks, and
snd_soc_suspend() only suspends PCM streams.  During suspend,
imx_common_suspend() shuts down the DSP core without stopping
imx_probes_work, and resume cold-boots the firmware with no active probe.
When userspace later closes the stream, ipc->deinit() fails against the
rebooted DSP, setting priv->teardown_failed so imx_probes_compr_shutdown()
leaks the coherent ring and latches s->retained =3D true, locking out all
future opens with -EBUSY until reboot.

[ ... ]

> +	/* firmware needs a power-of-two ring of at least 8 KiB */
> +	if (cstream->runtime->dma_bytes < SZ_8K ||
> +	    !is_power_of_2(cstream->runtime->dma_bytes))
> +		return -EINVAL;
> +	s->ring_size =3D cstream->runtime->dma_bytes;
> +	s->vaddr =3D dma_alloc_coherent(s->dev, IMX_PROBES_HDR_SIZE + s->ring_s=
ize,
> +				      &s->paddr, GFP_KERNEL);

[Severity: Medium]
Can userspace trigger a page allocator WARN_ON_ONCE and pin arbitrarily
large coherent DMA buffers here?

snd_compress_check_input() allows power-of-two buffer sizes up to 2 GiB,
and imx_probes_compr_set_params() enforces no upper bound and omits
__GFP_NOWARN (or DMA_ATTR_NO_WARN).  When ring_size is 4 MiB or larger on
4 KiB-page arm64, IMX_PROBES_HDR_SIZE + s->ring_size exceeds
MAX_PAGE_ORDER and hits WARN_ON_ONCE_GFP(order > MAX_PAGE_ORDER, gfp) on
the page allocator fallback path if CMA cannot satisfy the request.
Capping s->ring_size and passing __GFP_NOWARN avoids both the warning and
unbounded DMA allocations.

[Severity: Low]
Does this allocate two coherent DMA buffers per stream on arm64?

Because CONFIG_SND_DMA_SGBUF depends on X86, SNDRV_DMA_TYPE_DEV_SG in
sof_probes_compr_set_params() aliases SNDRV_DMA_TYPE_DEV and already calls
dma_alloc_coherent() on sdev->dev.  Allocating a second coherent buffer
here doubles contiguous DMA usage (including from the finite reserved pool
on i.MX8ULP) and forces imx_probes_work() and sof_probes_compr_copy() to
bounce every byte through uncached memory twice.

> +	/* DSP can only address 32-bit physical addresses */
> +	if (s->paddr > DMA_BIT_MASK(32)) {
> +		dma_free_coherent(s->dev, IMX_PROBES_HDR_SIZE + s->ring_size,
> +				  s->vaddr, s->paddr);
> +		s->vaddr =3D NULL;
> +		return -ENOMEM;
> +	}

[Severity: Medium]
Can the coherent DMA buffer start below 4 GiB and still cross the 4 GiB
boundary?

This checks only s->paddr, not s->paddr + IMX_PROBES_HDR_SIZE +
s->ring_size - 1.  CMA alignment is capped at CONFIG_CMA_ALIGNMENT
(default 1 MiB) and __dma_alloc_from_coherent() on i.MX8ULP does not
enforce coherent_dma_mask, so an allocation larger than 1 MiB starting
near 4 GiB can straddle 0xffffffff and wrap 32-bit DSP addressing into
low physical memory.

[ ... ]

> +	/* the firmware takes the buffer address from the stream_tag field */
> +	priv->extractor_stream_tag =3D (u32)s->paddr;

[Severity: Low]
Should imx-probes.c avoid mutating priv->extractor_stream_tag directly?

struct sof_probes_priv is private to sof-client-probes.c, and the HDA and
ACP backends only return the stream identifier through sof_probes_host_ops.
Returning the updated stream tag from ops->set_params() would keep
sof_probes_priv encapsulated instead of writing a placeholder 0 in
startup() and reaching into cdev->data here.

[Severity: Medium]
Can this unlocked write to priv->extractor_stream_tag race with debugfs
probe_points handlers?

imx_probes_compr_startup() publishes *stream_id =3D 0 (which is not
SOF_PROBES_INVALID_NODE_ID) before set_params() runs, and neither startup
nor set_params holds priv->lock, whereas sof_probes_dfs_points_write()
synchronizes solely on priv->lock:

CPU0 (compress)                   CPU1 (debugfs)
sof_probes_compr_startup()
  priv->extractor_stream_tag =3D 0
                                  sof_probes_dfs_points_write()
                                    mutex_lock(&priv->lock)
                                    priv->extractor_stream_tag !=3D INVALID
imx_probes_compr_set_params()
  priv->extractor_stream_tag =3D
    (u32)s->paddr  <-- data race
                                    ipc->points_add()  <-- before init()

Holding priv->lock around the extractor_stream_tag update and ipc->init()
(matching sof_probes_compr_shutdown()'s card->pcm_mutex -> priv->lock
order) would serialize both.

[ ... ]

> +int imx_probes_register(struct snd_sof_dev *sdev)
> +{
> +	spin_lock_init(&imx_stream.lock);
> +	INIT_DELAYED_WORK(&imx_stream.work, imx_probes_work);
> +
> +	return sof_client_dev_register(sdev, "imx-probes", 0, &imx_probes_ops,
> +				       sizeof(imx_probes_ops));
> +}
> +
> +void imx_probes_unregister(struct snd_sof_dev *sdev)
> +{
> +	sof_client_dev_unregister(sdev, "imx-probes", 0);
> +}

[Severity: Medium]
Does the file-scope static imx_stream leak a retained DMA ring and keep
stale state across device unbind and rebind?

After a failed PROBE_DEINIT sets imx_stream.retained =3D true,
imx_probes_unregister() never frees imx_stream.vaddr or clears
imx_stream; on i.MX8ULP, imx_unregister_action() then calls
of_reserved_mem_device_release() while the allocation is still live.
If the device is later rebound without unloading snd-sof-imx8,
imx_probes_register() leaves retained =3D true, vaddr non-NULL, and dev
pointing to the old device, keeping probes permanently blocked with
-EBUSY.

> diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client=
-probes.c
> index 25c001e5e6bef..bf47ae2a5063f 100644
> --- a/sound/soc/sof/sof-client-probes.c
> +++ b/sound/soc/sof/sof-client-probes.c
> @@ -129,19 +129,24 @@ static int sof_probes_compr_set_params(struct snd_c=
ompr_stream *cstream,
> =20
>  	ret =3D ops->set_params(cdev, cstream, params, dai);
>  	if (ret)
> -		return ret;
> +		goto free_pages;
> =20
>  	ret =3D sof_client_boot_dsp(cdev);
>  	if (ret)
> -		goto free_pages;
> +		goto free_pages;
> =20
>  	ret =3D ipc->init(cdev, priv->extractor_stream_tag, rtd->dma_bytes);
>  	if (ret < 0) {
>  		dev_err(dai->dev, "Failed to init probe: %d\n", ret);
> -		return ret;
> +		goto free_pages;
>  	}
> =20
>  	return 0;
> +
> +free_pages:
> +	/* a retried SET_PARAMS allocates new pages and would leak these */
> +	snd_compr_free_pages(cstream);
> +	return ret;
>  }

[Severity: Medium]
If sof_client_boot_dsp() or ipc->init() fails here on i.MX8, does this
leak the coherent DMA ring and permanently lock out probes?

ops->set_params() already allocated imx_stream.vaddr, and the free_pages
path leaves it allocated, so any retried SET_PARAMS fails with -EBUSY.
When userspace then closes the stream, sof_probes_compr_shutdown()
unconditionally calls ipc->deinit(), which fails because PROBE_INIT never
succeeded, setting priv->teardown_failed =3D true and causing
imx_probes_compr_shutdown() to retain the buffer and latch
s->retained =3D true until reboot.

[Severity: Medium]
Can jumping to free_pages after ops->set_params() succeeded free DMA
pages that are still programmed into Intel HDA or AMD ACP hardware?

Unlike i.MX8, hda_probes_compr_set_params() programs
cstream->runtime->dma_buffer_p into the HDA stream BDL registers, and
acp_probes_compr_set_params() saves runtime->dma_buffer_p in stream->dmab
and enables the ACP ATU PTEs pointing at those pages.  Calling
snd_compr_free_pages() on sof_client_boot_dsp() or ipc->init() failure
frees the pages and dma_buffer_p without unprogramming the BDL or PTEs;
if ipc->init() timed out after firmware accepted PROBE_INIT, hardware DMA
can corrupt freed host pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216223911.2511=
883-1-stefan.ghetu@nxp.com?part=3D3
