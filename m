Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986950;
	b=NRhKJ7L8J/W0yvcS5MCFjVVBuh3LeaPR/r3oPmpYRCBZg2+0XbMHtt7whIwErDuZZnoT
	 HowDQxQo6sXXViR7AdDsfbBiGnGI9lbdVGD/nj4PRqHHu06ZwUoAZFnbTcPiCrUGKWdND
	 FeybMF2oOemTcFhwUgDPXLuDmWyoPuy/oCBEPP+RFlDTXeSD+KcRXnbbEOR0c0sAc3D6o
	 PbbKTdnLfE/lBiI/nctaS7Q8JrqIS/kHUu26+h4sUIcSiZ2NXZhfXgyahaKec7LbqFnZ3
	 5SLawRwimf7RswdLmZE+H6F1BOu6guNJodOaaFFp28KqtYN4WRR0vkDAe/B38aYQgMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986950;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=Q7+U1wSN8EDEX6GNJPdde3IReJtcswL4GwGB87FncIY=;
	b=sXv0UnGXJCu51AMg20cAfknStQJHO9TEkvoDingHxlX5ZHdaAq2inTPekolez1OsIBvs
	 zcnDgUDZGB2iWpARqcFrI7h4tAKKXoEZWVyF3SVF4do1S3FUvNFwcmtPKhd7k4j4pQxeI
	 3MUnfPxuwEexoDHDxRHvfCLwQx0Qqag3tzkOMBp5CM2sDzfY3kqhOmeDDzs9Ou5OwMnTh
	 GYT0S8/e7PjudxUevzfHs6SbTdBY8jr3i+bTbkWiOtiCRppGkTt20Gg2JAFr0EThm33rC
	 Udm8Ykt8r6weCqSFlccHsrLbZ/IKqbxveq/Ln/W3wttY+dwE3wQrOQDkHrpLMB0oxJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DAdeOpX+;
	arc=none smtp.remote-ip=160.236.52.88
Received: from mail-m1602365288.xmail.ntesmail.com (mail-m1602365288.xmail.ntesmail.com [160.236.52.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6DC606A337
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 00:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A6DC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DAdeOpX+
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71e506c7b;
	Wed, 23 Dec 2026 08:48:56 +0800 (GMT+08:00)
Message-ID: <9faf03ba-ecc9-44f6-ab97-4d5e84e5fe09@rock-chips.com>
Date: Wed, 23 Dec 2026 08:48:53 +0800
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
Cc: shawn.lin@rock-chips.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, imx@lists.linux.dev,
 devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com,
 eballetb@redhat.com, echanude@redhat.com
Subject: Re: [PATCH v14 11/15] ufs: pltfrm: Add a flags argument to
 ufshcd_pltfrm_init()
To: Larisa Grigore <larisa.grigore@oss.nxp.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>,
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>,
 Chaotian Jing <chaotian.jing@mediatek.com>,
 Stanley Jhu <chu.stanley@gmail.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-11-3de35659645a@oss.nxp.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261222-b4-ufs-s32n7-v14-11-3de35659645a@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a05f65cb03a4kunm2e77598054b59
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEMfVk0aGk4fTx4YGB4aGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=DAdeOpX+agHkwe6ge7QnRAasB7SAtsihHGMBnY6mxhEzSCGu9PDI5ylt9KxHbTCx+YP/uM7HJo4UTMg9z0Cky7oqUvlzLCnh/NoRUe1sLqu3hP67Pfrciaxnh4sZdfkTuebKmAL4IhHE4bRb413QOcdYK7wiXtjE+UF/u8fB8SI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Q7+U1wSN8EDEX6GNJPdde3IReJtcswL4GwGB87FncIY=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/22 星期二 19:34, Larisa Grigore 写道:
> Add a flags argument to ufshcd_pltfrm_init() so that glue drivers can
> request optional behavior from the common platform code without
> affecting the other users of the helper.
> 
> No flags are defined yet, so all callers pass 0. No functional change.
> 
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> ---
>   drivers/ufs/host/cdns-pltfrm.c        | 2 +-
>   drivers/ufs/host/tc-dwc-g210-pltfrm.c | 2 +-
>   drivers/ufs/host/ufs-amd-versal2.c    | 2 +-
>   drivers/ufs/host/ufs-exynos.c         | 2 +-
>   drivers/ufs/host/ufs-hisi.c           | 2 +-
>   drivers/ufs/host/ufs-mediatek.c       | 2 +-
>   drivers/ufs/host/ufs-qcom.c           | 2 +-
>   drivers/ufs/host/ufs-renesas.c        | 2 +-
>   drivers/ufs/host/ufs-rockchip.c       | 2 +-

Acked-by: Shawn Lin <shawn.lin@rock-chips.com> # rockchip

>   drivers/ufs/host/ufs-sprd.c           | 2 +-
>   drivers/ufs/host/ufshcd-pltfrm.c      | 4 +++-
>   drivers/ufs/host/ufshcd-pltfrm.h      | 3 ++-
>   12 files changed, 15 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/ufs/host/cdns-pltfrm.c b/drivers/ufs/host/cdns-pltfrm.c
> index 3ef62acb04fa..f6a19a5d7f14 100644
> --- a/drivers/ufs/host/cdns-pltfrm.c
> +++ b/drivers/ufs/host/cdns-pltfrm.c
> @@ -292,7 +292,7 @@ static int cdns_ufs_pltfrm_probe(struct platform_device *pdev)
>   	vops = (struct ufs_hba_variant_ops *)of_id->data;
>   
>   	/* Perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
> index 454ac88c357d..5ac1bc8ee7ce 100644
> --- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
> +++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
> @@ -62,7 +62,7 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
>   	vops = (struct ufs_hba_variant_ops *)of_id->data;
>   
>   	/* Perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
> index d9dc6716257d..03f5ded60d3e 100644
> --- a/drivers/ufs/host/ufs-amd-versal2.c
> +++ b/drivers/ufs/host/ufs-amd-versal2.c
> @@ -385,7 +385,7 @@ static int ufs_versal2_probe(struct platform_device *pdev)
>   	int ret;
>   
>   	/* Perform generic probe */
> -	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops);
> +	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops, 0);
>   	if (ret)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", ret);
>   
> diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
> index 265e01467a9b..c96ebf12c218 100644
> --- a/drivers/ufs/host/ufs-exynos.c
> +++ b/drivers/ufs/host/ufs-exynos.c
> @@ -2137,7 +2137,7 @@ static int exynos_ufs_probe(struct platform_device *pdev)
>   	if (drv_data && drv_data->vops)
>   		vops = drv_data->vops;
>   
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
> index 5217e2e294f8..8537602a594a 100644
> --- a/drivers/ufs/host/ufs-hisi.c
> +++ b/drivers/ufs/host/ufs-hisi.c
> @@ -528,7 +528,7 @@ static int ufs_hisi_probe(struct platform_device *pdev)
>   
>   	of_id = of_match_node(ufs_hisi_of_match, pdev->dev.of_node);
>   
> -	return ufshcd_pltfrm_init(pdev, of_id->data);
> +	return ufshcd_pltfrm_init(pdev, of_id->data, 0);
>   }
>   
>   static void ufs_hisi_remove(struct platform_device *pdev)
> diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
> index 1a25fa0814d1..af3d61ae858d 100644
> --- a/drivers/ufs/host/ufs-mediatek.c
> +++ b/drivers/ufs/host/ufs-mediatek.c
> @@ -2457,7 +2457,7 @@ static int ufs_mtk_probe(struct platform_device *pdev)
>   
>   skip_phy:
>   	/* perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops);
> +	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops, 0);
>   	if (err) {
>   		dev_err(dev, "probe failed %d\n", err);
>   		goto out;
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 059be29f32c6..9e7785cffb76 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2980,7 +2980,7 @@ static int ufs_qcom_probe(struct platform_device *pdev)
>   		vops = &ufs_hba_qcom_vops;
>   
>   	/* Perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		return dev_err_probe(dev, err, "ufshcd_pltfrm_init() failed\n");
>   
> diff --git a/drivers/ufs/host/ufs-renesas.c b/drivers/ufs/host/ufs-renesas.c
> index e418c5878038..4267202185d8 100644
> --- a/drivers/ufs/host/ufs-renesas.c
> +++ b/drivers/ufs/host/ufs-renesas.c
> @@ -535,7 +535,7 @@ MODULE_DEVICE_TABLE(of, ufs_renesas_of_match);
>   
>   static int ufs_renesas_probe(struct platform_device *pdev)
>   {
> -	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops);
> +	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops, 0);
>   }
>   
>   static void ufs_renesas_remove(struct platform_device *pdev)
> diff --git a/drivers/ufs/host/ufs-rockchip.c b/drivers/ufs/host/ufs-rockchip.c
> index a97d1523f016..20336d9a8d1f 100644
> --- a/drivers/ufs/host/ufs-rockchip.c
> +++ b/drivers/ufs/host/ufs-rockchip.c
> @@ -254,7 +254,7 @@ static int ufs_rockchip_probe(struct platform_device *pdev)
>   	if (!vops)
>   		return dev_err_probe(dev, -ENODATA, "ufs_hba_variant_ops not defined.\n");
>   
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		return dev_err_probe(dev, err, "ufshcd_pltfrm_init failed\n");
>   
> diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
> index c812eb3e6b11..4ccba216fb03 100644
> --- a/drivers/ufs/host/ufs-sprd.c
> +++ b/drivers/ufs/host/ufs-sprd.c
> @@ -423,7 +423,7 @@ static int ufs_sprd_probe(struct platform_device *pdev)
>   	const struct of_device_id *of_id;
>   
>   	of_id = of_match_node(ufs_sprd_of_match, dev->of_node);
> -	err = ufshcd_pltfrm_init(pdev, of_id->data);
> +	err = ufshcd_pltfrm_init(pdev, of_id->data, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
> index c238f6073ad0..f8b2d64b6b4b 100644
> --- a/drivers/ufs/host/ufshcd-pltfrm.c
> +++ b/drivers/ufs/host/ufshcd-pltfrm.c
> @@ -641,11 +641,13 @@ EXPORT_SYMBOL_GPL(ufshcd_init_host_params);
>    * ufshcd_pltfrm_init - probe routine of the driver
>    * @pdev: pointer to Platform device handle
>    * @vops: pointer to variant ops
> + * @flags: bitmask of UFSHCD_PLTFRM_* flags
>    *
>    * Return: 0 on success, non-zero value on failure.
>    */
>   int ufshcd_pltfrm_init(struct platform_device *pdev,
> -		       const struct ufs_hba_variant_ops *vops)
> +		       const struct ufs_hba_variant_ops *vops,
> +		       unsigned int flags)
>   {
>   	struct ufs_hba *hba;
>   	void __iomem *mmio_base;
> diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
> index 0a18a8aed94d..0dc48c8d89d5 100644
> --- a/drivers/ufs/host/ufshcd-pltfrm.h
> +++ b/drivers/ufs/host/ufshcd-pltfrm.h
> @@ -31,7 +31,8 @@ int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
>   void ufshcd_init_host_params(struct ufs_host_params *host_params);
>   void ufshcd_parse_gear_limits(struct ufs_hba *hba, struct ufs_host_params *host_params);
>   int ufshcd_pltfrm_init(struct platform_device *pdev,
> -		       const struct ufs_hba_variant_ops *vops);
> +		       const struct ufs_hba_variant_ops *vops,
> +		       unsigned int flags);
>   void ufshcd_pltfrm_remove(struct platform_device *pdev);
>   int ufshcd_populate_vreg(struct device *dev, const char *name,
>   			 struct ufs_vreg **out_vreg, bool skip_current);
> 

