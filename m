Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287704;
	b=rn/9atq3BGWwFh5wYqzdr+ZDPBPDU+v9HYPkEg2imwNj5Nsb8DwtVUBH968+IuirC9hN
	 mglZZPU+Eomy3NAvc56CTTu2mlLqF85Nm+YEQooZCLyKD6D1vFEMIZetfZjULtXsyyItl
	 +WO0wg+qEq4meu+ag3+G86Db25CobLuFwr/FSdctxFxg11XWzKneLW3uhpVsEGP6Lz5fc
	 2a+BrJsf2QKwLWm1ZfsZDZSNMzCrU8NgPIuor/y2rFNN7M4U3N6OLRqt1CnETHMLvtpBQ
	 NsvNWzohMAPyPt4E+jP0BzdOvIu/fhZzMb3nHDkI5NQqVcnkc/kkkmLAoy1N1yeBqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287704;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IkLfL2ASezXPGqVt96K+rKzygrTyq/y5Bn/y49Dh3Kk=;
	b=b2k7bZCpmafGn7X/OhsMXQ2I/XX9IoH7ONWN3+0xS5wz6LUXaE+nSQraWwx16ngi2hUG
	 l8YruKgWRdwi9YDMzGIN2TiY934xFnolae/c97AuTBknlIgmTCLGPsSMue6ayUGnsP1jS
	 js0CbPvlM7LqaJS6tqkdItzIEwrW0oEUFnkde34uLZNdMwJm+NhCvUwd4luM7nZauutoO
	 hd0Wi0CgpvpKACoN20qmk4soGJQCR3hWe1xoHs/Ig86HN1ghaZCC8nr1IFwTx3ScFfrFl
	 sPmAnvXulOixY70iSyAASgK2HCn8bG3kAqG5cDdvXmkw/ranwSHOpmBky+GfRNy0nCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=W0JbAu+J;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E82A606A324
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 22:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E82A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=W0JbAu+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:From:Reply-To;
	bh=IkLfL2ASezXPGqVt96K+rKzygrTyq/y5Bn/y49Dh3Kk=; t=1797287704; x=2112647704; 
	b=W0JbAu+JaueHqjpZetgZBjkpqQniq52ye4sHI8PvHUA0z3eQiH+ixPn32Igau4wefP0NWkC8KdJ
	FAN/BYdQp73VybYzvOpucaUnO6WEkAkVCfuNu6j7B+IcKDplxOqNeaPtDM7MsoDJLqA4HgfthxBQ1
	a61OWMRiswfsPgccgChb211dWPFVTsWtzfjqrrFw4dDGrfj+3tGpcXslig2iCatBFfG2T/AqXxDM6
	CFXqZRVm2li1dKGL4Fr8R2Fwn7tYS8OlvJzCx0P7F5akiX9LHpveqhF+1uLudxLEMcOY5oX4YBSh/
	f2KvvtygZocmweA9CYAhLRY6C0RPFIgF/U9w==;
Received: from [179.105.94.163] (helo=prince)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xdEdB-000000065vR-3uLB;
	Mon, 14 Dec 2026 23:34:54 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Frank.Li@oss.nxp.com
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	vkoul@kernel.org,
	imx@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] drm: use dmaengine API instead of raw function pointers
Date: Mon, 14 Dec 2026 19:32:37 -0300
Message-ID: <179728755179.1164624.2740498315325760488.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
References: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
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
Content-Transfer-Encoding: 8bit


On Fri, 02 Oct 2026 16:06:19 -0400, Frank.Li@oss.nxp.com wrote:
> Replace direct calls through dma_async_tx_descriptor and
> dma_device function pointers with the proper dmaengine API
> wrappers in vc4_dsi and omap_dmm_tiler.
> 
> 

Applied to drm-misc-next, thanks!

[1/1] drm: use dmaengine API instead of raw function pointers
      commit: 6f4d00fc3aba7be2f4dbb8fdbb03b8791844b66b

Best regards,
- Maíra
