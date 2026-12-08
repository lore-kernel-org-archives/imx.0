Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749104;
	b=v/61CEF83OkuWuzf5jBcPFgZAaK47fMjC5ZhIBsg+dkR5uGsydNEpHHxf/yeVEqgPesP
	 AiWfR4Q4HBvv0qPXg4quDc/bkrA7HKFnHFuC55DAIrLuQXt9kxzeFXpL/EAyRwwSg3Bj7
	 250wlnXopgXqukPIOX7+f9il7g4esiiE0wX5/KM8DCvDs/BJD9L6/R1jQ9GDASj+VC9Ss
	 TSb5BTUciol2gQz50+KyyZEcNzqHcLtqFxzmmQhl9E5xcwKQCC8UnDf/QSNH8AiBiGgjd
	 ZHt1IFfSjnGtr5RZGtacBQWN8hjbSrlGcOzGGH87HKlFeqMcDybNHRh3JlCxKFQGSHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2ukcYjY3j4XsrK8ea3zaqHJ55X6zN/XnCaBLAygacY=;
	b=bKqJdmd/AjA8Bs8cAu/GdytYR57nPCG8ewxCIEsv1PoH7dxZXFUS69lFLkasWNymEPAB
	 VVYLOLV9YggjE1WQCD8w6xEeZb8LW/o0RqQ9swtOomP6b8C72DyR7bWbQ3+iNOUMJh8+I
	 lG2P8QmPmVzleNjABdJfchu18Hh+9NmLF3Qy99LjBAT0Rl9AIjcd9GzYfiLTzA2Ts2KXX
	 w68+PW4/H045zzdpEHNrVjGGf1/nuhHi7jo/PCN0ybRuBRccSl2fwcpX6MN70NvCxy6g9
	 mn54nUB+f4CHwYp99hyc4RnBDLa8xX4SfQmZqTHRERKpd1zgdN1oIzZd2OmS1z3m3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=pK2DpOL6;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD420606A32F
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD420606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=pK2DpOL6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749101;
	bh=fLvBmxdO0RyKQCNfWJYls4LhXOdPTqH5JnKLvNQxdqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pK2DpOL6fu/XrRJVX8qetG2IgVRJI07o4kJGn9LY7BguBn1rE2hbkTiNWeShlkxWE
	 7GjhMSEEl+u7k5oMuZR6t/gKRPcRY+MElyICj/oQlal6iYV9MJZY9d1bUR7K6NZlPD
	 c6tAn3BX2F5YpYsVsPbCXZa2rO95M5z5z7q8Ob5q+t1NuLvSw9YwBX38JUmMyfm6yg
	 1IkETi83IFu4MlcTHFtaeee9yy0SPsmoRdIEbsdDuWvwATGGdxtgiWt5b9Aum1Rpz3
	 98DnV/X0XjxzfJTKaB13MiyPWVFHzOhbVbQ81uJLjnQsIWjjnGjq/3PayWaRTSkCkx
	 sCCZMqlJeawxQ==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 030B717E0E71;
	Tue, 08 Dec 2026 17:58:20 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kernel@collaboar.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 1/4] media: verisilicon: g1: rework VP8 codec
Date: Tue,  8 Dec 2026 17:58:07 +0100
Message-ID: <20261208165810.58657-2-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The codecs implemented for G1 hardware do not use the `hantro_reg`
structure to describe registers bitflieds, unlike the codecs
developed later for G2.
This patch changes how hardware bitfields are described to unify
the coding style across the Verisilicon driver.
It also introduces a new way of programming the hardware: all values
are first written to memory and then copied to the hardware in a
single operation.
This new approach will be used in the next generation of hardware
to improve performance.

Fluster score is 61/61.

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h   |  38 ++
 .../media/platform/verisilicon/hantro_drv.c   |   6 +
 .../media/platform/verisilicon/hantro_g1.c    |  16 +
 .../platform/verisilicon/hantro_g1_regs.h     | 223 +++++++++-
 .../platform/verisilicon/hantro_g1_vp8_dec.c  | 406 ++++++++----------
 5 files changed, 452 insertions(+), 237 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 5109881dfe8e1..3293c1c90d8ad 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -31,6 +31,9 @@ struct hantro_ctx;
 struct hantro_codec_ops;
 struct hantro_postproc_ops;
 
+#define NUM_REGS	416
+#define REGS_MEM_SIZE	(sizeof(u32) * NUM_REGS)
+
 #define MAX_MV_BUFFERS	MAX_POSTPROC_BUFFERS
 #define MAX_RFC_BUFFERS	MAX_POSTPROC_BUFFERS
 
@@ -234,6 +237,8 @@ struct hantro_dev {
  * @need_postproc:	Set to true if the bitstream features require to
  *			use the post-processor.
  *
+ * @regs_mem:		Registers shadowing.
+ *
  * @dec_mv:		motion vectors buffers for the context.
  * @dec_rfc:		reference frame compression buffers for the context.
  *
@@ -271,6 +276,8 @@ struct hantro_ctx {
 	struct hantro_postproc_ctx postproc;
 	bool need_postproc;
 
+	void *regs_mem;
+
 	/* Specific for particular codec modes. */
 	union {
 		struct hantro_h264_dec_hw_ctx h264_dec;
@@ -506,4 +513,35 @@ dma_addr_t hantro_mv_get_buf_addr(struct hantro_ctx *ctx, int index);
 dma_addr_t hantro_rfc_get_luma_buf_addr(struct hantro_ctx *ctx, int index);
 dma_addr_t hantro_rfc_get_chroma_buf_addr(struct hantro_ctx *ctx, int index);
 
+static __always_inline void vsi_write_addr(struct hantro_ctx *ctx,
+					   const struct hantro_reg *reg,
+					   dma_addr_t addr)
+{
+	u32 *v = ctx->regs_mem + reg->base;
+
+	/* write address msb */
+	*v++ = (addr >> 32);
+
+	/* write address lsb */
+	*v = (addr & 0xffffffff);
+}
+
+static __always_inline u32 vsi_read_reg(struct hantro_ctx *ctx,
+					const struct hantro_reg *reg)
+
+{
+	u32 *v = ctx->regs_mem + reg->base;
+
+	return (*v >> reg->shift) & reg->mask;
+}
+
+static __always_inline void vsi_write_reg(struct hantro_ctx *ctx,
+					  const struct hantro_reg *reg,
+					  u32 val)
+{
+	u32 *v = ctx->regs_mem + reg->base;
+	*v = *v & ~(reg->mask << reg->shift);
+	*v = *v | ((val & reg->mask) << reg->shift);
+}
+
 #endif /* HANTRO_H_ */
diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index d6097b7ddd353..62848b96ad1c0 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -696,6 +696,11 @@ static int hantro_open(struct file *filp)
 	}
 	ctx->fh.ctrl_handler = &ctx->ctrl_handler;
 
+	ctx->regs_mem = kzalloc(REGS_MEM_SIZE, GFP_KERNEL);
+	if (!ctx->regs_mem) {
+		ret = PTR_ERR(ctx->regs_mem);
+		goto err_fh_free;
+	}
 	return 0;
 
 err_fh_free:
@@ -718,6 +723,7 @@ static int hantro_release(struct file *filp)
 	v4l2_fh_del(&ctx->fh, filp);
 	v4l2_fh_exit(&ctx->fh);
 	v4l2_ctrl_handler_free(&ctx->ctrl_handler);
+	kfree(ctx->regs_mem);
 	kfree(ctx);
 
 	return 0;
diff --git a/drivers/media/platform/verisilicon/hantro_g1.c b/drivers/media/platform/verisilicon/hantro_g1.c
index 0ab1cee622189..82d6c532cbb92 100644
--- a/drivers/media/platform/verisilicon/hantro_g1.c
+++ b/drivers/media/platform/verisilicon/hantro_g1.c
@@ -37,3 +37,19 @@ void hantro_g1_reset(struct hantro_ctx *ctx)
 	vdpu_write(vpu, G1_REG_CONFIG_DEC_CLK_GATE_E, G1_REG_CONFIG);
 	vdpu_write(vpu, 1, G1_REG_SOFT_RESET);
 }
+
+void g1_dec_prepare_config(struct hantro_ctx *ctx)
+{
+	memset(ctx->regs_mem, 0, REGS_MEM_SIZE);
+}
+
+int g1_dec_apply_config(struct hantro_ctx *ctx)
+{
+	struct hantro_dev *vpu = ctx->dev;
+
+	__iowrite32_copy(vpu->dec_base, ctx->regs_mem, 50);
+
+	vdpu_write(vpu, G1_REG_INTERRUPT_DEC_E, G1_REG_INTERRUPT);
+
+	return 0;
+}
diff --git a/drivers/media/platform/verisilicon/hantro_g1_regs.h b/drivers/media/platform/verisilicon/hantro_g1_regs.h
index 7874d76c68985..f2ab5f0528aae 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_regs.h
+++ b/drivers/media/platform/verisilicon/hantro_g1_regs.h
@@ -9,21 +9,218 @@
 #ifndef HANTRO_G1_REGS_H_
 #define HANTRO_G1_REGS_H_
 
-#define G1_SWREG(nr)                 ((nr) * 4)
+#include "hantro.h"
+
+void g1_dec_prepare_config(struct hantro_ctx *ctx);
+int g1_dec_apply_config(struct hantro_ctx *ctx);
+
+#define G1_DEC_MODE_VP8	10
+
+#define G1_SWREG(nr)	((nr) * 4)
+
+#define G1_DEC_REG(b, s, m) \
+	((const struct hantro_reg) { \
+		.base = G1_SWREG(b), \
+		.shift = s, \
+		.mask = m, \
+	})
+
 
 /* Decoder registers. */
-#define G1_REG_INTERRUPT				0x004
-#define     G1_REG_INTERRUPT_DEC_PIC_INF		BIT(24)
-#define     G1_REG_INTERRUPT_DEC_TIMEOUT		BIT(18)
-#define     G1_REG_INTERRUPT_DEC_SLICE_INT		BIT(17)
-#define     G1_REG_INTERRUPT_DEC_ERROR_INT		BIT(16)
-#define     G1_REG_INTERRUPT_DEC_ASO_INT		BIT(15)
-#define     G1_REG_INTERRUPT_DEC_BUFFER_INT		BIT(14)
-#define     G1_REG_INTERRUPT_DEC_BUS_INT		BIT(13)
-#define     G1_REG_INTERRUPT_DEC_RDY_INT		BIT(12)
-#define     G1_REG_INTERRUPT_DEC_IRQ			BIT(8)
-#define     G1_REG_INTERRUPT_DEC_IRQ_DIS		BIT(4)
-#define     G1_REG_INTERRUPT_DEC_E			BIT(0)
+#define G1_REG_INTERRUPT			G1_SWREG(1)
+#define     G1_REG_INTERRUPT_DEC_PIC_INF	BIT(24)
+#define     G1_REG_INTERRUPT_DEC_TIMEOUT	BIT(18)
+#define     G1_REG_INTERRUPT_DEC_SLICE_INT	BIT(17)
+#define     G1_REG_INTERRUPT_DEC_ERROR_INT	BIT(16)
+#define     G1_REG_INTERRUPT_DEC_ASO_INT	BIT(15)
+#define     G1_REG_INTERRUPT_DEC_BUFFER_INT	BIT(14)
+#define     G1_REG_INTERRUPT_DEC_BUS_INT	BIT(13)
+#define     G1_REG_INTERRUPT_DEC_RDY_INT	BIT(12)
+#define     G1_REG_INTERRUPT_DEC_IRQ		BIT(8)
+#define     G1_REG_INTERRUPT_DEC_IRQ_DIS	BIT(4)
+#define     G1_REG_INTERRUPT_DEC_E		BIT(0)
+
+#define g1_axi_rd_id			G1_DEC_REG(2, 24, 0xff)
+#define g1_timeout_e			G1_DEC_REG(2, 23, 0x01)
+#define g1_strswap32_e			G1_DEC_REG(2, 22, 0x01)
+#define g1_strendian_e			G1_DEC_REG(2, 21, 0x01)
+#define g1_inswap32_e			G1_DEC_REG(2, 20, 0x01)
+#define g1_outswap32_e			G1_DEC_REG(2, 19, 0x01)
+#define g1_data_disc_e			G1_DEC_REG(2, 18, 0x01)
+#define g1_out_tiled_e			G1_DEC_REG(2, 17, 0x01)
+#define g1_latency			G1_DEC_REG(2, 11, 0x3f)
+#define g1_clk_gate_e			G1_DEC_REG(2, 10, 0x01)
+#define g1_in_endian			G1_DEC_REG(2,  9, 0x01)
+#define g1_out_endian			G1_DEC_REG(2,  8, 0x01)
+#define g1_tiled_mode_lsb		G1_DEC_REG(2,  7, 0x01)
+#define g1_adv_pre_dis			G1_DEC_REG(2,  6, 0x01)
+#define g1_scmd_dis			G1_DEC_REG(2,  5, 0x01)
+#define g1_max_burst			G1_DEC_REG(2,  0, 0x1f)
+
+#define g1_dec_mode			G1_DEC_REG(3, 28, 0x0f)
+#define g1_rlc_mode_e			G1_DEC_REG(3, 27, 0x01)
+#define g1_skip_mode			G1_DEC_REG(3, 26, 0x01)
+#define g1_pic_interlace_e		G1_DEC_REG(3, 23, 0x01)
+#define g1_pic_fieldmode_e		G1_DEC_REG(3, 22, 0x01)
+#define g1_pic_b_e			G1_DEC_REG(3, 21, 0x01)
+#define g1_pic_inter_e			G1_DEC_REG(3, 20, 0x01)
+#define g1_pic_topfield_e		G1_DEC_REG(3, 19, 0x01)
+#define g1_fwd_interlace_e		G1_DEC_REG(3, 18, 0x01)
+#define g1_ref_topfield_e		G1_DEC_REG(3, 16, 0x01)
+#define g1_dec_out_dis			G1_DEC_REG(3, 15, 0x01)
+#define g1_filtering_dis		G1_DEC_REG(3, 14, 0x01)
+#define g1_webp_e			G1_DEC_REG(3, 13, 0x01)
+#define g1_write_mvs_e			G1_DEC_REG(3, 12, 0x01)
+#define g1_reftopfirst_e		G1_DEC_REG(3, 11, 0x01)
+#define g1_seq_mbaff_e			G1_DEC_REG(3, 10, 0x01)
+#define g1_picord_count_e		G1_DEC_REG(3,  9, 0x01)
+#define g1_dec_ahb_hclock_e		G1_DEC_REG(3,  8, 0x01)
+#define g1_dec_axi_wr_id		G1_DEC_REG(3,  0, 0xff)
+
+#define vp8_pic_mb_width		G1_DEC_REG(4, 23, 0x1ff)
+#define vp8_pic_mb_height_p		G1_DEC_REG(4, 11, 0xff)
+#define vp8_pic_mb_w_ext		G1_DEC_REG(4,  3, 0x07)
+#define vp8_pic_mb_h_ext		G1_DEC_REG(4,  0, 0x07)
+
+#define vp8_strm_start_bit		G1_DEC_REG(5, 26, 0x3f)
+#define vp8_strm1_start_bit		G1_DEC_REG(5, 18, 0x3f)
+#define vp8_boolean_value		G1_DEC_REG(5,  8, 0xff)
+#define vp8_boolean_range		G1_DEC_REG(5,  0, 0xff)
+
+#define vp8_stream_len_ext		G1_DEC_REG(6, 24, 0xff)
+#define vp8_stream_len			G1_DEC_REG(6,  0, 0xffffff)
+
+#define vp8_dct1_start_bit		G1_DEC_REG(7, 26, 0x3f)
+#define vp8_dct2_start_bit		G1_DEC_REG(7, 20, 0x3f)
+#define vp8_ch_mv_res			G1_DEC_REG(7, 13, 0x01)
+#define vp8_bilin_mc_e			G1_DEC_REG(7, 12, 0x01)
+#define vp8_init_dc_match0		G1_DEC_REG(7,  9, 0x07)
+#define vp8_init_dc_match1		G1_DEC_REG(7,  6, 0x07)
+
+#define vp8_coeffs_part_am		G1_DEC_REG(9, 24, 0x0f)
+#define vp8_stream1_len			G1_DEC_REG(9,  0, 0xffffff)
+
+#define vp8_segment_base		G1_DEC_REG(10, 0, 0xffffffff)
+#define vp8_segment_upd_e		G1_DEC_REG(10, 1, 0x01)
+#define vp8_segment_e			G1_DEC_REG(10, 0, 0x01)
+
+#define vp8_dct3_start_bit		G1_DEC_REG(11, 24, 0x3f)
+#define vp8_dct4_start_bit		G1_DEC_REG(11, 18, 0x3f)
+#define vp8_dct5_start_bit		G1_DEC_REG(11, 12, 0x3f)
+#define vp8_dct6_start_bit		G1_DEC_REG(11,  6, 0x3f)
+#define vp8_dct7_start_bit		G1_DEC_REG(11,  0, 0x3f)
+
+#define vp8_strm_base			G1_DEC_REG(12, 0, 0xffffffff)
+
+#define g1_dec_out_base			G1_DEC_REG(13, 0, 0xffffffff)
+#define g1_dpb_ilace_mode		G1_DEC_REG(13, 1, 0x01)
+
+#define g1_refer0_base			G1_DEC_REG(14, 0, 0xffffffff)
+#define g1_refer1_base			G1_DEC_REG(15, 0, 0xffffffff)
+#define g1_refer2_base			G1_DEC_REG(16, 0, 0xffffffff)
+#define g1_refer3_base			G1_DEC_REG(17, 0, 0xffffffff)
+#define g1_refer4_base			G1_DEC_REG(18, 0, 0xffffffff)
+#define g1_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
+
+#define vp8_refer4_base			G1_DEC_REG(18, 0, 0xffffffff)
+#define vp8_gref_sign_bias		G1_DEC_REG(18, 0, 0x01)
+
+#define vp8_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
+#define vp8_aref_sign_bias		G1_DEC_REG(19, 0, 0x01)
+
+#define vp8_dct_strm1_base		G1_DEC_REG(22, 0, 0xffffffff)
+#define vp8_dct_strm2_base		G1_DEC_REG(23, 0, 0xffffffff)
+#define vp8_dct_strm3_base		G1_DEC_REG(24, 0, 0xffffffff)
+#define vp8_dct_strm4_base		G1_DEC_REG(25, 0, 0xffffffff)
+#define vp8_dct_strm5_base		G1_DEC_REG(26, 0, 0xffffffff)
+#define vp8_bitpl_ctrl_base		G1_DEC_REG(27, 0, 0xffffffff)
+#define vp8_dct_strm6_base		G1_DEC_REG(28, 0, 0xffffffff)
+#define vp8_dct_strm7_base		G1_DEC_REG(29, 0, 0xffffffff)
+
+#define vp8_filt_type			G1_DEC_REG(30, 31, 0x01)
+#define vp8_filt_sharpness		G1_DEC_REG(30, 28, 0x07)
+#define vp8_filt_mb_adj_0		G1_DEC_REG(30, 21, 0x7f)
+#define vp8_filt_mb_adj_1		G1_DEC_REG(30, 14, 0x7f)
+#define vp8_filt_mb_adj_2		G1_DEC_REG(30,  7, 0x7f)
+#define vp8_filt_mb_adj_3		G1_DEC_REG(30,  0, 0x7f)
+
+#define vp8_filt_ref_adj_0		G1_DEC_REG(31, 21, 0x7f)
+#define vp8_filt_ref_adj_1		G1_DEC_REG(31, 14, 0x7f)
+#define vp8_filt_ref_adj_2		G1_DEC_REG(31,  7, 0x7f)
+#define vp8_filt_ref_adj_3		G1_DEC_REG(31,  0, 0x7f)
+
+#define vp8_filt_level_0		G1_DEC_REG(32, 18, 0x3f)
+#define vp8_filt_level_1		G1_DEC_REG(32, 12, 0x3f)
+#define vp8_filt_level_2		G1_DEC_REG(32,  6, 0x3f)
+#define vp8_filt_level_3		G1_DEC_REG(32,  0, 0x3f)
+
+#define vp8_quant_delta_0		G1_DEC_REG(33, 27, 0x1f)
+#define vp8_quant_delta_1		G1_DEC_REG(33, 22, 0x1f)
+#define vp8_quant_0			G1_DEC_REG(33, 11, 0x7f)
+#define vp8_quant_1			G1_DEC_REG(33,  0, 0x7f)
+
+#define vp8_pred_bc_tap_0_3		G1_DEC_REG(34, 22, 0x3ff)
+#define vp8_pred_bc_tap_1_0		G1_DEC_REG(34, 12, 0x3ff)
+#define vp8_pred_bc_tap_1_1		G1_DEC_REG(34,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_1_2		G1_DEC_REG(35, 22, 0x3ff)
+#define vp8_pred_bc_tap_1_3		G1_DEC_REG(35, 12, 0x3ff)
+#define vp8_pred_bc_tap_2_0		G1_DEC_REG(35,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_2_1		G1_DEC_REG(36, 22, 0x3ff)
+#define vp8_pred_bc_tap_2_2		G1_DEC_REG(36, 12, 0x3ff)
+#define vp8_pred_bc_tap_2_3		G1_DEC_REG(36,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_3_0		G1_DEC_REG(37, 22, 0x3ff)
+#define vp8_pred_bc_tap_3_1		G1_DEC_REG(37, 12, 0x3ff)
+#define vp8_pred_bc_tap_3_2		G1_DEC_REG(37,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_3_3		G1_DEC_REG(38, 22, 0x3ff)
+#define vp8_pred_bc_tap_4_0		G1_DEC_REG(38, 12, 0x3ff)
+#define vp8_pred_bc_tap_4_1		G1_DEC_REG(38,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_4_2		G1_DEC_REG(39, 22, 0x3ff)
+#define vp8_pred_bc_tap_4_3		G1_DEC_REG(39, 12, 0x3ff)
+#define vp8_pred_bc_tap_5_0		G1_DEC_REG(39,  2, 0x3ff)
+
+#define g1_qtable_base			G1_DEC_REG(40, 0, 0xffffffff)
+
+#define g1_dir_mv_base			G1_DEC_REG(41, 0, 0xffffffff)
+
+#define vp8_pred_bc_tap_5_1		G1_DEC_REG(42, 22, 0x3ff)
+#define vp8_pred_bc_tap_5_2		G1_DEC_REG(42, 12, 0x3ff)
+#define vp8_pred_bc_tap_5_3		G1_DEC_REG(42,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_6_0		G1_DEC_REG(43, 22, 0x3ff)
+#define vp8_pred_bc_tap_6_1		G1_DEC_REG(43, 12, 0x3ff)
+#define vp8_pred_bc_tap_6_2		G1_DEC_REG(43,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_6_3		G1_DEC_REG(44, 22, 0x3ff)
+#define vp8_pred_bc_tap_7_0		G1_DEC_REG(44, 12, 0x3ff)
+#define vp8_pred_bc_tap_7_1		G1_DEC_REG(44,  2, 0x3ff)
+
+#define vp8_pred_bc_tap_7_2		G1_DEC_REG(45, 22, 0x3ff)
+#define vp8_pred_bc_tap_7_3		G1_DEC_REG(45, 12, 0x3ff)
+#define vp8_pred_tap_2_m1		G1_DEC_REG(45, 10, 0x03)
+#define vp8_pred_tap_2_4		G1_DEC_REG(45,  8, 0x03)
+#define vp8_pred_tap_4_m1		G1_DEC_REG(45,  6, 0x03)
+#define vp8_pred_tap_4_4		G1_DEC_REG(45,  4, 0x03)
+#define vp8_pred_tap_6_m1		G1_DEC_REG(45,  2, 0x03)
+#define vp8_pred_tap_6_4		G1_DEC_REG(45,  0, 0x03)
+
+#define vp8_quant_delta_2		G1_DEC_REG(46, 27, 0x1f)
+#define vp8_quant_delta_3		G1_DEC_REG(46, 22, 0x1f)
+#define vp8_quant_2			G1_DEC_REG(46, 11, 0x7ff)
+#define vp8_quant_3			G1_DEC_REG(46,  0, 0x7ff)
+
+#define vp8_quant_delta_4		G1_DEC_REG(47, 27, 0x1f)
+#define vp8_quant_4			G1_DEC_REG(47, 11, 0x7ff)
+#define vp8_quant_5			G1_DEC_REG(47,  0, 0x7ff)
+
+#define vp8_pred_bc_tap_0_0		G1_DEC_REG(49, 22, 0x3ff)
+#define vp8_pred_bc_tap_0_1		G1_DEC_REG(49, 12, 0x3ff)
+#define vp8_pred_bc_tap_0_2		G1_DEC_REG(49,  2, 0x3ff)
+
 #define G1_REG_CONFIG					0x008
 #define     G1_REG_CONFIG_DEC_AXI_RD_ID(x)		(((x) & 0xff) << 24)
 #define     G1_REG_CONFIG_DEC_TIMEOUT_E			BIT(23)
diff --git a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
index 2a33aafde2638..1dc3cc721a7a4 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -15,119 +15,6 @@
 #include "hantro.h"
 #include "hantro_g1_regs.h"
 
-/* DCT partition base address regs */
-static const struct hantro_reg vp8_dec_dct_base[8] = {
-	{ G1_REG_ADDR_STR, 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(8), 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(9), 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(10), 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(11), 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(12), 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(14), 0, 0xffffffff },
-	{ G1_REG_ADDR_REF(15), 0, 0xffffffff },
-};
-
-/* Loop filter level regs */
-static const struct hantro_reg vp8_dec_lf_level[4] = {
-	{ G1_REG_REF_PIC(2), 18, 0x3f },
-	{ G1_REG_REF_PIC(2), 12, 0x3f },
-	{ G1_REG_REF_PIC(2), 6, 0x3f },
-	{ G1_REG_REF_PIC(2), 0, 0x3f },
-};
-
-/* Macroblock loop filter level adjustment regs */
-static const struct hantro_reg vp8_dec_mb_adj[4] = {
-	{ G1_REG_REF_PIC(0), 21, 0x7f },
-	{ G1_REG_REF_PIC(0), 14, 0x7f },
-	{ G1_REG_REF_PIC(0), 7, 0x7f },
-	{ G1_REG_REF_PIC(0), 0, 0x7f },
-};
-
-/* Reference frame adjustment regs */
-static const struct hantro_reg vp8_dec_ref_adj[4] = {
-	{ G1_REG_REF_PIC(1), 21, 0x7f },
-	{ G1_REG_REF_PIC(1), 14, 0x7f },
-	{ G1_REG_REF_PIC(1), 7, 0x7f },
-	{ G1_REG_REF_PIC(1), 0, 0x7f },
-};
-
-/* Quantizer */
-static const struct hantro_reg vp8_dec_quant[4] = {
-	{ G1_REG_REF_PIC(3), 11, 0x7ff },
-	{ G1_REG_REF_PIC(3), 0, 0x7ff },
-	{ G1_REG_BD_REF_PIC(4), 11, 0x7ff },
-	{ G1_REG_BD_REF_PIC(4), 0, 0x7ff },
-};
-
-/* Quantizer delta regs */
-static const struct hantro_reg vp8_dec_quant_delta[5] = {
-	{ G1_REG_REF_PIC(3), 27, 0x1f },
-	{ G1_REG_REF_PIC(3), 22, 0x1f },
-	{ G1_REG_BD_REF_PIC(4), 27, 0x1f },
-	{ G1_REG_BD_REF_PIC(4), 22, 0x1f },
-	{ G1_REG_BD_P_REF_PIC, 27, 0x1f },
-};
-
-/* DCT partition start bits regs */
-static const struct hantro_reg vp8_dec_dct_start_bits[8] = {
-	{ G1_REG_DEC_CTRL2, 26, 0x3f }, { G1_REG_DEC_CTRL4, 26, 0x3f },
-	{ G1_REG_DEC_CTRL4, 20, 0x3f }, { G1_REG_DEC_CTRL7, 24, 0x3f },
-	{ G1_REG_DEC_CTRL7, 18, 0x3f }, { G1_REG_DEC_CTRL7, 12, 0x3f },
-	{ G1_REG_DEC_CTRL7, 6, 0x3f },  { G1_REG_DEC_CTRL7, 0, 0x3f },
-};
-
-/* Precision filter tap regs */
-static const struct hantro_reg vp8_dec_pred_bc_tap[8][4] = {
-	{
-		{ G1_REG_PRED_FLT, 22, 0x3ff },
-		{ G1_REG_PRED_FLT, 12, 0x3ff },
-		{ G1_REG_PRED_FLT, 2, 0x3ff },
-		{ G1_REG_REF_PIC(4), 22, 0x3ff },
-	},
-	{
-		{ G1_REG_REF_PIC(4), 12, 0x3ff },
-		{ G1_REG_REF_PIC(4), 2, 0x3ff },
-		{ G1_REG_REF_PIC(5), 22, 0x3ff },
-		{ G1_REG_REF_PIC(5), 12, 0x3ff },
-	},
-	{
-		{ G1_REG_REF_PIC(5), 2, 0x3ff },
-		{ G1_REG_REF_PIC(6), 22, 0x3ff },
-		{ G1_REG_REF_PIC(6), 12, 0x3ff },
-		{ G1_REG_REF_PIC(6), 2, 0x3ff },
-	},
-	{
-		{ G1_REG_REF_PIC(7), 22, 0x3ff },
-		{ G1_REG_REF_PIC(7), 12, 0x3ff },
-		{ G1_REG_REF_PIC(7), 2, 0x3ff },
-		{ G1_REG_LT_REF, 22, 0x3ff },
-	},
-	{
-		{ G1_REG_LT_REF, 12, 0x3ff },
-		{ G1_REG_LT_REF, 2, 0x3ff },
-		{ G1_REG_VALID_REF, 22, 0x3ff },
-		{ G1_REG_VALID_REF, 12, 0x3ff },
-	},
-	{
-		{ G1_REG_VALID_REF, 2, 0x3ff },
-		{ G1_REG_BD_REF_PIC(0), 22, 0x3ff },
-		{ G1_REG_BD_REF_PIC(0), 12, 0x3ff },
-		{ G1_REG_BD_REF_PIC(0), 2, 0x3ff },
-	},
-	{
-		{ G1_REG_BD_REF_PIC(1), 22, 0x3ff },
-		{ G1_REG_BD_REF_PIC(1), 12, 0x3ff },
-		{ G1_REG_BD_REF_PIC(1), 2, 0x3ff },
-		{ G1_REG_BD_REF_PIC(2), 22, 0x3ff },
-	},
-	{
-		{ G1_REG_BD_REF_PIC(2), 12, 0x3ff },
-		{ G1_REG_BD_REF_PIC(2), 2, 0x3ff },
-		{ G1_REG_BD_REF_PIC(3), 22, 0x3ff },
-		{ G1_REG_BD_REF_PIC(3), 12, 0x3ff },
-	},
-};
-
 /*
  * Set loop filters
  */
@@ -136,36 +23,51 @@ static void cfg_lf(struct hantro_ctx *ctx,
 {
 	const struct v4l2_vp8_segment *seg = &hdr->segment;
 	const struct v4l2_vp8_loop_filter *lf = &hdr->lf;
-	struct hantro_dev *vpu = ctx->dev;
 	unsigned int i;
-	u32 reg;
+
+	static const struct hantro_reg vp8_dec_lf_level[] = {
+		vp8_filt_level_0,
+		vp8_filt_level_1,
+		vp8_filt_level_2,
+		vp8_filt_level_3,
+	};
+
+	static const struct hantro_reg vp8_dec_mb_adj[] = {
+		vp8_filt_mb_adj_0,
+		vp8_filt_mb_adj_1,
+		vp8_filt_mb_adj_2,
+		vp8_filt_mb_adj_3,
+	};
+
+	static const struct hantro_reg vp8_dec_ref_adj[] = {
+		vp8_filt_ref_adj_0,
+		vp8_filt_ref_adj_1,
+		vp8_filt_ref_adj_2,
+		vp8_filt_ref_adj_3
+	};
 
 	if (!(seg->flags & V4L2_VP8_SEGMENT_FLAG_ENABLED)) {
-		hantro_reg_write(vpu, &vp8_dec_lf_level[0], lf->level);
+		vsi_write_reg(ctx, &vp8_dec_lf_level[0], lf->level);
 	} else if (seg->flags & V4L2_VP8_SEGMENT_FLAG_DELTA_VALUE_MODE) {
 		for (i = 0; i < 4; i++) {
 			u32 lf_level = clamp(lf->level + seg->lf_update[i],
 					     0, 63);
 
-			hantro_reg_write(vpu, &vp8_dec_lf_level[i], lf_level);
+			vsi_write_reg(ctx, &vp8_dec_lf_level[i], lf_level);
 		}
 	} else {
 		for (i = 0; i < 4; i++)
-			hantro_reg_write(vpu, &vp8_dec_lf_level[i],
-					 seg->lf_update[i]);
+			vsi_write_reg(ctx, &vp8_dec_lf_level[i], seg->lf_update[i]);
 	}
 
-	reg = G1_REG_REF_PIC_FILT_SHARPNESS(lf->sharpness_level);
+	vsi_write_reg(ctx, &vp8_filt_sharpness, lf->sharpness_level);
 	if (lf->flags & V4L2_VP8_LF_FILTER_TYPE_SIMPLE)
-		reg |= G1_REG_REF_PIC_FILT_TYPE_E;
-	vdpu_write_relaxed(vpu, reg, G1_REG_REF_PIC(0));
+		vsi_write_reg(ctx, &vp8_filt_type, 1);
 
 	if (lf->flags & V4L2_VP8_LF_ADJ_ENABLE) {
 		for (i = 0; i < 4; i++) {
-			hantro_reg_write(vpu, &vp8_dec_mb_adj[i],
-					 lf->mb_mode_delta[i]);
-			hantro_reg_write(vpu, &vp8_dec_ref_adj[i],
-					 lf->ref_frm_delta[i]);
+			vsi_write_reg(ctx, &vp8_dec_mb_adj[i], lf->mb_mode_delta[i]);
+			vsi_write_reg(ctx, &vp8_dec_ref_adj[i], lf->ref_frm_delta[i]);
 		}
 	}
 }
@@ -178,29 +80,42 @@ static void cfg_qp(struct hantro_ctx *ctx,
 {
 	const struct v4l2_vp8_quantization *q = &hdr->quant;
 	const struct v4l2_vp8_segment *seg = &hdr->segment;
-	struct hantro_dev *vpu = ctx->dev;
 	unsigned int i;
 
+	static const struct hantro_reg vp8_dec_quant[] = {
+		vp8_quant_0,
+		vp8_quant_1,
+		vp8_quant_2,
+		vp8_quant_3,
+	};
+
+	static const struct hantro_reg vp8_dec_quant_delta[] = {
+		vp8_quant_delta_0,
+		vp8_quant_delta_1,
+		vp8_quant_delta_2,
+		vp8_quant_delta_3,
+		vp8_quant_delta_4
+	};
+
 	if (!(seg->flags & V4L2_VP8_SEGMENT_FLAG_ENABLED)) {
-		hantro_reg_write(vpu, &vp8_dec_quant[0], q->y_ac_qi);
+		vsi_write_reg(ctx, &vp8_dec_quant[0], q->y_ac_qi);
 	} else if (seg->flags & V4L2_VP8_SEGMENT_FLAG_DELTA_VALUE_MODE) {
 		for (i = 0; i < 4; i++) {
 			u32 quant = clamp(q->y_ac_qi + seg->quant_update[i],
 					  0, 127);
 
-			hantro_reg_write(vpu, &vp8_dec_quant[i], quant);
+			vsi_write_reg(ctx, &vp8_dec_quant[i], quant);
 		}
 	} else {
 		for (i = 0; i < 4; i++)
-			hantro_reg_write(vpu, &vp8_dec_quant[i],
-					 seg->quant_update[i]);
+			vsi_write_reg(ctx, &vp8_dec_quant[i], seg->quant_update[i]);
 	}
 
-	hantro_reg_write(vpu, &vp8_dec_quant_delta[0], q->y_dc_delta);
-	hantro_reg_write(vpu, &vp8_dec_quant_delta[1], q->y2_dc_delta);
-	hantro_reg_write(vpu, &vp8_dec_quant_delta[2], q->y2_ac_delta);
-	hantro_reg_write(vpu, &vp8_dec_quant_delta[3], q->uv_dc_delta);
-	hantro_reg_write(vpu, &vp8_dec_quant_delta[4], q->uv_ac_delta);
+	vsi_write_reg(ctx, &vp8_dec_quant_delta[0], q->y_dc_delta);
+	vsi_write_reg(ctx, &vp8_dec_quant_delta[1], q->y2_dc_delta);
+	vsi_write_reg(ctx, &vp8_dec_quant_delta[2], q->y2_ac_delta);
+	vsi_write_reg(ctx, &vp8_dec_quant_delta[3], q->uv_dc_delta);
+	vsi_write_reg(ctx, &vp8_dec_quant_delta[4], q->uv_ac_delta);
 }
 
 /*
@@ -231,17 +146,37 @@ static void cfg_qp(struct hantro_ctx *ctx,
 static void cfg_parts(struct hantro_ctx *ctx,
 		      const struct v4l2_ctrl_vp8_frame *hdr)
 {
-	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_src;
 	u32 first_part_offset = V4L2_VP8_FRAME_IS_KEY_FRAME(hdr) ? 10 : 3;
 	u32 mb_size, mb_offset_bytes, mb_offset_bits, mb_start_bits;
 	u32 dct_size_part_size, dct_part_offset;
-	struct hantro_reg reg;
 	dma_addr_t src_dma;
 	u32 dct_part_total_len = 0;
 	u32 count = 0;
 	unsigned int i;
 
+	static const struct hantro_reg vp8_dec_dct_base[] = {
+		vp8_strm_base,
+		vp8_dct_strm1_base,
+		vp8_dct_strm2_base,
+		vp8_dct_strm3_base,
+		vp8_dct_strm4_base,
+		vp8_dct_strm5_base,
+		vp8_dct_strm6_base,
+		vp8_dct_strm7_base,
+	};
+
+	static const struct hantro_reg vp8_dec_dct_start_bits[] = {
+		vp8_strm_start_bit,
+		vp8_dct1_start_bit,
+		vp8_dct2_start_bit,
+		vp8_dct3_start_bit,
+		vp8_dct4_start_bit,
+		vp8_dct5_start_bit,
+		vp8_dct6_start_bit,
+		vp8_dct7_start_bit,
+	};
+
 	vb2_src = hantro_get_src_buf(ctx);
 	src_dma = vb2_dma_contig_plane_dma_addr(&vb2_src->vb2_buf, 0);
 
@@ -266,20 +201,14 @@ static void cfg_parts(struct hantro_ctx *ctx,
 		  (mb_offset_bytes & DEC_8190_ALIGN_MASK);
 
 	/* Macroblock data aligned base addr */
-	vdpu_write_relaxed(vpu, (mb_offset_bytes & (~DEC_8190_ALIGN_MASK))
-				+ src_dma, G1_REG_ADDR_REF(13));
+	vsi_write_reg(ctx, &vp8_bitpl_ctrl_base,
+		      (mb_offset_bytes & (~DEC_8190_ALIGN_MASK)) + src_dma);
 
 	/* Macroblock data start bits */
-	reg.base = G1_REG_DEC_CTRL2;
-	reg.mask = 0x3f;
-	reg.shift = 18;
-	hantro_reg_write(vpu, &reg, mb_start_bits);
+	vsi_write_reg(ctx, &vp8_strm1_start_bit, mb_start_bits);
 
 	/* Macroblock aligned data length */
-	reg.base = G1_REG_DEC_CTRL6;
-	reg.mask = 0x3fffff;
-	reg.shift = 0;
-	hantro_reg_write(vpu, &reg, mb_size + 1);
+	vsi_write_reg(ctx, &vp8_stream1_len, mb_size + 1);
 
 	/*
 	 * Calculate DCT partition info
@@ -297,26 +226,21 @@ static void cfg_parts(struct hantro_ctx *ctx,
 	dct_part_total_len += (dct_part_offset & DEC_8190_ALIGN_MASK);
 
 	/* Number of DCT partitions */
-	reg.base = G1_REG_DEC_CTRL6;
-	reg.mask = 0xf;
-	reg.shift = 24;
-	hantro_reg_write(vpu, &reg, hdr->num_dct_parts - 1);
+	vsi_write_reg(ctx, &vp8_coeffs_part_am, hdr->num_dct_parts - 1);
 
 	/* DCT partition length */
-	vdpu_write_relaxed(vpu,
-			   G1_REG_DEC_CTRL3_STREAM_LEN(dct_part_total_len),
-			   G1_REG_DEC_CTRL3);
+	vsi_write_reg(ctx, &vp8_stream_len, dct_part_total_len);
 
 	/* DCT partitions base address */
 	for (i = 0; i < hdr->num_dct_parts; i++) {
 		u32 byte_offset = dct_part_offset + dct_size_part_size + count;
-		u32 base_addr = byte_offset + src_dma;
+		dma_addr_t base_addr = byte_offset + src_dma;
 
-		hantro_reg_write(vpu, &vp8_dec_dct_base[i],
-				 base_addr & (~DEC_8190_ALIGN_MASK));
+		vsi_write_reg(ctx, &vp8_dec_dct_base[i],
+			      base_addr & (~DEC_8190_ALIGN_MASK));
 
-		hantro_reg_write(vpu, &vp8_dec_dct_start_bits[i],
-				 (byte_offset & DEC_8190_ALIGN_MASK) * 8);
+		vsi_write_reg(ctx, &vp8_dec_dct_start_bits[i],
+			      (byte_offset & DEC_8190_ALIGN_MASK) * 8);
 
 		count += hdr->dct_part_sizes[i];
 	}
@@ -329,40 +253,85 @@ static void cfg_parts(struct hantro_ctx *ctx,
 static void cfg_tap(struct hantro_ctx *ctx,
 		    const struct v4l2_ctrl_vp8_frame *hdr)
 {
-	struct hantro_dev *vpu = ctx->dev;
-	struct hantro_reg reg;
-	u32 val = 0;
 	int i, j;
 
-	reg.base = G1_REG_BD_REF_PIC(3);
-	reg.mask = 0xf;
+	/* Precision filter tap regs */
+	static const struct hantro_reg vp8_dec_pred_bc_tap[8][4] = {
+	{
+		vp8_pred_bc_tap_0_0,
+		vp8_pred_bc_tap_0_1,
+		vp8_pred_bc_tap_0_2,
+		vp8_pred_bc_tap_0_3,
+	},
+	{
+		vp8_pred_bc_tap_1_0,
+		vp8_pred_bc_tap_1_1,
+		vp8_pred_bc_tap_1_2,
+		vp8_pred_bc_tap_1_3,
+	},
+	{
+		vp8_pred_bc_tap_2_0,
+		vp8_pred_bc_tap_2_1,
+		vp8_pred_bc_tap_2_2,
+		vp8_pred_bc_tap_2_3,
+	},
+	{
+		vp8_pred_bc_tap_3_0,
+		vp8_pred_bc_tap_3_1,
+		vp8_pred_bc_tap_3_2,
+		vp8_pred_bc_tap_3_3,
+	},
+	{
+		vp8_pred_bc_tap_4_0,
+		vp8_pred_bc_tap_4_1,
+		vp8_pred_bc_tap_4_2,
+		vp8_pred_bc_tap_4_3,
+	},
+	{
+		vp8_pred_bc_tap_5_0,
+		vp8_pred_bc_tap_5_1,
+		vp8_pred_bc_tap_5_2,
+		vp8_pred_bc_tap_5_3,
+	},
+	{
+		vp8_pred_bc_tap_6_0,
+		vp8_pred_bc_tap_6_1,
+		vp8_pred_bc_tap_6_2,
+		vp8_pred_bc_tap_6_3,
+	},
+	{
+		vp8_pred_bc_tap_7_0,
+		vp8_pred_bc_tap_7_1,
+		vp8_pred_bc_tap_7_2,
+		vp8_pred_bc_tap_7_3,
+	},
+	};
+
 
 	if ((hdr->version & 0x03) != 0)
 		return; /* Tap filter not used. */
 
 	for (i = 0; i < 8; i++) {
-		val = (hantro_vp8_dec_mc_filter[i][0] << 2) |
-		       hantro_vp8_dec_mc_filter[i][5];
-
 		for (j = 0; j < 4; j++)
-			hantro_reg_write(vpu, &vp8_dec_pred_bc_tap[i][j],
-					 hantro_vp8_dec_mc_filter[i][j + 1]);
+			vsi_write_reg(ctx, &vp8_dec_pred_bc_tap[i][j],
+				      hantro_vp8_dec_mc_filter[i][j + 1]);
 
 		switch (i) {
 		case 2:
-			reg.shift = 8;
+			vsi_write_reg(ctx, &vp8_pred_tap_2_m1, hantro_vp8_dec_mc_filter[i][0]);
+			vsi_write_reg(ctx, &vp8_pred_tap_2_4, hantro_vp8_dec_mc_filter[i][5]);
 			break;
 		case 4:
-			reg.shift = 4;
+			vsi_write_reg(ctx, &vp8_pred_tap_4_m1, hantro_vp8_dec_mc_filter[i][0]);
+			vsi_write_reg(ctx, &vp8_pred_tap_4_4, hantro_vp8_dec_mc_filter[i][5]);
 			break;
 		case 6:
-			reg.shift = 0;
+			vsi_write_reg(ctx, &vp8_pred_tap_6_m1, hantro_vp8_dec_mc_filter[i][0]);
+			vsi_write_reg(ctx, &vp8_pred_tap_6_4, hantro_vp8_dec_mc_filter[i][5]);
 			break;
 		default:
 			continue;
 		}
-
-		hantro_reg_write(vpu, &reg, val);
 	}
 }
 
@@ -370,7 +339,6 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		    const struct v4l2_ctrl_vp8_frame *hdr,
 		    struct vb2_v4l2_buffer *vb2_dst)
 {
-	struct hantro_dev *vpu = ctx->dev;
 	struct hantro_decoded_buffer *ref;
 	dma_addr_t addr;
 
@@ -382,7 +350,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 	} else {
 		addr = ref->luma_addr;
 	}
-	vdpu_write_relaxed(vpu, addr, G1_REG_ADDR_REF(0));
+	vsi_write_reg(ctx, &g1_refer0_base, addr);
 
 	ref = hantro_get_ref(ctx, hdr->golden_frame_ts);
 	if (!ref && hdr->golden_frame_ts)
@@ -392,9 +360,10 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
 	else
 		addr = ref->luma_addr;
+	vsi_write_reg(ctx, &g1_refer4_base, addr);
+
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_GOLDEN)
-		addr |= G1_REG_ADDR_REF_TOPC_E;
-	vdpu_write_relaxed(vpu, addr, G1_REG_ADDR_REF(4));
+		vsi_write_reg(ctx, &vp8_gref_sign_bias, 1);
 
 	ref = hantro_get_ref(ctx, hdr->alt_frame_ts);
 	if (!ref && hdr->alt_frame_ts)
@@ -404,10 +373,10 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
 	else
 		addr = ref->luma_addr;
+	vsi_write_reg(ctx, &g1_refer5_base, addr);
 
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_ALT)
-		addr |= G1_REG_ADDR_REF_TOPC_E;
-	vdpu_write_relaxed(vpu, addr, G1_REG_ADDR_REF(5));
+		vsi_write_reg(ctx, &vp8_aref_sign_bias, 1);
 }
 
 static void cfg_buffers(struct hantro_ctx *ctx,
@@ -415,40 +384,36 @@ static void cfg_buffers(struct hantro_ctx *ctx,
 			struct vb2_v4l2_buffer *vb2_dst)
 {
 	const struct v4l2_vp8_segment *seg = &hdr->segment;
-	struct hantro_dev *vpu = ctx->dev;
 	struct hantro_decoded_buffer *ref;
-	u32 reg;
 
 	/* Set probability table buffer address */
-	vdpu_write_relaxed(vpu, ctx->vp8_dec.prob_tbl.dma,
-			   G1_REG_ADDR_QTABLE);
+	vsi_write_reg(ctx, &g1_qtable_base, ctx->vp8_dec.prob_tbl.dma);
 
 	/* Set segment map address */
-	reg = G1_REG_FWD_PIC1_SEGMENT_BASE(ctx->vp8_dec.segment_map.dma);
+	vsi_write_reg(ctx, &vp8_segment_base, ctx->vp8_dec.segment_map.dma);
 	if (seg->flags & V4L2_VP8_SEGMENT_FLAG_ENABLED) {
-		reg |= G1_REG_FWD_PIC1_SEGMENT_E;
+		vsi_write_reg(ctx, &vp8_segment_e, 1);
 		if (seg->flags & V4L2_VP8_SEGMENT_FLAG_UPDATE_MAP)
-			reg |= G1_REG_FWD_PIC1_SEGMENT_UPD_E;
+			vsi_write_reg(ctx, &vp8_segment_upd_e, 1);
 	}
-	vdpu_write_relaxed(vpu, reg, G1_REG_FWD_PIC(0));
 
 	ref = vb2_to_hantro_decoded_buf(&vb2_dst->vb2_buf);
 	ref->luma_addr = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
-	vdpu_write_relaxed(vpu, ref->luma_addr, G1_REG_ADDR_DST);
+	vsi_write_reg(ctx, &g1_dec_out_base, ref->luma_addr);
 }
 
 int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
 {
 	const struct v4l2_ctrl_vp8_frame *hdr;
-	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_dst;
 	size_t height = ctx->dst_fmt.height;
 	size_t width = ctx->dst_fmt.width;
 	u32 mb_width, mb_height;
-	u32 reg;
 
 	hantro_start_prepare_run(ctx);
 
+	g1_dec_prepare_config(ctx);
+
 	hdr = hantro_get_ctrl(ctx, V4L2_CID_STATELESS_VP8_FRAME);
 	if (WARN_ON(!hdr)) {
 		hantro_abort_prepare_run(ctx);
@@ -462,47 +427,40 @@ int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
 
 	hantro_vp8_prob_update(ctx, hdr);
 
-	reg = G1_REG_CONFIG_DEC_TIMEOUT_E |
-	      G1_REG_CONFIG_DEC_STRENDIAN_E |
-	      G1_REG_CONFIG_DEC_INSWAP32_E |
-	      G1_REG_CONFIG_DEC_STRSWAP32_E |
-	      G1_REG_CONFIG_DEC_OUTSWAP32_E |
-	      G1_REG_CONFIG_DEC_CLK_GATE_E |
-	      G1_REG_CONFIG_DEC_IN_ENDIAN |
-	      G1_REG_CONFIG_DEC_OUT_ENDIAN |
-	      G1_REG_CONFIG_DEC_MAX_BURST(16);
-	vdpu_write_relaxed(vpu, reg, G1_REG_CONFIG);
-
-	reg = G1_REG_DEC_CTRL0_DEC_MODE(10) |
-	      G1_REG_DEC_CTRL0_DEC_AXI_AUTO;
+	vsi_write_reg(ctx, &g1_timeout_e, 1);
+	vsi_write_reg(ctx, &g1_strendian_e, 1);
+	vsi_write_reg(ctx, &g1_inswap32_e, 1);
+	vsi_write_reg(ctx, &g1_strswap32_e, 1);
+	vsi_write_reg(ctx, &g1_outswap32_e, 1);
+	vsi_write_reg(ctx, &g1_clk_gate_e, 1);
+	vsi_write_reg(ctx, &g1_in_endian, 1);
+	vsi_write_reg(ctx, &g1_out_endian, 1);
+	vsi_write_reg(ctx, &g1_max_burst, 16);
+
+	vsi_write_reg(ctx, &g1_dec_mode, G1_DEC_MODE_VP8);
+	vsi_write_reg(ctx, &g1_dec_axi_wr_id, 0xff);
+
 	if (!V4L2_VP8_FRAME_IS_KEY_FRAME(hdr))
-		reg |= G1_REG_DEC_CTRL0_PIC_INTER_E;
+		vsi_write_reg(ctx, &g1_pic_inter_e, 1);
 	if (!(hdr->flags & V4L2_VP8_FRAME_FLAG_MB_NO_SKIP_COEFF))
-		reg |= G1_REG_DEC_CTRL0_SKIP_MODE;
+		vsi_write_reg(ctx, &g1_skip_mode, 1);
 	if (hdr->lf.level == 0)
-		reg |= G1_REG_DEC_CTRL0_FILTERING_DIS;
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL0);
+		vsi_write_reg(ctx, &g1_filtering_dis, 1);
 
 	/* Frame dimensions */
 	mb_width = MB_WIDTH(width);
 	mb_height = MB_HEIGHT(height);
-	reg = G1_REG_DEC_CTRL1_PIC_MB_WIDTH(mb_width) |
-	      G1_REG_DEC_CTRL1_PIC_MB_HEIGHT_P(mb_height) |
-	      G1_REG_DEC_CTRL1_PIC_MB_W_EXT(mb_width >> 9) |
-	      G1_REG_DEC_CTRL1_PIC_MB_H_EXT(mb_height >> 8);
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL1);
+	vsi_write_reg(ctx, &vp8_pic_mb_width, mb_width);
+	vsi_write_reg(ctx, &vp8_pic_mb_height_p, mb_height);
+	vsi_write_reg(ctx, &vp8_pic_mb_w_ext, mb_width >> 9);
+	vsi_write_reg(ctx, &vp8_pic_mb_h_ext, mb_height >> 8);
 
 	/* Boolean decoder */
-	reg = G1_REG_DEC_CTRL2_BOOLEAN_RANGE(hdr->coder_state.range)
-		| G1_REG_DEC_CTRL2_BOOLEAN_VALUE(hdr->coder_state.value);
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL2);
+	vsi_write_reg(ctx, &vp8_boolean_range, hdr->coder_state.range);
+	vsi_write_reg(ctx, &vp8_boolean_value, hdr->coder_state.value);
 
-	reg = 0;
-	if (hdr->version != 3)
-		reg |= G1_REG_DEC_CTRL4_VC1_HEIGHT_EXT;
-	if (hdr->version & 0x3)
-		reg |= G1_REG_DEC_CTRL4_BILIN_MC_E;
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL4);
+	vsi_write_reg(ctx, &vp8_ch_mv_res, !!(hdr->version != 3));
+	vsi_write_reg(ctx, &vp8_bilin_mc_e, !!(hdr->version & 0x3));
 
 	cfg_lf(ctx, hdr);
 	cfg_qp(ctx, hdr);
@@ -515,7 +473,7 @@ int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
 
 	hantro_end_prepare_run(ctx);
 
-	vdpu_write(vpu, G1_REG_INTERRUPT_DEC_E, G1_REG_INTERRUPT);
+	g1_dec_apply_config(ctx);
 
 	return 0;
 }
-- 
2.53.0

