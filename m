Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241575;
	b=Vwor7PH4p7VeDwnWdInIN3CPggafGbXUaYkJlrc9G8FkbOdr9ietarwbQdW6L8grBXzH
	 /fEfgSD2y1vmRDhZFxmOWSGx+24bysZ0/KUKCkfCcMwx7/sF8M64T5xVDq3lcQMiDGCn/
	 hQmle90AXfTMKQU8DbJ+/P8EbMJT6ym/wb5t/GdQm+zY/WUPuPmpRNy7hgsZVGaJ1Lw/2
	 aF4vv308cLZpIJZMWQvWZWsxmSc2BLszcO4t5T/YyQy30w8f0AvJ6aZC4T1tXj5kf/cUi
	 2yOIE7b1/4F0K4n2h4cOZaEKYU/qqeDACcsPUdL3d91tzYhzwFJcgOrNSxnTrFzfVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
	b=J5E0mZBabAkni4wEbbfXSrBXkla9iDQXwF5yRo9KkHUyM2nYyUBviJkEkFp3OtIX/nln
	 yQ4rBLy4dhnyZz3vGrNwbobW5i6AbCIItbTSr0D+fsqAFmo1FsZFmqFMocRM3Q6PtgJKE
	 ap2wkOoCt5mFZClty1kFMbuRETSORt48YxfKwdFJi7OYuHpn8gbx7LAeKw9eF3PYhCmIi
	 YJfmSqzsHp7ZMi6xZXMdBvUueYhjDND1qkDwmISh2aOghOFMNjDYaxrHF8U223uMTxpHU
	 TAv2feU7dT3AgCOnLVmaUzPx5/djjFKMIORKNILT4bgKOQLzzEY034LE1NwkuNH3Hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9eLcLlf;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042C2606A31D
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 09:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9eLcLlf
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1727840f8f.3
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 01:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241573; x=1797846373; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
        b=u9eLcLlfTp5CvGR1bW2b2N0ZS5mHq/uP+GCjmjvw7LnWhN/2heB08US8NQVZQBOxPV
         CWMqyx+irJIObUeJ6R2Ql6/giBS87jj33w3ESqR804Waf/0om2GWq/wCXe9oFXwxkbZk
         Aibi+p2lKIdgpAU2LfDDCcQoW14IiPOSJLs3eepaqk1OhEZ++y2FYODqpcJT66DJS2I9
         Ad0mAqlyXgJWf2ytZLLZror8+1gSR591eNfmsK39bMWj/nLrn4VWqln4Dq/Osp8Uu6N6
         FWlvwxpwx3wPXDDuKm5XPaWDpEbFqfgaVFrh/AqX3u2V0GhcuVoT9/3YYN0zTsgIHvp8
         csgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241573; x=1797846373;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
        b=bOD0eyliXuIkUkd538mLgEU1gu5CYU2I1yDMSNKeTuqRb2uTAbKHxV8Ctqv7+3K8Lx
         wBeTlKbFs+uISwDLr0t+Stm0QAUI+UGC2I9CIwWpplQUpicXNADBEOpnkiqNFSiMw2GJ
         U4x7dUOTfTMYVecb683MNtS1gCZEI0PZwPkmSl6XeMB9tMB/Rgz6b/3KwtX6JiibUfRF
         iD7s+l9klUAS12YOsbiiZBaK3o3P3CApoOLsvC6AkMaUe5RnNT1wHSuvWZxTRjQJo4id
         7550gZISBKG6KgxKWigkfVIVZAc0EbH3wL/MvJPS9ls6kYw3Spl5AVTdZ+mrmy6XBv1z
         uQGw==
X-Forwarded-Encrypted: i=1; AL+hErEZeJnP4SfGJZzF8a1aWYOa8XSiOXyjtAsMUaPkmQp8J5Gk+4CIypAy8ih9byjLptlwHDg=@lists.linux.dev
X-Gm-Message-State: APuU4Z8p/21BVaZ1DPjNbGEl1cJgsgrAtGh96ckgYM6vC4S4I3fUOyb1
	A+PRiAz80sm3sGLjPlx25y0CqGRJeDNO2jBhbQ96gJP7O6V+jC1uj9AMUIgJbg==
X-Gm-Gg: AZFdTZfJToHF9zxCoqQ9tdzReH+lLYIwOA6TFaGJm9kvhZTyExRIC9adrlX96Znhcew
	Ai2O9uoYtI+tEEG6lW/Mv/0LPddAlhzDHnbydYwJOPi1DMkm8j9XCyglw8jBzWJUPlEGQ92UuVj
	XnTisJHAQLhK+YFRpIMTOP9o53NqacGSX+2zZZc0bWyzaLYdSo11dRoPla7t9lcf29gie25v2m6
	GJfzBKxJM3BBHZetcyMsHOeRygOU1NeXsxGmOV+Tv1MDTqgnmypJJH52slRzyBxy5IRh/v7LoRI
	dGm3ppYjzV7yh/ihR+aCj2BW6j5im7RQPAo60dyqqULkO5iPiMtstG2eJjAyIU1cNqTJjhLDeQI
	ZqT1f2y7f8BqJGdTltYJei7NVAGZeo7uxZdmiZEqK/dBFbqVjyVLinVZoZLsZFGExXV1EQzPTBN
	i3slD0uJcNXdtwGnUyr3vS8qEOeNsBJQNpeZALNTLh+RqbqbctPGvjnfdJleYHMh6vPKNcq8Qhj
	PcpsmF1YqkEYHX7dtgRXhjquuL5cmO5oL94DpuYSX3phgpclQn0aBKpQVqMaBRA2fLPqiLeW6OJ
	EbkPHCde3+r1Rmi+sRDAv3BKLqsA+5nlY1CaBzs5xQZ8fCjcEKILwGWapjzh11QvzRidZlke5tg
	jxH5Z1HISE9IsJ2OSd9ejfKcrhTRh
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr127845695e9.19.1797241573123;
        Mon, 14 Dec 2026 01:46:13 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm170031415e9.0.2026.12.14.01.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:46:12 -0800 (PST)
Date: Mon, 14 Dec 2026 10:46:10 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <ukuow62iczxja64s25r22skg2gw73dll2nui3hxrr56wwcx2ok@7krklucjnw44>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
 <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
 <20261211234102.GA2438715-robh@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211234102.GA2438715-robh@kernel.org>

On Fri, Dec 11, 2026 at 05:41:02PM -0600, Rob Herring wrote:
> On Thu, Dec 10, 2026 at 05:56:25PM +0100, Ernest Van Hoecke wrote:
> > On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issues to consider:
> > > - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
> > >   nodes
> > > - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
> > >   meta-schema
> > > --
> > > 
> > > commit f71219e77617983b4e772f46312d56eb51c457d2
> > > Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> > > 
> > > dt-bindings: connector: Add Toradex camera connector
> > > 
> > > This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> > > connector, modeling its sideband reset, power-down, identification, and
> > > power-control signals as a GPIO nexus.
> > > 
> > > Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> > > 
> > > > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > > new file mode 100644
> > > > index 0000000000000..27fee3defde7e
> > > > --- /dev/null
> > > > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > > @@ -0,0 +1,81 @@
> > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > +%YAML 1.2
> > > > +---
> > > > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > > > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> > > 
> > > [Severity: Low]
> > > Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> > > 
> > > Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> > > the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> > > keyword validation).  base.yaml# is reserved for generic common
> > > consumer/provider schemas, whereas concrete bindings use core.yaml#.
> > > 
> > 
> > with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
> > dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
> > gpio-controller, so it can only use base.yaml.
> > 
> > Since the binding has been discussed before and was Acked by Conor, I
> > think we're ok here.
> 
> Congrats on figuring out how to bypass most of the meta-schema. You must 
> use core.yaml and that will need to be fixed if it doesn't work. I'm 
> adding handling of gpio-map now.
> 
> Rob

Hi Rob,

My apologies for that, I clearly had a strange misconception here..

I see that you already updated the meta-schema for gpio-map, thank you.
I'll make sure to fix this in v5.

Kind regards,
Ernest
