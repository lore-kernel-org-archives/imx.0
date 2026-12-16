Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404315;
	b=RIm3G06ZoA2LMERTN35trDOU5RztbbuBY+DESmOyghoykUBRXPLgBgcx+nhzy2l8uq3B
	 73zSTKiJVuVvW1aLluApc+m+n9yR90u8wnQaqKcUuYew3LKYQ9y6XY3HEtPLvOhEt8CDc
	 1oGYKE8ei/HJHSy2YEqb1V5Up3SVctiYCeTmjgR2yoNj6DCOZTnbamVYmLSE63jGKNjm6
	 d2RDSSC/mW/1ryTcH+wm99czt0neK+os2qcBPBx+kMVSb07YPsf6n9oilD40AL3EINZSL
	 9AdUId//diWaaAfgY4JxJCGLG7iHUWWg22Qsw6819X0WJfGhbK2WeuLC2rJrsDhmhkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404315;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=+Qfg+v9zcm2vpbeZDkFrJ+zaaIRW1lhOiQX986nxU9g=;
	b=rWBZ+ksckcw6rG18BLkfP/sMPtWJ2j7suOmccnlZLsbHldlcje2XdWIsQeVsA5Sinvqk
	 DfE3tWNZzr/EfM/gwgMjUrAo69Mzz0gS+PE8H51gncZrZn/BrxqHOTYjohQfWX4vEWWFw
	 +SNrvaV0rJQNfXNdzqGqW3GXIczljw9k1wNpgVDm6a5xdK6INQjMszY5LDN76NxbK08Go
	 +d/PTVROv+dyWjctLNTnARihkosQWvBScd4fuPgw0eGXddrq68ryovXbHYaBgbbQ8WTId
	 lYWoTHWYfyHYjX+J/FUZfSgs6U6XlxGbPQrcAPwCeH8hpnkNJ8zXXEh6QS1qaPkqEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=A9XYMRtH;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0FA606A692;
	Wed, 16 Dec 2026 06:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0FA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=A9XYMRtH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+Qfg+v9zcm2vpbeZDkFrJ+zaaIRW1lhOiQX986nxU9g=; b=A9XYMRtHyWsUs8fcZkW/Rq47kL
	dzT423D7T3Mv0lhUkrMQQoeU5heBYe1EBERNSDL1JxXsmbeSzCUFRR/uLUq7OCB8j7VBRy/cOMtaB
	F4ukmLdjLr1Gf6uExm/cGpSmyyKBS4YXRdoUqqsQJdDSET9bPxEqsJoxyYxMwZCA/r2kIMxFK7mAU
	CyUhJCy0fRDtztWXJAes9Oq1CLMV/uko44rKxPt8zAkzYTGI1uJmgQMZTCZqwRWY3ObO/7bTV148T
	bQBTSJMjd8+eBLpni8JNSmHIkixaTrF71v/9JgMCbF8Es5f8phxofhn8LjfZIW7DN8vrGy9jQWbMn
	23LZrBDw==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:58774 helo=[192.168.69.52])
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xdiy8-00000008cY5-3HtF;
	Wed, 16 Dec 2026 07:58:32 +0100
Message-ID: <6cf156e0-3c48-43de-b9d7-2fd0de0811da@norik.com>
Date: Wed, 16 Dec 2026 07:58:32 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts:
 imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display glitches
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-4-andrej.picej@norik.com>
 <sashiko-outbox-255962@kernel.org>
Content-Language: en-US
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-255962@kernel.org>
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



On 8. 12. 26 09:02, sashiko-bot@kernel.org wrote:
> 
> [Severity: Low]
> This fixes display glitches on the PH128800T006-ZHC01 overlay, so stable
> backport tooling will not track it without a Fixes tag.  Should this
> include:
> 
>    Fixes: f7a77fb14c7f ("arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006")
> 

No. This patch needs patch 1: as long as the panel has a fixed mode,
panel-simple rejects the panel-timing node. Patch 1 has no Fixes tag
(see my reply there), so a Fixes tag here would only get this patch
backported without the change it depends on.

Best regards,
Andrej
