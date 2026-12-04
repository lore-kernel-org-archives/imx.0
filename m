Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420044;
	b=G7bP+h58WONJ7hRdgnONh/6gYOUVR8cL6K1KiR1aR2MAe37GCgFnGSbY4kgGjgwq2UGA
	 EE3ywa5WVDdjqdAwNh+9XIAjhjvQ2XVQ2XN2bWDoY5uNDRwpZUO0FABUTxhXgCeqtovJj
	 syieeymSCZcHLbTGue/kwxmn51wX725gOVuLba2gplJY8VJBA27ntrY3H8PPdwQURBFQa
	 4wCYjdekF2c2Zki7C36vPfhuBxMeb5rlGWgBbPhWd5zr5bhl3BgfIJJX+K5CjbdNnEVp0
	 oIiMJLQNpAfBrEUZ+0/ZqMh8A6/CaQ07Snwpj1rg9TiE67tvzNz0w080X3qt1Lv9U6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420044;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=AOldTVCTi8tmHYp5fGPy4UqIflLijCnOdmAk7lywvlk=;
	b=TSrCHvik7xJzzY0aG7i3n2H+6petEH623aLE0mFsoQV1qof2iLUD1heFnKXvHktj2FaI
	 X3OJCBou/UWt8lNCErPh9Uk/h8rxMcJZ8R+FNH8Ape7NY01jHzCw8k2BN7AO0lE22UwF6
	 naJF5Fd9ExLiDNxkUkjfgvn9WSPLfKqBuzKCEG2OqG5YERNT0fkvb6KTCaGEvxKylSRvq
	 Lh3cdJ6oWi5dP4ZiFnK0STDlZLEAmHwT3VHE75idc+ywXCClu3+cDy8YBBBT6E8MqCoIX
	 3BABpiwqWtKN5wgAXUX523cdg7EM93pKF9hQntnpUeSjSPNZ/zMgf48bpbAtT8w9A7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VjeI2ocG;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F38606A33E
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 21:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F38606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VjeI2ocG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 47045C026DE;
	Fri,  4 Dec 2026 21:34:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45DE5603C4;
	Fri,  4 Dec 2026 21:34:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E03FC11EA1870;
	Fri, 04 Dec 2026 22:33:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420041; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AOldTVCTi8tmHYp5fGPy4UqIflLijCnOdmAk7lywvlk=;
	b=VjeI2ocGzwwEDrXlQkXPCuSvpslj53ZXlcs5NBZ7HfGxXOUQx8TlnuRDfmbD+WPO3kUQAQ
	+K6FGeYVo9urLlX6SSk0dtnUQuHyLJBDpkITAmo9cBTr3tSRNz3/bUQQR1uz3o09k8sjnc
	XnkTyxH0CAb7fSeED/fmH6aHgdAdMfknkFfRzWzlGLvwO8fg4kDcBbiOFWE5OsJ7Ab66k+
	xM2EqMR9E73Wj3ZNUJcOxADZOa21b/OWraK27+/7qRj7BH0xwkA8M8aWY2lFiAH/CfCvSS
	TFFseQKTVmqVah6Phx1sEDtQeVowsf3reOJiKc9CHDJb6E/lq2fMKbMA/gBK9w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Han Xu <han.xu@nxp.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Maarten Zanders <maarten@zanders.be>, imx@lists.linux.dev, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-170-6561daaaf6bd@gmail.com>
References: <rc-b1-20261110-vc-170-6561daaaf6bd@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: gpmi: fix probe error path when
 CONFIG_PM=N
Message-Id: <179642003977.1379194.1003164695227509827.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:59 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 26 Nov 2026 21:32:39 +0800, Yige Jiang wrote:
> With CONFIG_PM disabled, gpmi_nand_probe() enables the clocks by hand
> and gpmi_nand_remove() disables them again, but the probe error path
> was not updated to match:
> 
> - if gpmi_init() or gpmi_nand_init() fails, exit_nfc_init releases the
>   DMA channel but leaves the clocks prepared and enabled, so every
>   failed probe attempt adds another enable count;
> - if gpmi_enable_clk() fails, the jump to exit_acquire_resources skips
>   release_resources(), so the DMA channel taken by acquire_resources()
>   is never released.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: gpmi: fix probe error path when CONFIG_PM=N
      commit: 04b9a8f1a110fc5043d19ac15cfac90f6d3bd9b2

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

