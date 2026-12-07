Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627297;
	b=o4cFBnab/sA/1T95/BHQVDDknGu1C43wfFs33ZZRw5BsxFZqOz7u04ObDtiJznEzHJj/
	 PqsEY4xkFdCqlZq2TVQDG4UKUvvFM0J616Jl+JRBoZV7IVgLRzWfmHc5f1vzFiE7BSviE
	 Ptm6ESwABfG1KH6WxwrntAY98iIwlkj26+btj2xGpaRcHvKHjCIvnkcP7+atRSsyZ3qpc
	 Ild4ClrQDkkh0edIacpB0lmWgCx4B0lasqsPOBypWMmlB0TrIV6Htp/dL13fHJQRy1THM
	 bk3M0TNRN9FUSyQbv9JTuhn4hKjdIk7t1wn/C3jM3BEgEv0WOzUloq1tcrufIL/JZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ruvdUhu6uSd5kV/SqEGLNu6EEJumkkDLzSrvGGbpULQfIpxCMFgISGd3nBH4eeSHT6TA
	 ZmYGPgiQVn01n9rUr/DVadRBROr1Uf5Hhzdi4e69X1j60ANWpkI0GTtQ0HnUk/m4gA6UC
	 Z8xg4eOePByChd/bMB7bsjpFNo4yDCL8D85lSweLQnU34xrKC+JyM+OplntbfXWrJK6aA
	 NhHMbn1lDeQTRX2wmwEzpD10erFX9eqQtGK0aQPeAd7Kji7H6kwh2yJqKb9J218vD+K6B
	 kpIVUF1jWMr5ZXcvePFf9FBhJ5ABeyrdCFMZnnYyeJx/ZQEZvidwOZAT2labWbY+3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9NRTW37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A6E606A31D;
	Mon,  7 Dec 2026 07:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9NRTW37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DFD91F00936;
	Mon,  7 Dec 2026 07:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627297;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9NRTW37hjHKus5Nyl7kstaYpETiTS+jKou5974YrYNiT4rfr9Rq9saMu2nc8gbw/
	 6+GI+uXhLQeHzNfjV41/xigr8qdt8Z6j6f/FcjqVtdIG4YmxydxUF6KN+SRPQx+K9Q
	 XgaNdkl4F7vqj1RUb5hONYEocuGDvMT1jHNbNJ3K/+Jv2QCxIxxYiX0eZiOo/RGHlb
	 E6/gcOw3YA9QBsFicpNKSHwhz85t5agfY5ZQ45WM7GefvTEIXpkqmmMwk1UI1Z9aLJ
	 if/N7tUoDws9X7Mtx27VIkCuVbikL+0XS45yFyR2wRt04+VJ+gFutCgWDAKdacIIRQ
	 pO7TZTx7d7kuA==
From: netdev-bot+sinfo@kernel.org
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and
 preserve PEROUT reload_period
Date: Mon, 07 Dec 2026 07:08:16 +0000
Message-ID: <179662729618.3307.14659914233958299434@kernel.org>
In-Reply-To: <20261207070110.2593457-1-shunsheng1218@gmail.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
