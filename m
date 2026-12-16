Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413816;
	b=iWQqxUf+vO1Y+wl1r/M4r1JkHdP2x1kY61mAIk72t1qdLS2zbbZ9c/lZYWAlCX9E/nBE
	 uV+sg8eNYdIrwQU4f+pJCrfkKOjeEWtcOAqtLCyyLvrjfCuCsuNa4DP5WmU5zBXCCAEGC
	 QrHPmn0OsDPugUnRgWyRXCt2xlx1eVPH3Vfea2kdncfdUzqw0myJEd+t0cHCbWkj5zgVv
	 6a1fhX4mJOlj8BEnOtEetKBGNRZEUBc/zH1YTSwRmZLzIAHatbm+gx/563HFMuer6BeFK
	 dGZOnqdsN7yS9mrI+HbIqvLcKkrSvzYPsqC0vC/1IQcEWDgc6XkPAaZ0pShwMriihtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
	b=Dr36owhXYeHhe6g8SwVtFCMKhYfM9c0asOQKJIJdkIDmvSa8/ySnYYEAlu0O812F+Vtz
	 pkY2akRZWHIpv5Mhbs0PaXqHWC8hKbiq40/xZkNPXiYgBZmjAZiMG8AjNMoAt2BYdosnu
	 Q2Yuyx5q60ElTzmbEj8Vb3oDEFoxmd2saTmvqUg2PyXupKpdQWa1auSzsS0kYLr9vtg2Y
	 l7YoffB4WyWLQfgjyUhHJCMC4K1p5mZ0YfAzQPDfo+1m7vvudCdZs7aE+ULQhWoJrFb1B
	 8HKulRc1PuDNOZTEHTchnEV8oqLq8DTcg+g7ru1iwIBi2RdWuedr7JG32M6fuNOa8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA576606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA576606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1316492f8f.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797413814; x=1798018614; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=TawYTUalibnP9uOkoMSZlM8Od9LZ/LbFUcxJBOk6e8uKttxJXwfglp5KHe6UvDTfrK
         Uzei01X4cb+XAy1ZZtzhHlE1GR5+wFbebca86yq/M4Dv1bPTmRce1tIrxE5nDbDLptG+
         tVVeQbOZ8hyJ5eg/AcrPmQUVQBIqn5tFC9xPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413814; x=1798018614;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=IqTaIAlVzpgOuUElaPPxwEbXoOyG+Ly4RCGaSjBS4JYGT0vhY4/lir+S6wz6zG4VMi
         wttrteYb+6R8e+NpDuP/Z8pM/7KCctzBzY8QXYgL2MP8Up/opxAk9WsJJu1ppDhjZILM
         rSC0N6wKjzKaVqDu8uaTMtbnpRb0CahVR6WxN0g9EBRtrQ4+WijxESQET1VfcDNbCZR4
         uHOxjKzrYhm4UnC/5QEge846JkIJ1hedZRoSnu7HZIri0FzUZnoR/zBPfUAnVCqv2vQT
         cY5dwkcHdvaRg5emgcckepwpUZnMR0FBK4EVNIHCmFQjvEeGhgRsSH7wWqS7BDVLkghw
         h00Q==
X-Forwarded-Encrypted: i=1; AL+hErHvrXBCgwUvBnzsAkFmXDLIThWsSlECk3FJ9un0j2KYxwaMh9KmMv0vwppYIUboQeDiMc4UwAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uESviUQOfWI196J2j3Y6CSObMEeRgJeAJZZislljnU5shYnwKyX
	s2N3rSKCqlBSccDQ+XB3gvHYlqGNzOk1UwB330rBhPKEavRdJl8ppxh+rTgvwCbD1oc=
X-Gm-Gg: AZFdTZe9Y4yxO5fMaKXlMOFBaC+hBjsG1kfpGReWwS4X74FXmvWSTGkJ/JvzdMC4uwV
	Co8455XGq1RAggZTlvfcwjlaLgVcmTI0FL9qQ5JeRk5odOt7uarPyCS0vluW8WgPqeba0kcPNfB
	vSYLj4IHHXtlQEBiERohjiJ8QPkKzyn9y/qkMf5KGALiNLY1QhsPn/a2l7LVeScnviz91vdXAhq
	uMTB3HhAlBDvOljJWwgK5qJHqciboC26Txwrcry1X+MgGp8iykREwJcWiUeBpS32Hg00veKoohZ
	M/FavK/OW7m+/Vw+jDF1ArmRVp7pPxLpj+yVhAxQXczdVPNeL6aoptiZ24zRQg5pd0V+K3tAHZL
	e/blUdy0CyVObfXybsa9AfYybRgKnpWtCqZz99pHu3DtlZRCzf+zLl0IqMg6g2XTANJx7S5mIkC
	2yShrQieRLiepQ9K4NyuaWv3d3ZUTi5A7Fb2g+WUlFkJ8+9EDXL9AN249S3xk9vYM7wvvfrjSjH
	5/16leUulNcUbuwm4dxj8vyNyTcBEAmEFRFyMaFxSM1g78atibLSvMG3RBCPqNcvxTRl56FE322
	qmdp29wSIY7PFp8TYOXMaPJGMZ3iVvLrNh/4asdlCeXc34yX5RluAATYipnMhzhzPEUVTvO71Gk
	z1Pim28/mrtBrJyi9WP/3n6txDzPc9JXc5AHXH5GM5JUOS4OLjx/f6R/ZkxyRhHlBEfVEZvomJX
	J8Ic7J/tJO068VnXxBt9N/QCf6/TFgEyNxXiM6sx8HpsAovbSSqNmMbyu0feRyDJ7C14TWQcJuc
	OxIMXdHBMyZchGeQjXZeKAbjx24Okflt7ZW2Wuut8Tr
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2798388f8f.40.1797413814214;
        Wed, 16 Dec 2026 01:36:54 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm4289568f8f.13.2026.12.16.01.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:36:53 -0800 (PST)
Date: Wed, 16 Dec 2026 09:36:52 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayJXFtReS0gBtPGd@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local> <ayJKpBwWfTEwUjnf@chrisdown.name>
 <ayJXFtReS0gBtPGd@ashevche-desk.local>
Message-ID: <ayJbtNe3XTUDfMOz@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andy,

Andy Shevchenko writes:
>So, everything that depends on it from user space will be broken.

Hmm? The renaming in general comes from 0d97bae9abbe ("netconsole: register
one console per target") and not from this series. Or are you referring to
something else?

The commit message for that series already says that console=netcon0 no
longer refers to netconsole and shows the new /proc/consoles output.

Or did I miss your point?

Thanks!

Chris
