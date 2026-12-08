Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690632;
	b=KWvt5YemBPNyZDv0KebMxm6w/5+hqKJFfvrlAbzSr9/D1Sr4Bx+lkiriFOpVk3/JlpOg
	 FARA6cpFTdFbwGNc8IwJIRyPt1AxmbnQ1FbX8Vhr2hhIdMCb+qKZq+UXGY7UxJD71rZjE
	 2SHxPcv8RMtu9jG0iLeKLwLrmH3Yt/jItwXWrvLTbpBMECk/IRBNgCJFCQzwbLepeYXe2
	 eD7EfgWL3tbQYGzmGfhAgWPPn92hKmcJCyz5Ug0CuF7wXx0lU9KwE5YLIWkVkAenGySNm
	 Xotv8VYaVuQLOgeYHPg11vUezUKqpRD3q//lKI20WHekiTPvfBhqD6VsCh4VQ7Eij0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690632;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JQHh1jzxqs8jRHuoaiqvlz0bj3GrZCgoLckBn0mxFKI=;
	b=y1F7ticss2gryWJKVTBtvnTM86OF/35vynNP5X4mXzpaR+mGr5YtJW/KMtQrexipBaJB
	 s7Ace6jQu4OoDPNPLl8DNruDRWYijTcsXf/tzq8aSFNmNIoCKVk4Mokxe/2NLuDc3OzrD
	 +8vcQJTp4dVXkofctqmuzGjAviXa13czYD+jZH5+mSiefEemPBEAunnrz1d3hcMjPObGG
	 XZ5RVND+R0WFHCDbJURq5/rSN+ub9YRQYKvYIkvAl4vj5O6UGOi2+rpQr486QZtAsnMrN
	 gRnYGpDUfpBSt8rUEVnsGoafDuELYAkVLGHTD3BsXyqgS2e11Icx5Ag5SlBhW9sWCAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=EPW8esCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.81
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021081.outbound.protection.outlook.com [40.107.42.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528A5606A339
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 00:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528A5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=EPW8esCk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GDjKcWgvDmtCqgWlfBMKMxdUlDSgR2sxP5TXNCY5/IHRc9U2mff6kN6QdlnUX+kDsaM21C25LVxRXukrbDP3hQnnPUxR31aalKH6z9HGXHLUXhgnrCJnkfQBaoyfeWtCMuX7+/cqtMluUsN7YtL7kljsoQjYrqLSXLOn+F+kPnuk5u+ONl8K+mEbTF5vSc2jo6X9p/DRdZjla9CcdyIJV71gxsxYYu2zS1bjcy3LRe30F1jVq2j3nKYEC0Hp6nVlKExqeVkKGEJgYxMY/wJ1YWjkmD8VW5f2ctw7vowXEhu9ajTmmqgg4TQmg4MKEoPj8bfJO00YHxqXD3uCv1mk5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JQHh1jzxqs8jRHuoaiqvlz0bj3GrZCgoLckBn0mxFKI=;
 b=YFNVsiBltXkKwUTQI9P6XWuHi4aPbHbRxjmY8sLWgJAhMOrzC7zoeAeJY53nttit28cwLHRucvW1o2EIlToOWx0OSkEgNrh3zo6P0k7B9zvwT1GHjE3ch+h5HBm8asgN4M2HDTXTNlpYJ4kqbP5aHtkkgIpbL1aTMenYrsAMmZSgceydgfNSmzOV23nj3/Qy7taW7BncSzOFObxtzUV/DvlnBKvnsZAS6ROorjXwTd5xW3jnyFPed/OBhC2E9ZlLBD7vBTs/feQzl7osKnW8grpz9Q2fheKQfVX4EFGj6KKlswHdKcY9LCbSyujL6s70IK/CDxIuC6ijcaWa10+s8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JQHh1jzxqs8jRHuoaiqvlz0bj3GrZCgoLckBn0mxFKI=;
 b=EPW8esCkmAgvb42dpcF1vSrVUFkZd1S55GcNeSvu57TLnjCuuaWYkAj1pjsz09vVv5kxovhNcXq2ICG4NVXPXzH6AEWyR/coSDONaRMOKRcj+3eQ4KAxmTG/Nnkl+IeJUZxxIVCa8Vl4upUfN3T+ewn6uFfTQjRWG5fbcL5n+k9O9jIWlBoZsqcLQG5P/olAEamPZ7fwBH+XKFfmQVJoV8eWVb7zzSIGpACKqT0LxZblLAYVVh8xlqof0YlKe0f0o/o+BP8PYCfgRBPmXOt23R/qJ/xRpVUPbyH/d9LmAXsIU/HGzFis04jP1svBfCBsw/3fFCQvI/UMkNGKBszvGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB2851.KORP216.PROD.OUTLOOK.COM (2603:1096:101:28e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:43:43 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:43:43 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com,
	Nas Chung <nas.chung@chipsnmedia.com>
Subject: [PATCH v9 00/11] Add support for Wave6 video codec driver
Date: Tue,  8 Dec 2026 09:43:12 +0900
Message-ID: <cover.1796632836.git.nas.chung@chipsnmedia.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0139.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::7) To SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1b9::8)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SL2P216MB2441:EE_|SE2P216MB2851:EE_
X-MS-Office365-Filtering-Correlation-Id: 9abb8725-71d5-4a99-bca6-08df54c44f6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|38350700014|10067099003|261102130727099003|261102123227099003|56012099006|261026121527099003|261022115727099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	4CKW1g9CTB6y08m156zGR28G8v8r16UEtO9MjYb7jZKwnNhYuLc+Cy9Aqm5zYe0Me8NOeE32tRvOQc9Nf8Lqal5uPWVqCush33Z6uvHihcMbjfo6sfsqYeP+U+9gt0KNak+j7bhtFuR9I662JFm6Ge3aBN1XcmUgnG6BJutdfP+qNZkx37d5cgMl9SZSydrLXPfR60yQwJGhGvot1yxIkEjFBhE1kcxRJjz0rJLdh2c7M979Timd8xtH6rpELcoMrEL34+k5zEbK7rhJKMdkJ6NhkV80sNkFa/Vb0nJrqKVQcpTi/AFQ0w4bn0hqUVp5TxAQRtKX6wPMXQwUO5h5/Juvcb2fDwZfbOvN/HJdlfDTlbyAg8aFjiS7Nd/B73PoX9xzLGqyRrsOVjhN8JDMmHhu3JIfSNCdmSZJbWMpnPMGUgxgTPvWWMkgi27lizIaJ45tChXjjDFt+Ntf8MtmxtHTu75CwTqMGLYUmIugglA2jNqVCNjJnxKc9ydHcCNS835YqEwQpCV13Rr3W5eFXUiyFb7wAPltKfzd+NnfJKP8BGVdkudbi09jT2zSHSAhfaFiFRkmjoLKVcwgUA2mRXh0AzwGjpHKX8W6EIOA5vKvUGxGhbVmYEnBUQW26wqmfHoWyl+LfzEx057pBa3XJ17u5QEJCJYdEhCHFFGrWfJHXzbe9gFo0wR9Dbk0+YYUZXmrGlW7ANdIZTmeQUxnCpuYpW/tMzDCithlJLIFzYM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(38350700014)(10067099003)(261102130727099003)(261102123227099003)(56012099006)(261026121527099003)(261022115727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Odc9mVTHthmtQuouR6MkNVwtMY0T2JJPtuFGya7/VUamUZWM9pzH+GQYIhTO?=
 =?us-ascii?Q?4FnJdwm8LBuuawGJQMdLohagVDigQ5fO7OuiLelQ5V+fAh2rzGhx/+WccFLK?=
 =?us-ascii?Q?iCbkktrBEXD25dPA3lKjQZ4+zqaYkhXk3RYMMqx0zHVXY6mFbmsbbFliidcl?=
 =?us-ascii?Q?h6sVOUm48CQK+utzuMiNESxOpTRchALhUJy4OfFNrjt8rc3TbWwT/TTrjsTB?=
 =?us-ascii?Q?2mdRVeXuany7sj8tBHzkU12HfVm2SElkj5zypzosxpiqPfhh4rN+1Lue6U2c?=
 =?us-ascii?Q?raPNu4x7tcHbWcj2lPWC+b8v7geGJW3IVtxT6KZ6bNo4UtVDT5cYbnziGmW1?=
 =?us-ascii?Q?kSW6ZDYQ4uN68S3WEiq/GavrOmhc8XCuf4f8Pic/2ngC6/1062VZouNVk7zT?=
 =?us-ascii?Q?f1zmLZ3MCuvoK/vge4L7aedFHcTdYbz0JkFQpUr7Lvc1FMxDChDCYgmAUiMW?=
 =?us-ascii?Q?/awKDL/GQnMX1PipId3qenR5DuBFmdjksqdzoxLkXpTb18E7DcOPTmiqKd2z?=
 =?us-ascii?Q?t91oTTAHrgAq58SXxxcSSjMEUb96LFBqpVlt6oUxLF4vwsz6J4YLpNXaQAVh?=
 =?us-ascii?Q?psGDinAbH85vAtjRKqb2W912YVloVtVTIUktAvP2WB1cKTIAPI1sTatF0Kgt?=
 =?us-ascii?Q?cBnUAWZqMuMP2GNUxIcaf4KF8XXAyCIuL4jxQzdHuppiZ+CIVUeihsHDn7EP?=
 =?us-ascii?Q?dOqtZO0zmyf532rql6FIv6oBOYKMnt/CXFvcdIRNN9hmvnJJYl0p+SFp6aXC?=
 =?us-ascii?Q?CAmNHiybJWxs1saWqRA5OM9jy4ek2zilq2QtxGZHeleZmi3zbdXxgwe0Tgvm?=
 =?us-ascii?Q?M7KklZ4ev3k7grVE5VuKzrXegElCh+TP0Pgmf+iy8XLHtXkuM4mvPmVqeHD6?=
 =?us-ascii?Q?tCF/nIEd0n6Lm47Ri7yV/bl5TbetAWgpjIWYz5ykGSdn6tJQZCQLAsvBkrFo?=
 =?us-ascii?Q?2858vUQ6yxpPBZtriekQAqd7xc/6u2AOdusHJ2jnTm1WClQGs0YZ3QUJTefz?=
 =?us-ascii?Q?jdk4MRGHuorOIoJ6tRh2jqsSKG3VEWVxzW0TE+5PiofEQY9AetdTtsn/85Xn?=
 =?us-ascii?Q?y4zjL7COcPPok2OiERNz8v0uUcrrLVID0UIcu93H1/5ktIMyfFnQP1Y0qpfT?=
 =?us-ascii?Q?GJiSvQnyLWm2WKt7BR3gsT18TCiORtPWjy9MTEbnllaY4ZuELKl3QO9AdC2y?=
 =?us-ascii?Q?2PfUFBNJFMQYqajBsL2PyAIpC32hhu96D0lWaAITBJ4w0WQ5oFBTB0qqS+v3?=
 =?us-ascii?Q?HSzfJAxcoQVprK9+O6aPqgt25kCCfwt390MqYptKmIlG1S3AzTM6FdgOZ9zL?=
 =?us-ascii?Q?inzSla75Rq4JWJhC8dVm+6VXkW4XHMgvk/MrYX7KIOHnXcZAvS5Fsqjqk1C8?=
 =?us-ascii?Q?dRzujjx5hlPeONgVmtwvNbj7uHxPjSzsDS+fGcfXvfud4vnULKiPO1iEAnRt?=
 =?us-ascii?Q?QzLQFSC0Hnb+n2UYX3QFjWONVJZhfhxAtpeGeIZIEGpDPJ7K/DOD6bK2WFDX?=
 =?us-ascii?Q?KrrN8Ths447ckzuIFBYM8Ldzh0yl7wW8F9mjqjD3SWztwvQvWAIq6UTjzDQp?=
 =?us-ascii?Q?yoc0ZV2Hx6t1kcC0rgHARp6EpUQ51krN2GFRfX+Esxrshe0lm8HYecIBn2KP?=
 =?us-ascii?Q?JLOdQ51yHnt1LBVoY7iJ0aBAbjZX418cUH1suI5w5FoN/4ZiSRELT1fT/SGF?=
 =?us-ascii?Q?q0d7XOivGWC4JXe+ZbGxd6DZvGGHzQjD3RWWvXyZW1wdLYYtrQLF6YWnQ5+m?=
 =?us-ascii?Q?iZyaXHaKV6aq9fMKwfZRtiFzeXox5fo=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9abb8725-71d5-4a99-bca6-08df54c44f6e
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:43:43.4192
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W9Mig335M+wpDjw7OgEVZScBSOjK25oN0f/QRgsr2eokd+Rt2ZTCg7z3H/5qlAi+jtcjsnskygzX1yYR03PxMZqgX/z3wF1zM8AUgIMvleE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB2851

This patch series introduces support for the Chips&Media Wave6 video
codec IP, a completely different hardware architecture compared to Wave5.

The wave6 driver is a M2M stateful encoder/decoder driver.
It supports various video formats, including H.264 and H.265, for both
encoding and decoding.
While other versions of the Wave6 IP may support VP9 decoding and AV1
decoding and encoding those formats are not implemented or validated in
this driver at this time.

On NXP i.MX SoCs, the Wave6 hardware exposes one control register region
and four interface register regions for one shared video processing
engine.
VPU Control region, Manages shared resources such as firmware memory.
VPU Core region, Provides encoding and decoding capabilities.
The control and interface regions are distinct DMA requesters and can be
associated with separate IOMMU stream IDs, allowing DMA isolation between
them.

The interface regions are described as child nodes of the VPU node rather
than folded into the parent with reg-names/interrupt-names, because each
one is a separate DMA requester. This follows the same structure already
accepted for the Qualcomm video codec bindings, and was mentioned on the v6
thread.

The firmware tested by this driver has been upstreamed in linux-firmware:
- Path: cnm/wave633c_imx9_codec_fw.bin

This driver has been tested with GStreamer on:
- NXP i.MX95 board
- pre-silicon FPGA environment

Test results for decoder fluster with -j2 option:
- JVT-AVC_V1, Ran 77/135 tests successfully              in 24.180 secs
- JVT-FR-EXT, Ran 25/69 tests successfully               in 11.157 secs
- JCT-VC-HEVC_V1, Ran 132/147 tests successfully         in 45.534 secs
- All failures are due to unsupported hardware features:
-- 10bit, Resolutions higher than 4K, FMO, MBAFF
-- Extended profile, Field encoding and High422 streams.

Test results for v4l2-compliance:
v4l2-compliance 1.33.0-5535, 64 bits, 64-bit time_t
v4l2-compliance SHA: 96d6eb4acc5c 2026-12-03 07:36:52

Compliance test for wave6-dec device /dev/video0:
                fail: v4l2-test-controls.cpp(1207): !have_source_change || !have_eos
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: FAIL
Total for wave6-dec device /dev/video0: 48, Succeeded: 47, Failed: 1, Warnings: 0

Compliance test for wave6-enc device /dev/video1:
                fail: v4l2-test-controls.cpp(1196): node->codec_mask & STATEFUL_ENCODER
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: FAIL
Total for wave6-enc device /dev/video1: 48, Succeeded: 47, Failed: 1, Warnings: 0

Note: the failures are all related with the eos event.

Changelog:

v9:
- Dropped the performance profiling patch, to be resent on top of the
  V4L2 fdinfo support
- Split the device tree patch into the SoC dtsi and the board dts
- Let each core get its interrupt from its own interface node
- Made VIDEO_WAVE6_VPU depend on PM and used devm actions in probe
- Dropped the core clocks, as the interface nodes have no clocks
- Reworked the encoder crop S_SELECTION to honour the GE/LE flags and
  return -EBUSY while streaming
- Sent firmware commands through one helper that logs the command and
  the failure reason
- Dropped the dma_set_mask_and_coherent() return check
- Fixed the work buffer error path, the WAVE677 product code and the
  DMA address type passed to gen_pool_dma_alloc()
- Cleaned up the include and declaration order, unit suffixes, BIT()
  macros, enum names and unused definitions

v8:
- Dropped "media: v4l2-common: Fix P010 format info", now applied upstream
- Split the core, decoder and encoder support into smaller patches so
  that every patch builds on its own
- Moved the performance profiling code into its own patch
- Built the control and core drivers into one wave6 module and replaced
  the function pointers between them with direct calls
- Reworked the decoder and encoder drain to follow the stateful codec
  interface, using the v4l2-mem2mem helpers in the encoder
- Replaced the instance STOP state with an ERROR state set on command
  failures
- Made the job timeout watchdog per instance
- Fixed runtime PM, probe, teardown and cooling device issues
- Range-checked the frame buffer registration counts
- Set DEFAULT_NUM_TICKS_POC_DIFF to 1 to align with the codec specification
- Added the imx list to MAINTAINERS and updated the copyright year
- Cleaned up the code: helper macros, relaxed register accessors, devm
  helpers, unused codes and includes, coding style

v7:
- Moved the sram property from imx95-19x19-evk.dts to imx95.dtsi
- Simplified the sram binding property to maxItems: 1
- Fixed the issues reported by the sashiko-bot review of v6:
  - Bounded frame buffer and aux buffer counts before indexing
  - Added vb2_is_busy() checks to the decoder S_FMT handlers
  - Fixed video_device lifetime and driver teardown ordering
  - Propagated hardware init, runtime PM and thermal failures upward
  - Fixed tracepoint field widths and debugfs handling
- Balanced the VPU reference on the core activation error path

v6:
- Fixed the existing P010 format_info entry
- Moved all encoder parameter validation from the HW layer into the V4L2
  layer
- Removed redundant HW-abstraction wrappers from the VPU API layer
- Computed frame stride and sizeimage in the V4L2 layer
- Added explicit instance lifecycle helpers to the core driver
- Enabled the VPU only on the tested imx95-19x19-evk board

RFC v5:
- Move all shared resources to the parent node
- Drop child compatible and use data-only interface child nodes
- Update the VPU driver to create child devices and load the core driver

v4:
- Fixed build issues reported by CI tools
- Updated commit messages to use imperative mood
- Avoided using the same name for both nodes and labels in devicetree
- Removed unused labels from YAML examples
- Added description for child(vpu-core) node
- Added iommus property to both parent(vpu) and child(vpu-core) nodes
- Updated probe() functions to use dev_err_probe() when returning
  -EPROBE_DEFER
- Added wave6_vpu prefix to trace functions
- Updated HEVC decoder profile control to report MAIN_STILL profile
- Fixed bug in multiple instance creation by pre-allocating work buffer
- Fixed interrupt handling by checking INSTANCE_INFO register and instance
  list

v3:
- Removed ambiguous SUPPORT_FOLLOWER feature
- Used WARN_ON() for unexpected programming errors
- Split thermal device code into wave6-vpu-thermal.c/h
- Dropped wave6_cooling_disable module parameter
- Replaced mutex_lock() with guard()
- Added lockdep_assert_held() to clarify locking regions
- Removed exported function due to dual-license and used function pointer
- Added documentation and validation for state transitions
- Added documentation for device structures
- Added patch to enable VPU device in imx95 DTS
- Updated DT bindings and driver to align with parent(vpu) and
  child(vpu-core)
- Replaced magic numbers with mask and offset macros when accessing
  registers
- Placed goto statements after an empty line
- Printed HW info (e.g. product_code) via dev_dbg() for debugging
- Replaced wave6_vpu_dec_give_command() with dedicated functions

v2:
- Refined DT bindings to better represent the hardware
- Reworked driver to align with the parent(VPU) and child(CTRL, CORE)
- Fixed build issues reported by CI tools (Smatch, Sparse, TRACE)
- Improved commit messages with clearer descriptions
- Added kernel-doc for exported functions
- Removed redundant print statements and unused code
- Reordered patches to prevent build failures

Nas Chung (11):
  dt-bindings: media: nxp: Add Wave6 video codec device
  media: chips-media: wave6: Add Wave6 control driver
  media: chips-media: wave6: Add Wave6 core driver
  media: chips-media: wave6: Add Wave6 decoder firmware interface
  media: chips-media: wave6: Add Wave6 m2m decoder
  media: chips-media: wave6: Add Wave6 encoder firmware interface
  media: chips-media: wave6: Add Wave6 m2m encoder
  media: chips-media: wave6: Add trace and debugfs
  media: chips-media: wave6: Add Wave6 thermal cooling device
  arm64: dts: imx95: Add video codec node
  arm64: dts: imx95-19x19-evk: Enable video codec

 .../bindings/media/nxp,imx95-vpu.yaml         |  162 +
 MAINTAINERS                                   |    9 +
 .../boot/dts/freescale/imx95-19x19-evk.dts    |   10 +
 arch/arm64/boot/dts/freescale/imx95.dtsi      |   37 +
 drivers/media/platform/chips-media/Kconfig    |    1 +
 drivers/media/platform/chips-media/Makefile   |    1 +
 .../media/platform/chips-media/wave6/Kconfig  |   17 +
 .../media/platform/chips-media/wave6/Makefile |   15 +
 .../platform/chips-media/wave6/wave6-hw.c     | 1742 +++++++++++
 .../platform/chips-media/wave6/wave6-hw.h     |   49 +
 .../chips-media/wave6/wave6-regdefine.h       |  646 ++++
 .../platform/chips-media/wave6/wave6-trace.h  |  284 ++
 .../platform/chips-media/wave6/wave6-vdi.h    |  102 +
 .../chips-media/wave6/wave6-vpu-core.c        |  423 +++
 .../chips-media/wave6/wave6-vpu-core.h        |  120 +
 .../chips-media/wave6/wave6-vpu-dbg.c         |  147 +
 .../chips-media/wave6/wave6-vpu-dbg.h         |   14 +
 .../chips-media/wave6/wave6-vpu-dec.c         | 1954 ++++++++++++
 .../chips-media/wave6/wave6-vpu-enc.c         | 2786 +++++++++++++++++
 .../chips-media/wave6/wave6-vpu-thermal.c     |  133 +
 .../chips-media/wave6/wave6-vpu-thermal.h     |   24 +
 .../chips-media/wave6/wave6-vpu-v4l2.c        |  409 +++
 .../platform/chips-media/wave6/wave6-vpu.c    |  804 +++++
 .../platform/chips-media/wave6/wave6-vpu.h    |  135 +
 .../platform/chips-media/wave6/wave6-vpuapi.c |  333 ++
 .../platform/chips-media/wave6/wave6-vpuapi.h |  980 ++++++
 .../chips-media/wave6/wave6-vpuconfig.h       |   71 +
 .../chips-media/wave6/wave6-vpuerror.h        |  252 ++
 28 files changed, 11660 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/nxp,imx95-vpu.yaml
 create mode 100644 drivers/media/platform/chips-media/wave6/Kconfig
 create mode 100644 drivers/media/platform/chips-media/wave6/Makefile
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-hw.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-hw.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-regdefine.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-trace.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vdi.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-core.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpuapi.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpuapi.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpuconfig.h
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpuerror.h


base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
-- 
2.53.0

