Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427201;
	b=3VigNKh1LH357B114iR5l1tRu8xwLW0NrFESh+64+FjE3zv+7/39z5ZhQJCpW0f02aQG
	 RqriUnhBAYuI/+jbTTwIjO7XKUtAIxuIt43uEWSxgblmPEfu8CnRvTyo1CrEqlUXPfcry
	 lrBQtv10DPaBiJnZVpwkMkm3RjWn0al1O81ALemj3MRxrkrLL49uPJ7qsXzDEHBFZTIfV
	 Xsn5PDRfpC8psXsnJ756o8rZppb6PHGNWByckZ3GrSGHn+xGTNt8idrSxoisHuoMZkIv/
	 v9H1u9i4+Q1hBs/Eu9OMsPdJQ8vYAeDQuMp3i5HUqaGILz/Eh1p0hMlS9qBKL91W8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
	b=nho0D3tIxqbZ/3txgDohA4KPwz4HeM06S8LrWvWJpfOfVAmNNJSUXKXMTBBeHgvukJpO
	 Q8tMVTdPfucRfZT14zsUAdOFzTSt+yZx/fXRJTD+0sqG+GC+XMFgPol1FQRJpVq89nlGm
	 eZNymQXgtRxD7zTCoFCaDt0EWbW0GvR1PQBaMrMiAZpT7FlyTYpmQNQsSGgv/9u51f6tY
	 IXay8kiniftNJcq2nwzGb4+19WZ/vrMbHnFa2jF3tJ99rWC71uB8e/E64/2UDskfcj5HG
	 s35jRDjA4PTbddffPit6MDScQLfSDXTgENa6RLmcPn9NN/LK8I6VrC27YhwQUFLi8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Cp0Yw8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5081606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5081606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Cp0Yw8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso131145e9.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427199; x=1798031999; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=00Cp0Yw8j/jRKm4kJJePz2rKn99gFaTs3rNWVmJsAAKOqJwOBWBWaQobWcQJ/yBTr2
         0jF1mV2TuS9TXzkZzWrdJKKiKeW6zKlm2qLTDUqcQjjrIIes5HpnXK3UQ6WIQOG3kqWi
         IkjMa67ikd5Xr92WTsyE1sdqiFMoKRq33PGda5UQ2cdqxvm32u5stgqcI7iKEZhfvjfx
         cxkTaEVrWrsEj3MMmcjQbGi3NCsJUAbnICLO+RBJYFwrZYA5Ynsdt6H4TKwOrQ22R8Pt
         KrNijTY0Q2plalqv5jpqfx5Rpv0B+chrKxYKdymmxwM8UKldX4yPqiFSUaFlNz7u1Vuc
         VtsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427199; x=1798031999;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=PiEcf98tttFjhZpwEm+VQF6dSJF78Vq6SuputvynXz3T3rNHa/CBrpzs3qxGjGZTG0
         dysFvL9anYlGrpg8Nm8/oCR3dNjEznZX6tHPzeiyvi8LYaTkthQo2eKaCbmt8AdCZ8g5
         yNbplnvwhE6MeRyRqDqe4DSjlub+sDmowEYM7+1Ss7V/QCwXRKkcYwqRrr/hJoeSxKIO
         QQ1y6N99XA4HdVl6DVS9ewAg1ntxvRZH5redA/ncUkzKeQUXpMcao3KRoSAtQIYnOkn7
         Ayx24JCXwmVC4dqGShHX6z41nMATC/JuI0hWYqP8oNjqnpuYMytw2vd9e3Ix0t6/w2FT
         LeWA==
X-Forwarded-Encrypted: i=1; AL+hErGOy41KSQ3UUHn9AWlAJU3I2XQiXlqS0WjZSL2EfLfJL0A1wV1LKFmayF4sw9hzIHXLwp+xk1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnni3hAu10sQIMskDUmHJiuNcF8UkyX1FUR8CSXafMUHY0AuBt
	NxhQZfz9rA+NgwgPWa60Y5Jy7w4Q0f1wgqsLrmPsUJfKmqCdjWZMWHnW
X-Gm-Gg: AZFdTZfYhMojHrtPYy0RNe1ArytVvLZieK5UuC3Yk6O9VkvmSBP+QynyYo+p+4Obp/d
	M2jabjb/HJiAsHXPzOxq4BcNRj02DVcdg66tiKkTT4XeLtjrboFJeRnnoGnWdrjH0bqiUR0Jubl
	PBqO1ejVx7eG+9TTDwH5j+0WeD7BMeqsbbNrJ304NhYlVkZxtepYBltF6KWFUKFowzOonbOPgrr
	JZWlF6dusPLImb3vEIUNCeK8IUsdYvBo1JpwBZ1bB0zpsxNLQCQA2jBRxBEQFeDddGmePlK3W7y
	Wm/uq3C7qAs545Ae4LC4M9LwOal+crehfwYc+tmho5FKGMy68OaOoUgrzUdFugti5IhmfJpK3wN
	JC7KYdc0pEcqwFjI/+r+BqWlXsLTnkrMgzKOU3zsVHhUVDL/JqljbWwnO/4RHzJ4bUkH3WfHnwX
	2eiVCwemSMFfTZVnja+mbayhnndcpVL/OJYRXwRD6hVs7+iQD/RpQ1wcfaz+SDYrWpdykMUXOdn
	dfcOUWk1Z6n7N1q7Z3IICq1alWD4rutYdILDjeDQic4iJZ3FwMmxu7J4wRVueMEZyrK4dgS4gQV
	TUBmuwiGnSpvkOHWOdSrD2yd4aPMvJCR4zWh/SDl7zvoli0YaZ9dgn3hcKNqgUyVcZUmrNOngKE
	xC2DNvysagnRBUxV5+OTsq40k/8MwNYb0ZoHOxQ==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd93a181b0mr41499835e9.11.1797427199062;
        Wed, 16 Dec 2026 05:19:59 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm56363635e9.2.2026.12.16.05.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:19:58 -0800 (PST)
Message-ID: <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
X-Google-Original-Message-ID: <ayKP-pgG6rbisa6n@Ansuel-XPS.>
Date: Wed, 16 Dec 2026 14:19:54 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq
 scaling
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
 <ayKO32b5kfNxaWAM@lore-desk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKO32b5kfNxaWAM@lore-desk>

On Wed, Dec 16, 2026 at 02:15:11PM +0100, Lorenzo Bianconi wrote:
> > The NPU can scale to different operating state from idle to normal to
> > turbo. Attach a passive devfreq that will scale the NPU frequency with the
> > CPU with the use of OPP table and opp-required properties.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
> >  include/linux/soc/airoha/airoha_offload.h |  3 ++
> >  2 files changed, 62 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> > index 4d3195eb00f7..107b2ed61273 100644
> > --- a/drivers/net/ethernet/airoha/airoha_npu.c
> > +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> > @@ -12,6 +12,8 @@
> >  #include <linux/of_platform.h>
> >  #include <linux/of_reserved_mem.h>
> >  #include <linux/regmap.h>
> > +#include <linux/pm_opp.h>
> > +#include <linux/clk.h>
> >  
> >  #include "airoha_eth.h"
> >  
> > @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
> >  }
> >  EXPORT_SYMBOL_GPL(airoha_npu_put);
> >  
> > +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	*freq = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> > +				     u32 flags)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	return clk_set_rate(npu->clk, *freq);
> > +}
> > +
> > +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> > +					     struct devfreq_dev_status *stat)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	stat->busy_time = 0;
> > +	stat->total_time = 0;
> > +	stat->current_frequency = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
> > +	.target = airoha_npu_devfreq_target,
> > +	.get_dev_status = airoha_npu_devfreq_get_dev_status,
> > +	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
> > +};
> > +
> > +static int airoha_npu_devfreq_probe(struct device *dev)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +	struct devfreq *devfreq;
> > +	int ret;
> > +
> > +	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
> > +	if (IS_ERR(npu->clk))
> > +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> > +
> > +	ret = devm_pm_opp_of_add_table(dev);
> 
> I guess this change is not backward compatible since the device probe will fail
> if the OPP table is not defined, right?
>

Yes you are right... The idea is that if clock is there then OPP should be
also there. Maybe I can update the DT patch and make it a required
property?

But still I think code should account this right? So -ENODEV should be
ignored and return early... 
 
> 
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> > +
> > +	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> > +	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> > +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> > +
> > +	return PTR_ERR_OR_ZERO(devfreq);
> > +}
> > +
> >  static const struct airoha_npu_soc_data en7581_npu_soc_data = {
> >  	.fw_rv32 = {
> >  		.name = NPU_EN7581_FIRMWARE_RV32,
> > @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
> >  
> >  	platform_set_drvdata(pdev, npu);
> >  
> > -	return 0;
> > +	return airoha_npu_devfreq_probe(dev);
> >  }
> >  
> >  static struct platform_driver airoha_npu_driver = {
> > diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
> > index 7589fccfeef6..ac776dc31487 100644
> > --- a/include/linux/soc/airoha/airoha_offload.h
> > +++ b/include/linux/soc/airoha/airoha_offload.h
> > @@ -6,6 +6,7 @@
> >  #ifndef AIROHA_OFFLOAD_H
> >  #define AIROHA_OFFLOAD_H
> >  
> > +#include <linux/devfreq.h>
> >  #include <linux/skbuff.h>
> >  #include <linux/spinlock.h>
> >  #include <linux/workqueue.h>
> > @@ -167,6 +168,8 @@ struct airoha_npu {
> >  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
> >  	struct device *dev;
> >  	struct regmap *regmap;
> > +	struct clk *clk;
> > +	struct devfreq_passive_data gov_data;
> >  
> >  	struct airoha_npu_core {
> >  		struct airoha_npu *npu;
> > -- 
> > 2.55.0
> > 



-- 
	Ansuel
