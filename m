Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335521;
	b=sqjEC2TW63+WJhKVmgCpY3k/bvzGJewrTxjC4papcA8vVCv2eklOrlr8+NElGFDCKe1y
	 u2zMU20lIJONzneCgZzkGjuwjzq0Ng/OEpHpOBfBba4fuWfnSuMbSdkR7WqnhgjwZFjdX
	 pvqN9F2xU9k6jABR86dwx09Kw+cv+GeIQGYtTVVR8yEFUhwGm2/2cq7tW+vxs2+IJAHwp
	 PiFjlNaPEuGOAhPyxs/x+EEZ8u9tt8k+UV9Ct3vksQvW+F+9yHFKiy+tfa6sWoYWOWpDI
	 m4otOGHbll5NsaG3v6w5QqeYdDOSu4iiw/lIjq/6Fk0/E1evKo/AtzQ+14UtJG2RIoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335521;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQ4Rsu9od2r8dG1MIj2reeXon+39jQOJ6RtvLgNEB3I=;
	b=4ZRL/NmO5WAgjtBgUwB/bHXcweMriRbPq3GO/FJ4jcqG7s4XsDrQTmf40QLBQ/lzdl26
	 9LteHwNWP16UDO4Ct+ue7RuGhEoaOAPfMU8nSzevWsex3IMvA7mQnQhnKz3uiP8jp9xD9
	 cE93sV60qCeuVxXzInyIaViNgS1wmp4qkX60X2rrnnqGZL1SRvec4YiGa6jHsxzx8rOPn
	 buw/RhiSYbHAiPvdu38m6AA+3HZqxY7ujLR2R2IlvSVtEHKNJyJXONFr0FIsp8atBxmP0
	 gYWy/vW/V+Cwg/+7x1zlNS34uLjVwINMvVvJr/o/MCWju1uPAkXEl6K8DIpHf4Ffj+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFNhau+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3609606A32C;
	Tue, 15 Dec 2026 11:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFNhau+X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335521;
	b=aluqWNkFQSRUHi8wO1mnrdSmGL8/kZWdsQ1Wn2SpOzdyarXBUKyjMguUBaADQHvYs4tR
	 Pu9XyEdz5Bfl0eWqiWjNYp32kJ2AEj2fgMwjJxbZX81Y/mPn7UJYCek9LATuyn+EKMZU1
	 5ANXbDcw9jTjWwyI0J+FwFFnDtsLWatGvAXHvKC2PEtmprNv+UW3Vu5+iYulTC3L2JtXE
	 oour2l2h0kjXP+yAriJOL0RPc5CrcJe1Y/6D9qXk/WXH792kcnCyt5F++rfi/kXMKhFVG
	 DGrLh/F4JWidpc722TAQKmpzMI8Jcf7gN6VEdqoMj+/WwhP9YfrK/v0K7gkWbn1CQfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQ4Rsu9od2r8dG1MIj2reeXon+39jQOJ6RtvLgNEB3I=;
	b=I853LugHA9xwRrM97simkdQdVQql/PIaq1sgk2dnUFIi+l/9is+O0ssIGXI5Vi5JlTF6
	 EnbOsLB2OA43LF47eAPPmkV5OfTJJ6aUxrp6VrP/qq+l+gEu60s5vc+tIjEYxrgWye31+
	 zTAYbHveTfm/8ICOS8pGIC8d6HoEBzPe9orRB+pXuVBjsNKSw4oJXG+shnWUUwtcNl8kg
	 UZ3YzR9EmfTLZMjz92pxfyyqyVsyo8JcnAcIdbXVEqE0yjjMey7YKvRhaP73NFxOroXUK
	 DLVtm4bOznTbKvcvRf3E3EkFtlqFOgkQPrFBA1ufCb2vkV8dkx1+nqW0OvteWdP+LhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 195FA1F0156F;
	Tue, 15 Dec 2026 11:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335521;
	bh=RQ4Rsu9od2r8dG1MIj2reeXon+39jQOJ6RtvLgNEB3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dFNhau+Xdz8NFeutz9Af87bcIlvSVJgONZ10LHoFRMW4Fnv6MVsoWKHyQu+bSyV8U
	 Jh1Roh8bSAylW0d/rSZlpt8+snwAtJ6FCUPC7H+qnHG/NGuFOM5T4EiPd9ZiGoli0h
	 eS/YKk8d+YRDIN0CS38j7orQOIp1EfM4+iZhimkNHD8h1/sme6NMCxgMM47Bo7I1Ts
	 QXq0fIzaf0M6JFQOn/BEa6D34hz4kovlo8XOc9c/3PQiugnjcnncFhTBO8sLWWuNOr
	 Ov5W3JEEVagOCOdVkAQoioT4UiSsl5mRva4AJ+zue30ibn4KLW0rldM3+weMTZOCSs
	 IfD/3FYN2L4+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F81A54100;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:45 +0200
Subject: [PATCH v3 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI
 controller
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
Message-Id: <20261215-b4-s32n79-mru-msi-v3-6-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: echanude@redhat.com, imx@lists.linux.dev, devicetree@vger.kernel.org, 
 NXP S32 Linux Team <s32@nxp.com>, eballetb@redhat.com, 
 Fabio Estevam <festevam@gmail.com>, clizzi@redhat.com, 
 linux-arm-kernel@lists.infradead.org, ghennadi.procopciuc@oss.nxp.com, 
 Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org, 
 aruizrui@redhat.com, Pengutronix Kernel Team <kernel@pengutronix.de>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=1191;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=eHJ8+FUSP723+qfbElDPyerM+cFEnMYhBQNQOp5xpeE=;
 b=X9rXtX6k/sWbI/tUkzjvQwckIt2NOQMhSt372Jig+pbDoIDsmpD2P5BK1fgc1HyBQqDIG8SH4
 Bt0k9YgYK7IAfH1nUn41DyeLBw8+tlq7O0Wr4uUu9kM4amlQdRZPK5h
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Enable the MRU MSI controller and its eight MRU instances on the
S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
index 897ba24ac03a..1a679079c0ed 100644
--- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
+++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
@@ -47,6 +47,42 @@ &irqsteer_coss {
 	status = "okay";
 };
 
+&mru_msi {
+	status = "okay";
+
+	mailbox@0 {
+		status = "okay";
+	};
+
+	mailbox@40000 {
+		status = "okay";
+	};
+
+	mailbox@80000 {
+		status = "okay";
+	};
+
+	mailbox@c0000 {
+		status = "okay";
+	};
+
+	mailbox@1000000 {
+		status = "okay";
+	};
+
+	mailbox@1040000 {
+		status = "okay";
+	};
+
+	mailbox@1080000 {
+		status = "okay";
+	};
+
+	mailbox@10c0000 {
+		status = "okay";
+	};
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.43.0


