Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703337;
	b=HTbP53d9c/w0xalv5ESPnpmUneesxSruV2ty7NKUu/tEEtJWI4E5EmNGBF8kItZQFajp
	 SyuPvSQI1/uYAhWluy/Ss5+3mllolb7h1jwmx7YraO3/Afn/OCWY0rKRc8Pg/Pm8+EJjz
	 DiRbtdrvoMSMFCW7i9Z4zPCgHsR+6YV3zwLEz2U4u9Db7n7bZQaeqHmxOJBB0axWV4GgN
	 hg6XA90nmw5hs/hWtnCU3U1uNKpSGrpJKmN0hSlfLZbfrXeOVs7Zen9emAt2ILC6V71k1
	 EuDp9CrUc+uhaLR1iMUTMwInzh1vuOBPCXsFLrP/KM7SjDSxxGZtjWt3vK6aL421i0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QHXisLnDa48BTIXsOZq6sY2ggNWHVU77tFNWCKOJDA4=;
	b=OVrJpugCF8UJzT47cO2koHdY/WyMkHffjJkOSqRL1dUbKdpVSk3bbx3rRtFBri77GDxv
	 RPmZnR9UVP6ICYIpQmRumUO3EJ7+RPFpFwUX3yGJAb0Vl4WGdvXeLKznfUxEDphAW+BIZ
	 +0IQijVJgOwWu/roL6X48HiufJzaZU0Vln3ow8JvrR7f3jkDndblWpj4P9vrMi8Y/duxb
	 HZy42LcjptbC1lmnaAd2sh01pNnU1EIrPZbtDR1SHWWSjy8ul1qWwE3Htjbw6voJtptm+
	 wXHjko7Y9N2WBGLPVqHcKIH6qFMIlmnYaM1vdz9u0fAcYAuOAj565Om8vVTY1kyt2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oijpczPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B20606A31D;
	Tue,  8 Dec 2026 04:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oijpczPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460B01F00936;
	Tue,  8 Dec 2026 04:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703337;
	bh=QHXisLnDa48BTIXsOZq6sY2ggNWHVU77tFNWCKOJDA4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oijpczPb5bKZ682yOU+0pUdbHtvY4jLqZWOv+0hOm61lrI/QJXL6qkog4XJngctfQ
	 jjRV/uTNZbLZpexuDG7u4hE1R42Wu1VJ8MgtswvvcWzKPELS2+vq5THmtnI8D4rwya
	 Ihmwps9U9Ps4QXgF7RMWZqjWt04tneVuECBsHT/DsaCeBCT2gBOd7gcnD0rR2TeY+x
	 DxYx8jOZCSMWjYXjfpQxE17WxufObLk+jahVDuTh+ZZcfRpa7by4UTRTWvfXziPpcL
	 VS5B7NYTg+GmXBPvsodSBsPsIctDbBYl1I/63NvCJ9qzsyL8UMlSO5iwJl4ve8Blhq
	 DSfP/7r+GZmxw==
Message-ID: <sashiko-outbox-255718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/11] arm64: dts: imx95: Add video codec node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <de4ae69d795ebae649254e9778b52ed3860b358c.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <de4ae69d795ebae649254e9778b52ed3860b358c.1796632836.git.nas.chung@chipsnmedia.com>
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
Date: Tue, 08 Dec 2026 04:15:36 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] media: chips-media: wave6: UAF of m2m_ctx during release and
  job finish
- [High] media: chips-media: wave6: unlocked work_buffers_avail access
  in hard IRQ
- [High] media: chips-media: wave6: asymmetric encoder instance
  streaming lifecycle
- [High] media: chips-media: wave6: infinite M2M job loop on seek_header
  failure
- [Medium] media: chips-media: wave6: wave6_vpu_get() skipped if core
  already active
- [Medium] media: chips-media: wave6: stale fbc_buf_registered after
  destroy_instance
- [Low] media: chips-media: wave6: debugfs dir leaked in
  wave6_vpu_core_probe()
--

commit f15db898a38e4f4ce17ae183b662b0e5366cf7f1
Author: Nas Chung <nas.chung@chipsnmedia.com>

arm64: dts: imx95: Add video codec node

This commit adds the disabled Chips&Media Wave633 video codec node and its
four interface child nodes to imx95.dtsi.

> diff --git a/arch/arm64/boot/dts/freescale/imx95.dtsi b/arch/arm64/boot/d=
ts/freescale/imx95.dtsi
> index d20c2498b9aa2..b6323e527ab78 100644
> --- a/arch/arm64/boot/dts/freescale/imx95.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx95.dtsi
> @@ -2139,6 +2139,43 @@ vpu_blk_ctrl: clock-controller@4c410000 {
>  			assigned-clock-rates =3D <133333333>, <667000000>, <500000000>;
>  		};
> =20
> +		vpu: video-codec@4c4c0000 {
> +			compatible =3D "nxp,imx95-vpu";

[Severity: Low]
Does the Wave6 core driver leak the top-level wave6 debugfs directory?

In drivers/media/platform/chips-media/wave6/wave6-vpu-core.c,
wave6_vpu_core_probe() creates WAVE6_VPU_DEBUGFS_DIR with
debugfs_create_dir(), but neither probe error handling, device removal, nor
wave6_vpu_core_unregister_driver() ever removes it.  Only per-instance files
are cleaned up in wave6_vpu_remove_dbgfs_file(), leaving the directory behi=
nd
after unbind or module unload.

[Severity: Medium]
Can wave6_vpu_get() be skipped when creating a decoder or encoder instance =
if
the core device is already runtime-active?

In drivers/media/platform/chips-media/wave6/wave6-vpu-core.c,
wave6_vpu_core_runtime_resume() only calls wave6_vpu_get() when
core->active_count is non-zero:

drivers/media/platform/chips-media/wave6/wave6-vpu-core.c:wave6_vpu_core_ru=
ntime_resume() {
	...
	if (atomic_read(&core->active_count)) {
		ret =3D wave6_vpu_get(core->vpu, core->reg_base);
		if (ret)
			return ret;

		core->vpu_held =3D true;
	}
	...
}

If the core device is runtime-resumed while active_count is 0 (for example,
via sysfs power/control set to on), it enters RPM_ACTIVE with core->vpu_held
still false.  When wave6_vpu_dec_create_instance() or
wave6_vpu_enc_create_instance() later calls wave6_vpu_core_activate() and
pm_runtime_resume_and_get(), runtime PM returns immediately without invoking
wave6_vpu_core_runtime_resume(), leaving the parent VPU unpowered and
unbooted when MMIO accesses start.

[Severity: High]
Can closing a codec fd or completing a job trigger a use-after-free of
inst->v4l2_fh.m2m_ctx?

In wave6_vpu_dec_release() and wave6_vpu_enc_release(),
v4l2_m2m_ctx_release() frees inst->v4l2_fh.m2m_ctx before
wave6_vpu_dec_destroy_instance() or wave6_vpu_enc_destroy_instance() calls
wave6_vpu_disable_instance() to synchronize the IRQ and cancel
inst->task_timer:

CPU0                                CPU1
wave6_vpu_dec_release()
  v4l2_m2m_ctx_release(m2m_ctx)
    kfree(m2m_ctx)
                                    wave6_vpu_device_run_timeout()
                                      deref inst->v4l2_fh.m2m_ctx
                                        <-- use-after-free
  wave6_vpu_dec_destroy_instance()
    wave6_vpu_disable_instance()
      synchronize_irq(...)
      cancel_delayed_work_sync(...)

A late threaded IRQ in wave6_vpu_core_irq_thread() can hit the same window
because inst->enable is still true until wave6_vpu_disable_instance() runs.
In addition, wave6_vpu_finish_job() uses non-synchronous cancel_delayed_wor=
k()
on inst->task_timer, allowing wave6_vpu_device_run_timeout() to race with
v4l2_m2m_job_finish() on m2m_ctx.

[Severity: High]
Can starting and stopping only the encoder OUTPUT queue leave the hardware
encoder running with stale parameters and undersized DMA buffers?

In drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c,
wave6_vpu_enc_start_streaming() creates the hardware instance, allocates FBC
and auxiliary DMA buffers, and moves inst->state to VPU_INST_STATE_PIC_RUN
regardless of which queue starts first.  However,
wave6_vpu_enc_stop_streaming() only destroys the instance when stopping the
CAPTURE queue.

If userspace starts and stops only the OUTPUT queue, neither queue is busy
afterward, so VIDIOC_S_FMT can change the resolution or format while
inst->state stays VPU_INST_STATE_PIC_RUN.  On the next VIDIOC_STREAMON,
instance setup and buffer allocation are skipped, so the hardware runs with
the old configuration and undersized buffers.

[Severity: Medium]
Should wave6_vpu_dec_destroy_instance() clear inst->fbc_buf_registered?

During an OUTPUT seek, wave6_vpu_dec_queue_setup() destroys the firmware
instance via wave6_vpu_dec_destroy_instance() while reusing the same struct
vpu_instance, leaving inst->fbc_buf_registered set to true.  If userspace
restarts OUTPUT and issues V4L2_DEC_CMD_STOP before a new sequence header is
parsed, wave6_vpu_dec_prepare_decode() skips wave6_vpu_dec_finish_drain()
and attempts to seek a header on an empty stream instead of completing the
drain.

[Severity: High]
Can a failed wave6_vpu_dec_seek_header() put v4l2-mem2mem into an infinite
workqueue loop?

When wave6_vpu_dec_seek_header() returns an error (such as -EINVAL on an
unsupported bitstream), wave6_vpu_dec_prepare_decode() calls
vb2_queue_error() on both queues and returns -EAGAIN without dequeuing the
source buffer or leaving VPU_INST_STATE_OPEN:

drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c:wave6_vpu_dec_prep=
are_decode() {
	...
	if (inst->state < VPU_INST_STATE_PIC_RUN) {
		if (inst->state =3D=3D VPU_INST_STATE_OPEN &&
		    wave6_vpu_dec_seek_header(inst)) {
			vb2_queue_error(v4l2_m2m_get_src_vq(inst->v4l2_fh.m2m_ctx));
			vb2_queue_error(v4l2_m2m_get_dst_vq(inst->v4l2_fh.m2m_ctx));
		}

		return -EAGAIN;
	}
	...
}

Because vb2_queue_error() does not clear q->streaming and
wave6_vpu_job_ready() unconditionally returns 1 in VPU_INST_STATE_OPEN,
v4l2_m2m_job_finish() in wave6_vpu_device_run() immediately reschedules
job_work with the same buffer still queued, looping forever.

[ ... ]

> +			interface@4c480000 {
> +				reg =3D <0x0 0x4c480000 0x0 0x10000>;
> +				interrupts =3D <GIC_SPI 299 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			interface@4c490000 {
> +				reg =3D <0x0 0x4c490000 0x0 0x10000>;
> +				interrupts =3D <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			interface@4c4a0000 {
> +				reg =3D <0x0 0x4c4a0000 0x0 0x10000>;
> +				interrupts =3D <GIC_SPI 301 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			interface@4c4b0000 {
> +				reg =3D <0x0 0x4c4b0000 0x0 0x10000>;
> +				interrupts =3D <GIC_SPI 302 IRQ_TYPE_LEVEL_HIGH>;
> +			};

[Severity: High]
Is vpu->work_buffers_avail protected against concurrent hard IRQs from these
four interface nodes?

Each interface node registers its own IRQ handler in wave6_vpu_core_probe()
while sharing a single parent struct wave6_vpu_device.  When
W6_INT_BIT_REQ_WORK_BUF fires, wave6_vpu_core_irq() calls
wave6_vpu_require_work_buffer(), which updates work_buffers_avail without
locking:

drivers/media/platform/chips-media/wave6/wave6-vpu.c:wave6_vpu_require_work=
_buffer() {
	...
	if (WARN_ON(vpu->work_buffers_avail =3D=3D 0))
		goto exit;

	vpu->work_buffers_avail--;
	vb =3D &vpu->work_buffers[vpu->work_buffers_avail];
	...
}

Two concurrent hard IRQs on different CPUs can hand the same DMA work buffer
to two VPU instances, or underflow the unsigned u32 counter past zero and
index out of bounds on vpu->work_buffers[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D10
