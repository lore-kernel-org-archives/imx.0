Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692457;
	b=2B0t2LoMwLDTVRccXgkzBlWMfgc1Ikdrvts83LIqUmhjw1WqtUCAXcWYaEfkcJLx7z0t
	 WjT29aGeAzyV3xUh7JX+BTJ8v8b+qUo81/TPafLNfN5UI8d7F4wZ5kcBpM3OzJbeccB67
	 L2Y0JfYQZ+fdUBZ9omv2I4A00squ/eeNBT2kwwcRD5FelktSDzA12I1tbdhM3Qn7j4tve
	 8+xddbNRV+ezOq+ctZ98/mqJB88gn665IVMDvsj68TlNjbm7MCjXSIbo9sObgX8sTf5lh
	 BP/c83NcSetK/Cuy9pNClGy8czfXqqsVfPLVaiHgj/inxUqk3ZLvAFEIUsY6UgDdpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=A7Ega5rL+3Hmn60LOh1GOBQ8rz58TPz6mrCTOKk/nf4=;
	b=Jieg3TRN1N6/keGBeE6Myzix7qj3Zsl17znOyXLFo5KervQI05/ujj+DNnwvmioTZe31
	 b/pTS96HphRCKbOvmWcWDJeK/5sfpvy2Q9Bp4L0/JPNZUnngMRmMJR9M23az1Iyh7OX/J
	 elnXPtEaEHRYL20ipQ9wTL3GuAt/+3FbWBKDd4yaeppZUYr/ZmiqLByKU/OK5rdZ8Kusl
	 x9flI9bMLxZIAOMkHO6yIovGsiP7waSzWBVjH/oXz1YM6CZk4rJJpmle5j6CiBR6t2cSm
	 WNCFOESihQG7le/yXj5i5SjOPqD0f7AkZWX/xFDtD1l7heOr93iwGooaDcxJ7THxWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuiM4fYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7369E606A688;
	Tue,  8 Dec 2026 01:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuiM4fYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14161F0092B;
	Tue,  8 Dec 2026 01:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692457;
	bh=A7Ega5rL+3Hmn60LOh1GOBQ8rz58TPz6mrCTOKk/nf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nuiM4fYsvzxe9MmevUSQDvqTvr2K9JXPoRpNI9QJWn3nqUcHvsFcnEF+7eIMAyoL6
	 3yn8y9ejpbv41vLL8riLHgFyatw7chOMBFBVWzhOVh0tN+430BJ/P47kIC3Pezhs7f
	 TfvXpfwphR2PWJpv7wdTjGUTZucjxD000DdcYmCi7is1lwSHPzBeKZ7KGK90Z34qXM
	 w/iUAFG1Czq+M3VmCNvUVzgxfUZ/HNenY/8/+vqRAEg3hIdpS0zaRdt6fTThiJewxk
	 qZcdXH++nYAKq8oYJvDcM0ItGoq3OzT+cNqYQQ71TogTYGSost88TBAHePPe4w8zHn
	 1Z3SXLLiQzyuQ==
Message-ID: <sashiko-outbox-255517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/11] media: chips-media: wave6: Add Wave6 core
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <444b6643ebb9e086be6a0d78ee3f22e614363aa5.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <444b6643ebb9e086be6a0d78ee3f22e614363aa5.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:14:16 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] media: wave6: data race on work_buffers_avail across core IRQs
- [High] media: wave6: wave6_vpu_core_irq() drops co-occurring
  interrupts
- [High] media: wave6: wave6_vpu_core_irq_thread() drops multi-inst IRQs
- [High] media: wave6: timeout race and missing error state in
  wave6_vpu_finish_job()
- [High] media: wave6: unlocked cap_q_ctx.rdy_queue traversal in
  wave6-vpu-v4l2.c
- [High] media: wave6: vpu->lock deadlock with core runtime PM and
  device_lock
- [Medium] media: wave6: active_count race and skipped boot in
  runtime_resume
- [Medium] media: wave6: core->vpu_held leaked on unbind while
  runtime-active
- [Medium] media: wave6: early IRQ request inverts teardown in
  wave6_vpu_core_probe()
- [Medium] media: wave6: core unbind leaks core->vpu_held and frees
  active firmware DMA
- [Medium] media: wave6: broken reinit_completion() and return narrowing
  in wave6_vpu_wait_interrupt()
- [Medium] media: wave6: stale compressed sizeimage in
  wave6_update_pix_fmt()
- [Medium] media: wave6: vpu->lock deadlock during wave6_vpu_release()
  core teardown
- [Medium] media: wave6: leak vpu_held, VPU PM ref, and clocks on core
  unbind
- [Medium] media: wave6: missing IRQ disable/sync before powering down
  on suspend
- [Medium] media: wave6: wave6_vpu_job_ready() fails to reject
  VPU_INST_STATE_SEEK
- [Medium] media: wave6: missing sizeimage bounds in
  wave6_update_pix_fmt()
- [Low] media: wave6: unchecked dma_set_mask_and_coherent() in
  wave6_vpu_core_probe()
- [Low] media: wave6: signed %d format used for unsigned fields in wave6
  logs
--

commit cf16bb4762fc1ff3704149f37b7f875e9e8d30dd
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 core driver

This patch adds the core platform driver, V4L2 mem2mem helpers, and
hardware register interface for the Chips&Media Wave6 video codec IP.  Each
core device manages its own MMIO region, interrupt, and V4L2 mem2mem
device while delegating firmware and shared resource management to the
parent control driver.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c b/=
drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> new file mode 100644
> index 0000000000000..31b1174d515d3
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> @@ -0,0 +1,369 @@

[ ... ]

> +static irqreturn_t wave6_vpu_core_irq(int irq, void *dev_id)
> +{
> +	struct vpu_core_device *core =3D dev_id;
> +	struct vpu_irq irq_info;
> +
> +	if (!vpu_read_reg(core, W6_VPU_VPU_INT_STS))
> +		return IRQ_NONE;
> +
> +	irq_info.status =3D vpu_read_reg(core, W6_VPU_VINT_REASON);
> +	irq_info.inst_idc =3D vpu_read_reg(core, W6_RET_INT_INSTANCE_INFO);
> +
> +	vpu_write_reg(core, W6_RET_INT_INSTANCE_INFO, INT_INSTANCE_INFO_CLEAR);
> +	vpu_write_reg(core, W6_VPU_VINT_REASON_CLEAR, irq_info.status);
> +	vpu_write_reg(core, W6_VPU_VINT_CLEAR, VINT_CLEAR);
> +
> +	if (irq_info.status & BIT(W6_INT_BIT_REQ_WORK_BUF)) {
> +		wave6_vpu_require_work_buffer(core->vpu, core->reg_base);
> +
> +		return IRQ_HANDLED;
> +	}

[Severity: High]
Can concurrent W6_INT_BIT_REQ_WORK_BUF interrupts from multiple VPU cores
race on vpu->work_buffers_avail?

Up to W6_VPU_MAX_NUM_CORE cores share the same parent core->vpu and invoke
wave6_vpu_require_work_buffer() directly from hardirq context without
synchronization:

drivers/media/platform/chips-media/wave6/wave6-vpu.c:wave6_vpu_require_work=
_buffer() {
	...
	if (WARN_ON(vpu->work_buffers_avail =3D=3D 0))
		goto exit;

	vpu->work_buffers_avail--;
	vb =3D &vpu->work_buffers[vpu->work_buffers_avail];
	...
}

Two cores racing here can assign the same DMA work buffer to two instances
or, when work_buffers_avail is 1, both pass the zero check and underflow
the u32 counter to 0xffffffff, reading past vpu->work_buffers[].
wave6_vpu_init_work_buf() also writes vpu->work_buffers_avail under
vpu->lock without excluding hardirq context.

[Severity: High]
Does returning IRQ_HANDLED here drop any other interrupt bits that were
set in W6_VPU_VINT_REASON alongside W6_INT_BIT_REQ_WORK_BUF?

All pending bits in W6_VPU_VINT_REASON and W6_RET_INT_INSTANCE_INFO are
already cleared in hardware above this check.  If one instance finishes a
decode or init-sequence command at the same time another triggers a work
buffer request, the other status bits are discarded instead of being
queued into core->irq_fifo, leaving the waiting instance to time out.

[ ... ]

> +static struct vpu_instance *wave6_vpu_core_get_instance(struct vpu_core_=
device *core,
> +							u32 inst_idc)
> +{
> +	struct vpu_instance *inst;
> +
> +	guard(spinlock)(&core->inst_lock);
> +
> +	list_for_each_entry(inst, &core->instances, list) {
> +		if ((BIT(inst->id) & inst_idc) && inst->enable)
> +			return inst;
> +	}
> +
> +	return NULL;
> +}

[ ... ]

> +		inst =3D wave6_vpu_core_get_instance(core, irq_info.inst_idc);
> +		if (!inst)
> +			continue;
> +
> +		if (irq_info.status & BIT(W6_INT_BIT_INIT_SEQ)) {
> +			complete(&inst->irq_done);
> +			continue;
> +		}
> +
> +		if (irq_info.status & BIT(W6_INT_BIT_BSBUF_ERROR))
> +			error =3D true;
> +
> +		if (inst->ops && inst->ops->finish_process)
> +			inst->ops->finish_process(inst, error);

[Severity: High]
Can wave6_vpu_core_irq_thread() drop notifications when multiple instances
or multiple status bits coalesce in a single interrupt?

inst_idc is a bitmask of instance IDs read from W6_RET_INT_INSTANCE_INFO,
which is cleared in the hardirq handler, but wave6_vpu_core_get_instance()
only returns the first matching enabled instance and the loop only calls it
once per kfifo entry.  In addition, the continue after
complete(&inst->irq_done) skips finish_process() if W6_INT_BIT_INIT_SEQ
co-occurs with W6_INT_BIT_DEC_PIC or W6_INT_BIT_BSBUF_ERROR, stalling the
affected instance until the watchdog times out.

[ ... ]

> +	dev_dbg(core->dev, "product 0x%x, fw_ver %d.%d.%d(r%d), hw_ver 0x%x\n",
> +		core->attr.product_code,
> +		FW_VERSION_MAJOR(core->attr.fw_version),
> +		FW_VERSION_MINOR(core->attr.fw_version),
> +		FW_VERSION_REL(core->attr.fw_version),
> +		core->attr.fw_revision,
> +		core->attr.hw_version);
> +
> +	if (core->attr.fw_version < core->res->compatible_fw_version)
> +		dev_err(core->dev, "fw version is too low (< v%d.%d.%d)\n",
> +			FW_VERSION_MAJOR(core->res->compatible_fw_version),
> +			FW_VERSION_MINOR(core->res->compatible_fw_version),
> +			FW_VERSION_REL(core->res->compatible_fw_version));

[Severity: Low]
Should these format specifiers use %u instead of %d for the unsigned
firmware version and revision fields?  The same %d mismatch appears in
wave6-vpu-v4l2.c for unsigned __u32 event subscription fields and u32
inst->id and inst->sequence.

[ ... ]

> +	dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));

[Severity: Low]
Should the return value of dma_set_mask_and_coherent() be checked so probe
fails cleanly if the platform cannot support a 32-bit DMA mask?

[ ... ]

> +	ret =3D devm_request_threaded_irq(&pdev->dev, core->irq,
> +					wave6_vpu_core_irq,
> +					wave6_vpu_core_irq_thread,
> +					0, "vpu_irq", core);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D v4l2_device_register(&pdev->dev, &core->v4l2_dev);
> +	if (ret) {
> +		dev_err(&pdev->dev, "failed to register v4l2_dev: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_unregister_=
v4l2_dev, core);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D wave6_vpu_init_m2m_dev(core);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_release_m2m=
_dev, core);
> +	if (ret)
> +		return ret;
> +
> +	core->temp_vbuf.size =3D ALIGN(W6_TEMPBUF_SIZE, 4096);
> +	ret =3D wave6_vdi_alloc_dma(core->dev, &core->temp_vbuf);
> +	if (ret) {
> +		dev_err(&pdev->dev, "failed to allocate temp_vbuf: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_free_temp_v=
buf, core);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_pm_runtime_enable(&pdev->dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does requesting the IRQ before initializing v4l2_dev, m2m_dev, temp_vbuf,
and runtime PM invert the devres teardown order?

Because devres runs cleanup actions in LIFO order, probe failure or device
removal will disable runtime PM and free core->temp_vbuf and core->m2m_dev
before free_irq() disables and synchronizes the IRQ handler and IRQ
thread.  A late or spurious interrupt during teardown can then access
freed core->m2m_dev or unclocked registers.

[Severity: Medium]
If a core device is unbound while still runtime-active with core->vpu_held
set, does devm_pm_runtime_enable() leave the VPU firmware running while
wave6_vpu_release() frees its DMA buffers?

devm_pm_runtime_enable() only disables runtime PM on teardown without
invoking wave6_vpu_core_runtime_suspend().  If sysfs power/control is set
to on while an instance is active and all instances later close,
core->vpu_held stays true; unbinding the parent then skips wave6_vpu_put()
and wave6_vpu_sleep() and immediately frees work_buffers and unmaps
sram_buf and code_buf underneath the active firmware.

[ ... ]

> +static int wave6_vpu_core_runtime_suspend(struct device *dev)
> +{
> +	struct vpu_core_device *core =3D dev_get_drvdata(dev);
> +
> +	if (WARN_ON(!core))
> +		return -ENODEV;
> +
> +	if (core->vpu_held) {
> +		wave6_vpu_put(core->vpu, core->reg_base);
> +		core->vpu_held =3D false;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can calling wave6_vpu_put() from wave6_vpu_core_runtime_suspend() deadlock
on vpu->lock during parent teardown in wave6_vpu_release()?

wave6_vpu_release() holds vpu->lock across wave6_vpu_destroy_cores() ->
platform_device_unregister(), which invokes __device_release_driver() ->
pm_runtime_put_sync() on the child core:

wave6_vpu_release()
  mutex_lock(&vpu->lock)
  wave6_vpu_destroy_cores()
    platform_device_unregister()
      __device_release_driver()
        pm_runtime_put_sync()
          wave6_vpu_core_runtime_suspend()
            wave6_vpu_put()
              mutex_lock(&vpu->lock)  <-- self-deadlock

If an asynchronous runtime suspend is already in progress on pm_wq and
blocked on vpu->lock, __device_release_driver()'s pm_runtime_get_sync()
also sleeps indefinitely waiting for RPM_SUSPENDING to finish.

[Severity: Medium]
When wave6_vpu_core_runtime_suspend() is the only place that calls
wave6_vpu_put(), does rmmod wave6 leak vpu->core_count, the parent runtime
PM reference, and vpu->clks if power/control was set to on?

With power/control set to on, usage_count remains 1 after all V4L2 file
descriptors close, so __device_release_driver() and pm_runtime_disable()
never run wave6_vpu_core_runtime_suspend().  That leaks vpu->dev's runtime
PM usage_count across unbind/rebind and leaves vpu->clks prepared and
enabled when devm releases them.

> +static int wave6_vpu_core_runtime_resume(struct device *dev)
> +{
> +	struct vpu_core_device *core =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (WARN_ON(!core))
> +		return -ENODEV;
> +
> +	if (atomic_read(&core->active_count)) {
> +		ret =3D wave6_vpu_get(core->vpu, core->reg_base);
> +		if (ret)
> +			return ret;
> +
> +		core->vpu_held =3D true;
> +	}
> +
> +	ret =3D wave6_vpu_core_wait_activated(core);
> +	if (ret)
> +		goto error_activate;
> +
> +	return 0;

[Severity: Medium]
Can gating wave6_vpu_get() and wave6_vpu_core_wait_activated() on two
separate reads of core->active_count leave the VPU unclocked when the core
is RPM_ACTIVE?

If the core is runtime-resumed while active_count is 0 (for example via
sysfs power/control =3D on), wave6_vpu_core_runtime_resume() returns 0 with
core->vpu_held false and marks core->dev RPM_ACTIVE.  A subsequent
wave6_vpu_core_activate() and pm_runtime_resume_and_get() then sees
RPM_ACTIVE and skips runtime_resume entirely, leaving the parent VPU
unclocked, interrupts disabled, and core->attr uninitialized.  There is
also a TOCTOU race between the atomic_read(&core->active_count) here and
the second read inside wave6_vpu_core_wait_activated(), which can run
MMIO accesses in wave6_vpu_core_check_state() without wave6_vpu_get().

[ ... ]

> +static int wave6_vpu_core_suspend(struct device *dev)
> +{
> +	struct vpu_core_device *core =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	v4l2_m2m_suspend(core->m2m_dev);
> +
> +	ret =3D pm_runtime_force_suspend(dev);
> +	if (ret)
> +		v4l2_m2m_resume(core->m2m_dev);
> +
> +	return ret;
> +}

[Severity: High]
Does calling pm_runtime_force_suspend() from system sleep callbacks create
an ABBA lock inversion between vpu->lock and the child device_lock?

CPU0                              CPU1
----                              ----
lock(&vpu->lock)
                                  lock(&core_dev->mutex)
lock(&core_dev->mutex)
                                  lock(&vpu->lock)

 *** DEADLOCK ***

CPU0: wave6_vpu_init_firmware() -> wave6_vpu_create_cores() ->
      platform_device_register_full()
      (or wave6_vpu_release() -> wave6_vpu_destroy_cores() ->
       platform_device_unregister())
CPU1: device_suspend() -> wave6_vpu_core_suspend() ->
      pm_runtime_force_suspend() -> wave6_vpu_put()

Unregistering the child cores under vpu->lock in wave6_vpu_release() also
self-deadlocks on vpu->lock if pm_runtime_get_sync() or
pm_runtime_put_sync() invokes the core runtime PM callbacks.

[Severity: Medium]
Can wave6_vpu_core_irq() or wave6_vpu_core_irq_thread() access unclocked
MMIO registers after wave6_vpu_core_suspend() powers down the VPU?

Neither wave6_vpu_core_suspend() nor wave6_vpu_core_runtime_suspend()
clears W6_VPU_VINT_ENABLE or calls disable_irq() / synchronize_irq() on
core->irq, and suspend_device_irqs() does not run until
dpm_suspend_noirq().  If wave6_vpu_device_run_timeout() wakes
v4l2_m2m_suspend() just as an interrupt queues work to
wave6_vpu_core_irq_thread(), the IRQ thread can run finish_process() and
access hardware registers after wave6_vpu_put() disables clocks and
releases the VPU power domain.

[ ... ]

> +static struct platform_driver wave6_vpu_core_driver =3D {
> +	.driver =3D {
> +		.name =3D WAVE6_VPU_CORE_PLATFORM_DRIVER_NAME,
> +		.pm =3D pm_ptr(&wave6_vpu_core_pm_ops),
> +		.suppress_bind_attrs =3D true,
> +	},
> +	.probe =3D wave6_vpu_core_probe,
> +};

[Severity: Medium]
Should wave6_vpu_core_driver have a .remove callback (or a devm cleanup
action) to release core->vpu_held via wave6_vpu_put() on unbind?

Without one, unbinding a core that is still runtime-active (for example
when runtime PM is forbidden via sysfs power/control) never calls
wave6_vpu_put(), leaking the parent vpu->core_count and runtime PM
reference.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c b/=
drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> new file mode 100644
> index 0000000000000..8dee4c43ec894
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> @@ -0,0 +1,384 @@

[ ... ]

> +	fmt_info =3D v4l2_format_info(pix_mp->pixelformat);
> +	if (!fmt_info) {
> +		pix_mp->plane_fmt[0].bytesperline =3D 0;
> +		if (!pix_mp->plane_fmt[0].sizeimage)
> +			pix_mp->plane_fmt[0].sizeimage =3D width * height;
> +
> +		return;
> +	}

[Severity: Medium]
Does skipping the sizeimage calculation when plane_fmt[0].sizeimage is
non-zero leave compressed buffer sizes stale across resolution changes?

When an already-initialized format is updated in place to a larger
resolution (such as encoder S_FMT on OUTPUT updating inst->dst_fmt, or
decoder source-change updating inst->src_fmt), plane_fmt[0].sizeimage is
already non-zero from the default resolution and is never recalculated,
leaving capture bitstream buffers undersized for higher resolutions.

[Severity: Medium]
Should plane_fmt[0].sizeimage for compressed formats be clamped to
minimum and maximum bounds here?

Any non-zero value supplied by userspace via VIDIOC_S_FMT (from 1 byte up
to U32_MAX) is stored unmodified and passed to vb2_dma_contig during
VIDIOC_REQBUFS(V4L2_MEMORY_MMAP).  On direct-DMA platforms without an
IOMMU like i.MX95, an oversized value falls back to
alloc_pages_exact_nid() without __GFP_NOWARN and triggers
WARN_ON_ONCE_GFP(order > MAX_PAGE_ORDER, gfp) in alloc_order_allowed(),
while a tiny value like 1 byte causes encoder bitstream buffer errors.

[ ... ]

> +int wave6_vpu_wait_interrupt(struct vpu_instance *inst, unsigned int tim=
eout_ms)
> +{
> +	int ret;
> +
> +	ret =3D wait_for_completion_timeout(&inst->irq_done,
> +					  msecs_to_jiffies(timeout_ms));
> +	if (!ret)
> +		return -ETIMEDOUT;
> +
> +	reinit_completion(&inst->irq_done);
> +
> +	return 0;
> +}

[Severity: Medium]
Should reinit_completion(&inst->irq_done) be called before submitting the
hardware command rather than here after wait_for_completion_timeout()
succeeds?

wait_for_completion_timeout() already consumes the completion on success,
so calling unlocked reinit_completion() afterward races with a new
complete(&inst->irq_done) in wave6_vpu_core_irq_thread().  Conversely,
after a timeout, a late interrupt leaves irq_done signaled and causes the
next wave6_vpu_wait_interrupt() to return 0 before the new command
finishes.  Also, wait_for_completion_timeout() returns unsigned long,
which is narrowed to int ret here.

[ ... ]

> +static bool wave6_vpu_check_fb_available(struct vpu_instance *inst)
> +{
> +	struct vb2_v4l2_buffer *vb2_v4l2_buf;
> +	struct v4l2_m2m_buffer *v4l2_m2m_buf;
> +	struct vpu_buffer *vpu_buf;
> +
> +	v4l2_m2m_for_each_dst_buf(inst->v4l2_fh.m2m_ctx, v4l2_m2m_buf) {
> +		vb2_v4l2_buf =3D &v4l2_m2m_buf->vb;
> +		vpu_buf =3D wave6_to_vpu_buf(vb2_v4l2_buf);
> +
> +		if (!vpu_buf->used)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: High]
Can v4l2_m2m_for_each_dst_buf() race with concurrent VIDIOC_QBUF or buffer
removal on cap_q_ctx.rdy_queue?

v4l2_m2m_for_each_dst_buf() expands to an unlocked list_for_each_entry()
over m2m_ctx->cap_q_ctx.rdy_queue, while v4l2_m2m_buf_queue() and
v4l2_m2m_buf_remove() protect that list with cap_q_ctx.rdy_spinlock.
When wave6_vpu_job_ready() runs from wave6_vpu_finish_job() in the IRQ
thread, neither core->dev_lock nor cap_q_ctx.rdy_spinlock is held, so
concurrent list_add_tail() or list_del() can corrupt the traversal and
trigger a LIST_POISON dereference.  wave6_get_dst_buf_by_addr() and
wave6_vpu_get_consumed_fb_num() have the same unlocked traversal;
acquiring cap_q_ctx.rdy_spinlock around them matches v4l2-mem2mem's
job_spinlock -> rdy_spinlock lock order.

> +static int wave6_vpu_job_ready(void *priv)
> +{
> +	struct vpu_instance *inst =3D priv;
> +
> +	dev_dbg(inst->dev->dev, "[%d]%s: state %d\n",
> +		inst->id, __func__, inst->state);
> +
> +	if (inst->state =3D=3D VPU_INST_STATE_OPEN)
> +		return 1;
> +	if (inst->state < VPU_INST_STATE_PIC_RUN)
> +		return 0;
> +	if (inst->state =3D=3D VPU_INST_STATE_ERROR)
> +		return 0;
> +	if (!wave6_vpu_check_fb_available(inst))
> +		return 0;
> +
> +	return 1;
> +}

[Severity: Medium]
Does wave6_vpu_job_ready() allow scheduling a job while inst->state is
VPU_INST_STATE_SEEK?

In enum vpu_instance_state, VPU_INST_STATE_SEEK sits between
VPU_INST_STATE_PIC_RUN and VPU_INST_STATE_ERROR, so it passes both state
checks here.  During a decoder seek, a racing v4l2_m2m_job_finish() can
pass the unlocked streaming check in __v4l2_m2m_try_queue() and reach
wave6_vpu_job_ready() after vb2_start_streaming() enqueues the new OUTPUT
buffer but before start_streaming() restores inst->state from
state_in_seek, launching a decode job in an invalid state.  Checking
inst->state !=3D VPU_INST_STATE_PIC_RUN avoids this.

> +void wave6_vpu_device_run_timeout(struct work_struct *work)
> +{
> +	struct vpu_instance *inst =3D container_of(to_delayed_work(work),
> +						 struct vpu_instance, task_timer);
> +	struct vb2_v4l2_buffer *src_buf =3D NULL;
> +	struct vb2_v4l2_buffer *dst_buf =3D NULL;
> +
> +	dev_err(inst->dev->dev, "[%d] sequence %d timeout\n", inst->id, inst->s=
equence);
> +	src_buf =3D v4l2_m2m_src_buf_remove(inst->v4l2_fh.m2m_ctx);
> +	if (src_buf) {
> +		v4l2_m2m_buf_done(src_buf, VB2_BUF_STATE_ERROR);
> +		if (inst->type =3D=3D VPU_INST_TYPE_DEC)
> +			inst->processed_buf_num++;
> +		inst->error_buf_num++;
> +	}
> +
> +	dst_buf =3D v4l2_m2m_dst_buf_remove(inst->v4l2_fh.m2m_ctx);
> +	if (dst_buf)
> +		v4l2_m2m_buf_done(dst_buf, VB2_BUF_STATE_ERROR);
> +
> +	vb2_queue_error(v4l2_m2m_get_src_vq(inst->v4l2_fh.m2m_ctx));
> +	vb2_queue_error(v4l2_m2m_get_dst_vq(inst->v4l2_fh.m2m_ctx));
> +
> +	v4l2_m2m_job_finish(inst->dev->m2m_dev, inst->v4l2_fh.m2m_ctx);
> +}
> +
> +static void wave6_vpu_device_run(void *priv)
> +{
> +	struct vpu_instance *inst =3D priv;
> +	int ret;
> +
> +	dev_dbg(inst->dev->dev, "[%d]%s: state %d\n",
> +		inst->id, __func__, inst->state);
> +
> +	ret =3D inst->ops->prepare_process(inst);
> +	if (ret) {
> +		v4l2_m2m_job_finish(inst->dev->m2m_dev, inst->v4l2_fh.m2m_ctx);
> +		return;
> +	}
> +
> +	schedule_delayed_work(&inst->task_timer, msecs_to_jiffies(W6_VPU_TIMEOU=
T_MS));
> +
> +	ret =3D inst->ops->start_process(inst);
> +	if (ret)
> +		wave6_vpu_finish_job(inst);
> +}
> +
> +void wave6_vpu_finish_job(struct vpu_instance *inst)
> +{
> +	cancel_delayed_work(&inst->task_timer);
> +	v4l2_m2m_job_finish(inst->dev->m2m_dev, inst->v4l2_fh.m2m_ctx);
> +}

[Severity: High]
Can wave6_vpu_finish_job() race with an already-running
wave6_vpu_device_run_timeout() and corrupt mem2mem job and buffer state?

irq_thread                        kworker
wave6_vpu_finish_job()            wave6_vpu_device_run_timeout()
  cancel_delayed_work() -> false
  v4l2_m2m_job_finish()
    /* starts next job */
                                    v4l2_m2m_src_buf_remove()  <-- pops nex=
t job's buf
                                    v4l2_m2m_buf_done()
                                    v4l2_m2m_job_finish()      <-- double f=
inish

Because wave6_vpu_finish_job() ignores the return value of
cancel_delayed_work() and unconditionally calls v4l2_m2m_job_finish(),
both paths can concurrently remove and complete buffers, race on
inst->processed_buf_num and inst->error_buf_num, or let v4l2_m2m_suspend()
and m2m_ctx teardown proceed while the timeout worker is still using
inst->v4l2_fh.m2m_ctx.  In addition, wave6_vpu_device_run_timeout() never
transitions inst->state to VPU_INST_STATE_ERROR, so v4l2_m2m_job_finish()
immediately schedules another queued job on the timed-out instance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D3
