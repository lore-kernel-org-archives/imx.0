Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895047;
	b=fIOmyL2z05DklKOCgqhYpWhH5jA0FGnKNsPtCfOTF0PnoyopGkr+zTf689ote8yuGqaO
	 XqLks8YQzlepirSWhfL6+/gO/pEePA4z5DPxbJltYEV674IQ53sOfJtGzoMp8seCFnSno
	 MUbHTjLfU4V2Lz4qioHPwRedZxA85o+91aPl+12Y6F2IZt8M5C2ROKQcIXCFspOvMdjJC
	 2weRrNmSppujbl0ZhbIClZ4S3PaCTqRUl1e8/Czk7y6t7N2kSERpPZaRKDdQ8rd4Xk6Xl
	 l3wOfcTcSnIF8figO/XyyyonkUTLc+5KsGqOEULM/lJIFDrTVSXd7f2e0zk85WWI0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895047;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hFC14e/39j4E52R7Bhz6IE8lADW8WIHQXIwN79vMpvM=;
	b=MEQQfUksQfb2Km4JMdGgUaGZN0+7o0b60mgJX8eqmQfvUfx49B/yJ1LqL3Um1uVKEu7N
	 k5h6vo8tHGMFLFozersBr+Exx8uBVii6v/KMPJUJyYc6XWLu/y0oWGsKzNqY7nFMg7XS/
	 4U3F+oCaY4tOUkbgCRXGyiEBoEML7HCWHCDLyUszjdvFvvJvSDnJUSVoCZigvwaAr9ubn
	 RQcpKn848eqMVE9BgVXp6DoAqM45eSs+7SmqRAXeZmoEGoCSc3Lx0XBkCY6b3ik7UfXx9
	 5NsSuQoDw2oiejUzJSmji8BKpiQtt2h8eVMtzI9RcGiGWYwj0CjsrIEX9VWGmWz/1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NuYf/YLF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA32606A686;
	Thu, 10 Dec 2026 09:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuYf/YLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EB31F0092B;
	Thu, 10 Dec 2026 09:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895047;
	bh=hFC14e/39j4E52R7Bhz6IE8lADW8WIHQXIwN79vMpvM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NuYf/YLF2swB1tijJpxykOAcrwHbXChPs0uBPcOTrM0E4PaOYSrwf+RtjpggB5WB1
	 d0vVYIzJCCUKsRD24DT7BNLPOdy9r4dDVH0Cx9JN8TFA9oDO4HdMg179iPjjrISZn0
	 cXbmU4SzpMjYC1+iiIamLUe4Ss9Q58CYnO5Yxln57VMr3MN2UXwRLC1ysH7EHiFrF2
	 njZC/Q2hK9FZyd7FuGUz7VYkgM6FAq7uyiLBPCgpaM25qebTnbTHra4Aei/twDpvlw
	 H0N9rE+KxOgUoYettHlT4bl/LZLlOEt37OmJsrTAxnf29xk77r0D+KGbDSfUQtbF4x
	 9UOdeE7iPhcAg==
Subject: Re: [PATCH net-next V3 6/7] net: enetc: add i.MX952 ENETC support
From: netdev-bot+sashiko@kernel.org
To: xiaoning.wang@oss.nxp.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, daniel.baluta@oss.nxp.com,
 frieder.schrempf@kontron.de, wei.fang@nxp.com, robh@kernel.org,
 claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, imx@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 xiaoning.wang@nxp.com
Date: Thu, 10 Dec 2026 09:30:45 +0000
Message-ID: <179689504590.3148.564488611751627459@kernel.org>
In-Reply-To: <20261207092735.3028324-7-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-7-xiaoning.wang@oss.nxp.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Coalescing values lose 1 us on every get/set round trip on
  ENETC v4.6 (i.MX952).

Pre-existing issues:
- [Medium] (Baseline decision: discard; pre-existing, medium severity.)
  If the VF's mailbox query for the IP minor revision fails…

--

net: enetc: add i.MX952 ENETC support

This commit adds ENETC v4.6 (i.MX952) PF and VF driver data entries to
enetc_info, using a 133 MHz system clock. It also extends
enetc_get_phc_index_by_pdev() so that v4.6 finds the PTP timer at devfn 0.1.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index e3aa117d323d5..d0cfe30005e26 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c

[ ... ]

> @@ -3896,6 +3911,14 @@ static const struct enetc_platform_info enetc_info[] = {
>  	  .dev_id = NXP_ENETC_VF_DEV_ID,
>  	  .data = &enetc4_s32n79_vf_data,
>  	},
> +	{ .revision = ENETC_REV_4_6,
> +	  .dev_id = NXP_ENETC_PF_DEV_ID,
> +	  .data = &enetc4_6_pf_data,
> +	},
> +	{ .revision = ENETC_REV_4_6,
> +	  .dev_id = NXP_ENETC_VF_DEV_ID,
> +	  .data = &enetc4_6_vf_data,
> +	},

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. The VF
can only reach this entry when the mailbox revision query succeeds.

In enetc_vf_get_revision(), enetc_vf_get_ip_minor_revision() can fail. For
example, the PF may not answer ENETC_MSG_GET_IP_MN, or dma_alloc_coherent()
may fail. In that case the code falls back to:

	si->revision = ENETC_REV_4_1;

On i.MX952 that matches enetc4_vf_data (333 MHz) instead of enetc4_6_vf_data
(133 MHz). Would the ICTT coalescing thresholds then be 2.5x longer than
requested? Would enetc_get_phc_index_by_pdev() also look for the timer at
PCI_DEVFN(24, 0) instead of PCI_DEVFN(0, 1)?

The fallback comes from commit 72037f953a34 ("net: enetc: add VF-PF
messaging support for IP minor revision query"). Before this patch it was
the only way an i.MX952 VF could probe at all.

A VF can't tell v4.6 from v4.1 without the PF's answer, since
pdev->revision only carries the major version. Fixing this would probably
mean changing the fallback design rather than this patch.

>  };
>  
>  int enetc_get_driver_data(struct enetc_si *si)

[ ... ]

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_hw.h b/drivers/net/ethernet/freescale/enetc/enetc_hw.h
> index 8e6a9d366d404..38c4ae69009e0 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_hw.h
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_hw.h

[ ... ]

> @@ -1049,6 +1050,7 @@ struct enetc_cbd {
>  	u8 status_flags;
>  };
>  
> +#define ENETC_CLK_133M		133333333ULL

[Severity: Medium]
Do the coalescing values survive a get/set round trip with this clock?
ENETC_CLK_133M is not a whole number of MHz, and both conversion helpers
truncate:

static inline u32 enetc_cycles_to_usecs(u32 cycles, u64 clk_freq)
{
	return (u32)div_u64(cycles * 1000000ULL, clk_freq);
}

static inline u32 enetc_usecs_to_cycles(u32 usecs, u64 clk_freq)
{
	return (u32)div_u64(usecs * clk_freq, 1000000ULL);
}

gcd(133333333, 1000000) is 1, so usecs * clk_freq / 1000000 is never an
integer for 1 <= usecs < 1000000. Converting back therefore always gives
usecs - 1.

For the default TX coalescing, enetc_init_si_rings_params() does:

	priv->tx_ictt = enetc_usecs_to_cycles(600, priv->sysclk_freq);

That gives 79999 cycles, and enetc_get_coalesce() then reports 599 us. Any
value set with "ethtool -C <dev> tx-usecs N" also reads back as N - 1.

__ethnl_set_coalesce() calls get_coalesce() first and then passes the whole
struct to set_coalesce(). So if only rx-usecs is changed,
enetc_set_coalesce() sees tx_coalesce_usecs = 599 and computes
tx_ictt = 79866, which reaches this check:

	changed = (ic_mode != priv->ic_mode) || (priv->tx_ictt != tx_ictt);

Wouldn't changed be true here? That would restart a running interface
through enetc_stop()/enetc_start() and store a TX threshold that is 1 us
lower on every call. A manually set rx_ictt would drift the same way.

The existing 333/400/500 MHz constants are whole MHz and convert exactly.
Would using 133000000 fix this? Rounding in enetc_cycles_to_usecs() (for
example with DIV_ROUND_CLOSEST or DIV_ROUND_UP) should also work.

>  #define ENETC_CLK_333M		333000000ULL
>  #define ENETC_CLK_400M		400000000ULL
>  #define ENETC_CLK_500M		500000000ULL

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207092735.3028324-1-xiaoning.wang%40oss.nxp.com
