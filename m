Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404240;
	b=ypM1uVUvK2+mmt6Jlca7izzBOeatG03csmDaPA/uczvrzTc9Zh5eBieZIIZdeoF74yJP
	 HB0+lnvWhF/GvpBCtCxOwnvslxlm17eWVw42nObElla746aqSwxviG9OnG0ZYSqp+N02I
	 HTqKrtaEozq5Y9HONy7GEVxairykboXywSaUtSbCBAoAp4BucvAkP1dnXKFF4xcr4mzpt
	 jMSMjPUMaQNm7iDHBlGK3lH347b/LX33ai0VB2Sc0aBNEk3NVXMROeZiWxxO6+1rjPFqQ
	 F43NSu0FCrMgynf3zA6Q7BhIy5BANguxOyad620IsDRrdXatdQMfXhuMmkXBsUXu9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404240;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=J5xx1sQ/dZAOKHB0p3dEg5LN76TUTGM4n4uqcq2nYRI=;
	b=m3XE/r1mU4xF5kaZQWhvFL2sPGa8P2yvohPD5Z3rxHfyeXUMJYt187NAPz1SZ43F3wUc
	 935Qzxh6QvAQ3Wwo8umiICiVLKCg9FyPAJDRoEzj9DWdQd9J/RIfXS1cv/Xt++fJn/5zv
	 KWOMASqU0dDyRxVXEqi63eIrVHzji4G6BTT6a6LEenmT2k5HYJGTh8DJC2uIItU9mZaMW
	 oMzjDr7/c38WpKElEcR9j5Pwbb4lY1fHfPvo37f1Yom4uczImb1DvPR0aY6vY1ycQvQpv
	 HoF099cU9BMVTCv0MiKY38rYVnfWjXpX2J/GAvjKHuw0hlvDHeTmR52XzSAAb7Idgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=DdHoMlCf;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6D0606A31D;
	Wed, 16 Dec 2026 06:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=DdHoMlCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=J5xx1sQ/dZAOKHB0p3dEg5LN76TUTGM4n4uqcq2nYRI=; b=DdHoMlCfjuAE2/ieK1MeR8R2AO
	yzxb1sIKPrxpMJcnBsGW3Z7HBLCNU4bqBpHPac7SHHgoRl5sgnHAwbnZ80LetnoPQLGCE2vvZfa20
	wqQpt7fi6l5KLjxONZhiG5YEnQZSwP52Vsx0Sdv5Hjofi8KAv5HcRBAiivuGxdttl4KD+TjTDWsRa
	GZMBCkc2soY4wlydD52S/ZCj4Y5UjHuPF5bk+xL8ruWBl9nRzuUqoNrySpqluMQSdYUFFe9SwAVkB
	cP1n3G9IIEIzjVyrzoHfs8egVOKK9ngzKbZmx3pB2JUkWzJIS8CDF5mSd8w8gIOUiAlJ/jag0Q2AP
	xGul+VRA==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:34452 helo=[192.168.69.52])
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xdiwv-00000008cUl-3dum;
	Wed, 16 Dec 2026 07:57:17 +0100
Message-ID: <d245b1a1-17d3-429c-bcce-0192effd6dd2@norik.com>
Date: Wed, 16 Dec 2026 07:57:17 +0100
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
Subject: Re: [PATCH 1/3] drm/panel: simple: Use datasheet timings for POWERTIP
 PH128800T006-ZHC01
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-2-andrej.picej@norik.com>
 <sashiko-outbox-255968@kernel.org>
Content-Language: en-US
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-255968@kernel.org>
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



On 8. 12. 26 09:14, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> This fixes the out-of-spec timings introduced with the panel entry.
> Should it include:
> 
>    Fixes: fd6aa8f2dcb7 ("drm/panel: simple: Add POWERTIP PH128800T006-ZHC01 panel entry")

I left the Fixes tag out on purpose. A stable backport of this patch
without patch 2 would break the i.MX8MP overlays.

> 
> [Severity: Medium]
> Does changing the typical pixel clock from 66.5 MHz to 72.4 MHz break LVDS
> output on i.MX8MP boards with existing DTBs?
> 

Yes, for the three i.MX8MP overlays with this panel, which is why patch
2 updates them. See my reply on patch 2 for the merge order.

Best regards,
Andrej
