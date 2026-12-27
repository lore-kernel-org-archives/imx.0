Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499147;
	b=hu36z7EYL2beuVqtn1LtL1WYsowp/Yey3/94lsrlhZHXXvakfnoBWFczbjDW3Yb+ObcQ
	 OOZSaa475YGclGusan5URK3aVkeAPEgPEwa+8LE31pn2XbVYwA3w/CgTW3EYD35v4uEeY
	 TpERDm/mP848iqn0lFfu9P2E2ss3NukOGguSRoVRf+uwqefaFSZZjUFJWdC+ByxmmVefi
	 2NZQXOulLHi1vxtuOe1XqBEfr9dXKoUzfcf72vYTYDOHvrJZbb/7YsP11NWAoofYGriNN
	 z4AclhPBbuytILkX1nobk7NYLC8G3z8TZoL0lNeSZxdFyjLUJiq2qBDZA09OPKjIhJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499147;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+mEmr5JchYH3bxFltObG/VWBsfOg3fnVBdiV0yM5R5w=;
	b=Hx/HLxLpmDD3bjcKg3f1xlZ0NTd55tk3GkzWlFVm/e/ztJ1Wl2Wx5lLdb6hhIKAOOwBB
	 WpQ3yC/dNXt+qJRG+OlML7+HrhSM20wj8OUIz/dK+Z2DyqY6yV8547d4kZtSqNI2DfbZl
	 y0cGzBcftCZ8W373cVJ2K4eQprZE1ttfrr2lff32h3RiH/82J+vEWOPKjDXPuHOI3DIBs
	 jInXaBaq7MCp7I2Wv5Bvdt0AFFGRug0KgUf/XjgY1MqCImhZf+ohHUCeRUQmNNDaj+FMT
	 uXharbypRLdfg0C+CXyuzBy9w45V586JQhr+CsvAgQFsAM3rRu5eJZL4jrMkxJG5FUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSxD4S41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF4C606A684;
	Mon, 28 Dec 2026 23:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSxD4S41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E011F00936;
	Mon, 28 Dec 2026 23:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499147;
	bh=+mEmr5JchYH3bxFltObG/VWBsfOg3fnVBdiV0yM5R5w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hSxD4S4178eF5dmDnimD4uXVDylwdLXzRBRw5ja+AEu6Nx5+fdKci6L4c//9bbBNC
	 TEJ63vItIw8viI4U5wn1ccZiUVB7bVZLJnBP12nc8BuBIN2tzmhE94XVecZRT1lfGm
	 z8kaKVoezTqFEZyehkrg7PhnDJCzlzwjp2OwcNwGD9NKoXqElXqJLoCzv9RGG7T6s9
	 weDWbmctFzrRjtTGzrVdLeSjT9GeyMkFzc5XAwf8NuQqwfCiWHqgJlsJITYJVc5J5n
	 Vk4/ZJKY8z1/EaPQrLwYZZ64HlhzlFbFAIBirrsRjvezC6xEIxyvyNh66Ub88+rnZ5
	 7Fkk27us2bQqg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C6222436368B;
	Mon, 28 Dec 2026 23:05:44 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, imx@lists.linux.dev, 
 LnxRevLi@nxp.com
In-Reply-To: <20261220114857.420512-1-stefan.ghetu@nxp.com>
References: <20261220114857.420512-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH v2] ASoC: simple-card-utils: honour the port number of
 a single endpoint
Message-Id: <179841289907.962067.18343238044190631609.b4-ty@b4>
Date: Sun, 27 Dec 2026 23:08:19 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154; i=broonie@kernel.org;
 h=from:subject:message-id; bh=PVmZ8lPgd+Asn7I2F2HjEY4t2VEYVkpAq3hcjkYHOPI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXntoFlh/UE5svJx36zi3YXfH6hOJT5589a+rloooZ
 7y/QpS9o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABOZ5czIMLlAOCu/4sr68Bnb
 HPQnapyaZfFiuu4eJ9dTjzi/aBpGrWf4n+G8SzbR1sXK5FRJOsPrySltOaYr+P+84bZROLDv4qI
 ANgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 20 Dec 2026 13:48:56 +0200, Stefan Ghetu wrote:
> ASoC: simple-card-utils: honour the port number of a single endpoint

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: simple-card-utils: honour the port number of a single endpoint
      https://git.kernel.org/broonie/sound/c/75883ea83344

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

