Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626888;
	b=QaZL+MNrmLsn7sCjk8RcIFs+cNwdPlIJpmmIx7cgveim5khVrOB0VGdkLb69cNjvZGOX
	 k0J1vKu6Q9kgyPJN5jyDV8k9rU9qHxkLoizv9QaRDjt5OlCgFn1jui4x/G/brOMiiganM
	 3PcKhhTyEe/kmsZl6p7i1HkMQfT/vrLDj4qMUunu3oRSJtjrI6NXd3F5mI/pZ/TYcjmiX
	 9R684rVgpR+CaD1IrrRHk7oRILkZg10QmHJXS1uQQkhGqRUdvnBUdGt2iZ/ig7T0oqfY1
	 /8lGv/lDet1L4izTjcB5CbtngLsInEWYSUx7TewgNcqYXbBSxijjOEHaKDzNhy+4cnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
	b=BoQQejtxxOBtkX10ZWTp34cw5/TRxgg4qd7MDVXtBmkzER9VIA5z/TmoGk3hf0F4Vj0D
	 mTy1Lve38CQ/obHRs7nHChcsfEJI458+8Dc5x2Io5QZp2uWaQIPzOYBF2jdTi+xOMDl4A
	 zDS7sjrKOZP1iXNbDrD+bgpyZzF3xqaQ17QgCgzxr2Ql+Z2omZ5+KgDwe9O9hlgRGMRxO
	 xkjaFR9YH6MWFvnGWQBDPG35Jkmgg4NXoVXNsNff3dFW3yAhET4BEZUczPKkmA//qHbSG
	 uht31RYAjqIGYM4SrNA27ovNeDlYovNt3OoXgklhhtEDPTdhX1Ud5GNVPHfFELUUHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oe5NsSXu;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12D9606A324
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 07:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12D9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oe5NsSXu
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dff56e9033so649444b3a.0
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 23:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626887; x=1797231687; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
        b=Oe5NsSXug6XowtOtIQ1hcLu/Y0AIpoA83+mZ5G9u3BrapL7+TTDa+K09uWA45x8U15
         aR381NWfLokUYL/0HCutNbWSxeNyzV8nKZBmdlnA9KyySS7tTSvQZw68BWZFLWmZtFuN
         wKK2wmLjN2q+4bnLQLO0R8VVVEVs0GVJE+UT7Bslq8R94Dx71/sSEyfNN3HLvgr1JH7O
         rPu6oipZEwpNWLLpj7Ey0VAXfuoj4Ro5y6jjYlHDB1JGyXZUXAx9FO1CIUCG+7KJpKX/
         UXF3o6zjPqoqw65wd9kZ4ag7ow5eGmeAjGxvwjjkACFTpDb38Lb29UEdcwEWR8fw2LWQ
         FJwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626887; x=1797231687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
        b=h5vFX5/LkLfUn43qDy2HTrvhxw9AgEJiNgs4FSs1DATuqNKxUbvvai/DFBS/wgQqVA
         0ntOxP+PUxY1f/cmbk9LFdMLZoCQDeYzihvlXtRjeaCOvk9ZvsMgp64ali6+CBd1beW0
         DdicY/+pB1ZJeyoqY+vPZoWy8A3Ix43Y3pvlTUqzR082bunGPqIWV7C+HcjGHzuBbVQv
         QISglHZZr6z87Vt4kQl5okDVSOTnVG2tdi/Fim6x+5IfJS/0KPgEiXOBg2bvCDlAb4vY
         a91tNIAJQtWY0oaoz1oR5THO9g9LWfncpV3fc4ParLbDbQgE4ZxtNT+HUVV7Z8D+3FIJ
         n5jQ==
X-Forwarded-Encrypted: i=1; AL+hErGXnsMNHu0nP0/i8M9z+QuhWnu2Gtef4KAgBbgce4fdULnMATgtuSg9hqtkcKpw5PZVc+M=@lists.linux.dev
X-Gm-Message-State: APuU4Z8lIk2dKXw3rXDxNZFlyzPlATAyXh8GOb7tBKxEYm1oCXhhfXBM
	8ltqbIh5jq/cmKG5ermb3SB9ZAVFstOQ+9yFDxPlfIoMGT7uue3IpLKt
X-Gm-Gg: AZFdTZcElL/TE4peJEQmpoBi07OPwKSDicMHMoyepveu3Ke8KvYZoWLoYCX65vZgYBF
	DCB7bXUCmT1Ks/uwhDgg+r+QmP/TvJCccEGNVz3LdXlk6sW9eRrgZcdYWKTzkPtb1vF+jxZYGIr
	Nqgm45QZafXgfJ6a2vWD+4uWG8oGabH8ctC6UhpIZkvEkUZd6WPZLcdKi9MI6WQKpQpdHBNaKIU
	it0TiqY/lb59WbwqFmWK56qZlng3YQPu80OWJTggoGOPDu+NdK5F78C7ZFN0wxVk9ZmOfm9WJ3x
	2h8qedIi/I9jgxqe/aO+XEGZOiMBS9WwzdVJvTrR0rsmRScLvBFnkGQ6HMnXH2PO2cQM4Up8Bxc
	8zsLpOLa2shb8jIWTILkekagFwlBlRSc9NK7hXMaua3xje6MQlPb9qWQ+g9hFj+cZnwrdhhkHvZ
	5eJ769mDX0ETH57vyfuP22a6Bgs6nrgdSlJQpTW1YLfVJH6ta0YzoPzUyt6QasbEeLKphfKw4P7
	JkUKzxCrjdFeLHrI5QIrg5gytCJirINDSowsEBP9USsFKr45lX500hSpW0PO4hMgqaRqv0Z194K
	lRsL7HzaN5atfXploao2bkDkFNRBgN/fs703zphfICAc9kW+Ey0dAWY0neX3aaiuiSmO4t2a7C6
	+JTU2UGtHsm56YPlM9RsdrnLYVPvoiYwI+lRXHSQ42Eee8w0=
X-Received: by 2002:aa7:921f:0:b0:8e0:2018:145e with SMTP id d2e1a72fcca58-8e020181ee6mr3722931b3a.43.1796626887081;
        Sun, 06 Dec 2026 23:01:27 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:26 -0800 (PST)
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
Subject: [PATCH net 2/2] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Mon,  7 Dec 2026 15:01:10 +0800
Message-Id: <20261207070110.2593457-3-shunsheng1218@gmail.com>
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

In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
fec_ptp_enable_pps() checks fep->perout_enable.  Requesting PPS while
PEROUT is active returns -EBUSY, but still corrupts the active PEROUT
period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock after the perout_enable check.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on net (x86_64 and arm64).  No physical i.MX FEC
hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
fec_ptp.c and /dev/ptp0 ioctls (with PEROUT reload_period=100000000,
unpatched overwrites it to 1000000000 on -EBUSY; patched preserves it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 22a24c67c5607..0186c63199c75 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -140,6 +140,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -546,7 +548,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			return -EOPNOTSUPP;
 		}
 
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
 		ret = fec_ptp_enable_pps(fep, on);
 		mutex_unlock(&fep->ptp_clk_mutex);
 
-- 
2.34.1

