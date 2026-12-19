Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724217;
	b=MPbxdKqlqEqU1PzwBJUA+sSLlnqExCQxYzkOcjJ1WrL4yK8iAWtpEJBZMQFSMJnFuMcJ
	 2rbbC/NlvVuOyvuuWjJlbzcB/5VIaRXi5H1u32tI/h2LJvlOg1coSGo7LcRnW913Qw70J
	 +WqHbEBnJ0xxqIEm5pju17ovwy4vsvXxzlWjcztaWKwAVGKsFoJo/jaBsaMrXEwXGaMKK
	 OovnKRGZFlKpSUrJZC6WKjUeoJNye8Bq969dvQv+jim8ff54dW8klKXCt7mu9OF8rcLhz
	 H2AB5ZvEm7JwIiczMkgKtS4BmQX21B5lmzMa0HG5egkPLDfWj8I9Bh10Z0eXMqthFlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yRsxrf6ShvRA2HGVwSfoPU2Gj/rF6nIGz7f/W/y12Zk=;
	b=YlqVzll3wQjeY1u0cVuYZg+lYLoS6nEtadBFuCY0VvrTWmVHfzse9/yfJYTIGwszhuzW
	 vrbARbyKO+a0EX8ynlGq9w8qAXsYVlbxgyZkoLc+qN9XgSUDSoBik4g7ecxFrC+t6YNfR
	 P5k9S1/8IbWFARDU4pLxuPSyyMZsjnbPUW6p+5tvBTx470Rn17Mh8GyKTXnDNeXm9V+HX
	 tOWakPaMIfixKEKMfYBo5ZucaBFeY61ZW6GXP4HSvVm8iUa/RgCBXlSvpP+7PQiJ8WMC3
	 4Ft1FsOpR07ksabayXuSYUAo26+MnXHTWQABU1vsW9j+iHUykycRm1NhGO+HA2EeNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hZ+/DvQ3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9901606A338;
	Sat, 19 Dec 2026 23:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZ+/DvQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B52F1F000DC;
	Sat, 19 Dec 2026 23:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724217;
	bh=yRsxrf6ShvRA2HGVwSfoPU2Gj/rF6nIGz7f/W/y12Zk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hZ+/DvQ39v3Co9u0KsJkXjM1AxnOSkqQQxCYnmj4CTE56iO9FLWgGl4YxeaC584/g
	 qqZP8jHgIqsAfQTs+vksD1XPVEOazzkOOup6f5Gr4IsTmIPWy0rHyrEm3tFeauH/PR
	 L+rUKtcjHrt7Zz7kZ4SfHkyM5sM1tt+FRi8KQyz0UU2fpEXpABU5gMAgzGo2ETEUUh
	 blNc51TNNSanT6u7+TMWM29bvGXYG2Ni7g5ZX95PhdJzBqT3oOnAH+ZrS6Mhw7iHbD
	 +e84v6Y7lagSMebinRGqwHZ2WMWS9jLEBTnvuh+HbQBstFoT1k0gypw4/wKbNnBVqp
	 AknA+f8sHG3aQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC6539D5FD8;
	Sat, 19 Dec 2026 23:50:17 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next V4 0/7] net: enetc: add i.MX952 NETC v4.6 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772421604.2525140.5052076686661974555.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 23:50:16 +0000
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
To: Clark Wang (OSS) <xiaoning.wang@oss.nxp.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, daniel.baluta@oss.nxp.com,
 frieder.schrempf@kontron.de, wei.fang@nxp.com, robh@kernel.org,
 claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, imx@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 xiaoning.wang@nxp.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 14:58:39 +0800 you wrote:
> From: Clark Wang <xiaoning.wang@nxp.com>
> 
> This series adds Ethernet support for the NXP i.MX952, whose NETC is
> revision 4.6. Its NETC integration differs from i.MX95 and i.MX94 in
> the following ways:
>  - there are two standalone ENETCs and no switch: ENETC 0 on PCIe bus 0
>    (RMII/RGMII) and ENETC 1 on PCIe bus 1 (RMII/RGMII/SGMII), plus a
>    single IEEE 1588 timer;
>  - the NETC system clock is 133 MHz instead of 333 MHz;
>  - the reset value of the ENETC 0 Tx byte credit registers is too small
>    for jumbo frames.
> 
> [...]

Here is the summary with links:
  - [net-next,V4,1/7] dt-bindings: net: netc-blk-ctrl: add compatible string for i.MX952 platforms
    https://git.kernel.org/netdev/net-next/c/80758493ccaf
  - [net-next,V4,2/7] net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers
    https://git.kernel.org/netdev/net-next/c/3c65c41083af
  - [net-next,V4,3/7] net: enetc: netc-blk-ctrl: share ENETC port MDIO PHY address config
    https://git.kernel.org/netdev/net-next/c/5ef25cecdf5f
  - [net-next,V4,4/7] net: enetc: add i.MX952 NETC blocks control support
    https://git.kernel.org/netdev/net-next/c/25dac9ca6614
  - [net-next,V4,5/7] net: enetc: look up VF ptp-timer from its PF device node
    https://git.kernel.org/netdev/net-next/c/87aa341049a8
  - [net-next,V4,6/7] net: enetc: add i.MX952 ENETC support
    https://git.kernel.org/netdev/net-next/c/5da34083d3fc
  - [net-next,V4,7/7] ptp: netc: use 133MHz as the default reference clock rate for i.MX952
    https://git.kernel.org/netdev/net-next/c/0283280c2332

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


