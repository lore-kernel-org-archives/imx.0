Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626884;
	b=zHDMri2j2p5PS5zrhMJ1QBXya49whMJ4XNubntLvY2k18Cv4oGPSV1loTKNMCXV/UkkW
	 Xp0A2CKGXV8FcgaCWblK0cOf7qDpZ0Zbro7ryqhfctoUKeLAXZrk11iTv7Y3vauY38y33
	 CKHOyVRZoKlVehFKioeZFA/6gyhnQQ1AAroRoyAGM558YhDGD0LLKl2ZNJK1B2sxfIGd7
	 gd8ru0TtG+V2OnRsvKIxfS1qoem3EmJPsrxRG2B54c1qkzjw1ur5o8BOk/E7V0EuzbBue
	 SXnekIZPzJtBSMyhlY28uZofiJqPv8yWNhLu4kxmzkWqAJWR9Oo3oAqOk30v0F4XImA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
	b=M7Eqq8eVRLQZFCRUPanjllXHis9AwwkzvoxN8zyOramvygGFM57cv8wKEtmsxKGMq0VU
	 f5Gt7WpXaY/0rzwUnw+xyqW+TE+T+kjmCVyI4f+j5LdRRy3B0z2/+QLKh9PMYSnI87Dpg
	 bEBCKrB6THtkgTCARWoPXBlsQjQjdy3+N1S6MtRL9modhZDgV82jt2u+rliy1oXh7G5nB
	 AqtB+23BhMWR1iM2FXhWRdskwVoqxucy92NQQsDYsdHonAaxCkZ5DAUdqxWyIPG+jAROB
	 6kti5vrn0FPH9q+/TW+YEJuLkRdJ44dDmhEuAk8RvvMhAWE5c6Jb1m47IgzG3wE3EVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYsBobwR;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBB2606A334
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 07:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBB2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYsBobwR
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so558214b3a.3
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 23:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626883; x=1797231683; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
        b=wYsBobwR70ThzDN42iWojTvq696H5IIyJNCOe2hpUeMyIgtn9INFvqQx8rdmRZifxe
         uAUjGav/iJWJf8Zdldguj2qbA5h1xtzcfvb7tuOFD2ppHPCzfkWfErSl4EfE6f2C8xr2
         W9E23bHLDfnkIs4C85TClkEfhQFiMaKXj7Hq4Qy28z9znZpZG3N+mJdx9e0Ov8lo5b2b
         emaEjxcQ6kOlWWHMq6P6YWx3hG4uKqNWTo465FUPxq0oKY08F5H/ypzg9zAyEB5dK6tz
         P1DZYD7Q8ZcHPtVYpG3eqoBRPMur7nNQHFYXgvLzqwTCZK60O0jHY3tyVId/5A/Js6Pe
         vhmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626883; x=1797231683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
        b=e3Di+6FtvYixo7RRIa16mh/nxd2z/iRbdESekES7uvOkjDFaoC9p65lfnwdV8c5pCE
         yUbMWCTq7g5vOark8pmSay5/W+0adGRSi0L9gdyOxn5YGb26CKP4/jYTmjLs68YAWWmx
         +unLkk2namyw4aJNmWPkiuhNyaNKzPBpiYBlC5c0dAsb4PGbu5egTP6OA8oM16sTQ2si
         aYYBXZERIARx1cDYe0OYXSTsRyyWcnRQKUDJ+B2PSd/6VQMipqzZllkZZAiZksuYz1YV
         Ag/ORVUIOQ5qR8HzWZKIX7WrLTb5+sNpvwvLrehGXAKR/D2WrG9qvdImdSuh6tmjMiU4
         OEWg==
X-Forwarded-Encrypted: i=1; AL+hErEiAq6B3VV6gJG+rCp+eXQw/zXe7/TJ2KrNDzuvBHnYhQEYeCfeqbVxj4OHyQ2ixiBpDmk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+nMHL/aXQ3r0VW3kAuxyWsoPx1GKwS+18SFDOZ1GKeizPEkZDp
	DK7/CXVmhsZ20Ek5nM5SDDwU/EPqDLZVffJ8jK89SQk8X+qLANAJmzuY7GdEqqJXzLkIVQ==
X-Gm-Gg: AZFdTZfXYywViPFJwEiEK9i3TXpsB0dcKIvvn4N1lfqlc/7bDDyjgHIR8M39gaXEcJs
	pYbfAPQeDX0qA3FNHWLLpMh/3kzX+l4xGg0ayQRH+lroRPwbkJu9F2uQT8kF5lFP+Di+f1E5nk5
	218UDiiV1lzc59ZmS2N0mqQR/buwt9kKacQAzTf+Surq++XsK1HX5KPGY6CMYeKq7p8ESBFXdI4
	RDTNSF0vRuhi9/GQALYwFGQNVdOZ2PVwPI+IYppVWzOkKNMjCA0akn+pN1lc5EC5YRYQz4DLrg2
	M7OyHvm7ZFWysxUXYx+f0/RE96iN+g4zD+nlYyFbo7YkctXy8HOaT4J6UC15HNNYvP6e1d6Ud+B
	O8vMyeOuMEOA33xKtBSVE6XOkljtAZ9dAIjrm1vvSpCeXylfTtiI7XoHur4gBZ9O1viwoGgh1nS
	tSh1dxvW+iP280Q2Lm/gGUOPuxhfZwaam3Kd6erkLfWUc8MCs1lkPVP92HvW01R6UMndnh18ADH
	q6m03JhQsiXF61SZH16vt3yEr2+VKlG9dznVrRnrn8UhDhsSlJC6lIg51nv05nceVLgcINTgR8t
	Q9JT/VacboGqdekccDvYSBJmy4i5pN9mfo4GnnQ10MnWILtQVGc4QFww1ZkN8Ay+hfF/3MJyMHD
	az5+vBerKRt6L3kkKAjS9UwohZKeD47mKhauoTYreE+TUHiXw
X-Received: by 2002:a05:6a00:3a1f:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8de2e5cdf94mr8911076b3a.52.1796626882541;
        Sun, 06 Dec 2026 23:01:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:22 -0800 (PST)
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
Subject: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
Date: Mon,  7 Dec 2026 15:01:09 +0800
Message-Id: <20261207070110.2593457-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207070110.2593457-1-shunsheng1218@gmail.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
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

When the interface is down, fec_enet_clk_enable() clears fep->ptp_clk_on
and gates the PTP clock before runtime PM gates the IPG and AHB clocks.
Accessing ENET/PTP registers while these clocks are off can hang i.MX6SX
and i.MX8MQ systems, as noted in commit 91c0d987a978 ("net: fec: ptp:
avoid register access when ipg clock is disabled") and commit 6a4d7234ae9a
("net: fec: ptp: avoid register access when ipg clock is disabled").

fec_ptp_adjfine() and the PTP_CLK_REQ_PPS branch of fec_ptp_enable()
still touch PTP registers without taking fep->ptp_clk_mutex or checking
fep->ptp_clk_on (and fec_ptp_enable_pps() polls FEC_TCSR with interrupts
disabled).

Guard both callbacks with fep->ptp_clk_mutex and fep->ptp_clk_on,
matching fec_ptp_gettime(), fec_ptp_settime(), and PTP_CLK_REQ_PEROUT.

Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware clock")
Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on net (x86_64 and arm64).  No physical i.MX FEC
hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
fec_ptp.c with mock MMIO and /dev/ptp0 ioctls (unpatched writes
FEC_TCSR/FEC_ATIME_* while ptp_clk_on is false; patched returns
-EOPNOTSUPP/-EINVAL with zero MMIO writes, including stop/reopen and
concurrent clock toggling).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..22a24c67c5607 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -395,6 +395,12 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 	else
 		corr_ns = fep->ptp_inc + corr_inc;
 
+	mutex_lock(&fep->ptp_clk_mutex);
+	if (!fep->ptp_clk_on) {
+		mutex_unlock(&fep->ptp_clk_mutex);
+		return -EINVAL;
+	}
+
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
@@ -406,6 +412,7 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 	timecounter_read(&fep->tc);
 
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+	mutex_unlock(&fep->ptp_clk_mutex);
 
 	return 0;
 }
@@ -533,9 +540,15 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+		mutex_lock(&fep->ptp_clk_mutex);
+		if (!fep->ptp_clk_on) {
+			mutex_unlock(&fep->ptp_clk_mutex);
+			return -EOPNOTSUPP;
+		}
 
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
 		ret = fec_ptp_enable_pps(fep, on);
+		mutex_unlock(&fep->ptp_clk_mutex);
 
 		return ret;
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
-- 
2.34.1

