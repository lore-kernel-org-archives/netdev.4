Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908854;
	b=yY1TNIKvUO1nvLFEUrzlhGV4qqS9SSPHTSDXsqbRBY+8to0HY0uyM9TYPIPLR6I9DD4b
	 7Q3bpdrkFnbKvIxmDa7OS6RBFHF7Du1OzxtAdRAC+xYNzX9W9BURFTtB8Q5QWh7relV1M
	 hPYRTmrsKuK91Y3e0iwhJ6Z4qAGOqrl622xv8nsfL5o4Rx9lkToFPUIMGFpiBOrO5+qf+
	 B22YvlqjkpS9B4TeSB99V6e6KrlFWJWIdrSE1DUJqXSD3Jqaq56jK43/+pX7U4ToNJQYU
	 PQcF8wW8c8pmqUxv7HtI1n4AHiTe/NrrqE1f3IEOwB7DQaMbFOkKgv8FbnhnbTRFO3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
	b=Lt88Cvi6/c96wONub23TiwHiGuXFZj/FvjNOqIkiOJvGLMdjAXaImmHezbKF/Z4kmuh3
	 GB6dTBxl3PTrpwJtJstGzrLRiuLoHZ22U37XuIcMmjZZC1S3FsSbylaUpGUJH1UGzOqLu
	 NWRDYm8NRyVFRlbO++7rEvZ2LIXePHkonRxYCSeuvQ/UgXmeXqVK8Cq9ff7M8FA5OTuE8
	 Yg/dc7tmFdQxVMR7YWEOcTG8/zir+3ljiejkbKJciG5iGICJgbBRPlFnadS7hsVBtTI7K
	 A09OXb6dYUGeF+Ga9otUq1PAp+1cMpgW2IKkzYDO7BOF70YoRuj5AXUVhmf1wRqCjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8926D606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8926D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-85ac281604dso343688a34.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796908852; x=1797513652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=KtBS2zOjaIzFj0zIAy04TZZmZzu/3/R0bTgEqu8LydQwOkV/zHtNDYoE7pgmX5MvqB
         TqBb3t5eivqAfPrLEDKLYCxJcGhnpzxp7wIKu4zo1D1QUpJWzfNhfaTBbdSJi0f3U6Zn
         7PSZcWLKIVaEuGWJ1DRs4+oo+sTLNYUglZYH1pP/WECXkVJ3r0y+kjBruQHCbJihNszS
         GSLDBDhsqgCVS6Et3xY4NpHSn3mcSh5xVJawrslYUmaRhjvSbWwuI7t9unzSvwnE/b8k
         4VUfVQIA81QkafjOaHDM2A/DS8O6psUYoDoCU6C294vi8XH0YZyOQQWhHLeluOMEa3GX
         nUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908852; x=1797513652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=FNf5dC3g6Dx30uZuCvIN+seCnH9M1zUneW8QNpmICtbCHPZjBSftZ5+qx2VPoLJIzd
         kWr0Bf/WeAnqowntmSOhHZ18P9mfn6qRkf0WsPltwGAERux+12NzEAamKSniP6REBnBb
         Tylk/mUdNPrr110fR0EhVlu2dODXeh7ZY/d5JTd5P6GL3+N9x94Kt2lw3+FYwuooCkZP
         OHSQwCOd+MeC0wIWcoMgAtHcEKMxh4wxnqSk+ZbjNo2+kCs3WEWvW+o/Xfp/lYEXu2HI
         Fm9E5ESXhvA29DpVNQeboyk6JyfORW2sfzkeUiYMR/p9rIo5ykBw0xULs7Po7ykp2iQm
         xomw==
X-Forwarded-Encrypted: i=1; AL+hErFIW7PMd9xeCXYIwPc2ClgCd9sctaKGZxBReB745Vkq1aCteN7sblKKhkqTPNPwUpyDbT569ik=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AVY9H3qU7UuGjlA6+b/p5I3/QTCR8w0gOJSbsWCZwXSy7/n6B
	UjHEPF4+9Ky4Ectj/igfaCAE1NyCdimE/ertriMvmOqivq8hshAbnPUE7RV3FWjKOu8=
X-Gm-Gg: AZFdTZcGZxIhlgdImt5S+LgtSqyvpBKypjk7BPosu5c3bmX2vye4BOuqVJY0AWX/Rja
	Q5kLyDquk4n2ZSNKfRJo8hIvPDk56ie8I8jANX7eHgHmLCLQnZzIO8BwER89LwIrN6wlcSRBc6k
	7On9hO3/gddGM902y9m7uAmusG8VJWmdy+qZu6NX82ILeOC2MsTIl1dEwlHk/LuPGjLzHmhDDxC
	2NXrMPy/q+3WdknHNCXZ6uiniXxi9kEN2OdLnWFbXpnbTrpP8iNpwMFqUJwL+YRhAatVcg1/l8v
	qf9+D/ns+TDsSMOt010sa3ApnEdW/CmpEGNjlEngeoRQDSmWFlPjfy/QiUFXtaQx5tGpdrZSc86
	T2V63rlW6vSq71DGz+uCW2he+uNA/ftTxZCWkQe9kMomk2F/JCUz8Awi1TQBBw1ymS/7sUxBASB
	R7AuzjUroIbcvkPiGrRZBruHs6i96mcid7o1ZQNuskW+akU72x3i6g0UUUkh8LaRHxcsQeP0D7t
	kHrzo/zlfSmWYLZ68Cz2j44nZuIL/+KX2OSRhfh0DG8eVN0dSjIFkCl5ckSv3uhln2XvYlFJH52
	6SxhWZCyjafiVqoxe+buqDsh22m/IiFB
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392;
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>
