Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951804;
	b=lIxrpORcsDHnOaL/T6ExtB0iWmU5onYXha6Cb4Cp0bjzxGcjB661QcdeaFkZvdYckjJd
	 JvOfJZUtQbV6c2M2uBfW3QjVY/avhdMmFj11pksgCiMV+Nrn04OhD4Tg6WkgPRhNV0IM8
	 IqwSoozqC553P9lZhTIjvzbAH3zttAjDFxFnpu9shg6OSbl2h0ghu4XchelNG2sJvBqzX
	 PKKr3rLI6250CqqiNnpg0X+qJaSbFMbD+H6SwD4ZexIdtnxmIH3Qtbd5hC0/+lrfLltvd
	 KjElhiPpq83SK7VLqyaQy8Y72a8/yhb76fzIHRgnP52uOe6yrvgyFbftQuTcEDHiPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951804;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=W/Kp8CZ0qb3Tp0rQlnSnaMbwnb0q5AoVWBeQk3XpO2A=;
	b=2oJvQNnOw7MMFYBLhkgHUOn3QZ7q4xqUofBixwSjZDp4spxPvefxr6fXdGQELuVNaF/k
	 t/uTzqvv4I817+rMMjLVKqoN+wOZZvWmBO697bpwrexW6aKr5XcfUyn1++YZoJTmGjHPD
	 JjzUXiS557NJwQ97Eq7cF1lSEudCvnHzglmfkQ3UHwLAOtkKtCxZ/+wJVhvH4/WNq2ybW
	 IujZNf/W+QFNynwQD0VQPWN+Vfl0nJOmU0uAYOKbmXJGgLvPu+h3t+5OkiTyvWSwqm9pX
	 A3xWB6/1whaPgr4lHWvSg/4fAtQkYRj3/RyHpkeC4/N3gpWvII7hN2Gm4nd8GwPo9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b="MLhs/jlC";
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B56606A337;
	Tue, 22 Dec 2026 15:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B56606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MLhs/jlC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=W/Kp8CZ0qb3Tp0rQlnSnaMbwnb0q5AoVWBeQk3XpO2A=; b=MLhs/jlC3uNntiphqYUK95VKFx
	ftj/aOLIHntLPlHX959v4IMdTbqx93vuQL6PdPNpJs3tcKlDYZC8sy1XfoAJ0Q3CrKP7dNJRll9o5
	g4lbg00wcLv27q/DjrdKvriF/7XI7F9LRFIb9WrudgA2t6U2oEw4+yCD7ztnMzB6DuzE=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OW-0039st-7W; Tue, 22 Dec 2026 16:03:16 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:14 +0100
Subject: [PATCH 4/7] media: nxp: imx8-isi: m2m: limit processed frames to
 4095 lines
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
Message-Id: <20261222-imx8-isi-fixes-v1-4-37dda656b8e9@emfend.at>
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
 
 Content preview:  For formats with horizontal chroma subsampling, the minimum
    pitch is calculated as width * depth / 8, which is too small for an odd width:
    - For NV12 and NV16, the hardware writes DIV_ROUND_UP(width, 2) chroma samples
    of two bytes each, one byte more than the pitch. Each chroma line overlaps
    the start of the next one, and the last one is [...] 
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

The channel stalls on input frames with a height of 4096 lines or more
when they need scaling or color space conversion. The channel never
signals the end of the frame and the job never completes, which blocks
the m2m device until reboot. Frames that take the bypass path can use
the full height of 8191 lines.

Refuse to start streaming if the input height exceeds 4095 lines and
the channel can't use the bypass path.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h |  1 +
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c  | 15 +++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
index a30633a7e2e9c7112c4ad6f16499bba687db371c..2e30b9ea473450387a65ed961b96f114ea163655 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
@@ -44,6 +44,7 @@ struct v4l2_m2m_dev;
 #define MXC_ISI_MAX_WIDTH_UNCHAINED	2048U
 #define MXC_ISI_MAX_WIDTH_CHAINED	4096U
 #define MXC_ISI_MAX_HEIGHT		8191U
+#define MXC_ISI_MAX_HEIGHT_PROCESSED	4095U
 
 #define MXC_ISI_DEF_WIDTH		1920U
 #define MXC_ISI_DEF_HEIGHT		1080U
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 799d5f66efba178473f5de2adbfaccdcac299875..6767e3a21c3d58282be393c578ca8efc75578733 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -243,10 +243,21 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 	const struct mxc_isi_format_info *cap_info = ctx->queues.cap.info;
 	const struct mxc_isi_format_info *out_info = ctx->queues.out.info;
 	struct mxc_isi_m2m *m2m = ctx->m2m;
+	bool bypass;
 	int ret;
 
 	guard(mutex)(&m2m->lock);
 
+	bypass = cap_pix->width == out_pix->width &&
+		 cap_pix->height == out_pix->height &&
+		 cap_info->encoding == out_info->encoding;
+
+	if (out_pix->height > MXC_ISI_MAX_HEIGHT_PROCESSED && !bypass) {
+		dev_dbg(m2m->isi->dev, "input height %u requires bypass mode\n",
+			out_pix->height);
+		return -EINVAL;
+	}
+
 	if (m2m->usage_count == INT_MAX)
 		return -EOVERFLOW;
 
@@ -259,10 +270,6 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 	 * the M2M device.
 	 */
 	if (m2m->usage_count == 0) {
-		bool bypass = cap_pix->width == out_pix->width &&
-			      cap_pix->height == out_pix->height &&
-			      cap_info->encoding == out_info->encoding;
-
 		ret = mxc_isi_channel_acquire(m2m->pipe,
 					      &mxc_isi_m2m_frame_write_done,
 					      bypass);

-- 
2.34.1

