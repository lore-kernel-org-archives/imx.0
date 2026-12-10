Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882999;
	b=m56eG3gYgb1APlYl7wAI/v7OkN9iEajHznhdgkjcsX9UNJiuZZYcuBQjtpzQRGHQvv95
	 vOVX/YQ+UtRpdXGdvdUAQPrAfs81tZ5GbWSWE0AOd7GT5nK8TD3dSIRe91pHzn2I2sIRK
	 2u6tXWGJ4iT96WtU3i2l2bXdYpUBkiW1phjoen1hAMkVHHBFgCAcHAg6dkYtdGZidlYSh
	 tK0P6i9a0RCeACUVEbZkGk+9g9GeE+LeWJAnlfID3RKQTNL9KSO6Ee4GxHYUXaVnUM0KB
	 QQFG44/qv+u1/n1sk/izXOU9wwfQyrSO0OuYXCjXPtewJlvrOcpipeENsGC79/UmvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
	b=D8kpycV6tgPEWTgfhi2jUzFy3C3cHFy+JUu/W85PUAAT5lmphVDXQGnkwKBJhp3Lb5Ud
	 6WsvW6STUjlQMg0moLpJ9Kew3RFslgyECJbSYVhI7JoncdkpsBoQL78ddTRoAdQAc/s4a
	 veAscRCHXlicpA7FdbGaZnnMeumQWqZ/zMNO4dXGVFeRUPEP1MyCwwkbqMkhNZVYZzvZR
	 eZ9PYxiHsTT9/3uflY7OuHOYBaXVaJZMt+tNJpR8LUMZOxv2lFIE019JSf9oUvBZOJuDZ
	 u2F2s8VCYkiEvGQHKh4t9kdS2UQJnPqwUjgVZh/ylVcf9FvD7uOHvjFM0lfLC8JwOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGE1sZvk;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE67C606A33C
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 06:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE67C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGE1sZvk
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so109158b3a.2
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 22:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882998; x=1797487798; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
        b=MGE1sZvkeIM90XBUlAsaEkDO/oGlH7IUx3RYFRKE4uhkP4ahvobxpppyU+AsIqH1pm
         jRxAbwOlSh58B9Jm4nZM6A8yhTccSJURlkIq2XanePPNHK0QYEclt3PWdWZ2Jmv0mO59
         rjm9OUt0LpIG2oY8K8M5pnU4W0zm/bz0zfIFIOaeuVWBnNqSKULcuuyHUygnV4njuNso
         zUrSVqA8q2TPFStzKEjCMtEGjcOefHP9vxeWFm5Sdm+Q6f5h9baCgBq75wwdiZ1HJ5II
         JDhIL/3sfqkernsHVpFjkhUUxCDXWuRB2ykIZswFe8Z2B70BFNh9IThLYSf2W83xyxOT
         3H7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882998; x=1797487798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
        b=qhQnFJAYCBVeKYAlWzN2wt9aL/9frVxbqxf0/sT8E89Hrr+sterxKCpBBLr/A75RNl
         giz0DEYa9vOVXPj0ecPY0I1+EILF5YsJaMhk3Gj38tEHGsPLURbu8Vm5+bsWqyKwIrAz
         D4l5wXVxf9bm/JcgSVB7EyKH6IOh4cAJmE33k8wq1/3u4yNNP1cXeCHF6Px0Z7kg7mQl
         Td7qOCGEKggIwdtdlWJEuiTiCLAMWyfH4K4RyHvrxQGnVdoBXpf0UyNyQqy7NTDJdma4
         rtI44EOT5cPCDpwWEFKwOHhm4joz3LzLvfbwkWgjorRCASN29jYA+0vmAdrd5W+QXXs8
         //yQ==
X-Gm-Message-State: AB4q+uEE597/H/9cz1oA0aPmNT2ZnWsszBfJPJJ0ha2wclWpVX5gsQDX
	PDOd2H9e54D+DvKhVJ4Z7RhXhsD4Ks/zVSefFaaDpaKC8I6JjAvUcRXJ
X-Gm-Gg: AZFdTZfeU+963aaOJ/5zYVJsu05AH0reTKfN9SJgcJ1QKAHsTZMYw4lUTpTS9GUigOa
	pCPAdaNsqllHiNMP3h1v3Ebv7VDZMf9HnhtQzmqJ4lX8ATC9Qqcp6W9aqx4kquiq3os2dbYp4UY
	a/dMthlPEeFzQp/v1RxWgbJCk06HjAib0HkBN30Ao4Bgs3PGVcMyQhxT0Qhaz9sAT+JmRLRGnK3
	iounWCssKPtkFbsZ5AyX9XLl7MhnQjnaYvfM5aY8UA1ykQlSSN0gZxQ2IaRnXO5VutOBUp0u1YF
	iHuGVzy+deLheN7N3HMxvw3zAJTF+bpb2O3qnxe3ERNEVh0Cy/v0xvd0rDAD0P021MDir5/yC6E
	I1XIzsSAiDCotD5RIfMUvBFEH08zh37r6nWk9k58jmtGtdJskm3zMAxRKdO3Ucn8WpppTt7WxgZ
	05aqEFRGpgP0EdrGO33v/8AGRaFPbJP/OVXxNzIeVsuUuBvLEtOn5AlZ14qJKITwo0V3k+lN+iK
	bKbtiW1SMKO85y40RKvXSiMxk1VCpTiai7v7f9RaD6Xy2pIrniUpI+KksW6x3ChnRWpvbzkSTJM
	Et/zjUisovUKKNTyfi0W6l2SNfUx4Df4Bp4X7nQTpQ2u4Yf5F6Isek3ogP5lNvgWEB23Y0ADedn
	uBw/LZzfHM0f9ztbdlTLeadYnce0CwMqGOOLBXcfcoBaS/Bw=
X-Received: by 2002:a05:6a00:4c14:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8e4ff9d0196mr5323990b3a.44.1796882998076;
        Wed, 09 Dec 2026 22:09:58 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:57 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Thu, 10 Dec 2026 14:09:36 +0800
Message-Id: <20261210060936.3482778-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210060936.3482778-1-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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

In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
fec_ptp_enable_pps() checks fep->ptp_clk_on and fep->perout_enable.
Requesting PPS while PEROUT is active returns -EBUSY, but still corrupts
the active PEROUT period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock inside the enable branch after those checks.

Found by source-code inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Unchanged from v2.

Compile-tested with W=1 on x86_64 and arm64 (0 warnings).  Verified in
x86_64 QEMU (S3: base corrupts reload_period 100000000 -> 1000000000;
patched returns -EBUSY and preserves 100000000).  Assisted by AI
(Claude/Gemini); reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 9170df7b4cb83..262b2333443ef 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -152,6 +152,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -553,11 +555,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
-
-		ret = fec_ptp_enable_pps(fep, on);
-
-		return ret;
+		return fec_ptp_enable_pps(fep, on);
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
 		u32 reload_period;
 
-- 
2.34.1

