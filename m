Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692071;
	b=RLdrBt0O/TpPe81RFQl/ByvM3Rdul+R99EucFXnKl7RtXr/rorHtLbztAcs4Qe2ou7P6
	 I6w4Vgo+LcDZbGbxSvQjIxlw7ocF7ilYIR1pd97ymp3H+wwEHHQDJq+zvOmC+Ao656xSl
	 zuTFTaKRMdRygTIu2v3WRDpOv+/Fq6A8OdD1hDWi5dPmhtK7OrkM48MK4+Mb9eRYc5KLb
	 u+SLLDJR3j9+Em2IbW1tK3laM+4CXva1/oRIwi4+PHNdFAu9nFSr1qoWQaxdhprT79aX9
	 jZwUl6OrhBbXzzClEHq1f3Mk4C+zrey2ctREsJx9peWpXcjI0G2zjOtfSiXMOKTPsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=p0KtWeeQVXx31GkS1fxdPAYBzSwX5jjDNC0KIGD5W1Q=;
	b=vQFC5KRpmSmxpoQboV6LroTTjRT2YzMCXFvDg8ZcCLB8HVCDnGnATXqkz7lzSud1q3L9
	 9B2qvu7rnqLjbGVWmwmpJyIT5shM28lemBvutcJbIXlWlp3L9/4UT2AYoxk0OgKXU0aOn
	 RFAC8GyhWhyXev/ZxWhEBMBQ4uY4pqLtaLjarO6UDsCO5Jvz/Re+LruqdVlUXwu7X1L/U
	 4SBL9LQljjL9B5zL6tsc8elVduOEYbIxYU36OtGZBl+4BP6Cx9GpFBoiT5gXgfqeMa31T
	 vfycL4MzfncjExsoCeUaH3g48EhkGNk35d3vKSsS7KVupynC/AiupVxfXNbBjVp9vqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSgQ2Xxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA83606A31D;
	Tue,  8 Dec 2026 01:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSgQ2Xxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E04B1F0092B;
	Tue,  8 Dec 2026 01:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692070;
	bh=p0KtWeeQVXx31GkS1fxdPAYBzSwX5jjDNC0KIGD5W1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LSgQ2XxnZDuhNnTBgQ1PvBjrCZs+Yt33PFLfa39VJbH8CaWPVRDKFqSpubS3BV22X
	 FHzgjFvKDdPqjBlsC9NRC+02TE64JVh24TmopI888I30wT9KCSzkdBKrgC2J3yD2E8
	 ezVuURAyo7/x9hstydbpijoQ8qfT66ImVBdxc1vD68g6E4o/isABsE7LSL3ioc38xH
	 8T1SQPg+8cZRi3z7zBYimrV6lIAbWyuyUXL3keapgMRlubK26Mwk5h7yiReQVT1/z6
	 wsWvKLuLphuIEyRZQf+Jf8P00k9HNqGoewQbomSsyJ5HAhBYYIP0+c/bpVVKmugPzl
	 wFWAnnlAFNYYQ==
Message-ID: <sashiko-outbox-255509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/11] media: chips-media: wave6: Add Wave6 control
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <17d114b1eaaec96dd2fbd95941f9bce9ca4d9c06.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <17d114b1eaaec96dd2fbd95941f9bce9ca4d9c06.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:07:49 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] media: wave6: deadlock holding vpu->lock across core
  register/unregister
- [Medium] media: wave6: unaligned code buffer size leaves firmware tail
  unmapped
- [Medium] media: wave6: wave6_vpu_check_result() masks failures with
  zero reason
- [Medium] media: wave6: ignored dma_set_mask_and_coherent() return in
  probe
- [Medium] media: wave6: race on work_buffers_avail in
  wave6_vpu_require_work_buffer()
- [Medium] media: wave6: stale addr ack and WARN_ON in
  wave6_vpu_require_work_buffer()
- [Medium] media: wave6: wave6_vpu_probe() pre-allocates 48 MiB before
  firmware loads
- [Low] media: wave6: wave6_vpu_release() skips dma_unmap_phys() for
  address 0
- [Low] media: wave6: fixed child platform device IDs break multi-VPU
  systems
- [Low] media: wave6: wrong format specifier and limit logged on
  oversized fw
- [Low] media: wave6: log spam on -EPROBE_DEFER in
  wave6_vpu_attach_pm_domains()
- [Low] media: wave6: wave6_vpu_detach_pm_domains() misuses
  pm_runtime_force_suspend()
- [Low] media: wave6: wave6_vpu_attach_pm_domains() logs dev_err() on
  -EPROBE_DEFER
--

commit fc31f88919084c7e9e228446324e9fe8207eb329
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 control driver

This commit adds the control driver for the Chips&Media Wave6 video
codec IP, managing firmware loading, shared memory buffers, power
domains, and child core platform devices.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.c b/drive=
rs/media/platform/chips-media/wave6/wave6-vpu.c
> new file mode 100644
> index 0000000000000..2466507b4986c
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.c

[ ... ]

> +static int wave6_vpu_check_result(void __iomem *core_base)
> +{
> +	if (wave6_vdi_readl(core_base, W6_RET_SUCCESS))
> +		return 0;
> +
> +	return wave6_vdi_readl(core_base, W6_RET_FAIL_REASON);
> +}

[Severity: Medium]
What happens if W6_RET_SUCCESS is 0 and W6_RET_FAIL_REASON also reads 0?

All four callers (wave6_vpu_init_work_buf(), wave6_vpu_init_vpu(),
wave6_vpu_sleep(), and wave6_vpu_wakeup()) check if (ret) and treat 0 as
success, so a failure with a zero reason (or zeroed MMIO reads after a
clock/reset fault) silently advances vpu->state and desynchronizes it
from the hardware.  Returning -EIO whenever W6_RET_SUCCESS is 0 would
avoid masking those failures.

> +static u32 wave6_vpu_get_code_buf_size(struct wave6_vpu_device *vpu)
> +{
> +	return min(vpu->code_buf.size, W6_MAX_CODE_BUF_SIZE);
> +}
> +
> +static void wave6_vpu_remap_code_buf(struct wave6_vpu_device *vpu)
> +{
> +	dma_addr_t code_base =3D vpu->code_buf.dma_addr;
> +	u32 reg_val;
> +
> +	for (u32 i =3D 0; i < wave6_vpu_get_code_buf_size(vpu) / W6_MAX_REMAP_P=
AGE_SIZE; i++) {

[Severity: Medium]
Can wave6_vpu_remap_code_buf() leave the tail of the firmware unmapped
when the reserved memory region is not a multiple of 1 MiB?

wave6_vpu_init_firmware() validates fw->size + W6_EXTRA_CODE_BUF_SIZE
against the unaligned wave6_vpu_get_code_buf_size(vpu), while this loop
truncates the count by integer division with W6_MAX_REMAP_PAGE_SIZE.
Rounding down in wave6_vpu_get_code_buf_size() (or remapping the partial
trailing page) keeps validation and remapping consistent.

In addition, wave6_vpu_init_firmware() does not reject an empty firmware
file (fw->size =3D=3D 0), which would create child cores and boot from
uninitialized reserved memory.

[ ... ]

> +void wave6_vpu_require_work_buffer(struct wave6_vpu_device *vpu,
> +				   void __iomem *core_base)
> +{
> +	struct vpu_buf *vb;
> +	u32 size;
> +
> +	size =3D wave6_vdi_readl(core_base, W6_CMD_SET_WORK_BUF_SIZE);
> +	if (!size)
> +		return;
> +
> +	if (WARN_ON(size > W637DEC_WORKBUF_SIZE_FOR_CQ))
> +		goto exit;
> +
> +	if (WARN_ON(vpu->work_buffers_avail =3D=3D 0))
> +		goto exit;
> +
> +	vpu->work_buffers_avail--;
> +	vb =3D &vpu->work_buffers[vpu->work_buffers_avail];

[Severity: Medium]
Is vpu->work_buffers_avail safe against concurrent hardirq calls from
multiple child cores?

wave6_vpu_create_cores() registers up to four independent core devices
sharing one struct wave6_vpu_device, and each core calls this function
from its own IRQ handler without a spinlock or atomic operation.  Two
concurrent requests can hand out the same work buffer twice, or both
pass the zero check when work_buffers_avail is 1 and underflow it to
0xffffffff, reading out of bounds from vpu->work_buffers[].

> +	wave6_vdi_writel(core_base, W6_CMD_SET_WORK_BUF_ADDR, vb->daddr);
> +
> +exit:
> +	wave6_vdi_writel(core_base, W6_CMD_SET_WORK_BUF_SIZE, SET_WORK_BUF_SIZE=
_ACK);
> +}

[Severity: Medium]
Does jumping to exit on error acknowledge the work buffer request with a
stale DMA address left in W6_CMD_SET_WORK_BUF_ADDR?

Because wave6_vpu_allocate_work_buffers() treats partial or complete
allocation failure as non-fatal and nothing caps active instances to
work_buffers_alloc, userspace can reach vpu->work_buffers_avail =3D=3D 0
during normal operation.  That triggers WARN_ON() in hardirq context
(panicking systems with panic_on_warn=3D1) and hands the previously
written DMA address back to the firmware.  Clearing
W6_CMD_SET_WORK_BUF_ADDR on error and using dev_err_ratelimited()
instead of WARN_ON() would avoid both problems.

[ ... ]

> +		info.name =3D WAVE6_VPU_CORE_PLATFORM_DRIVER_NAME;
> +		info.id =3D num_cores;

[Severity: Low]
Will fixed 0-based platform device IDs collide on systems with more than
one Wave6 VPU controller?

Platform device names share a global namespace on platform_bus_type, so
a second controller's child cores would fail registration with -EEXIST.
Using PLATFORM_DEVID_AUTO avoids the collision.

[ ... ]

> +static void wave6_vpu_release(void *data)
> +{
> +	struct wave6_vpu_device *vpu =3D data;
> +
> +	guard(mutex)(&vpu->lock);
> +
> +	wave6_vpu_destroy_cores(vpu);

[Severity: Medium]
Can holding vpu->lock across wave6_vpu_destroy_cores() cause an ABBA
deadlock with child core power management?

platform_device_unregister() acquires device_lock(core_dev) and calls
pm_runtime_get_sync()/pm_runtime_put_sync() on each child core, while
child runtime PM and system sleep callbacks acquire vpu->lock via
wave6_vpu_get() and wave6_vpu_put():

CPU0                              CPU1
----                              ----
lock(&vpu->lock)
                                  lock(device_lock(core_dev))
lock(device_lock(core_dev))
                                  lock(&vpu->lock)

 *** DEADLOCK ***

CPU0: wave6_vpu_release() -> wave6_vpu_destroy_cores() ->
      platform_device_unregister() -> __device_release_driver()
CPU1: device_suspend() -> wave6_vpu_core_suspend() ->
      pm_runtime_force_suspend() -> wave6_vpu_put()

wave6_vpu_init_firmware() similarly holds vpu->lock across
wave6_vpu_create_cores().  Since wave6_vpu_remove() waits for
vpu->fw_done before devres invokes wave6_vpu_release(), neither
registration nor unregistration needs vpu->lock held.

[ ... ]

> +	if (vpu->code_buf.dma_addr)
> +		dma_unmap_phys(vpu->dev,
> +			       vpu->code_buf.dma_addr,
> +			       vpu->code_buf.size,
> +			       DMA_BIDIRECTIONAL,
> +			       DMA_ATTR_SKIP_CPU_SYNC);

[Severity: Low]
Could this skip dma_unmap_phys() if dma_map_phys() validly returns DMA
address 0?

0 is a valid dma_addr_t value; checking vpu->code_buf.vaddr (as done for
vpu->sram_buf.vaddr above) or unmapping unconditionally avoids leaking
the mapping.

[ ... ]

> +	if (fw->size + W6_EXTRA_CODE_BUF_SIZE > wave6_vpu_get_code_buf_size(vpu=
)) {
> +		dev_err(vpu->dev, "firmware size (%zd > %zd) is too big\n",
> +			fw->size, vpu->code_buf.size);
> +		return;
> +	}

[Severity: Low]
Should this log use %zu for unsigned size_t arguments and print the
values actually compared in the condition?

Because W6_EXTRA_CODE_BUF_SIZE and the W6_MAX_CODE_BUF_SIZE cap are
omitted from the message, it can print a smaller number on the left than
on the right.

[ ... ]

> +static void wave6_vpu_detach_pm_domains(void *data)
> +{
> +	struct wave6_vpu_device *vpu =3D data;
> +
> +	if (!vpu->num_pm_domains)
> +		return;
> +
> +	for (int i =3D 0; i < vpu->num_pm_domains; i++) {
> +		struct device *pd_dev =3D vpu->pd_list->pd_devs[i];
> +
> +		if (!IS_ERR_OR_NULL(pd_dev) && !pm_runtime_suspended(pd_dev))
> +			pm_runtime_force_suspend(pd_dev);
> +	}
> +
> +	dev_pm_domain_detach_list(vpu->pd_list);

[Severity: Low]
Is pm_runtime_force_suspend() appropriate here during driver teardown?

pm_runtime_force_suspend() is intended for system-wide sleep transitions
paired with pm_runtime_force_resume(), and genpd_dev_pm_detach() already
disables runtime PM on virtual genpd devices before unregistering them.
Using devm_pm_domain_attach_list() in wave6_vpu_attach_pm_domains()
would remove both this call and the custom devm action.

[ ... ]

> +	if (vpu->num_pm_domains < 0) {
> +		dev_err(vpu->dev, "No power domains defined for vpu node\n");
> +		return vpu->num_pm_domains;
> +	}

[Severity: Low]
Does logging dev_err() here duplicate the error already printed by
dev_err_probe() in wave6_vpu_probe()?

The same applies to the dev_pm_domain_attach_list() error path below,
which also logs on -EPROBE_DEFER.

[ ... ]

> +	ret =3D dev_pm_domain_attach_list(vpu->dev, NULL, &vpu->pd_list);
> +	if (ret < 0) {
> +		dev_err(vpu->dev, "Can't attach pm domains, ret =3D %d\n", ret);
> +		return ret;
> +	}

[Severity: Low]
Can dev_pm_domain_attach_list() return -EPROBE_DEFER when a power domain
provider has not probed yet?

Logging dev_err() here produces spurious error messages during normal
deferred probing and defeats dev_err_probe() in wave6_vpu_probe().

[ ... ]

> +	dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));

[Severity: Medium]
Should wave6_vpu_probe() check the return value of
dma_set_mask_and_coherent()?

Every DMA address register in this driver is 32 bits wide and written
with wave6_vdi_writel(), so continuing if setting the 32-bit mask fails
risks silently truncating DMA addresses above 4 GiB.

[ ... ]

> +	wave6_vpu_allocate_work_buffers(vpu);
> +
> +	init_completion(&vpu->fw_done);
> +	ret =3D firmware_request_nowait_nowarn(THIS_MODULE,
> +					     vpu->res->fw_name,
> +					     &pdev->dev,
> +					     GFP_KERNEL,
> +					     vpu,
> +					     wave6_vpu_load_firmware);

[Severity: Medium]
Does calling wave6_vpu_allocate_work_buffers() here permanently pin
48 MiB of coherent DMA memory even when firmware fails to load or the
VPU is never used?

Because wave6_vpu_probe() returns 0 before asynchronous firmware loading
runs, any failure in wave6_vpu_init_firmware() leaves the 32 x 1.5 MiB
work buffers allocated until driver removal (and suppress_bind_attrs is
true).  Deferring allocation until first cold boot in
wave6_vpu_init_vpu() (or at least after firmware validation succeeds,
freeing on core creation failure) would avoid pinning that memory
unnecessarily.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D2
