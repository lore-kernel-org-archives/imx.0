Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749104;
	b=WZzXGNvRrR+9FX8N2yodHIebQR26QqUx4LMi+kZB4/1e0OWx6I/PYv2+C9icFlBblbQd
	 W88odn24w75DElbSC3sFtl9clWyubB5TsXeQwnXxyVXgEcRhVQV4X2knxnQAShisWg+WL
	 vY39LNZES1KSjBP9mEjoKy0GNXxmrIZRpymBYrd4TXM0PvYfLpxLaN7dFfgRBuL41dbwB
	 danRLJTRRQXvPbPV9ismBGXzr/M9xUnzxkCoR9MGFwgaViNl/xLPYVa8hZPu8wd8buhcU
	 3ZUNDGAv7MxZIinpJTESw/fJpbkngXvNw3C16J4qzZF2And897h8WA+QdNKc7YLt19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sedm3WTVeAi967UewygHGJ2/NJoZETxPw/fqQjYNX5U=;
	b=4E5SFNN2B5MmKINvaokrfvE4Ljno8Tamv0Vlbd1iyvp5MDKrehc+2vjyU1nimbOoTGqM
	 XADK6AOcw1tbqxptQKeH0yZGhpVcTTr04sJhq6ccGEcjsnLSv6elD9MVnp8QkYUEd2ZBy
	 suiWkQKkOWyLCvrkx+oGfT/aQk2AdrC8CjuFnbgtmi3JE0zLjM0eybFee2dWIvD7NdZbG
	 iZnvdEmIEDEPKv6LqLvV0qUF/xDygxKtQFs6ja0++T8oMg8TdAfjQD9Dm0A4yQVnPavYC
	 eE1q0e+rJmUxNeCljqN6yzvSpgVb8SfH7PQOLapYMWDRDNE6O0p6etSUjikZ0N2CImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oN2dWBnv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2813606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2813606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oN2dWBnv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749100;
	bh=Y4jIyZ5fWrhNDj0PhwardFIz+wPRRXk2KGbqlQwkSok=;
	h=From:To:Cc:Subject:Date:From;
	b=oN2dWBnv8KI9qKQIMFAT1qiJFMvjn7BPhaffRbFLHaPEKT7PzVXw8t8AGAnlNoULp
	 S3dLLFKNHWLwLyS+5uPKWaMbV912n+NN+WJELIDLxTPDkDUsap9wS6DOD53zAxCAKH
	 3ibHoaBWm6pwBYh9R10wXH8GU+Nnl4y1H1yoNdQtIMU3BV77XTVU/0JCmrbDTbDAZZ
	 Wqz1G0S3179GPpkYz5QAQZb6Lu1VBTquj1We35mTAt7we0N+v6bs2yCaS8bgBEDPU5
	 ePafJunGyhZfLnUYqKiwlC9m2Zkg1Sj/TuwVmWaesIFhwKktGsM0BSYf/YmetmA4Yr
	 tsltKhX9kV3PA==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7015117E0BDC;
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
Subject: [PATCH v1 0/4] verisilicon: G1 rework coding style
Date: Tue,  8 Dec 2026 17:58:06 +0100
Message-ID: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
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
The series changes how hardware bitfields are described to unify
the coding style across the Verisilicon driver.
It also introduces a new way of programming the hardware: all values
are first written to memory and then copied to the hardware in a
single operation.
This new approach will be used in the next generation of hardware
to improve performance.

This series depends on:
- Simplify mv and rfc buffer allocation
  https://patchwork.linuxtv.org/project/linux-media/list/?series=35887

Regards,
Benjamin

Benjamin Gaignard (4):
  media: verisilicon: g1: rework VP8 codec
  media: verisilicon: g1: rework h264 codec
  media: verisilicon: g1: rework mpeg2 codec
  media: verisilicon: g1: rework post-processor

 drivers/media/platform/verisilicon/hantro.h   |  38 +
 .../media/platform/verisilicon/hantro_drv.c   |   6 +
 .../media/platform/verisilicon/hantro_g1.c    |  76 ++
 .../platform/verisilicon/hantro_g1_h264_dec.c | 294 ++++---
 .../verisilicon/hantro_g1_mpeg2_dec.c         | 204 ++---
 .../platform/verisilicon/hantro_g1_regs.h     | 777 ++++++++++--------
 .../platform/verisilicon/hantro_g1_vp8_dec.c  | 406 ++++-----
 .../platform/verisilicon/hantro_postproc.c    |  96 ---
 .../media/platform/verisilicon/imx8m_vpu_hw.c |   1 +
 9 files changed, 962 insertions(+), 936 deletions(-)

-- 
2.53.0

