Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=4GKs8j/OfMIm3YEeisD7swMfrN236edt5S/b8xvsKjsHRA5zzq5QY6c3oaPM0pjuiOqv
	 thZuEiUAGUKbJZ67UtMRQTle+r/O3gHN1xQcm4xokM8Up1oP0AZBscyYvYeRFz/8ew5+9
	 ylBT7h2F6Rtr1bXrQbrzoAXxXZdzlc7sD9TdcmHEh/32iprXkXOqbnG6YWnVr8+WqUGky
	 yM6pOMRTwyYUu21lVDb5JYTi/si5//aqX9crqFl0Ah73AGb4pJylz0O9UzsBXKX44sWAW
	 p7YtVaGFIFovjtAyaZUGVZdiU7Us1aoePHeulNCR6HOrBEIyLtM42sRkikCbl8hHj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8Zu37hep6L7PiqJ/4Fbwd7VYxsB18ynYhWlsdnkkvpE=;
	b=LcBfqMVUKUOoDFb/ZBhdPVYRQ6Plpx1+SSytJBeDzW2s9qJFxkEaD412elFTJuqtcdRn
	 eqpWse3ZxtrowLWnXbZ4cYu2n216LLpA81sQkaeiwaLZD0V/DMBySAYNDKIRnRT4xFTe1
	 IctjsZ5TfTSxIbIjPV5vNjDk9OLI0g7UV0B0zubB6qK68FtLS9EV03JFHhAyG5+HQQhEo
	 JFB5CUzGbLyUvlc4ua4we7//D+ojFqPfRLJwnd2NAbyZHhos12WXTHiR9rSdf70NN0WIk
	 RjCizbM8Ly/OCZ5CM8i83hpovih0m/GeeSs+i6agKOX7ZNP1pdAHayYcaEdN5RfE42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhPxFsuY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31B2606FA31;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhPxFsuY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80331F0180E;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=8Zu37hep6L7PiqJ/4Fbwd7VYxsB18ynYhWlsdnkkvpE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FhPxFsuYCOJlzl6SirJeiUw9Uo4PbptCMAH4z9VA92GNmKGXltm1GGJmqg+ffvA2M
	 G0R19LgVEB94ur+AgzVyALd7SasYXfDblh9M8MPJM1xusel9+kyn+kLiWzElYeew+d
	 i4BcFCmgwUut38xDU6H8V7s8XIe73gKlxGHXp/o5M7eW8//6eety54El8jqDqNrrAm
	 5Ig+qE37a/YuhsqOzp+bTgFxNhES7U7nX6T+63B1cdtvyzTrOTDLipzz7Gk/dEGWa1
	 HSo9HNV7c5Zi6Q/6B4nWpkBao+4NljY6IfuTT2VPOBbLTo6b5+tHsw357mROXVpBLQ
	 pPa9O+LGfc/rA==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linuxppc-dev@lists.ozlabs.org, Frank Li <Frank.Li@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Mark Brown <broonie@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-arm-kernel@lists.infradead.org, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, linux-kernel@vger.kernel.org, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, imx@lists.linux.dev, 
	linux-sound@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Liam Girdwood <lgirdwood@gmail.com>, 
	Takashi Iwai <tiwai@suse.com>
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on
 unbind
Message-ID: <20261214-mellow-hypersonic-oarfish-c02cdc@quoll>
References: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:29:52 +0800, Hao Jiang wrote:
> imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
> the ASoC component registered by devm_snd_soc_register_component() is still
> registered.  The component is only unregistered by devres after remove()
> returns, and that unregistration leads to snd_soc_unbind_card() and then
> snd_card_disconnect_sync(), which waits until all open PCM file descriptors
> are closed.  If userspace closes the PCM descriptor in that window,
> imx_rpmsg_pcm_hw_free() calls flush_workqueue() on the workqueue that
> remove() has already destroyed, so the freed workqueue structure is read
> again; the flush then continues and dereferences it once more in
> flush_workqueue_prep_pwqs().
> 
> The problem reproduces on 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y: the
> report below was printed on 3 of 3 boots while the platform device was
> unbound with a PCM descriptor held open.  The allocation stack shows
> __alloc_workqueue() called from imx_rpmsg_pcm_probe(), and the object is
> freed through the pool_workqueue release worker of destroy_workqueue(),
> which is the only destruction path of that workqueue.
> 
> Unregister the component before destroying the workqueue.  With
> snd_soc_unregister_component(&pdev->dev) the component is removed from the
> card while rpmsg_wq is still alive, so any hw_free() that the card teardown
> has to wait for flushes a live workqueue, and destroy_workqueue() runs
> afterwards.  The devres action installed by
> devm_snd_soc_register_component() still runs later, but the component is no
> longer found then and the call becomes a no-op, so the component is not
> unregistered twice.  The probe failure path needs no change because no
> component has been registered there.
> 
> Fixes: 3c00eceb2a53 ("ASoC: imx-pcm-rpmsg: Add platform driver for audio base on rpmsg")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_LOCKDEP=y).  Without this change the
> KASAN report appears in 3/3 boots; with this change the same steps complete
> with no KASAN report in 2/2 boots and the guest shuts down normally.
> A reproducer is available privately on request.
> 
> [   14.930786] BUG: KASAN: slab-use-after-free in touch_wq_lockdep_map+0x1a/0xd0
> [   14.930825] Read of size 8 at addr ffff88800c21e170 by task reproducer/91
> [   14.930888] Call Trace:
> [   14.931016]  touch_wq_lockdep_map+0x1a/0xd0
> [   14.931032]  __flush_workqueue+0xdc/0x860
> [   14.931158]  imx_rpmsg_pcm_hw_free+0x3a/0x50 [imx_pcm_rpmsg]
> [   14.931179]  snd_soc_pcm_component_hw_free+0xd7/0x150
> [   14.931217]  soc_pcm_hw_clean+0x186/0x2a0
> [   14.931248]  snd_pcm_release_substream.part.0+0x15d/0x180
> [   14.931288]  __fput+0x1f1/0x4b0
> [   14.931351]  __x64_sys_close+0x50/0x90
> [   14.931491] Allocated by task 82:
> [   14.931545]  __alloc_workqueue+0x78/0xb40
> [   14.931569]  imx_rpmsg_pcm_probe+0x86/0x2d0 [imx_pcm_rpmsg]
> [   14.931817] Freed by task 0:
> [   14.931868]  kfree+0x31f/0x500
> [   14.931879]  rcu_core+0x3f8/0xdc0
> [   14.931991]  pwq_release_workfn+0x444/0x610
> 
>  sound/soc/fsl/imx-pcm-rpmsg.c | 1 +
>  1 file changed, 1 insertion(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




