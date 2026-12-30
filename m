Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642663;
	b=b07O68/+0aOsfOFSNk/HYKht4OObRlDSM5AxsNTQ+AwjCWJR9sZzXoIhdaWsuUv2dVfw
	 3oQjHHN49uhzvkr3ddsx73jNcqSzaSv/3CcOZ4P7z3Drf+G/XS+wTpxorpQqw2ddZFZnz
	 OKTFzct36h0qmbzOeFOGm0GF4UVFGPjeNaWqJSVayqtpUbMJiKZ7Ia1sY05WHbCGMZAaj
	 z8AR0WNs1JcU+FFdsizb1yMXPXSyFIzJ7yRhvWLwZjxthUEJdRsATC+/CtGSh+1OmypGl
	 q72fdXpgkqUSOzTcM9v2DcpmcDoEqggsjELnVaoRJumEoFZkN/LSdeHn4PL9A9NS5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642663;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=0/dXJIz0n5/eqE1OO0C3bZ1YARwwcO5BvPa5LoBXId0=;
	b=WZsp50/Ylk5XJTQJYpRR98HxH/xhuRlCVC3Qs4qd3ZIANFgmx8vpdaMqkoJeg9kyj7mU
	 pWajiFEdByXlukD5TWs9I6K2x5isJIrahBcaRE6SJmKXYl3e7zMzLDsdZgOVtu3B5K7zk
	 CcLaLPTIz9QbIRclnTznSdamwcwLTy4dqGBtLC9ymg9Mhy2httpt/MWmCfrw3841dPAtd
	 W8kZYdF33kcgNHQBbovszZZ00JYa5tH3mEiQVZGQgacXUUo+19i1ZSohc+9D7m8BeLhiu
	 9yii9J92j/PpoemcbyVdE7hRU8yx9udGvDzRBsAhumYm83VXesl8whXKcdSqAlrgpcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=LWoLt5VD;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FD3606A684
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 14:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FD3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=LWoLt5VD
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A75B10CE93;
	Wed, 30 Dec 2026 15:57:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642657;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=0/dXJIz0n5/eqE1OO0C3bZ1YARwwcO5BvPa5LoBXId0=;
	b=LWoLt5VDDZ1HObYoiTo3VKs16a3OOdL8x0+zl3rCJ/xoEqHrfFlLGcTfcVEc31lkGQR9oO
	UYtDVRB5zWWNCbmdkyN7dGb4vpS60DkFoiSD2AeWHLLVljjiNx7loXcyV+oZafz347ldw6
	aYwOllYqmKypmLkbRN0yF6WQMZJTVnRuHitEBBlec7W+8N9o3mL5KdwExb/Fy0OURTLT4G
	5TfSiFkygoIZehWwBJTgVP+bWeQvW+gyP+GcOXVmTl/HZQfaf4lAnKX/Bc7vSRTNzGG4Yl
	l/78S2N14SMqABUGfuYPnXe+wOuI7gHV+gKwKJAQFL8CBkvSMxINYMxFDwY1hw==
Message-ID: <7c5d1290-f651-49a8-afa0-87698cc7286c@nabladev.com>
Date: Wed, 30 Dec 2026 15:57:35 +0100
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marex@nabladev.com>
Subject: Re: [net-next,PATCH 2/2] enetc: Make eMDIO MDC rate configurable from
 DT
To: Vladimir Oltean <vladimir.oltean@nxp.com>, Wei Fang <wei.fang@nxp.com>
Cc: "Frank Li (OSS)" <frank.li@oss.nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Clark Wang <xiaoning.wang@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>, Conor Dooley <conor+dt@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, Frank Li <frank.li@nxp.com>,
 Jakub Kicinski <kuba@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 "UNGLinuxDriver@microchip.com" <UNGLinuxDriver@microchip.com>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "imx@lists.linux.dev" <imx@lists.linux.dev>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
References: <20261016193344.115518-1-marex@nabladev.com>
 <20261016193344.115518-2-marex@nabladev.com> <atKDNdxl0w65s8yQ@SMW015318>
 <DB9PR04MB933217F7ADCB6223A44DACA7889A2@DB9PR04MB9332.eurprd04.prod.outlook.com>
 <661412ff-3942-4d1c-be6f-1ef6c54620fd@nabladev.com>
 <AS4PR04MB933821150913BDCF35C4827F88982@AS4PR04MB9338.eurprd04.prod.outlook.com>
 <fe920b05-6d89-4dc1-83d3-0664fbc2e00c@nabladev.com>
 <AS4PR04MB93389CB9849950CFD78411DE88672@AS4PR04MB9338.eurprd04.prod.outlook.com>
 <ucqfjqsvvnxp7csa53lsbtxxeti4n53wdrybzuemargqkt556y@amr6rfv5oq4f>
Content-Language: en-US
In-Reply-To: <ucqfjqsvvnxp7csa53lsbtxxeti4n53wdrybzuemargqkt556y@amr6rfv5oq4f>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 10/21/26 5:15 PM, Vladimir Oltean wrote:

Hello everyone,

I apologize for my late reply.

> On Tue, Oct 20, 2026 at 10:43:12AM +0300, Wei Fang wrote:
>>>>>> For ENETC device, we already have a 'ref' clock in the enetc node, so
>>>>>> devm_clk_get(dev, NULL) may get the 'ref' clock rather than the system
>>>>>> clock of NETC.
>>>>> Shouldn't the clock be described in the MDIO DT node ?
>>>>
>>>> The enetc_mdio_read_* and enetc_mdio_write_* interfaces are not only
>>>> used by EMDIO devices, the ENETCs and NETC switches also use them.
>>>> NETC switches and ENETCs can access external PHYs or internal PCS/Serdes
>>>> through their own port MDIO registers, instead of through EMDIO devices.
>>>>
>>>> Your first patch only modified the EMDIO binding-doc, not the ENETC and
>>>> switch binding-doc.
>>> So I need to patch also
>>> Documentation/devicetree/bindings/net/dsa/mscc,ocelot.yaml ? Any other
>>> binding document ?
>>>
>>
>> fsl,enetc.yaml and nxp,netc-switch.yaml.
>>
>> However, once again, I don't highly recommend adding a clocks property to
>> the DTS to obtain the MDC source clock frequency. My reasons are as follows:
>>
>> 1. The MDC source clock is the NETC system clock, which is a fixed configuration
>> with a fixed frequency for each SoC, hardcode the rate in driver is simpler.
> 
> In the RCW project (https://github.com/nxp-qoriq/rcw), we have for LS1028A:
> - R_SQPP_0x85bb/rcw_800_sdboot.rcw and R_SQPP_0x85bb/rcw_800_emmcboot.rcw:
>    set CGA_PLL2_RAT=8, giving 800 / 3 = 266.67 MHz.
> - R_SQPP_0x85bb/rcw_1500_gpu700.rcw: sets CGA_PLL2_RAT=14, giving 1400 / 3 =
>    466.67 MHz.
> 
> Apart from these, yes, the other RCWs do set CGA_PLL2_RAT=12, giving 400 MHz.
> But the statement in general is false.

I have now submitted a V2 patchset, I hope it is a bit better than this.
