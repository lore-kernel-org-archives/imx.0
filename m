Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798428107;
	b=o+e8JZuuJ9mBclcplYRlr3c5+SH84Vz2JTYugEAQ2lmrmo00cZnOviWqrKtgWPd1YNQK
	 JcuCmY2WiJ241lFnp6sEZDxlHPWhcoBad7SqCzL6Qi7WjejSo59vfmgxjVp4lLZtgEFR8
	 7A/rBU5cjsllUwHLL46DZyNxTE2XIeyCwVVEvdMmZdnDLwTikDO98MHQmx8C0eXwp+x8g
	 /gyLZK+zrWOyBHW2+T55Nb2VKwc6Dz/v39NB+W73H3qKEdqYmXV+lEl3/8R71Fg22WL7i
	 J6t2GEuw6eRAe7XyfsCktjtwnO80gDLJZKfsCmpHp02QqZ/Eu5IOFft5HWlJxLrVVtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798428107;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tgFyBIRwWTkmgKs1/ChUFrUGD5RjFbQoQOMH9PUlJ20=;
	b=Dd40BLA6JIXNXJs5Y+kiMQBpImXHyIIlHzsjh4Ai2PyRLXT1j7UexF88iEuGcvic1QhS
	 MbdvauuhnL0+9kxRIIFUAp4u0W0yRDyRLBZMTdvpxrJYE/8RpSKGR7/hfd19DQQflOd1p
	 rmXKJegtgxK860BPaRBvtv9Aj8GiRtoNHFnqW7E0qzSILjM3XHisLmQ/1u2Abf6iedlDv
	 CpkV2LDDG9I6A812WpLK0HKxbqkjXGWpe6rdY/KRoJ4Z0owlSJZH/KgQBQ+Ssdhqzxis0
	 +D7RBMUeQzPQzOpqqj3730TUk5+u6/L4ciYLBIWpYFy8h8bGtTY2KiHh+k0BQyJ5NEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KV86l2V1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.15
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010015.outbound.protection.outlook.com [52.101.69.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A14606A682
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 03:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A14606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KV86l2V1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kUwRQr9F4CgNlmOzOFL5xnDCsiNztF9w7w1osSExBZuazH4ntAfotPSYF3cqSg8G/22+s2SiiJlCcV0GZUSUxohNHGr8h/UyIi1R7oZOHPn+nOUEWHTPdbtFJHo/wm+CyC//nc7gp9w50P9zbaHRimX3WBtTKOisJAIj6iKeat9Z9Tn+qMXJmV9rd1UO+nCQeiV00JZ+8JCgxHrhEhqjz+SOMYWeM2Ess8v4bf7/qrZ8gNez72jXLUBg1B8ukWNCT5TWVaJc4n0abKu8nf85VG/pEaQkNhjnOkJmLHnu8MHvGpbcTlLl4a6XNhiUfW/mqqu3HdcWaSflHPSA5mp36A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tgFyBIRwWTkmgKs1/ChUFrUGD5RjFbQoQOMH9PUlJ20=;
 b=zW63u+oO3T65WSKsdFwgaAgkMGuXLA/FwYtL3QhzGikNyG1hCy28vu0UvsKX00A9vUchT4LEWbGu558yFSiGEDvjbW+NuBtKNq18yd24Eq3FOcDeNpbhmHVMYWF0K0ZG0tzhfvvdzipHeJYJvA8B6SC/uppnICJBjv0BgZykQyzNmJLq3Bu62UIqwCT04Zp48OKTgn7dprzdayxsXMLbXxsoS8++sErXTYlDj+yGiYWfhqghV4bIQCAYsUOv8SLwdhXu+Pvcw4SYNwlNkHcyaB1571tsW8oGa5nuFaskKp2VSwtxdEMsLDZdVqMMEF9B3ZkKQNcaTkfblBmLjlIWdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tgFyBIRwWTkmgKs1/ChUFrUGD5RjFbQoQOMH9PUlJ20=;
 b=KV86l2V1YMq5zH+3De96Yc0+XoWX1/naoKZuef3Wa4/WyIZGGwW+qknMg2U2KFqAhwTP7lfuymIPboG6woLHQDXo4ZSKcGLqWMSsDc/X5OY1dlEjYmmpOS3bNtLH+C+POjYMS2l4Z6veiNzwWGzoYRkUilz5Nu7TBscLKdpfiBGTqaKtM3dvwD9JYwAeRJ7autM5XXOhUknw66Z0k6KKSqqiUs/zOrBIbXtIriWepKv6nKC7DOHSFP+ko6aqhhwy/BcrjL4CoW0crseaPY6GvLU746/91DnWac1nBxbF0vIPMNM5wu/S1E6/ENsaOwGD8kCGG2i3mDdVoAwKr42b/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by DU4PR04MB12348.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 03:21:43 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:21:43 +0000
Date: Mon, 28 Dec 2026 11:23:32 +0800
From: Liu Ying <victor.liu@nxp.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	=?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E?= Prado <nfraprado@collabora.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Manikandan Muralidharan <manikandan.m@microchip.com>,
	Dharma Balasubiramani <dharma.b@microchip.com>,
	Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Hui Pu <Hui.Pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 07/23] drm/bridge: imx8*-ldb: simplify and improve error
 logging
Message-ID: <azHWNDF_f5MLf5t5@raspi>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-7-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-7-ef065e26b301@bootlin.com>
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|DU4PR04MB12348:EE_
X-MS-PublicTrafficType: Email
client-request-id: a2f6f0b6-b5d3-4441-9b0b-7d5e70be6ab0
request-id: 898efe2d-dcc4-4c23-956e-08df6491b268
X-MS-Office365-Filtering-Correlation-Id: 898efe2d-dcc4-4c23-956e-08df6491b268
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|261223233116899003|366016|7416014|23010399003|4143699003|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gqCUMpUDYm/uNiSNRa3ZMhZdZ0wj1K7M+o4AhYaOzQdsRZcMfTs1NwfHikE1+Nm/ftb1+BraxN47sX7/Mhq+Bfd0Utq+iR8uxie6bGN9IeIguNK+mGi2OZGZFlDAUOk5pRAoCfJNeNbU5SaimdqjouxcvaOvGYG6D0AMByAIZime3i1roxCCD7luT3SQxMM+oy1c8tGZ6XCv4AC5sbzn2zSvpQDCx5h3YXhxGxbGumcME2TLRDlTIldgo9cZFiWAykRxgKUSUJ/qzH7jqi1qzy2sbmfzjmk37x17YkfwBe43irZSSH9C5GIw0XAaVs8fJMwKd/WyLpdZv+Ywa4xyoKnPRyWcm9G9Kq1HZCspTzhGWD0u0JFNRsHaI/kMahYwBNiKgS8JilGoDk8joMfWOyHdV6nydQIqt2ywdxdf/EJvlU9ZPwD1bpwHWlC+e/iAbADupZTFsbS+q4KzmOORVMwUIsvRKSaBiPJkSaQduIlv/Q0TbYPqrJY6HkZhW1WLpbHuctrmfWggLUAZztVMkKHXbIUs+xPVXliH7ntw6gKqqdhsIOpgP8VYmOiUQOZSK8REV4mS0dreSvambNpl+RjM5/7AFwnbhyvvUqv3nzZx1oYqDA3M73mnK4MSDr5F08DnkEEbTmLoUQuR6VmSyGCK3g7gIm9HH592/ODZ5Gk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(261223233116899003)(366016)(7416014)(23010399003)(4143699003)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nKdEuAMZ/8gh8eKwfSuqvuCVyTWXbBplVeKwds0m+lIg/ULOVqJZYHoOKyV9?=
 =?us-ascii?Q?u4v6y04J2bp5DrpZnakkymxPiw9HxbwACdpsh2ZHoTQewcpfLVhF62rPS5FG?=
 =?us-ascii?Q?OCDLGeoJxpwkqOY9fJ5noodZQgs9SNXUb3v4XwizvF90Isk2Y+Wo/GJ/nU1y?=
 =?us-ascii?Q?hYJW8neto+IKKe/VlQShkjOHSOTtHLFAOzVYnW3edMrxAKdkgMVCCOO4hvnk?=
 =?us-ascii?Q?7lv5VoWSQeBT4P7N0YoFaugW6jar4NsfcUT1Fd5uTWeQPb66x/tOJTUkMQXW?=
 =?us-ascii?Q?n6auSi9xrvFVvNS7bhoMYtQmvRZElWvEZ0U5RqsAwFNHLMSD7eq7WoWbN/qT?=
 =?us-ascii?Q?VPOXelL53SSwv0UCXZMFMdWbgBgC3F2dKyJTE9aR076OM2X9wOo2wJuqnI/4?=
 =?us-ascii?Q?YbratEvEUxSSFjxptgR/hMF2l1J+dkLjILc/QHzUd8FwBKLI1a+PrckGKAOi?=
 =?us-ascii?Q?5T+GmsD9JtVVDC/wO+6sO/WqIQJMS33IGK0pAnBK7+QZwkt1Xcv4C9ZE4Ft6?=
 =?us-ascii?Q?Y6nkl0B7RyGQaC8fGHJQmlDUnmv/W5DkaUnE+UuQCSGc36tt5g4Ad/aVk6I7?=
 =?us-ascii?Q?jTADmfzJVkQGh5T0EqOpu7DCbjqyK0zW8Pfupj9sRhEQtjA+ZK4k+qBK/mla?=
 =?us-ascii?Q?p05YpwniPdtQv2S7qlUADwWoVZ3qdiHxnd3LExJo9Er13E8MN1BaVIkVp6uj?=
 =?us-ascii?Q?D2ODCBNfJWXJaVJw3byiGepQoydqNHx/XBwvHASPGz1fyFjGCEU/GzUWxPbP?=
 =?us-ascii?Q?vfKUUSI3XdPLVpORvqxScJXWDvKfENKMxIhw3Y3ldsAS9/CddBSsIPUhDI7V?=
 =?us-ascii?Q?7bjKJTY50Dmgxe1qaKxlN93NQWxshXMTgBf1kursxTH11CZooVZ1DVRRYBVB?=
 =?us-ascii?Q?LuWee/UkqNSh2VF0FVA/qLYWx2nkK4EW9I2S4/gpS0935Bn0beW0i5lb85qK?=
 =?us-ascii?Q?FjSgxWq+w3K+i2Mg5dk1CwBsYACkpQ04BzXtId72Rm3D1lGbR3UaBv54tA5C?=
 =?us-ascii?Q?0sc1vcgpfvdKN61L1U8EVTN3kiObdAtCOC502T6hYwArfgr31g8w9lAlfpH4?=
 =?us-ascii?Q?ucE9b/l8PsamEFZNqwk+/vj3SI9rMxms4vBTwhGIqOEk3vsB97GD9cxJpeFA?=
 =?us-ascii?Q?LV5KQzWGosuiVx5vWqmOl/XlfnCrlQdfTpLfqhs8iPG6M7tFtXaCYXRsx9HU?=
 =?us-ascii?Q?v3HkN8MHGPDcMiz5ghYyQ9gcVjxjAVxSWyO+TkWhL0PzmN9fHitYjFu+dVY9?=
 =?us-ascii?Q?UTWEHYdyL5P9sYqoT40IE2hINsrjAxu5YoyDherNCQB9Z9EgpbyxlXCveiIm?=
 =?us-ascii?Q?58BXmymx5E1LKDmtBfQJU7VtUHhVrb3f7xXBfMI3NGY9uKJ+z3+tI+78+IDA?=
 =?us-ascii?Q?/Yeq1BEW6h9xZ3DuEgjRt5MglL2FGms1mFMJGNSAJDmmMHgckpsqQkgIcbYR?=
 =?us-ascii?Q?cX7nRP4M0IwP/lk/oqGkr1m+eC50b/i6eEIwIR3GN+PYuYFyE3sSp4cL9xLj?=
 =?us-ascii?Q?bOfQ4+jIjE0eUz8fdFTT81qCtK2HqQGJQO0ttOBCgMmRzxuNry+T5fVwW+Yq?=
 =?us-ascii?Q?Vm7dfIsYvRXKrFp7KXSYgNdyA+HQvfAj1KfOBsiaWv6Pk02HlB5Vm1NuBmPp?=
 =?us-ascii?Q?nBWSLqIf8qU03ClRuYJuiescfoWClO+8DphlWK+iGHpbphQVKJCxQOkJidxy?=
 =?us-ascii?Q?Kwh9E/2v7lnlzslViIA4J9U/f6iGrISxsDqn2WyRp8kZCOFiaME/4jJBBf0N?=
 =?us-ascii?Q?8UrAxE34cQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 898efe2d-dcc4-4c23-956e-08df6491b268
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 03:21:43.6836
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0iV+LlQ5FI8QkkUW+G+bvjt378xyMnr+c/68AH58vdwKYbhAmtXE/c2x5kdFoCyyCDwo7fXIFrWmQ3JvISXn7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB12348

On Thu, Dec 17, 2026 at 03:21:26PM +0100, Luca Ceresoli wrote:
> Use dev_err_probe() to log an error and return in a way simpler way, while
> saving the error message in case of probe deferral.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> ---
>  drivers/gpu/drm/bridge/imx/imx-ldb-helper.c | 13 ++++---------
>  1 file changed, 4 insertions(+), 9 deletions(-)

Reviewed-by: Liu Ying <victor.liu@nxp.com>

-- 
Regards,
Liu Ying
