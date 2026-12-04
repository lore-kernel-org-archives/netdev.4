Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391648;
	b=MVCR/w951qWcUkFnTiVOTe/oFe/bFOpIA1LfgQcxsyh3Xj74gmM2FZa74ihz0u18qxZo
	 HnNvoD47qTJ1NufVClhM7bT0kHqwmWll8VouT1kMqcTCfnTV6ZxeYami9/DcZOVCrxmPg
	 bkQqSn3G0pIqiWi1zzl8wUFTcMPKZjYqbKfUYRNYgi1KjYK2IbmZFo6La7+XKByDLqpdN
	 t4022+y7cjmkOFkq0LnQj8cKNjLgPh92p+tIyJbW7olkgB4b8Ms0hdvELhYMVTQE1zPfb
	 y1PmJDvvMSNMNq7klNY9eWxc7OqbEdd6ie4NsSoq3u1UUi0ExrNTWOXBOcrlM+rB46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=wi5Lw1FQ262boEm+HuaBlfjbezqShoWmDzM9V1klJ2M=;
	b=DKaG8Mr17dSErJo93tIxHtxmW8Ep/d2+X4jhRLHaqfFRDoc3fXqsh9xHndK/jE27irIP
	 u0r8pvC+rWsFuSDN+q474vddijuJ2gfz18iG+xE9z8YMKl94FwU+ETDcuI57nFjIIIm37
	 5eAcEHZlVgLiEVJi+exICcGUqi4DB73xvQd+s60lhMa7LyfOmbjb3ReBwavCVFGVhYyf0
	 +IinEpyfUTB8sPSKuY2BncmZMuWWfUQLKGZSECK6gKEkbiheUmu3f2C81LYaa0dtF7YOx
	 pI5XempTA/tw9TLsmWVSIN5C0El2ihfEV+/MnYpB0zLy8zM1fd6k7h6FE+laDEtQXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDI1vTzu;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9504606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 13:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9504606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDI1vTzu
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9217fbf97fbso10276616d6.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 05:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391646; x=1796996446; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wi5Lw1FQ262boEm+HuaBlfjbezqShoWmDzM9V1klJ2M=;
        b=DDI1vTzuxGP8gwvE4w9W37ccYA2xcoU1+Gh0OSt2rCZSgqilYrwqRsOPvyKJSSdHAl
         atF33/ewc9LUW1Yv5kAQQ4rWNaMSxcnHBOd1Pe9MNHU0jzQs8dlwzIxinNj1uVkFxOfc
         0J6giwu057a55nPMxGfUkOrHWlBC+VD6YrIVuuZV9r4gNMX1vf34HJJnB+VLFobHaZv3
         RtsvTpdtfmXqGw+mN/JF9WuaeLYW0s58joc9FpZjExGI6lCb17EzhKtGUWpoyBsly9n8
         oel2stfAbu+rQcZHPhvFYqmbBDO+chcbrdFipz9sKqsbzZ5hrJletKS6DqX9Z3t6XQqr
         eqag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391646; x=1796996446;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wi5Lw1FQ262boEm+HuaBlfjbezqShoWmDzM9V1klJ2M=;
        b=MKugjIps2Ms6n2W1vTwZ4WpQMtBoilV8pBmK6qAsGA72S+gJt1jNfn2Xm2gYSJ5mrN
         kodCKpXFSDENZilGoo/9PnxXBXVcgjSixS5TpzNjRg2jVFFYn0TqeTaRK48btqLsD1jc
         UED7Nhfzk0UVt2/KRBrSVH9/WrcGR5p/zTs2Pfx0hBlYnFEujAogLtRMlcG26YKO9CjN
         sLarMdaiOsV57XqfTPCRk6Cpku09S+Q62pa3frmvLJr6EP0e3pTj8jcH6mFj+/+Gx7GB
         XacKM/JVKYrQ8UUcXbHYqDbG1sWJxd8zzxffFGU2I4Eiu0SJN95lvZSuHctma16DEjDF
         YXyA==
X-Forwarded-Encrypted: i=1; AL+hErFrg9U76XcfXzEvmx4dFNG57hN018tYoW0Gpj7cPF1peWwveUpIxR3Rg0eEJF4RNbqQK0ON+5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWeRwt4oL/f8SjThbgMdcAms97GJZY3mn8Xm5f5QRIUw4UqGMd
	/VO+Q3+Q7jEQCCEtUIz/lGLLZwJvzp9yeTO7zO8j57Bm9hXH5jTTGbDZ
X-Gm-Gg: AZFdTZfRhcVXIcxO0CTkKYSA7zcglSoxSVwgGjNtQ3jR4ywMBMhRHzmAYRN91OCelrj
	Az98Agn4smOIfm8DX8wgsMxGWeZi0T4tsxyWKDRQYq6WzNIPUX9cgHz9gfA4VgYCSFcYTy5bD0U
	VAUiS883In/XlZXpiJ0IwLqjDWjD1iv97tAtS6sG0Y5+vLsrMP0MKF1G5TurlSESlcV8G+bKjpL
	XnzKih4yRjBaVGry8/na9dROcb4gFM/PLgFXx6/81+REYnw2PIF0d6hAjh+iQ9EoFjtdo+Lote3
	FvaMmd7UAGTpK+QA9SK+zLIv/tr7Lw2x1ZIwXj9CafarqZMn6tqqLkU7bUwXRt1bYyp2J3XX7i3
	8DisoL9jq3w3l9YR92fxx9R04SFtephtAwsCN+a3tlDo3vj4yjC/2CzCvPiSheKVSJioS/nP89x
	TSE9f+tmQHMpaqAesrvTEnvC2KVc8qHKiuKhhTI3erV7sTnlqhDp+EwRHyPVJsq5bVe0n+TWMJE
	zNtA87aSZufMA6SSJfr5OU8s6+SMVHtfVkLODFulkhtnQb3fuzymebqpQOHhVnJDASPP3j7L01c
	YL/JUqL7G0i3GWJtugoMNdpv3fhFs2hbdtj/8WfGPEXPhXAj0CC4ju8=
X-Received: by 2002:ad4:4ea4:0:b0:921:dfc6:5f43 with SMTP id 6a1803df08f44-921e23b0815mr32257186d6.7.1796391646377;
        Fri, 04 Dec 2026 05:40:46 -0800 (PST)
Received: from smtpclient.apple ([45.11.230.80])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e0596e02sm22898096d6.30.2026.12.04.05.40.35
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:40:45 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v4] net/sched: cbs: perform rate conversions in signed
 64-bit arithmetic
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <179638527754.3146.11550286389900504432@kernel.org>
Date: Fri, 4 Dec 2026 21:40:21 +0800
Cc: vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <C5D0F186-338C-4362-A478-8A091FCB9C6E@gmail.com>
References: <20261201085406.228-1-163wangjack@gmail.com>
 <179638527754.3146.11550286389900504432@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3864.600.51.1.1)

The high problem sashiko pointed already being addressed by Mohamed =
Dawod in separate patch

For the two Low items, I will address both in v5.

JW..

pw-bot: cr
