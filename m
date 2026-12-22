Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923025;
	b=YoNyW7K7OF0FV8fm1pmPRV0j2gIunYG1lvUIdjsEibsilkZTsVKClDRmpmYDn4NsQYhO
	 ez9jVmUvq6fKD2JOgY3AIOzQbZFLi9mgoy2YpI6w1Sx8hUOLOBmKPkDnA/wV8n46BGe0U
	 Y1t/UzBtxkb/0Lb1Bye9XJRjW6xcizugd1qOGOrvQDZoFxoQUlU9l6ck5qqvFp6ueW698
	 +IXRWSL65yTwtrAgt9B7zb2yzW7nqDJ9aFrc1y4WOH/kdPscQ/C8QpxwQt85bIsd4Q0YC
	 jWiVnbDHq2hZRs2H8Zgu7wpL8FbnqA+I93g0zLjdi6yM4kFNqycaibX5PfBjxwJN3+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=0FYK1XjiPbQyfOMMMt5/WuzIbV/CYWJB8ddza4c7MmvUGeUk9CAXk5I6485Z0Kx2U4q1
	 0/xcP5tmPmYzakePNUeOeSqo/dcO0JOajlVxIMSY6OZicfXiTWyqqxsNt+wP34yLWZNZ2
	 U+Ag15t2lzyDZZgFoVjJth9weB6SUeyp/ArAS7gwz6HXWw+iglaCrNjczIpCq0aesC9nO
	 59GyxXPU5LBs5wf7j0Hr+NT8/jsAqBZXjCp5dMT1dG1X8wQiUNjTL35hOh4qIYbFsNGJM
	 V+gBAwgLf7qMKQHc1ZQDrKLGRW3LB0DqKvon1j3zsS7s5SMI/EUqULMWl3d2LcLB9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gguq2D5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A475606A31A;
	Tue, 22 Dec 2026 07:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gguq2D5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111A31F000D9;
	Tue, 22 Dec 2026 07:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923024;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gguq2D5ukdEsyRNbp3gzzWnRlBxMIFEhBf4maNmXwAYuvPWmniaGs5bGvDqV1vnKp
	 PAmGYj7aZCJnSVxnRhDdrVKJrY3fZCMbwxiSQREap0E3AZq3T08CBx9MtllD/917oS
	 ehjD+FyHK7TNkaB185YIi8JELnE1OnWegO19YL48uQByYWYFqtLHNkSCPdwMUS8Eqw
	 1GZNr9Q8t6CfVE2IF/tciZR5xa39EyBgfN7kv0x336brbPq+tA2IRgrD5PHu49T9ZF
	 iCcu5Hc4e9grWK0ZzL+CTjWK16Ra3EUP4f7/vd5m+yaySYqSFf1vR5jUV2e5vzjeKn
	 74fv7bQEA74MQ==
From: netdev-bot+sinfo@kernel.org
To: wei.fang@oss.nxp.com
Cc: frank.li@nxp.com, shenwei.wang@nxp.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 wei.fang@nxp.com, imx@lists.linux.dev, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping failure
Date: Tue, 22 Dec 2026 07:03:43 +0000
Message-ID: <179792302353.3287.10537512240330137459@kernel.org>
In-Reply-To: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
References: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
