Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865256;
	b=GLczEthyZVvozSdCCooJ1kGtBe4bUopC9H4Rj3FnSpEcSZNj9Gpj3K3ZdOUdx9PcCAAC
	 fgg7AZq1Z95ZOqQySEEnuXYlSxm2RtOkyCYaUxpegDChnhAeKdMT9svXbBNPrw3f8krm7
	 mlaXUk9uOgXFKOhxoL9JvRWKnQUQtm3j6n7zBoJDUIhBR5x0sJ97/r9tiTm/ET5SOjvEx
	 HoU50FhgIKzBkrcE9fG7voV45G6Rcb3rT8uNwVfWnKxYifxFA4zb5hURyWAcx1n8eBD5v
	 Pcgk/yvI2bBO534yt7wJKV6t1qymQf9Wu+ABbSGFHLYzM4jnnLoiMOPS5Ktas3gV6MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865256;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	b=q9waTWU0xTLJ6uG8zemFnLnfW8ajnFK57Vkn1VFyoVFaDiAH5hnrNoGoGbxwCxvYv90g
	 Tm628amwNaaZSNzWctDkD9xK4rhyEOBiuf0H6ZgQwGXCGgu7q7dQ6YWe+GJshTGW4uSLW
	 xs/tbOlCUUIy15YSsrJyLXNBQ+Oz4B7/DXHoCdJMfe7RcfeMTxwufeHpMZipUS6RJSZoz
	 EzkoB9MIPCJZHLn9OXC61M9txlpB0zphGZM+TjDrJE+1dGQWfb9F0EoR7mOGfDHtwtWn2
	 IJthCagsEG2u8lsB7xDeOGhPLKwBHBlfoddoRjBByl2ZjIO5cXWFwshaEcBdlZ9S4BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8;
	arc=none smtp.remote-ip=103.209.128.124
Received: from mail-m128124.netease.com (mail-m128124.netease.com [103.209.128.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1A2606A31A
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 01:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705e24cbd;
	Thu, 10 Dec 2026 09:14:05 +0800 (GMT+08:00)
Message-ID: <9e980b9d-5f94-40d7-96bc-9d7751f958c9@rock-chips.com>
Date: Thu, 10 Dec 2026 09:14:01 +0800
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
Cc: shawn.lin@rock-chips.com, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
To: Bjorn Helgaas <helgaas@kernel.org>
References: <20261209235701.GA1694774@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261209235701.GA1694774@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25d83c09d03a4kunm7d08732d10db9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ04ZSlYYTU4aTRpOQk
	pKQ0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MEVJ2WJ8MBGGoSDiI0df5+rUujV2Q85MkPIDtC+fhX6NT/Bw/aQQJDgNR9RLcr2EAYuZJsXax9Ox1dFcotbbvHITne+o2kVoPO7qDZL0BAMkJuBxo6cXq8K3f1h9gVATWtV7r4GEjaqSOOtmr/ObLO2Meco7y2A3Nsk5vra2xJc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	h=date:mime-version:subject:message-id:from;

Hi Bjorn,

在 2026/12/10 星期四 7:57, Bjorn Helgaas 写道:
> On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
>> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
>> callback but ignores its result, so a platform that fails to send
>> PME_Turn_Off still has the link brought down as if the handshake had
>> completed.
>>
>> Turn the callback into an int returning function and propagate its
>> error from dw_pcie_suspend_noirq(), matching how the generic
>> dw_pcie_pme_turn_off() path is already handled.
> 
> This tells me what the C code does (propagates errors).  What is it
> telling me in practical terms?  How will a user notice this change?
> 
> If the PME_Turn_Off handshake fails, we previously ignored the failure
> and brought down the link?  And something bad happened because of
> that?
> 
> And now we don't ignore it, so when the handshake fails we *don't*
> bring down the link?  And what does that mean to a user?  System still
> suspends but uses more power while suspended because the link remains
> up?
> 

"handshake fails" here doesn't mean "the endpoint didn't ack".
The callback only reports whether the controller managed to *send*
PME_Turn_Off at all (Rockchip step 1; Layerscape PF_MCR_PTOMR never
self-clearing).  A missing PME_TO_Ack or L23-ready is separate and still
non-fatal, just logged, per PCIe r7.0 5.3.3.2.1.

Old behaviour: the result was ignored, so we still did
dw_pcie_stop_link() and completed the suspend.  The bad part is that we
then power down the RC/link without ever notifying the endpoints.  On
these platforms the RC may lose power during suspend, so endpoints that
never got PME_Turn_Off see an abnormal link-down and may not come back
correctly on resume.  The user got a "successful" suspend and a broken
device afterwards.

New behaviour: the error is returned before stop_link/deinit, so the
controller is left untouched (pci->suspended stays false, and the PM
core skips resume_noirq since is_noirq_suspended was never set).  Since
this is .suspend_noirq, the error aborts the whole system suspend: the
machine stays awake. It does not suspend with the link up and burn
more power.  The user just sees suspend fail.

This also matches the generic dw_pcie_pme_turn_off() path, which already
aborts on failure (-ENOSPC/-ENOMEM).  Happy path is unchanged, and
endpoint timeouts keep the log-and-continue behaviour.


