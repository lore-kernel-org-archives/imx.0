Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991013;
	b=E4OthoxL1SDXsvkZ2ljAtIs1VZdLeoB9KERByLUY1T/keYxUfOtULfujz4waxx13LvLV
	 9nAMCZYv7HPrLZ3tDF+YJzZWyKgCTB87SMyuVeDg1FkmowebcmGH2JO6QjP/MNdab/HaT
	 lmaYydjA0uyMEw6vkP0RwpmxSzoFqLCU1z16EEfZEsiXwkfzdownc2P3UuOAm276P7XEQ
	 7Kw3/O7sRucr2RgLqcypShisJDABXlXQC9Dty8lUOH/bzvIQJnuXUOK+48VVgHKoiSbtJ
	 FHTgt6SbEfp3LlJiiRzrGejwF8zFNvGoZZ3W3u/b2sR3R+UX6RQ6bS1gXUUsQBia6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8XUvC6cmJIZgjqMXsT/PofVM4FAd1d/itLf84tAGz74=;
	b=VkBvsqebXNyWmqto4r2SCbjSAHTQ5X45vFnfDmlBDl1aVngAyhD3UE33TyCFQ5TVJzLC
	 V/4F+aUtcbrN+ASTF1OV9APi0s6lh4uLcvE3G5fWXkQzbBiVU0o9qBr5qY5fzCQ46Euvq
	 ++qIvOkLTBLRAH/eXvjTtIOPVMb7O2nRLUmSHeMiY8DinQQ5kzTU5GWzqgP4zqn0bGaMr
	 A5GDIRtO9H8SnxtqLRn16slxH9MXN++04RWBitJAt8nJTuXWt3bRX2t5yIIqiFPawlw4G
	 hsu4Sg+4es6CBUq4u9ehXhGip7rHQ9YsP1lW4dY3gsU4x8lPxH7/DLD4TsiZnmMPHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2xs6oYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3E4606A31A
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 01:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2xs6oYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F58F1F000D9;
	Wed, 23 Dec 2026 01:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991013;
	bh=8XUvC6cmJIZgjqMXsT/PofVM4FAd1d/itLf84tAGz74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z2xs6oYG9TQMSn2PZb7CiEnRoLPsuwFRZ5KKybv28Dp0CZCLCCq2HYU+CwsaCtJz9
	 oaPc8UTziTOLpA2j4vLwkhgPPgSan9O1YjeUIIEZqfhK1IlNfZKved8OzGvTxs4+12
	 tL0U9XdQ8FX7UHK28Pe2vG44nHOr/lqRFvgdd+tTx67iX+1hvEVaX6Vh3T2gCuh1qN
	 dIuuWREMgXgkZJnrUhzItJ/anyEV4erye8a2sh5L6A4WrDlJZlaci92b9DH3I9oPcL
	 ASrayzYZ3izGNSfGSi+nER1G4Pw/Rcyq8iHUIL94B1zu9X/iKkkYFt4AwPkZYoDQXA
	 oaAwQZUZEibwg==
Message-ID: <sashiko-outbox-285245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5 1/3] net: fec: ptp: replace ptp_clk_mutex with
 tmreg_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261222015624.1526804-2-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
 <20261222015624.1526804-2-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 01:56:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: fec: ptp: dev_err() called under tmreg_lock in
  fec_ptp_enable()
--

commit e84402056d595b047c42f2b3350c0d7e5f5d73ea
Author: Yaohan Li <shunsheng1218@gmail.com>

net: fec: ptp: replace ptp_clk_mutex with tmreg_lock

This commit removes fep->ptp_clk_mutex and uses fep->tmreg_lock to guard
fep->ptp_clk_on instead, keeping clk_prepare_enable() and
clk_disable_unprepare() outside the spinlock.

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ether=
net/freescale/fec_ptp.c
> index 0574a1a187020..2e634d3effddb 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -566,13 +561,12 @@ static int fec_ptp_enable(struct ptp_clock_info *pt=
p,
>  			start_time.tv_nsec =3D rq->perout.start.nsec;
>  			perout_stime =3D timespec64_to_ns(&start_time);
> =20
> -			mutex_lock(&fep->ptp_clk_mutex);
> +			spin_lock_irqsave(&fep->tmreg_lock, flags);
>  			if (!fep->ptp_clk_on) {
>  				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
> -				mutex_unlock(&fep->ptp_clk_mutex);
> -				return -EOPNOTSUPP;
> +				ret =3D -EOPNOTSUPP;
> +				goto unlock;
>  			}

[Severity: Low]
Can calling dev_err() while holding fep->tmreg_lock with interrupts
disabled introduce unnecessary interrupt latency?

Before this change, this error path ran under fep->ptp_clk_mutex with
interrupts enabled.  Now a PTP_PEROUT_REQUEST ioctl while the clock is
closed logs via dev_err() inside spin_lock_irqsave(), stalling local
interrupts and fep->tmreg_lock callers during serial console output.

Releasing fep->tmreg_lock before calling dev_err(), as
fec_ptp_enable_pps() does, avoids holding the lock across console I/O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015624.1526=
804-1-shunsheng1218@gmail.com?part=3D1
