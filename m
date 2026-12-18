Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624369;
	b=ZD4NmWjKU1/ErJpupY9an+AHSMxN4vgltKEr5Hts5dVZHJYGRZXayVEMbCWLioHjbPyp
	 k62GJgMpcU7d4lbNNZPuHxWgDmI828xrYvrThdP95NFIkkd7y8huJcul6jcZ2WZvTQLcq
	 MS42A055PMaYIbdQP8Zyp5q+oKHU6z2cVZe/CdiS6T7KQ8dbtlZ4w6JSL3Ou0qLKLfR7l
	 sJHhuNSoj62Z2QNXqLSa1kJGUi9J8FUfdbLnYAgs7lMFWn0ugRp8vGoaNd/gGyE/5u0du
	 xhv1Dwsv6uq0BAI+ut6W+oaZkNatwHNVRfaN3+BqcMQBXMhi9WH7z/sGJCqzPzZNC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=35OES4n17Q0Y/hSxGdXDk7hwmBbH9wCKJrhlAxp60vI=;
	b=ISLmP3WiF/GKWaLAYJBCtdBoRImRJiQ23l0kLgJRRrDzsx5JBcdaZD8zpT5qxqs0FiRl
	 BBx0Atipfgy31+y+gGKqQ2N9a39lO3zlgZrq6GysE6CGWMBejKP6pOCVSSwGiG5rabRb4
	 OuZ2jRkjYRQAO8h5BQeVnP+3GSpAxVg7ncfUBx8ovytgPM4uoDXNZJi83otV/AI7UQ0Gs
	 6aeJYlwkscUhjeeA0C5XGQPbGrB99hrc8y0iIpUOzB3VGv5MPh8X4UILhuMzWay7U963Y
	 Y7fv7VlumdYIdJXl6oXSxp+4oBQvePVcX5fsZPxpIZMvVyzcx9Qsgm/vfoJshrRiKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY8pfaiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54054606A32D;
	Fri, 18 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY8pfaiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56C41F000D9;
	Fri, 18 Dec 2026 20:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624369;
	bh=35OES4n17Q0Y/hSxGdXDk7hwmBbH9wCKJrhlAxp60vI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OY8pfaiJXrpH7suBkVg/5H3v60Tz8lcPS3I0GKgeOdyXqzjFO2Bs4NjoImA9v5wZe
	 GkOx1bRMv8FIDNE6Xp2VGdRm8tbSAc4ictPzjvsj+zb8k/KYt0RtLYcCDQICJve9Pj
	 +XlDcIVotrRwScyUpNn7GyxCAi41r/Tr3U62HsLJyn3ehl9nW2obK9wSrOYT96a2OJ
	 wyI3wASyn0KMQ3lVrg+5LnBnDLP9CyngEWv9ayN48RpyW4rNK4acQHWtnzGW2Kraxq
	 HQGSugW6h98BbAzpi+wEiQAVyUZLZj7/3m6pIRrvk2nO2VvxDJbs09AtyDuSbCxKoR
	 OHm4DCKE55kXg==
Message-ID: <sashiko-outbox-278613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
References: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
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
Date: Fri, 18 Dec 2026 20:06:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx8mp: etm4_probe() can still stall on etm1-etm3
  with CPU0 idle
- [Low] arm64: dts: imx8mp: missing Fixes trailer for commit
  ba345b77fae7
--

commit d23336c52b83ccf80b46f1f0aede67f5a41812fd
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

> arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
>
> With CPU0 powered down, a read of the peripheral ID registers of the
> ETMs blocks until CPU0 is powered up again.
>
> Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> the AMBA bus reads them. The boot then stalls or hangs until the
> watchdog resets the board.
>
> Provide the peripheral ID in the device tree, as it was before commit
> ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> nodes"), so that the registers are no longer read at boot.
>
> With this change the ETM driver, when enabled, still binds to the
> nodes and its probe does not stall.
>
> Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacc=
hi@amarulasolutions.com/
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

[Severity: Low]
This fixes a boot-stall regression introduced when arm,primecell-periphid
was removed from the ETM nodes.  Should this include:

  Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid a=
t etm nodes")

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/=
dts/freescale/imx8mp.dtsi
> index bec64cbb36347..96d49defdd9b4 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi

[ ... ]

> @@ -431,6 +432,7 @@ etm0_out_port: endpoint {
>  		etm1: etm@28540000 {
>  			compatible =3D "arm,coresight-etm4x", "arm,primecell";
>  			reg =3D <0x28540000 0x1000>;
> +			arm,primecell-periphid =3D <0xbb95d>;
>  			cpu =3D <&A53_1>;
>  			clocks =3D <&clk IMX8MP_CLK_MAIN_AXI>;
>  			clock-names =3D "apb_pclk";

[Severity: Medium]
Can etm4_probe() still stall on etm1 through etm3 when
CONFIG_CORESIGHT_SOURCE_ETM4X is enabled?

Setting arm,primecell-periphid skips amba_read_periphid() at AMBA bus
registration, but the nodes keep their reg resources.  When
coresight-etm4x binds, etm4_probe_amba() maps drvdata->base and
etm4_probe() runs etm4_init_arch_data() on the target CPU.

For etm1 through etm3, etm4_init_arch_data() runs on CPU1 through CPU3
with local interrupts disabled and calls etm4_init_iomem_access(),
which reads TRCDEVARCH, CORESIGHT_CIDRn(), and TRCDEVTYPE over MMIO
without waking CPU0.

If CPU0 is in cpu-pd-wait during probe (or during secondary CPU hotplug
in etm4_probe_cpu()), those MMIO reads can still block until CPU0 wakes
up or the watchdog resets the board, contrary to the commit message
claim that ETM driver probe does not stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218195611.3026=
387-1-dario.binacchi@amarulasolutions.com?part=3D1
