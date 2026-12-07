Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644170;
	b=aeB23ISoYyhwvqf9PhDnP2p1DTOwKmDCbXE43l/Qnp1UkO2Cqcnj9u3yZJXjFeaDMGed
	 Jw91Ua+e6z8+1xeAVeUPKu8qWoPxlUtnX7j8bLJGRLpNmHHiq8aIQJQhOZbPxauEbvKMP
	 stD76BbZPgfdAqA1LMrbvDphdvFeprzrrWuXpQr+LPjGPUUwJqzbp+MPNu4b+dB7ScUGP
	 MMSNtDDuzXilxkLEUvjVdNTBYS538BH9CdnVNO3qVDDREAWOwocOM598JcLAsNFVPF5Oz
	 t2Cc+O6LoWmT6M0DIQFi9rYjeBJH7g0o2DsicA33ZHwjkYYS2XSfk6V2Ibllm5EiytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
	b=I36e/aG1STDBSqGZFCg8J/riAVKUNYeEqKIQPpwid+dNdOaz5YuLEjX7aKqdH0urxylS
	 RhK9qOpb/ykr+Dfp4NTZkg0FDHFQ0TYMOTrZvET9zyf54/l3b1Aik/bRl0szTk4AeoQkU
	 YQVXMZXYd83AXx2tcaoCWDQKifqSipCim52Ar42TcfqhOVp/zQZzDQXwS9bnCQqhBhGtO
	 sLrzGcezabRcUUEBQh6PvQ++TEVuzx1LdrmJoL8pXrbCypnz2Rd3wpqNX5HQXC/lQ9/LS
	 qGNnswrKazIuqLbdTZHcNvIEjFzGOsWmwbwxjXxrPJmOSgoYpKerQKy3e9b2HXUXxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlAKw0U2;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42FB606A32F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 11:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlAKw0U2
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1792445a91.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 03:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644169; x=1797248969; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
        b=wlAKw0U2/dMTnKiCSxdHijQFd3dSIF8pnL0LzQLlUB1p8tbwx5i96aENv6LaxW+ymF
         s+U/9C84ywduprjZ/fF/cpRwBBmrLkIx5jWHVcUkCPl5Oa5iys+ekustMq+3S/ITJyTI
         QW1+rWtNHLooWvemADeNLcsL90m4mkylKUoVAjB5y8nB9UutwOM6wX+cFoEAgEEvV58c
         jo4X1L79N9u4fcUJGiR4GifaNEJEQHILsktcByJS8zt9v+QrH8k4WE14Ulgk8QMP0tkD
         0ntCeD4CSEdCi8Ujf7jeT3x5yzDJU7yFykPr/CwUwMdPvzKi1tXTyJNJ94Ov9hHKIpmV
         aKRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644169; x=1797248969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
        b=C4Qtio2OUVS9c+Pzjfpl9x968uyWyd2U+xJJCiWcSLvBCI84YywjzdlYJdcda0kqxX
         3iSy6iYRd+IM49MjoqijDVhd7SeO09eyW9M/9eUfWvRVaaYL+G2AW41bIUP64JwLsn/K
         4/FUePooPIIxkHMyD60ApOEdesHvU3vxBN6J4Xr+5yA1pV/hlOlIbldNVXxXjt9RLJDt
         BPmM9KcV+3e96qM9K855RsdrEH5shnjmX3cylZcpPWEMXbBpwN2O0XRX4sxfCYnT1/PB
         MacIwndQaP/QFh1p3w4ZbeyUPk6sPQ5RIDg6MNhjL6VW7L3cHLAOF/Lh3CXEfsTlvVRb
         R7xw==
X-Forwarded-Encrypted: i=1; AL+hErGRotJArznNbbjuSInTaF31JMx+NSQoQKwIeVBBxdFJpUkvgtq9eDM+O2FbRn8c41V++rk=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1jfJUoeVbc0vM2N0IFOSUGkNYbOdeg8UhJcEtnp7eSES8jY4s
	1EYcUSIDq5xBpchtQ5DMDNdXIY4xaMUEOi42ZhQ0xViDKU2bXrzFCP7F
X-Gm-Gg: AZFdTZdcx1KF1UUKoNbtAvBMWwe9Dysj5zGgpdFSR9P5xX1Z6ngMk7ULmA35mzByWiE
	Scu738gwznHQLfriNNuMcQzyCNEBY5ieyPn9RAERqHlYhbXueATaiN6cVKlAGqNVlKZ0TF+SDJv
	HRq3rRyh0pQRLsEvN287UZ9tgF07if3MlCa4+mA9YlludilX7K/90Cw3a/vI6dXApdi6OPHrRmq
	4vbL6zm1CUFUwG26QTpVAOVmtXmxVJu/e1MAjjD72Di6pGNypWjNhnc3cLVN7auS6I7lgWvnCQA
	kNM5xcs3oOIKDRPS41zBV08Tv9Pz6sFtZhXHR/3g3rDnZOeCy7v2Jf0e5il8wF1L7odss2RdWES
	SWOE++MIGy/3u+zYe7DPsnzs6GA5vY1PT5cPF8Kv8paVcSCVHtA3wjedbU5+mGnFi4kSlaLsA3i
	aNQF+C2fu1aOA+jK5kWdMHq2ikvSrGMIXRQGl7kT3t/7jlZC3fdkzivx0KozyFKT9+tgpnc411d
	9e3HTzsfD5oVZylsO+M+IguU/8ud05TJtX2gJZ2j/4uddMzPj/fghrwHXr2B94Ha1WM2/0DMF7o
	9KfwrYQUAemeV3RHgiI26tczRTm9Hxdb/dLqo8oDrJXC/5QND5wFK71OOJitLavKQbjt5YxslCg
	pcGpU76oxE8Zhf4XeteBkwMlq6Qpo+p5BFaz6+KdYn4cymqA=
X-Received: by 2002:a17:90b:5848:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b5e060748bmr8029087a91.33.1796644169005;
        Mon, 07 Dec 2026 03:49:29 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:28 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Mon,  7 Dec 2026 19:49:06 +0800
Message-Id: <20261207114906.2893788-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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
Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c and /dev/ptp0
ioctls (with PEROUT reload_period=100000000, unpatched overwrites it to
1000000000 on -EBUSY; patched preserves it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 5b5a22804b2e2..f855e957ba81e 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -145,6 +145,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -562,11 +564,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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

