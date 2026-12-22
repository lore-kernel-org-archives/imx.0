Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973249;
	b=cHBKTeijl/j43HGYAtVA9zaI0WsofzXDLheMuIgV4Nsm64S/bI/nYwGHXMf3vE7tRf6C
	 ubISiPHgx8nm7d7PAYSo+i3jwEe+GPnvxI3/Lx/5ei6QfXbb2QVvC4vf0PJWHxM0VecM5
	 OCIFvdxUDgpUdtE1JhQg+mre0G1mKxTW2aYYqE1ScUAn+LGSGLnho4JVDpE35wwwsQdPx
	 rSFemiu242Y5dsSW3Cp3JK2zJfd/adn+zIGNY6d3UWRfGkOadq51ugRpFhmPEN8XQ2KWZ
	 +9bP4XCWOt4b83KMYfqFAQXf9ZtIXmBP9+ireFo2bYAa5QQaYlKKgOKRWeYyS2udBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4REpk4h6Ufg4JniW6wVoqIYgrK9iKHMa5gj3W6v3daM=;
	b=aKq5xeSPQwNFspcsorpsOs5CUgonDM8kyHL1mLyVHE3lgXvsBffmWSQyk4yV8J58M9bE
	 YqQjVAZF+4xoL6du1DIUGcYpu2AMN2llLmUa4Ady9nxreE1dNlo3msXlSP4FcM7/UnycJ
	 fRO0eAqnIOMlWzA/rxePeh3W5as9U/iQELJ4XdPnhN9iIvejwQMu+zspPQg3EPtVYzzFI
	 XSfr79yVTsUKu5716A7I21+MrVs8EVCP8wPohqNW1GZ3ZvNM6wHpP9zAIF997dojQ/Dx+
	 STxNiePXHPu0WR9+Qho+MTwHb6N80CDXRRh5bAjQvDeRSsBn9bWdfF+UjRZr4rZSjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Bi/XKPX2";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2637606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 21:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2637606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bi/XKPX2
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1118035a91.3
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 13:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797973248; x=1798578048; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4REpk4h6Ufg4JniW6wVoqIYgrK9iKHMa5gj3W6v3daM=;
        b=Bi/XKPX2tRhGy182FmBPyKxOki6B3rxGO6fni+7wAP2j603uyyS+HnM//kQ0wmJZBo
         NBAQaVfobvOABLBLWS9wjbz2VVg83TA+x8P5Dgb0cHNzVcyPq/Ol8MJ2Y8L1ltybTcyd
         VMjOPKmugSrWvHfTnpf2K4IxNSlp7addts5HCmwDl4oQJkGi4ne7ySufp+RkQbFOd9ir
         nlDKtmW3XDm3+esDdIqXvuEvqwBWJLlK6jGQ8D/q3Y6MKIAwohl5JM09f9oE1zm/cu2R
         1Ez3T4lBxGVRUWxwdkcp/2Io+cV1M4jYX26k+J2mo9bKdHR7p8D2P1MXfEMRDEzcGqP6
         uiIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973248; x=1798578048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4REpk4h6Ufg4JniW6wVoqIYgrK9iKHMa5gj3W6v3daM=;
        b=QKl1M8AS9BPoEB35TEXD66ht8D5LLQYELOKSSfERKR8jY1S3pxtqUQbIXuSMOtO0F1
         w+uX2q86HHH8FlyE3ELpMmWPVWgYBAfrmjAQCIZFj1St8qZnHNGM9k39tPX2trKplGfY
         OrnHJc0RIJ0UR9jP6+OqtiemW0qhmsgPRHfMKFrXX78T9RUGI3eM2YJpg4Y6zPislqeT
         XUtG9h/ir17EUfiNzFhYm6s/FEtqHE2Om1vjwlRU0M+4LB+ehamRkcfuYaMsfeL4l2Jq
         rOsxAYGtQdyNr1XvsUR5I1VcRNcKXTPzi8V7nOLAMXXLS09j0AqPvTtkXv1afycEGytQ
         7HAA==
X-Forwarded-Encrypted: i=1; AL+hErEaJqD591G+F1nasTdzBgGNJcGuxDR0OB3Qmsyq1vn4h8L5HXlWx4XbhG0msi10qwsZ64U=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJqFI/gtkU6eiGhSYSs5fMC0xirBI1LAY4XRhfvYG0rxiLxcTU
	gopi1a8OopEQsTcFZdaQF9cK8muzmBlmDszClsGH1F0f9AHl6awDuStUZ/n/y5fD22nR0A+ShZv
	p8Yep24nLA231t484kB9jt3ScEAqxuWK4yw==
X-Received: from pjxd14.prod.google.com ([2002:a17:90a:c24e:b0:3b4:1549:36a6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3852:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3bbbb7b7042mr3209258a91.44.1797973247895;
 Tue, 22 Dec 2026 13:00:47 -0800 (PST)
Date: Tue, 22 Dec 2026 21:00:47 +0000
In-Reply-To: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222210047.533027-1-rathodpriyank@google.com>
Subject: Re: [PATCH 0/2] PCI: Fix dedicated WAKE# IRQ handling
From: Priyank Rathod <rathodpriyank@google.com>
To: Sherry Sun <sherry.sun@oss.nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
	hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hey Sherry,

On patch 1, pci_stop_dev() calls of_pci_remove_node() before
pci_destroy_dev() calls pci_remove_of_wake_gpio(), so gating cleanup on
if (!dn) leaks dev->wake and the wake IRQ for dynamic OF nodes; gating
on dev->wake instead also avoids clearing wakeup when setup failed.

+1 on Sashiko's findings for patch 2 -- note it also forces D3cold
ports through pci_pm_bridge_power_up_actions() ->
pci_bridge_wait_for_secondary_bus() (and suppresses direct_complete up
the hierarchy), while omitting PCI_EXP_TYPE_RC_EC.

Thanks,
Priyank
