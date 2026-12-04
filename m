Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648120;
	b=OMWs2fp2MCS3ZWMocH5xpDBdD6udZLga0lN6jX9cA7c2lXYMvqDrhYGRl2uK9ORvRFhg
	 vyo/0rzWUPNhHShleqivUUxPWPjlE6IB7fwyFGOuY8KqHpd5G1oXAXkze8/D8jFiIy6jh
	 0pbsOkMXAonWwAwzbnwO1HiT2RnSI72hM/AN/cyOziH7ohRHmrIYAtMIVoDiCU65MoeNC
	 XFwLXd6tJ916rNHbZ0gKNBgvPc+s7eHZQ8h2DQY9Uc1a2mNAsaBEY8ap7uiwjlPn57Oc8
	 eWOsVsdXHKFa2OiiPTRUY/EJLUL+1nVQYOATpeaBuy7STJKvC3THexgJIpUyXCmEEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648120;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=L+K4GKqBWBJKLGn3UG4HVl0zHf7m+Uxb0kr4mGVoeD8=;
	b=GwBN4+kMp/IOVgH9E4/KiHDKvZxuoHBP2/KkzPboPY4ZaO4CczVMoNotOsEGghRoNhM9
	 Rxj7Z3xqvtcVP7yDzfhdHzmaDbYo8h9pQjgiksGQeuViFbd0ZmXhRA69GR1OA5ezY4Zk7
	 ZU7EpFjx/5awrlLBB4sv3a2SPwQfxm07cB6cMIWVvr1tN6Ijv5mmMQD0HcfL1lw+p06Rv
	 l6QkomxnUz2Zy5lmVlLxY8eKumlgUNBktCvYdgM5yVhdqcU/L58bs11zgGKrGwvjjOw/J
	 jCRcm8+DkxfXmJZ+qrEHeUsmheRDj1NLY2MyJQqEj7eYixEOO4+6DpTGe6/4mdYednQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsWxonx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6B3606A31D;
	Mon,  7 Dec 2026 12:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsWxonx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854C01F00A18;
	Mon,  7 Dec 2026 12:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648120;
	bh=L+K4GKqBWBJKLGn3UG4HVl0zHf7m+Uxb0kr4mGVoeD8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CMsWxonxXzzfGAGC5kWzg3WaJne/9B3qgFSTx1bOWEDhQPSvUaTz0aUuRVPWJnwYa
	 9c0Wb//0sp4GcN+H8271WpqFk1AnVNhc2cqwe0DqLKj5ucbkuIs0VA2C8Irg8eS01B
	 8HtYX86mIpKLanecx1xXFiGlIP4GJpmcf+6ptZmJZl2rKUIspPeonFHy1LbhauNguA
	 uER8zyOrxyIGZcm8/kHTR1E/Wt0fVLBujJxV2PaCp17r2yJObNvlWHaGiGYRrTcw53
	 Vtq2BeGoEiIoUH/SPq5zOS4ODRjl6fbxU0Q0C3z9sn07pc0BPvHrlkD7I8dJS3qSiS
	 5i3XjSy4dojcw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
References: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the
 component is gone
Message-Id: <179641214202.1226717.16115343500540073911.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:22:22 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8cRBLFwkrkFXu2xSEsLtYQ5QnnlICtx5M55upACDZHk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1myumNCymbHkHu9Tf6/o860zZawfvbWw+1bm+Db78
 pIYqQlTO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRXQqMDHMelHfZ82+b+fKT
 h/Wcm1PvT/P6zd0/PTaVcV7X/wWxS+8y/BXJ2SIpnbaHc0Ka4rz7Z1pdj+wS27hLJPgb07Ml2+M
 S3/ACAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 11:31:23 +0400, Arina Kharlamova wrote:
> ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone
      https://git.kernel.org/broonie/sound/c/369e4f2af640

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

