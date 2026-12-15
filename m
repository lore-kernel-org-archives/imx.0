Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310854;
	b=4Nk7DB3PHOWed7BPKjCpdey5qRVZl6vRzHFd9V/rEq5OXhIr9QeNMNWyrXfT8nnYjvMf
	 ZfiX0zXnlFijC8v6E9u1dscBYLoizwhvQZTrk/hB3c6/DIzjwr3BMcaIWH0O33F/kPUpy
	 liyoyJ3r/hfCtpnHd6EqO1EHKdvTkdWreeOQF6gM8TDeTktK87zlQj5/KXBM7cdNCQJL+
	 HtjerlaUibMWxHaTNJFnidfZUp0AOsYxBcuTLzi53DJm4E3ue3ggnLwxMmWjQTyYk40s3
	 8noVls1pKH+CPw8gW4HXK40Z8GASTOfjok+oj6UBf8CarkS24QubtpXLxW6GO6wQO2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
	b=RqQDIg0PW3DuTqJ1ZDR8G0dSC0kB4vEaCxxOUy+TAqkSxUKSLmhGhZJ2BoGgvkr0OXMI
	 tmC/Cg74UA1lV6ya9clHIW8m314++ZuFJayItVbi6iwqTNbFtqD1/wehFFi1AXjrELjSW
	 8S33NEAhPuRPi5S+v9k+6/j6s7sevL6YCMFynR3TIwf7hO5UPZvkuKixX7wee6uaDmJ6y
	 PJIZLINVftXb6rhnEJqT5SjJchRDEC+y3nSCVTypHPft8zMJPowwA+dWRDcEZ2hX3MCTo
	 HQY83SDZR8OcWTeFewc6cFmzs9GDwvQjkdHePO5Kq/CDLGDRvfocl6sWHYypoWcpkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqQVpUjB;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28029606A321
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28029606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqQVpUjB
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so117770a12.1
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310853; x=1797915653; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
        b=vqQVpUjBUwtK800T/P3ByiM675w/29BCtUKbT1nz1cN95uCNbMyAMQlwC1rBdyGjB1
         iG9XCDdvkMvZlwoeIvk5cHKgxun28+yUtd9z9QQIHpkOOZ0Kg6bW2BH0xbm7sORNx0n6
         ooBmwxOTh57KmlOAi/sl66TjJKkUg2JJ2ch0wgdcwmDxCCiJPDTQPNl7zNMYeZSryGPQ
         XrZz3Cpb0xzWQ4YS1/mjFKRKBeAKrlwCGa7+lElmlUnTf4c2Azfz5lIs6xJ3RMWm7RmJ
         biqq327Efmd5wcNjlSOm0YQ39l0BcKs/+mugsB/UcBDEMF6eLaXmTZ7z4Y14TBpBndzI
         2jqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310853; x=1797915653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
        b=uONCFlNlik4Rh5mEVXPzgHKMb86oFtdCfk3P1SiXJmI0tWKaCPTJDEdrPCcmhjcZ9C
         s7qCX4lLFxLbt8DddkaIvI/ds8Yk/pPmqvSaJnY8OeAnE4iN5GVcX/tBcAb+AZBrq8r1
         OhCb5lIGW+HNoD1rpZD8yy33/9mA1nZ0jDM2kl+MNlMf4Xi4YX+6EMeWV1C+Minx/b0L
         wqmWKUtip4liptFSUS9r8X+rQzcPZCCJbu8qdOrrkXefvx/GjChctCmNKZ8zcoIsbPT3
         8mHB+tuSdF9deBKkP+6mK+X9wcPcDIc9IFrfcRpZSjJdohHmDa38rSGh/F7maXDxGa6k
         tXaw==
X-Gm-Message-State: AB4q+uFM3Eh2CIkDiSJkZbPB1KD/S+4p99OgxSS4PhS+kAb03eXxmk/f
	/XyNu7D0liRD0AHwUxDSFM4YaBTKhiXNtwcSecGA0S9NwI4HxY5WkB3R
X-Gm-Gg: AZFdTZc3VRT6Lwp5/rdxv761uGsSUWDuZHrqrt3QvnluRnHpblghE8QCpf1ViruKV5z
	TXJ1tliGTWZ0BCkF0z7OzOtl/fwK+PO+bxpqOD08SipK+Q0n/1cGDtNH3M1sNOJAH04FnO7JOhU
	tKzpKJpiRWFQAujw4tyuBviaYW3tOv0nPAdvn9UbNmmifHWT2YT+OSH+5TG2uNXf4U8VaXZh3xs
	WUEmTm8Irzk/eABX/c0c8yYrzwCy0jjF8bHSt8/heeyKt22wvC4UUS2qjcscyrx+dfYxjS3PTO/
	RTfigJCkIP6FlB5DQ4XXFKEhusLT1ca0SOzL4LbaT/ouFByY27uWAdqpf+7WyKFhpu98TQ/iaGa
	TA0T5HmsYEHfojWEqxWszqCnHKs5RdWzuiAeqkvf6/Uz+OqSTM5xH+e+pu9if6QJ2HcwZ01VZjJ
	aouvPYzrBBJuYXcUrL4O0RqXN4agkggDNl4wzTays4DbHLR03LpHudlrX/Z+/Y9amUbryE02iJz
	LwBs454RZ9N9uY+NiAdGUkefsQPyzgeSw6Ef/kkUvwCGuhjZTmEKJzdvcs1F08SZc7V6xc/XhYq
	Y4v+3TknZJk94LbcPLz1eTb0xuVnMB06PgWAiXJFnqfsLDNNrTLgcBE49GDoImHbKw30yG8k1sX
	NAKxEMrmjPYGg3LkG4IVosn5JjYMOAgrsCNbANZ3ulqQTe7DQl3Vntgv/jziw91UGyx4=
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr6332987a91.32.1797310853338;
        Mon, 14 Dec 2026 21:00:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:52 -0800 (PST)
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
Subject: [PATCH net v4 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Tue, 15 Dec 2026 13:00:30 +0800
Message-Id: <20261215050030.1809001-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215050030.1809001-1-shunsheng1218@gmail.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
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

Found by source inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v4:
- No code changes from v3; update stable metadata.

Testing: x86_64 and arm64 W=1 build-tested; verified in QEMU x86_64
(KASAN + PROVE_LOCKING) with a simulated MMIO harness that requesting
PPS while PEROUT is active returns -EBUSY without overwriting
fep->reload_period; not tested on i.MX hardware.  Assisted by AI;
reviewed by the author.
 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index cadc4dc087939..1ac719340a9f0 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -159,6 +159,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -560,11 +562,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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

