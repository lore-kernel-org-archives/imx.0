Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300437;
	b=lUxVuM1OIEqn9ox/Dyih9zgBQfg2+bDnTF2Y/iMwdIEdwY9hHBqzbaZfMaDbgf3KZ1pp
	 VqEw77zw7j+e50Lr8La4GXRE2c4CDUlYJMQk3A59p2w67S1wgbWKForQD1nuA7NfSunSV
	 QWnMvmq/lqIxXS01qtaZjNWt8sN5TTipv+S5k2KDv/DowP7oKGi0qgh4GmrdMIi+VaMKQ
	 AwVfmNotSWIVQUpBj5hdosj71yDY4vTQRYgAOeRrNn40RDMblcKn3FXGTSUXetIAnAwnt
	 EQz6prSA5Au3lRK032XhaxAY2uwX4lPwDbCKBU1iaXcfBAsDKrQDrMC29bjeBBaY8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
	b=fZzjsZeBaA5TH57TsAGdGzbDeSqL7VWcaKheY8SnG9O+iyDB7qb1dI4US07aOp4fy7yx
	 kB4VVq0zn8quDBNTcIVjXpbzT5YupJPqh0AHK6G47ouuh1dutchLYiekr5r4oqu71Emcj
	 1N3Muob0lhlY+W9tPk43th6onzGIJI6sNUtgAGIDYCLsd+zjT7W95TK0D+zTWCAUMqJFF
	 T0b82ajwTBl5g7WEg5xAJT1bjxer5NjpTr9P6TjsTJKFLw90TfSAC7mAQYEgB5VMI/Ff4
	 jaKmWUu4OI1r7m9RHKccMRlc19IRq9y1lntt4KHw3pMA79KQRl6Pmnq3MXl6BkaMf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlf5gYRO;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F698606A329
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 02:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F698606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlf5gYRO
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a869962so1329655ad.3
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 18:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300436; x=1797905236; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
        b=zlf5gYROdxqsKMxVXo8ZNDRGs1SR/o3tAepmm4TKCQDa2AisaJuz9EH8TL6mADTXWS
         z33sFns3Lnx/qc/lLJMccq/bf2rAKXA0oFWHj6l3q8gZK9ck94q/vXoblezC9Rizhkp5
         4tM9V0Hkm4SH1bZ/JjXRBtAQkOP/vEnzzRNjvDss/UtRRvsIm5N8hPGtriwIZppp7UeW
         RxyX/8V4YGv/CW2TnwfsGZynk+xS5N2zuUC4X5bY5rCql7DoVz26dk6mhguwPejEaxjU
         bydeobaBKI92BEzfX5CBFMbfvqXDTe391JDcNLMsSn5SmK2XrVD+bmFuPRd8zKXJYCwn
         w8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300436; x=1797905236;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
        b=1MvQLYTVnA20YZbp1/YUrHWg3K2WOFBdCT7w/i/83jmphZR08IV/ax3BfB7AD4wpCm
         VQCbyZs4lFr7gpmUFgLPvLEQYE3g97fifOsflxViLRKpwJLuv+qOThVJ5QLsdp3gtXlF
         788j+3UQ/2o+aN2vHo+lC4dwfK6CUCsPg1T2C/ueGuD5SJ3J1JCz0DOKNd9xoJUjmHw6
         E15crrkr8GSxZLPAp615pQqtH/5Hvh62Yq1i8q7d7EfL/mw/PDVoUhS54ElWHBoLa+0b
         dCLcMaKmI8zub5BqxIoikpLxQ9RTTk6YFraAzaIJOHsilfC27clcEetSiLnqkS9rpvR+
         baMw==
X-Forwarded-Encrypted: i=1; AL+hErFBAZI+4whS8EM35Q8pKmtut52nBR72wclZ8MUzeeXcKIDKffUIF6SM+NLL5+U/NFgO2TE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDNb+6cB+O0P++xz1sf220R4UCmIWrrPyxNKPX2Y7mHJTpUw2c
	XI1LDzwwNrJWotmSTAVZSlrxKmVIHcYttV6HHL217dqQojB/tZc0fV64
X-Gm-Gg: AZFdTZcPncoD5PZ9DvSILFNism/SqF4UM9kI15GSWC2PM1YFErmfhmPsrHJq7KlR+sC
	yMnZmsouChLB1ZPfcJS0BHxhiFeR+gYkaV+RgmYGX5WdfGd9bi0bH8voWvWlwutQf/gd3NzWhcX
	3u8whTnBHr6gdaBzvoMfOZ2a/HrqzoL0KHLKpeDgL7IxfV0+VRGL3zkeP/LlQgxzYrQ4DybpozC
	Ng1aq7CSiAb507X/xDmAvQN6TUW4UbNptqwOVTP2aRmNPgvzvMs3hQI6Ozwx1tMO3JepA40egvv
	FTMFuQciNURYtER4pv6wfBbZydCC8fbvL0LkInvDXsv5g0IyqvJ5TP7CJU7R2kTBJ/DRUN8ynAp
	makdW1J7mdjZ93XZ3p7j4le0zLQUtfk/iGufxDHidgIBlVSnDYo+JwEidyQg3DBTleyVQeeAVdZ
	iICpNs5Suv05yFB4MazPZSLxTyD/u9lHvHxm3LYMJVL8wUtMJ+keGQiukKL3Uao4Q25UOcxcCen
	EUN+YKXX4a2Tk79/gl6Kr3mWcLpZb1jREDt+7WlhoiUfLWbHoD9X9Ifz0EB5Q2MXM36OsznWhLs
	BBR0VIfrqy1PoHTGWQznMvkZGgQK3L49115+8/8uDTTSk5uBm5Jx/8uowcLeLsR3AG1PbIyCJ/4
	vllF58rNnWP9igILaEP39xErNGwXiOeRMIPMnzvEd9juI
X-Received: by 2002:a17:903:2ac3:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f4a92d96f0mr68138635ad.37.1797300436235;
        Mon, 14 Dec 2026 18:07:16 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:15 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wei.fang@nxp.com, frank.li@nxp.com, shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 10:07:11 +0800
Message-ID: <179730043134.1585171.2486338666973433880@gmail.com>
In-Reply-To: <179723042794.3136.11401010496797351553@kernel.org>
References: <20261210060936.3482778-3-shunsheng1218@gmail.com> <179723042794.3136.11401010496797351553@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 06:40:27AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does this add ENET register accesses after the MAC has been put into
> stop mode on the WoL suspend path?

Wei Fang confirmed in
<AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
that stop mode is for WoL and does not prevent ENET register access (the
initial stop-mode commit 70f96bd563cd / mainline de40ed31b3c5 also
accesses ENET registers after stop mode is entered).  v4 will keep
fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false).

> [Severity: Low]
> Could the prerequisite be tagged for stable as well, or the dependency
> be recorded in the commit message itself?

Confirmed.  v4 will tag patch 1/3 for stable and record the dependency in
patch 2/3's commit message above "---".

> [Severity: High]
> The patch notes put PHC teardown synchronization out of scope. I'm
> raising it because the new NULL store turns part of the existing
> use-after-free window into a NULL dereference.

Understood.  Synchronizing PHC/IRQ teardown across fec_drv_remove()
remains a separate pre-existing issue outside this clock-gating series,
and simply dropping fep->ptp_clock = NULL does not solve that broader
lifetime problem, though it avoids changing the existing behavior into a
NULL dereference.  For v4 I am evaluating dropping the NULL store and
using an explicit PTP state flag with defined init/stop transitions so
fec_probe()'s early unwind remains safe without repurposing ptp_clock.

> [Severity: High]
> Can the FEC_TCSR disarm below be skipped on the driver remove path when
> PEROUT is active?

Confirmed: clearing fep->ptp_clock in fec_ptp_stop() caused the later
fec_ptp_clock_off() call during unregister_netdev() to skip disarming
FEC_TCSR when PEROUT was active.  I am testing disarming PEROUT in
fec_ptp_stop() while verifying that normal suspend/resume, fec_restart(),
and PPS state restoration are unaffected.

> [Severity: Medium]
> Is one write plus an unchecked readback enough to be sure the channel is
> disarmed before clk_ptp is gated?

Per Wei Fang's reply and the i.MX TMODE specification, TMODE updates
synchronize to the 1588 clock domain within a few cycles and a timeout
would indicate broken hardware rather than a normal condition.  v4 will
follow the driver's existing TCSR readback conventions and TMODE
synchronization requirements without adding speculative timeout-recovery
code.

> [Severity: High]
> Would moving the hrtimer_cancel() after ptp_clock_unregister() in
> fec_ptp_stop(), or not gating the cancel in fec_ptp_clock_off() on
> ptp_clock, close this window?

This is a pre-existing removal window, and I am currently evaluating
final PEROUT / perout_timer cleanup ordering around
ptp_clock_unregister() and fec_ptp_clock_off() as part of the v4
lifecycle verification before reposting.

(Patchwork is already marked changes-requested for v3.)

Thanks,
Yaohan
