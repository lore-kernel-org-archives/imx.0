Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956947;
	b=Ei7J2hfXFylzLCHQDDzygwlsfNxjUGVYQnUyCF/TquzdtuR31HHCgNb8u31xzi4N97un
	 7iCR50WA7tGrmCMAFQ4wEb9Wo2rsxeit5Qbll0EiwMSln11I0sTfAIp4HPuEor6pEtIWC
	 hFfnb66CqnAWwmkTfsLD71uduu+VbqYcc6hf6thUSmnHM5SomzzN/Yo7jhJKn9LqV+mPL
	 pwETjOioD2vTWN9yr2zluAEAugAIzARJ5vh9mYHqNgUNIEBnFyPTEah9/IH9hXH06lj+o
	 jyJxQMuilvOET3VKIYUz/RzloTIjhybSfSGK7PaTpSljbToER3+yW5JBJC3olM+Rw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956947;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=vbaIY4JmNh52OlxmQNelwfNwNxdVPIBmtuqCh5sb47g=;
	b=wjRYQzHEBYf+o/zSSTyDKXB6qJn3f6QLsuj0WqhwizGIBqdUH1UzX4DwuwzHnO6obbPq
	 M/as+xpPIeK7ly84pYCnDSxW5AXfXV+oNbWCzipuHE1kIzP/N5YUa/iXAv9lmg5Ib84jx
	 DVMlEwcZFqqx35AxxEMqIwxeY7clhQMw2wqkhv7Ba0VnjPWshguRvJUhu2udT9xAIbrLB
	 Ds1u7RCLkyhI7o0pUiraACDkfuEmud8+UftnEYbZD86n2LbryXjO7doDMgYSGUGuKXAjz
	 t6cBGvBvaBGLzPEJy8o/qDG2LO6k56JVULVWky5Wduhgmz2JMQKfW+tOu4ZRpDg9H/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=gZVY5bxX;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB17606A688;
	Tue, 22 Dec 2026 16:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB17606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=gZVY5bxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=vbaIY4JmNh52OlxmQNelwfNwNxdVPIBmtuqCh5sb47g=; b=gZVY5bxXMvDs5Rx8AnkaeBp7go
	pLMNYz8oF9dremLkvXprqTg30nY+cczCGxjCBeZ/Yxs3f9NcSPec33d70PCNB2SwHoRpE/w95DPHP
	rma+ZhbVKVCSuaWUUNGBtdUrSWL8m3KhD17va42T846RHsC8oGlI4Yycg6sy/lDpPjII=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:55464 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg2jW-005SpA-NH; Tue, 22 Dec 2026 17:29:03 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 17:28:56 +0100
Subject: [PATCH RFC] media: nxp: imx8-isi: m2m: remove the start delay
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
Message-Id: <20261222-imx8-isi-m2m-start-delay-v1-1-3ef9785e9273@emfend.at>
X-B4-Tracking: v=1; b=H4sIAEelKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3czcCgtdoDLdXKNc3eKSxKIS3ZTUnMRKXXNzc9OklBSDtGSDVCW
 g9oKi1LTMCrDR0UpBbs5KsbW1AG2AMWJvAAAA
X-Change-ID: 20261222-imx8-isi-m2m-start-delay-7775bdd0fc0e
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: 
X-Spam-Bar: 
X-Spam-Report: 

When starting a mem2mem transfer, the driver sleeps for 300 us between
clearing and setting READ_MEM. The delay has been there since the
driver was added, without an explanation, and I couldn't find a
requirement for it in the reference manual.

As every frame is started this way, the delay limits the frame rate.
Without it, converting YUYV 1920x1080 to NV12 1920x1080 runs at about
214 instead of 196 frames per second (+9%).

As it seems to work without the delay, remove it.

This was only tested on i.MX8MP.

Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
This was only tested on i.MX8MP. Removing the delay seems to work, and
no issues happened in my tests, including the mem2mem test tool [1].
The tests were run on top of the series "media: nxp: imx8-isi: fix
various issues" [2], as the test tool otherwise reports the issues
fixed there. But it is unclear whether the delay is required, for
example on other SoCs or in cases the tests don't cover.

As the frame rate increase is significant, it would be worth checking
whether the delay is really needed. Can anyone confirm, or does anyone
have more input?

[1] https://github.com/emfend/isi-m2m-test
[2] https://lore.kernel.org/r/20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index 6aa760ce36053c63c4f48d337ba3d99ed1e1ce80..498c6e47838974ba3f19364d2aeeb38d924dea1e 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -86,8 +86,6 @@ void mxc_isi_channel_m2m_start(struct mxc_isi_pipe *pipe)
 	val &= ~CHNL_MEM_RD_CTRL_READ_MEM;
 	mxc_isi_write(pipe, CHNL_MEM_RD_CTRL, val);
 
-	fsleep(300);
-
 	val |= CHNL_MEM_RD_CTRL_READ_MEM;
 	mxc_isi_write(pipe, CHNL_MEM_RD_CTRL, val);
 }

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261222-imx8-isi-m2m-start-delay-7775bdd0fc0e

Best regards,
-- 
Matthias Fend <matthias.fend@emfend.at>

