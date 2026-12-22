Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951804;
	b=szeEYs+8Rd11MQsDml5zZHi8Bltms3HKhMLIe344JgRwIrR6hq0RqjTdcAXTZEWw7Uud
	 rq4JTJ/BE56q38JMOCi7FzPUotjV2hFA7RgLYBkk6Lp7LxITsnIT8hgFNHy+XJ97Bw2Qh
	 y9VdS3fKfDEZg1/QXyGX9eTbcA90QBDrhRVyzZ2qULpG5s4FYeweJS5Zjg5jQcg1nXmjT
	 uRVQl/OTLm5pxPfTuNjgWaH8iIHDvocmvc39+j7yyV4/DrXJAF6/HDiF8fUfCkCFdRQii
	 6Uk4dEgCVummOdDn4DxlmFk9Lb0KoQVSk1biwD1PWarE3+RXkxV3LU2Sw4yAXCRReRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951804;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=wUnN5sNn2KubIa9NybyTOKn6oviVYys2m3+m+hVuAEQ=;
	b=IWbYm7ZiTdIdIVdvjq47dC4xFuNKFnwTwwRHTZE2Vyj4pu45z1wpO3kZ1YA9yOulGurC
	 BePWbpvuoBehbwwYD8n7bZrFAYwEV3wjMY6OfADYB0iD0e+JTBBs9HdWvRbN8dDQuoZcL
	 rXzZuGqnG1fb3iUKkeERPw2CKLEW5NoSHPtwBYBD2dL21+ru1e/vwCNVaJ5SRXQCRsA8w
	 sMpv5SYswlQy/WK7WcHVFsWgdijjOslBnJCj0gPaVxZjChJ1JZkZUz92xsOYY/8k7/oR+
	 BJ9yGJOqjepbH8FG8wuvpMGsa94J+g25PKLUiQe7NcCqvQHhRWBbCqnm+YuhjXPnFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=kSfsMZAH;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F740606A333;
	Tue, 22 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F740606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=kSfsMZAH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=wUnN5sNn2KubIa9NybyTOKn6oviVYys2m3+m+hVuAEQ=; b=kSfsMZAHkObVFa1ppD59L7jJ9i
	sjYD0rRoBKbtgYK6+Iw3WVN57Pg2meO3DIyDCK3C3g4IofHQFWhuDt54jTwjz8s+0EzLfdshFApO6
	VMP1GX/atbbeBeA5bNAFziHEx0mEEIwwp3pYxrNAdFr0hIzENHSiN9MT0YE4KdUQVK0Y=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OT-0039st-KU; Tue, 22 Dec 2026 16:03:13 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:11 +0100
Subject: [PATCH 1/7] media: nxp: imx8-isi: m2m: chain channels only once
 for all contexts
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
Message-Id: <20261222-imx8-isi-fixes-v1-1-37dda656b8e9@emfend.at>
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
 
 Content preview:  This series fixes several issues in the i.MX8 ISI driver,
   mostly in the mem2mem path. I ran into some of them while using the mem2mem
    device. To test my fixes, I let AI create a test tool [1], which checks the
    output byte by byte for many formats, sizes and controls. The tool found
   eve [...] 
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

When the input image is wider than 2048 pixels, the mem2mem device
chains the next channel to use its line buffer. The chain is shared by
all contexts and reference counted with chained_count, but
mxc_isi_m2m_vb2_prepare_streaming() calls mxc_isi_channel_chain() for
every context that needs it. For the second such context this triggers
the WARN_ON(pipe->chained) in mxc_isi_channel_chain() and STREAMON
fails with -EINVAL, so only one context with a wide input can stream at
a time.

Set up the chain only for the first context that requires it, matching
the teardown path that unchains when the last chained context stops.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 1178947bb5487e43749291365e67dfde2d4fc143..799d5f66efba178473f5de2adbfaccdcac299875 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -279,9 +279,12 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 	 * buffer chaining.
 	 */
 	if (!ctx->chained && out_pix->width > MXC_ISI_MAX_WIDTH_UNCHAINED) {
-		ret = mxc_isi_channel_chain(m2m->pipe);
-		if (ret)
-			goto err_deinit;
+		/* The chain is shared by all contexts, set it up only once. */
+		if (m2m->chained_count == 0) {
+			ret = mxc_isi_channel_chain(m2m->pipe);
+			if (ret)
+				goto err_deinit;
+		}
 
 		m2m->chained_count++;
 		ctx->chained = true;

-- 
2.34.1

