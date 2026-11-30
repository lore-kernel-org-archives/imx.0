Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063462;
	b=ODZzcmhx1owqHWvbYXfH8x4uZkbiHIBqC5eFoWeWGn38nXMnsCiv2L8WvteUaHaLWWZL
	 LVtjYu5nt6GU8cLDYjAKOulKmrnYXQ5S84S80xBto5JgKZaa6iWVC37K66FV375X1ZCwu
	 AxHYO0ahc1dUQrGsCFhLfNNqpzGWSTVjL7Kg+uj1upBNTDHO/lKkmqocTxPfcz/8yQjlo
	 MUGLSm96mSpBuTPP5Z2i7hglpnjO1FaCCA/QDWH6TrmUMkCzGm1681L/19YIErUgp69QT
	 YtSuuu38CohBVEhIxM4k1XLFLjMDBB/Bjo8doK4bGTyWzcgaEG0BxF7hOiQDP9Bkw1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063462;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YxxF7/jxCQerhrpOuOxmNT9Y7HflEyVGELKOPSQbVOw=;
	b=q/ibcDQZS7lYG4j41jwgknZxSYR0yK5lkDEH7STDmX/U9Tjfvi82ljc8Oy2eiAQYGtUN
	 +odHl6MdNijHgbbIJ3B2BagzEvT95/o39BLomB50DFLg46JsMUNiZBA7KLd3DIfOFpB2n
	 OHMujYTWwsdIM6gwaVa0mnq8NqgTz6hp9Bf2DQ1tj+mgGpcqfvvRnsOR7yGUKKQE4nDEf
	 zqSliYML3DmAKv7mzlIFwsMta9z+mZsDvJu9DblkGkaNltmqQrbx/65Y5jyH1pOZs3TID
	 6RTI3ZYir5Aoea1Opx+cxtwyFCRR/qU2aWnB9I97GFYWMiEkPIPfJRhXGKlOH6OpULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iAhfh+K3;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C435A60A3827
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 18:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C435A60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iAhfh+K3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063460;
	bh=RNqv/fwWpsRuv3KfMx9uQIvb2WFaD0v8iw1LWd+DjjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iAhfh+K3XyQ0jtQkhW+lOt5mIe7A4lWZZ3MCkMuqkZfdhue6di1uR+5WjAiRjwllm
	 ylKddOwIcUqUzdOowJDQGB+QBiTcj5Xnw111qjxTu1sQ1NKqTve6peOxtlmq9A6Ina
	 uCttA36D+VGUDiJyNJ5Q1cKSV6I/f48y5UM6KAAxicBHV69+zPfpLvWMQ+v+jUuJXu
	 CGOY3NNa99vFLJGEnqgyA/zNTzGoQCl4PsZOgRyrrmw+AYuUD+6QGtcigYYp/6mh0E
	 6xy273pfDJxf3V8nM/Xlq38Nppllh6x+Cura5kn54rEkAFtwE+PKJYdGNkyDwFkd/B
	 NUe/gsgmev9tQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6086817E14F9;
	Mon, 30 Nov 2026 19:30:58 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Ming Qian <ming.qian@nxp.com>,
	Ming Qian <ming.qian@oss.nxp.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Zhou Peng <eagle.zhou@nxp.com>,
	Elliot Chen <elliot.chen@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-imx@nxp.com,
	imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: amphion: Add V4L2_FMT_FLAG_DYN_RESOLUTION for VC1L
Date: Mon, 30 Nov 2026 13:29:43 -0500
Message-ID: <179606297694.348956.4242851463557172195.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260929-flag-dyn-resolution-v2-1-ef29487f7215@oss.nxp.com>
References: <20260929-flag-dyn-resolution-v2-1-ef29487f7215@oss.nxp.com>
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


On Tue, 29 Sep 2026 16:30:28 +0900, Ming Qian wrote:
> The amphion VPU decoder always emits an initial V4L2_EVENT_SOURCE_CHANGE
> event after parsing the resolution from the stream header for VC1 Annex
> L format. Without V4L2_FMT_FLAG_DYN_RESOLUTION, userspace (e.g.
> GStreamer) cannot determine that the driver will signal the initial
> resolution, causing it to skip waiting for the event and fail to set up
> the CAPTURE queue properly.
> 
> [...]

Applied, thanks!

[1/1] media: amphion: Add V4L2_FMT_FLAG_DYN_RESOLUTION for VC1L
      commit: 04f3c54d440663c08e8159850492d563dd7ad708

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
