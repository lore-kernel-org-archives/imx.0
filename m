Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404047;
	b=gAOZCt+H4+UQs6cAm7kDoh1216KesEM01CIee9eCGNBKH0B/jPkcFk/6hSbdTgqS7/gu
	 6wSV5Dlv0O8PFNVO76Dvc67XGinK8vu6iHgVRRzJEqoBFenN/E63w9ULt/RqAZEJ7/GRi
	 Zbq85kwv7YmPyLzYy2yI+Rz1BvKgWZl/kb7dqesOFSIWRksUrpH0bUMWXG3mZvSb4boHA
	 e2ozSqxIYMN+D3/G8t6srg/gOG1lqbhpNRf/H7FAA3cxLZ3OVNrfok7ZiSrgxqUF2CMUS
	 uvR+inJFnI4kKyXGMXJBZQ19LeOJvoHW3cBqL1FWU7OAh7Mz1gdFCYoyDLLTFIPCMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404047;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=5MFWw42KF1/NmuvfkbJ+vRpa37qXQ6oqdKma4y3ROGQ=;
	b=AK2N78aLNcO/tz9azCnp2QO6zOKEP8HdfKGkz7rapm7zfoRD3iWYHkhRIuneywBcLTh+
	 vGfS5lN2yB4ek0gsMnA8mZILloT9uISqvhOkFgEB4ZbPkIX6dvc/FPYB1I6qZj340kPh4
	 Vz+DHOgTj71dQcCx3Hm5JLY7sbH/8o/taKhkzHq806DJwM08EAJ0GX1pMD7D2Npo+Vzpa
	 RHrbyfcRG0NFcCH2joUzORf7LgjyDV+Iwxj6/WNKQOfleUvRLCqHQGL0/NQ8WsGq5Blhe
	 Jq1sf+oC1sIgxpgIX7L8Q6C3JkKTjgLcZG471cPJGq7C0advluP1e7dFmFvUp/sarrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=f5+0vnlG;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7A8606A320;
	Wed, 16 Dec 2026 06:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7A8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=f5+0vnlG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=5MFWw42KF1/NmuvfkbJ+vRpa37qXQ6oqdKma4y3ROGQ=; b=f5+0vnlG5e7YcXqdtHMs3qsJll
	SpXF1DLbuV/KaRBaw3DRzxgEa1Iok9AI7Vir0zicgwC19YomJ2RwSkX6yWNB5rmM2ZGPifKYToNw3
	adB7ynB6IbMW+YGneVJoy0nruYUrxIbVvAozDgf4ltv92DhySapmkG5nESoxA/GsMUR5M5es48evn
	o17G5ZvugLFuA9oDIPSrzEzwv9kQR7RQeObZAnmy7yPQp6Foa41Zd9peXd3hcOkNFUCcwBkxcuMsB
	ilbdZIVSSVZW2P78fheR6UOYzKIzQXJhO6MbfJlI2TTdgfwdINWP+ZyJq6Uw5U+NYE+yGxXxJkpin
	8ShsIzcg==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:42754 helo=[192.168.69.52])
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xditj-00000008cH9-2LlW;
	Wed, 16 Dec 2026 07:53:59 +0100
Message-ID: <370b53ef-30ec-41fd-a801-5c25533c5a16@norik.com>
Date: Wed, 16 Dec 2026 07:53:58 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for
 PH128800T006 panel
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-3-andrej.picej@norik.com>
 <sashiko-outbox-255965@kernel.org>
Content-Language: en-US
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-255965@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 


On 8. 12. 26 09:08, sashiko-bot@kernel.org wrote:
> 
> [Severity: High]
> Does changing the assigned IMX8MP_VIDEO_PLL1 rate to 506.8 MHz create a
> bidirectional DT/kernel ABI break across all three overlays?
> 

Yes, patches 1 and 2 depend on each other on i.MX8MP. With only one of
them applied, VIDEO_PLL1 is no longer 7 times the pixel clock and the
LVDS output breaks. With patch 1 alone I get a garbled image on the
phyBOARD-Pollux.

The affected DTBs are the three PHYTEC overlays for this panel, which
are built and shipped together with the kernel, so in practice this is
a question of merge order: patches 1 and 2 should land in the same
release. Patch 3 also needs patch 1.

Neil, Frank: one tree with an Ack, or both trees in the same cycle?
Whatever you prefer.

Best regards,
Andrej
