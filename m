Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951806;
	b=Gh/D7cykAZOkDQ2OFO+zD9Q6VvY2oOHl9ch1NP1I/6it+JlJAEG+9Gs7sEkxF/327Voq
	 7KxoupT4wL+6nIbDO3ivik/rG8Y8uRb+nOVCQ/WXwU122gy+EJw0cQ4xDKQCJ5tyVo2nT
	 Ikpcn+WREg+ldY7TOdl+Biujs0R2WsNEHDexrEhrzzEphY+Nm1pKSFXVTPOY1rZhfDTAt
	 tbhhaNJeQWJ2qO47P2AF8Uo21VllpcWDtRisVymS3ArhEuxvhY7v5c6W+XFkyqnSeXZST
	 L8tJqJnx0EwMwKpqrmrTtgBAlhVVomae0GqprQ/HW1A27n5bA76k8QQ4bYxS9R5fRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951806;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=r/JxEexrL0vzpV+5BRr7BClTs9GP5CHLC6rm/aofWdQ=;
	b=mVkKZ6V4JRphJ5RHimS4a20VtZk0GnPx3joa0zOYirWo4KFDTbUY7AXV6elgiig6Qucz
	 Gvi5PzdWaSgl624dWslL5Yx1S23xYS7XAECKR6cpmR5r6mrVgz4i8vkQWBrrvrVBShSMF
	 Z1EHOVfQIKc8rdc8aaWUT0k9QNRQdICCHFS5OlSnRjHPyqQ9viRP2vKMMhiX83n/yAhN+
	 EQLZXxpSdI3y3kwj8XQ3nAf2hEX/xlcZpp7UF8ewjOoe4jjVm0Kc8nCQ+2trZlBGQwOcA
	 ShUNmWI+Olz87GTm0VViuf9rLMy8jXhBepsq4JEFCSEqyopRKY0tOEGavM0NmtGMnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MkNt6OnG;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270E0606A6BF;
	Tue, 22 Dec 2026 15:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270E0606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MkNt6OnG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=r/JxEexrL0vzpV+5BRr7BClTs9GP5CHLC6rm/aofWdQ=; b=MkNt6OnGXqa9SShG9tTKnLBqpp
	Q7S8L1EvBngdzqhXKTL4vyMyxM1IrdXu+IPUFzdcyzSlAtEKgTvCMQfFtSRl3u9oNJdn0QvyCAGou
	qxoYZLjZ8ZsZ20kOq6MlVKD0vyc+YMrwcK3qDU62Pgu4fc1ZP1GjTbO5Glpewb/4ESAU=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OY-0039st-4e; Tue, 22 Dec 2026 16:03:18 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:16 +0100
Subject: [PATCH 6/7] media: nxp: imx8-isi: m2m: reject horizontal flip with
 odd widths
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-fixes-v1-6-37dda656b8e9@emfend.at>
References: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
In-Reply-To: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>, 
 Dong Aisheng <aisheng.dong@nxp.com>, 
 Stefan Riedmueller <s.riedmueller@phytec.de>, 
 Guoniu Zhou <guoniu.zhou@nxp.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christian Hemp <c.hemp@phytec.de>, Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: -1.0
X-Spam-Bar: -
X-Spam-Report: Spam detection software, running on the system "lx20.hoststar.hosting",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With vertical flip, the channel starts each plane at its last
    line. For 4:2:0 chroma, the hardware seems to calculate that line from height
    / 2, rounded down. For odd heights, the chroma therefore sta [...] 
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

With horizontal flip and an odd width, the channel doesn't write
horizontally subsampled chroma correctly. In tests, chroma samples were
lost and the remaining ones shifted by one sample, depending on the
format also with a garbage sample at the start. As samples are lost,
this can't be corrected by adjusting the buffer addresses.

Example with YUYV 5x1 to YUYV 5x1:

  input     10 a0 11 b0 12 a1 13 b1 14 a2 00 b2
  expected  14 a2 13 b2 12 a1 11 b1 10 a0 00 b0
  before    14 b2 13 a1 12 b1 11 a0 10 b0 00 00

Reject horizontal flip in this case when starting streaming, and when
the control is set while the capture format can't change anymore.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 04e0f9af434def921aacf848c3a2f11bcf23fcc8..6886ffeea71c6166fbf0d2b608291ba8d7a4918d 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -247,6 +247,12 @@ static void mxc_isi_m2m_vb2_buffer_queue(struct vb2_buffer *vb2)
 	v4l2_m2m_buf_queue(ctx->fh.m2m_ctx, vbuf);
 }
 
+static bool
+mxc_isi_m2m_hflip_supported(const struct mxc_isi_m2m_ctx_queue_data *cap)
+{
+	return cap->info->hsub < 2 || !(cap->format.width & 1);
+}
+
 static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 {
 	struct mxc_isi_m2m_ctx *ctx = vb2_get_drv_priv(q);
@@ -258,6 +264,15 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 	bool bypass;
 	int ret;
 
+	if (!mxc_isi_m2m_hflip_supported(&ctx->queues.cap) &&
+	    v4l2_ctrl_g_ctrl(v4l2_ctrl_find(&ctx->ctrls.handler,
+					    V4L2_CID_HFLIP))) {
+		dev_dbg(m2m->isi->dev,
+			"horizontal flip requires an even width for %p4cc\n",
+			&cap_pix->pixelformat);
+		return -EINVAL;
+	}
+
 	guard(mutex)(&m2m->lock);
 
 	bypass = cap_pix->width == out_pix->width &&
@@ -442,6 +457,10 @@ static int mxc_isi_m2m_ctx_s_ctrl(struct v4l2_ctrl *ctrl)
 
 	switch (ctrl->id) {
 	case V4L2_CID_HFLIP:
+		if (ctrl->val && !mxc_isi_m2m_hflip_supported(&ctx->queues.cap) &&
+		    vb2_is_busy(v4l2_m2m_get_dst_vq(ctx->fh.m2m_ctx)))
+			return -EINVAL;
+
 		ctx->ctrls.hflip = ctrl->val;
 		break;
 

-- 
2.34.1

