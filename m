Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069884;
	b=B+/1Ww0AuKXchTjjnHv+ztu0vPVscVRre87D48/nIDibhRGRot0c69Z89rqLSzwJ3h5F
	 DW3gkVKs52qHwNOWxilWIJ+sbiK4p4+iw7uJd8A6yRzuBYTKklaTogYnjySyc+aNE8DwY
	 JtvgiMSuHmL52m70IwW9xeyD+f96WtJ36ysyq8/d7jHVqP2EnBr0J9jH8bDS6E9I3mMks
	 m+V4M4h9cGN2gEzLdLm5sW/RVf45qTrl3nvNExMoVL+7O3vFOLNxjII6IS4hkQ43S8Hmk
	 rI7blZaXC2LvB82idHnJ01vt3mirE6lT6U9yBF3o8nXRTCWOthaX+X+zV3iwndAC3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=obgK1XAh0HznjEMtA9kf8ePFl4FtW2qFUcFFY50DneA=;
	b=rcHctG78YXQYArkglJzJGVyk65GGiT0q3a2R79uGMasOFUKQGgpTSd4l842lnsR+Nb9R
	 PsLykA4BeOtC+b+P9B2vA+rOPnxfCY/A2iBEX+ScUhSLLnW0Xzlt3SmE+qcBmpD9gW8Se
	 7RKAGXl74pDaWo2zPvyOXWhSeVGyn7eCGlCmBIVmQa7HZHRRkN66Elf4FctellGShb7hM
	 nuE5yHEnpGoeWth+f7VD8YoV6bIVuQqRJZ3Mdsymj+hVcuCzmxXx1+sAVYYybHBG9yxCI
	 73OhgR7Kq1TTPJHKhOnTwv+WqoT3s6R/N4TPxuODyw0jR8Dmr1C1dCtK8GoaH99w4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr3QoodZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEB3606A31A;
	Sat, 12 Dec 2026 10:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr3QoodZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C8E1F00936;
	Sat, 12 Dec 2026 10:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069884;
	bh=obgK1XAh0HznjEMtA9kf8ePFl4FtW2qFUcFFY50DneA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vr3QoodZqyrQMZlR1K2JJqCEr4fnR9iBlyxnsjN9nFMYMNej7KtD10w94UkVoGhNY
	 g3Y9e+566QJ5I3rX2UWfMHMkyzKlgZgMI23gBU+QcUbbqkseYPJQmnV8KHPSwfNykV
	 R4sb2/sd25y9AOErySlEGHvvgZ3MBjaG1A6rEl0qzfMxNjDY9h98oxquGNtMk/y5Gh
	 bE3tAnjiIf9gY1UC/4MMIIi5NyBNNmu1C8w3BcN7U4wdsMkV2hisActkFndoWeQtyl
	 W6vG5RtgiKXVWyvrlCbFt7plPTWcY8MnWLW9KQOpzTehhtfrWO3Lyq94XcNkLPlrjV
	 RGIdv8IN0tW6Q==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH 0/2] DPAA1 QBMan fixes
Date: Sat, 12 Dec 2026 11:04:10 +0100
Message-ID: <179706983801.3104288.6212347362514087531.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208201803.645869-1-vladimir.oltean@nxp.com>
References: <20261208201803.645869-1-vladimir.oltean@nxp.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=826; i=chleroy@kernel.org; h=from:subject:message-id; bh=/LEr93pTYxfS02D8DAueOFO3oeMM3O1x/qjpbwuCz3k=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqh/v/8t0tTIfjnnzJRJCYvnSru+l24vmZhi8uHu1 JPyxb17O0pZGMS4GGTFFFmO/+feNaPrS2r+1F36MHNYmUCGMHBxCsBEbA0Z/koYqag1qp27aPcz 4JEK0++O37eZ9xY+O1u5aG3NAYEt6dEM/73WGpz52uXk9X1yz7/f6w80lz43X1u8jbNB9o7MzpT 95dwA
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit


On Tue, 08 Dec 2026 22:18:01 +0200, Vladimir Oltean wrote:
> This is a set of two fixes on the DPAA1 BMan and QMan drivers, that came
> about as a result of this discussion:
> https://lore.kernel.org/linux-arm-kernel/20261203160158.766599-1-anthony.pighin@nokia.com/
> 
> Real world issues have led to investigating these areas, but they are so
> rare that it is not yet known whether the fixes presented here will make
> those issues go away completely or not.
> 
> [...]

Applied, thanks!

[1/2] soc: fsl: qbman: fix race between finding and filling an RCR entry
      commit: 2d7c619ca6c7a7ae779350ada95debf80bf83364
[2/2] soc: fsl: qbman: flush qm_set_memory() on Arm64 as well
      commit: dad67106b0653d804241bf0f90a1a23c7cdf18ed

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>
