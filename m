Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904605;
	b=D50Eed0/T2Ew2Rkv6izYMmMO9S8nWvMyMz1GbWWbRVFhmpj8zWMgyYR6MOdlvVPjX0td
	 fNbjdlJF/QSFS5ygsliO3Nk1bJaJrWqUK949KtMyuMWsKW8DMvo68liVNQXlerYoOAOFx
	 4sTBPnj9/sTCu5/v13dHII7veN/v2Mg3dCg5yjrVG4ZGJeE53mBseuS0NQ8BRCWMc+y0K
	 vgnqRtMg8dY51EaFyz5mTAqWLaPiObZiF3v0wQG5HNgzg4mB+8muTar7Eppif9Jig58fB
	 9QYAyL4Yx8o9emYM8lYtUoV9lj9bILl2hjLAIAYl9BA/ue7jLs9dyhZ3gaboF1pWxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
	b=dOHECN7H/XjD6w/Q/r4pgrzrN5A3WyFRRRa3oRvP13qksf/kg4jP9TQyV/5MG85eDbxA
	 QPZg+wgXzng7KNIsupSYSukeyUcBLqoqqNEQZte7jFQw+X8664r7Jj0P7Mgvf95n28C/i
	 d5z77G47X0sR+snFS6dbg4mNTGYalb/g4IwUk0ibf0Il4+aEjmaF5KZnGEUDpEeFhX+AD
	 WwwBCAo7hMElPUPTpOUlLyxjVi+3JPUWjolH+66bL7GUNZzPr0PbkDXb3FGmYzgbXDHMK
	 nC9tRDIrAd5SN+nUYU5Zme+KERjYPkY29U78biG4HANcyKJaJsYFpjvvaj0UXgFtFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0DbnH+y;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CE2606A33F
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 01:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CE2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0DbnH+y
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso609226eec.1
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 17:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904604; x=1798509404; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
        b=F0DbnH+yxftw3GSC/a1vzEUrbYwxnzmP9uu8uZqjeDl0WGyn2vR/ckw66r24ikNHfc
         cQttWuhfa3ByvEtxCGL6OW8prvsiPlACxNKh/JpHzOXHW2Lnrpf5xN4ufI4ih42Gl8LL
         3eahEUS9q1G/RTOZguw2nhiY5NUgl54IrXTGPLrz4xiTINzqUWf6O90iDGjvQEkgNMLQ
         iKAini3CrEdnK05er0ds2D8VDaxoARVqESewQzjwRqZFbxSoaqysOth3NiYf5Ur/1Yv/
         cklQSmzFLIG4laTH3E/8fjXNmBRfFN+zxrRMv3/05Xc7oL/DFf2dRlKAh3EzRCbT/4+L
         TBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904604; x=1798509404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
        b=h4cTV1Ioa8CzcyaKxWFieG9G2B6S9FMnxRx71VvK+CibeGFe7kNZlqCWPogBkP1Gw6
         Uu5hOMiedXwE8VxBfW1Bz+6dYEfUDD+kj1qMss3kwpBx8TOUoT++6U2d4Rt3HTk9L5d6
         ij2cmZWUH/rh5roMTmqdTErMyyWap1s7o9s7Hv3f5E8ajB7BG59K+iZru5aWoJW7VS+B
         SAVO9yaBvmFsUN8XGAMZN6iV7yx+DPsEqVd/GsgRuYFjbCI4ZWYr/VbU9ELyCyXxdZt5
         NDocQzj9avjtT4jtinHZC0SgLixYo2/sOgZ86iG1ia3gCEMxtqfzMKUK82hZhhUdmZzX
         Ogtw==
X-Gm-Message-State: AB4q+uE0McQaDvxq+yGAHv4I3BBIUfmbwBOgHHBLLIIaQh73j1AEyOU3
	ANmjfus15pVFkC3hbGfv49fSJs5R86qObjEQQn7cGQPQzd3mJ7NYXHYA
X-Gm-Gg: AZFdTZfuX07MUComEXOy713//ABCPO0cGbEjp5Vzwzgsxj/EW3BQ4mO+uceUaYu1Eb8
	saWDegZF8KnGZhtWlZ8EZ9qBPSSVt/D2dKLqViO7AFMpjBJjL03gyi9GfnQFs1GpGO8bgTx4RPl
	0hlh2Fref+oDGf2J08dD2gHzb3h9ZNuNk+W3Qi/fatl+reEO4xmLs3k7if7gkshSNjBMZg+9LSl
	qjqZgWlOVs4QJEnwK9V+fTlMrT3YALCzEc570cFbzP9vD4g57k4TxhKNU6at7FKLGYryN0AZY7K
	cdJ30ps1Dqx1xFZKMcyyjrjI/MXCH6jHra+t3UYKsv7SYd4ht3pJuPrzhi7WkDFfqDEkg38o4wl
	mHwkBdYCljrf9csul0WqZMVBxEAn5BI0db75kQLa80NmfrcsI+onZTswkEe8ejzP5vgjS37lJur
	KYLv5hoqfFpV6MFFZeYboyyLcdU8H2OkZrUNSxrCiWpgT7MVmsjUmNKrE2jYXl3uP78hFEPtUl0
	VWeyQ/cp7lqQ1qBZSgYW9dGnExshaB5t0x7bPpGbdZcN+Sfi7Y1ijx4KC2xU484I2H+Twgw2bUg
	VBrf6IwMjqdVNWBvWOXCL1XkTuI6cBG5aAjg5gUQuQmlrPVYqvNScc6Xflozqzf4svN627u4JFn
	Rw+OrS+3C06eBEP+kfto5hFKeAtgJGJkSnNXrBfYtbREWtBZpC1FIkbLS2MIMw6nAkpsc
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr629292eec.2.1797904603702;
        Mon, 21 Dec 2026 17:56:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:43 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Tue, 22 Dec 2026 09:56:24 +0800
Message-Id: <20261222015624.1526804-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222015624.1526804-1-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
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
Reviewed-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 268715f764..bafe244517 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -177,6 +177,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -579,11 +581,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
2.43.0

