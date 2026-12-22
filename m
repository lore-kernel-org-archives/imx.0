Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922576;
	b=NyfIyEMIWy37tZljePnDPBtUjA0pUbbwRFZ2eV+NLCiGci9xJAU5ZRIQi3jTYfxIMvhT
	 xY/ilMohorRAGul+wZowEfRVO9ganM9xRWMuK7QYjIpUMp+ITAO5B1Hjck7vrSZRbbMgO
	 qPZnuUaVmcDlJbN5eGvSOuTRN0etzP1rGWSBG4viVJFqj5ZRWSKRD++Idt+cRmJ3c59TX
	 SUqyyTQhCVS3a10H/w4IkuIpAqYt6fucLaHR3iGGY/uT48AKjIypG652s9/qxzm3oPDO9
	 t3sTkyT7f6RcNBkCVWjOlE8lA1AFo3r+dkM8FfbMhAnL4Bj8gHuAMzO4CtEcAoue4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tk7jXR3CV2PhwqzoTR03ap5eopSvgWfWIecIYFH2sz8=;
	b=GBDIZWndl5JGXnIpT/UBGp7cJPl6ZF8yJJydAeK+hWoTm4uaQtgUbhd9jEbQct9H8e5T
	 OYXtaBrdr1ixoZGuLudr+yhSCgCo5n5k9jGfh9GaLsmh7r5Umr15L+viR4IfImk9u0Xzi
	 rkbyLwBydY7aoquH0xWSoJrBYLONOGyGsie6kqkgUyS6qP8r+QZliCnYIN+R9BNibG5xq
	 J2GLKDXNXiXOYlChQgNZKkYFo+f+Hun0LuQHi7d9ToRQMM0AU1GZhq09lYgfoyg7ig/uk
	 n8XGG4yScHmWqb5VNzHV4L38loxuYhCcyZsINHhGEbVxipszNLM3fph2SVR6bNbPTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGBgxbbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7605606A31A
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGBgxbbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B671F000D9;
	Tue, 22 Dec 2026 06:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922576;
	bh=Tk7jXR3CV2PhwqzoTR03ap5eopSvgWfWIecIYFH2sz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OGBgxbbDh13EbZzXZCJh6JKlx/pIj7YIZnMtO0r+7B09/GYz+n2kWpFlycBzhVjZ+
	 R3pY0qGx4R39zDIPTLouAn6jAAlsfSFM5CCntDNcYGpoVX3CvV1MWEvF4IsJ+ZHABW
	 HyZ5Iwbj33yvX7M6HSD5ZmFXLOg0r93hCZ4UGFhSP6+JlAVIQ3h/wYH+wX0feslcAp
	 jc8aCuYCq3Fguzn9UhPxO1ETwH2fdffonu52Jl4tmOEQKsXBwFCRjddKyGFovsPf3a
	 A0pBC0c2oHAsNXyTGvxKfW8EhFndxDpMXzPj56VRArENB/tInx0xoKC025zc/Vv8Vi
	 9CU43Qc8EYdPg==
Message-ID: <sashiko-outbox-283898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/8] media: amphion: Restore VPU setup after power
 loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ming Qian" <ming.qian@oss.nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-amphion-pm-v2-8-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
 <20261222-amphion-pm-v2-8-95b9b4f5eb58@oss.nxp.com>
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
Date: Tue, 22 Dec 2026 06:56:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: amphion: free mbox before cancelling work in
  vpu_core_remove()
--

commit 5307961abb022592172ff1edb6a70ad66b244f51
Author: Ming Qian <ming.qian@oss.nxp.com>

media: amphion: Restore VPU setup after power loss

This patch ties VPU hardware setup references to runtime PM callbacks and
serializes them with a new setup_lock mutex, so hardware setup is restored
after power loss.  It also reuses the runtime PM callbacks for system sleep
and releases active runtime resources on probe failure or device removal.

> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/pl=
atform/amphion/vpu_core.c
> index bfffe05701bf2..f49eb07169d3a 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c

[ ... ]

> @@ -726,6 +739,7 @@ static void vpu_core_remove(struct platform_device *p=
dev)
> =20
>  	vpu_core_remove_dbgfs_file(core);
>  	pm_runtime_disable(dev);
> +	vpu_core_release_active_resources(core);
> =20
>  	vpu_core_unregister(core->parent, core);
>  	memunmap(core->fw.virt);

[Severity: Medium]
Can vpu_core_release_active_resources() free the mailbox channels and drop
VPU setup references while message work is still running?

If the core is still runtime-active during removal (for example, with
runtime PM forbidden via sysfs power/control), this calls vpu_mbox_free()
and vpu_core_put_vpu() before vpu_core_unregister() cancels core->msg_work
and core->msg_delayed_work.

Because vpu_msg_run_work() reschedules core->msg_delayed_work and
vpu_mbox_free() frees the TX channels before core->rx.ch, a work item can
still call vpu_mbox_send_msg() concurrently:

CPU0                                CPU1
vpu_core_remove()                   vpu_msg_delayed_work()
  vpu_core_release_active_resources()
    vpu_mbox_free()                   ...
                                        vpu_mbox_send_msg()
                                          mbox_send_message()
                                            if (!chan || !chan->cl ...)
      mbox_free_channel()
        chan->cl =3D NULL
                                            msg_submit(chan)
                                              chan->cl->tx_prepare
                                                <-- NULL pointer dereference

mbox_send_message() checks chan->cl without holding chan->lock, so clearing
chan->cl concurrently in mbox_free_channel() causes a NULL pointer
dereference in msg_submit() or mbox_send_message().

Cancelling the message work before releasing the mailbox channels and VPU
setup references (while keeping core->vpu valid until vpu_core_put_vpu()
completes), matching vpu_core_suspend(), would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-amphion-pm=
-v2-0-95b9b4f5eb58@oss.nxp.com?part=3D8
