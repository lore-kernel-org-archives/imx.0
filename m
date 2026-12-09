Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857788;
	b=fUM0BxkOZMIDsyYKK48FLmz1bY5rJSBn/P1G1dywgnNBUQ2qI8i0llJjVWXbzkbuY851
	 13LthdtdINeC71HyYaTM22Ln/rcb0TxJL6LmJrNauGJA4vs2qbNfY99jlDQ79VLCPyaio
	 5XJokSml1cDl89Mpl3BUT6NMAUrJQydoD3WF15Hu04zMaSUelVrvNdBoSVMV5DZoLIZR+
	 bvQUyPEppEQq6AjvpNu4ViIz2kww/TmbY9VWLwbT61Hshs4W0i0lZenEX5IyplQVqI6k7
	 Tg86NrCuF+Zf3KduHNUsgVN4qOXg2G0IrYS7SXxyOiqoiP32C7XrWqg6z/uabWURQWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857788;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aay4LDDChO71MIXAjMfmsUbnCetWD1DcuzoGHsWHEPI=;
	b=pZjJuUEl9fm6k3fPj8rnd9hvzksKoWH9GCMcqe/hXJWBpofPcO/ui7aq5JZHQkj6jshV
	 l+S9cFITS3AsMvtPXAdggsh3klFDZTuDn6GZquEEa71H7vi8M8lX5EFKSVR/NX6HFSQjQ
	 WAjySlbjaH3WiDvNzeXBnsru5qBrLsuSeC/cqzOgRaB0edVlXQMHzdud+e3qM2Bc4q6/g
	 VjOGK6rYgWoyJRwXQMO+q6w27F60SVG7fGUO/wqF16rxPZ/mGGyXYsqKLNoJVRY+Q4uLp
	 M6aIr1tAwsLt5ncLIx5sSz3TkeVxjbyYNmm8ES9qN6Pgt09CFkjTiuYLzbA+9zU66tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMNkIKCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E16A606A692;
	Wed,  9 Dec 2026 23:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMNkIKCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510A81F00A04;
	Wed,  9 Dec 2026 23:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857787;
	bh=aay4LDDChO71MIXAjMfmsUbnCetWD1DcuzoGHsWHEPI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LMNkIKCWl7wl0qff9F2RpVUPf52KAoKYq0n26RP9j0UICsp6GzLRcr5PccjU1NNrA
	 M4eYjCvZU7AZ2+I0yGPMLCoXnhqyGC+1L+8osEsM2lC6/tQXzOiDY5exTHcMk1fLv2
	 3HSOi1Nyst7rChILGrEci++s8obMaUfNa/3on99k/fYB9YTgqoD1IefkM1Tjf/o62V
	 z9jiNaMc9DGyD6STIse7wFT3vVWDdn3FW48vBM+1te6WcMbALElEjKIMSNO1KqWjZ5
	 /iFHkcRFvjl+ZCRR2ICpyrXJcO8f8UPQLMec4DQRJVaU4Wdr2qjW1qifXixfzYWXMx
	 mj8vELPvklqtw==
Date: Wed, 9 Dec 2026 23:09:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: lee@kernel.org, andy@kernel.org, mfd@lists.linux.dev,
 imx@lists.linux.dev, Frank.Li@nxp.com, Jonathan Cameron
 <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 2/2] mfd: mxs-lradc: Convert to
 devm_clk_get_enabled()
Message-ID: <20261209230945.5588b789@jic23-hlaptop>
In-Reply-To: <20261209172634.330445-2-festevam@gmail.com>
References: <20261209172634.330445-1-festevam@gmail.com>
	<20261209172634.330445-2-festevam@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 14:26:34 -0300
Fabio Estevam <festevam@gmail.com> wrote:

> The LRADC clock is acquired with a managed helper but enabled and
> disabled manually.
> 
> Acquire the LRADC clock with devm_clk_get_enabled() instead of a bare
> devm_clk_get() followed by a manual clk_prepare_enable(), so it is
> prepared/enabled for the device lifetime and released on unbind.
> 
> This conversion makes the code simpler.
> 
> Suggested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> Signed-off-by: Fabio Estevam <festevam@gmail.com>

LGTM though you could make more use of dev_err_probe() in here
to simplify things a little more.  Either way:

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
> Changes since v6:
> - Rebased against 7.4-rc2
> 
>  drivers/mfd/mxs-lradc.c | 35 +++++++----------------------------
>  1 file changed, 7 insertions(+), 28 deletions(-)
> 
> diff --git a/drivers/mfd/mxs-lradc.c b/drivers/mfd/mxs-lradc.c
> index aa55f88399ef..c3dd2d80e7f1 100644
> --- a/drivers/mfd/mxs-lradc.c
> +++ b/drivers/mfd/mxs-lradc.c
> @@ -160,17 +160,10 @@ static int mxs_lradc_probe(struct platform_device *pdev)
>  	if (IS_ERR(lradc->base))
>  		return PTR_ERR(lradc->base);
>  
> -	lradc->clk = devm_clk_get(&pdev->dev, NULL);
> -	if (IS_ERR(lradc->clk)) {
> -		dev_err(dev, "Failed to get the delay unit clock\n");
> -		return PTR_ERR(lradc->clk);
> -	}
> -
> -	ret = clk_prepare_enable(lradc->clk);
> -	if (ret) {
> -		dev_err(dev, "Failed to enable the delay unit clock\n");
> -		return ret;
> -	}
> +	lradc->clk = devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(lradc->clk))
> +		return dev_err_probe(dev, PTR_ERR(lradc->clk),
> +				     "Failed to get and enable the delay unit clock\n");
>  
>  	ret = of_property_read_u32(node, "fsl,lradc-touchscreen-wires",
>  					 &ts_wires);
> @@ -193,8 +186,7 @@ static int mxs_lradc_probe(struct platform_device *pdev)
>  			dev_err(&pdev->dev,
>  				"Unsupported number of touchscreen wires (%d)\n"
>  				, ts_wires);
> -			ret = -EINVAL;
> -			goto err_clk;
> +			return -EINVAL;
Less clear it is worth doing here, but I'd probably still use
			return dev_err_probe().


>  		}
>  	} else {
>  		lradc->buffer_vchans = BUFFER_VCHANS_ALL;
> @@ -204,29 +196,17 @@ static int mxs_lradc_probe(struct platform_device *pdev)
>  
>  	ret = mxs_lradc_get_irqs(pdev, lradc, data);
>  	if (ret)
> -		goto err_clk;
> +		return ret;
>  
>  	num_cells = lradc->touchscreen_wire ? ARRAY_SIZE(mxs_lradc_cells) : 1;
>  	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE,
>  				   mxs_lradc_cells, num_cells, NULL, 0, NULL);
>  	if (ret) {
>  		dev_err(dev, "Failed to add subdevices\n");
> -		goto err_clk;
> +		return ret;
		return dev_err_probe().

>  	}
>  
>  	return 0;
> -
> -err_clk:
> -	clk_disable_unprepare(lradc->clk);
> -
> -	return ret;
> -}
> -
> -static void mxs_lradc_remove(struct platform_device *pdev)
> -{
> -	struct mxs_lradc *lradc = platform_get_drvdata(pdev);
> -
> -	clk_disable_unprepare(lradc->clk);
>  }
>  
>  static struct platform_driver mxs_lradc_driver = {
> @@ -235,7 +215,6 @@ static struct platform_driver mxs_lradc_driver = {
>  		.of_match_table = mxs_lradc_dt_ids,
>  	},
>  	.probe = mxs_lradc_probe,
> -	.remove = mxs_lradc_remove,
>  };
>  module_platform_driver(mxs_lradc_driver);
>  

