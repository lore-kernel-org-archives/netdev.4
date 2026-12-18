Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553589;
	b=FD+BzppazgY+H4m5Cg2BZ6c3JCos8Qe93Z4h9vjupYgg7Hfj6R/IK2i3cpgNPoGo3Cgu
	 5m9o0dDigKRF9tzmuuwTcmTfd+d25Jj8yN0u2qFuP4olKtXHAowjZ5ZVMK+6hveIKYF1F
	 p6RA9R9OHfJsF/39wmMpVBrs39hahtx7x6nAP4tNGnaUXCkKF8RMC39cn0+DTYk8kcIAE
	 nIc0TVlEBVreToB5sxt7wa8hfVCjIqHiETePXAbGW9mB45+Cnsrh8EkLFCgKdzOclOf5L
	 dE8vy+l0J+JRqVh+wO6Ocnh/lzp6XJ5OfJa/vWaFKc20Lt4nvTY3wwGBcILVdzLaotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zYWyiSvCHcqE5FLcZJmCfaplNM+vTXIU3r1YBst8t3w=;
	b=TtkooiWZ4rzqBvnIf1ShtBTpnZbnv+QKfFO5Wao0pXE6AgHHRpinqmSUTcYVosYTpWEd
	 /9SV0RG02UrHxzMKj9HjJuKHwC82N3sTMjr42w0pvMnAhH/biHzB7bfi2S75MDzreGZx8
	 IGvb0Z6EITEOsOPH+usa9ONOvWd4JJNQbKawatkjsiWNj5h1JvLAOtwO2Uout7cmhzNIu
	 PE/iExClBULpLCuttjil4yuYGOlN6TOse6fUiH0C6ktEPMWI3GHHm2NBvefs2emsBSech
	 F+se7KT9J5kwinc21XEZD+qsXrGjhj1ZXM2mDWMrb82+HMAn3hEKctfbSmqffrm18aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=rFChiV4R;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E468A606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E468A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=rFChiV4R
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso1992214eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797553588; x=1798158388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zYWyiSvCHcqE5FLcZJmCfaplNM+vTXIU3r1YBst8t3w=;
        b=rFChiV4RVB7ehn/YrmK1lEQOQzbpgtvS50rgVRY/v4rDeqHptrysyVXLkx2qRMAcT/
         8TFLNlVa/t3P+2Zi/7WSFa717IYsOyL/F+vAmkym3Zlh4t4LS+jouHhnaZ/R2goOlTBp
         8XYyM8uIVug+rAE50fZM1jPPxmYs8HrRbsllJSxoe8+dUZsrPpJNcE187wtkXf2gbiJm
         ZIAzNjyrjVaNug78RMLL8AkXX93KRCo9VFLB6s9c6jlV4/4kZeIMWfTuiTiPB9xE/Dkw
         zF0BcrA5Eyxuej+tj9aaJQ7CVvdkfr/HPo4k1LONRz7ZDxjpQNF5SQcegjavGGJKY4l/
         r8IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553588; x=1798158388;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYWyiSvCHcqE5FLcZJmCfaplNM+vTXIU3r1YBst8t3w=;
        b=hX4Y+VjFNGRvbwlxhoLGaNibKPKaPKZxdFJA3+x0eIJNppF1dPV/56VMhR87W8//cD
         V/24loFImsmXsHTkyxd1YfaghCrbccpIC8vQHkIa82Q/EFFzc/zIH9PUFD4moKJ7A8bq
         VpKFZ0DwVRqVMbHhziWYYc88KO+fIbRB3Y2aApl5f7jQzoig5/fejSXaqKvCbhDqBH4L
         t7w2sNBSyn72URYliiTGwU9pEw44F1GRphhv9c7Rd4a/tyglomo9TeCnnLPmp2/JRTiv
         5YTuSdkAm1YGw4rGm14PpsyWBVp8cNqotRiHRhbX1m6dseRkyNtP0dWcdB1F4+VK1HJH
         e0JQ==
X-Forwarded-Encrypted: i=1; AL+hErEAsMAuKXjLootEpWC2HPfMLezUnW0hAROaD1/wUN2gy4IonwnfhJ9gHW0QKIabDvgMsJvPzSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN9WvPmuw4orYnkSLZigcsBdMUKh6U26Dx18A+wryhjgmpOxrS
	pt1bPUSTZMPXqTh8MpsOh/83ld8EOSywriZvnhZ9AI4592FXJbCaqT+dGbdAUDPzPtHB
X-Gm-Gg: AZFdTZcikGtGdN4wZbUyWCz24gKciUgg1NSP9Nhzg1wHlpQ3vGSWEs8KMHHQoWrrVx6
	UcrgL23JdrjE6VwdD3+FkHWYbVGVEg+mhsLZeyVA/c7hvfElAa0zQgQDzRO19K11oy0ZglzyUG9
	uYutsJyLXDK0naWvs3/kEZwB9hRbjF+WWPg97c7JumbPIxdVq7/Taw0doxrTtSRouJgEayLwLXX
	zOlBIVgiVGo7xLgyKRiSXrWJ45KoXa2vE5LCQJh85iejFb3jRQousUBjjQPlBP7qsfg777izm3A
	b4Lav0Z44q1Ve+dZCLsb3zv8MjH5R0/cppUDjnm7az5G+qOq2vzBG8I0pYwgtDya6L6gSzsn1DC
	HzNDdzkpEEiLNzxMsNx9e0X0RQn4+sT2pFFSvb2tEhkWRovjqePdsflPhEv/+BZbjgEGWDRyIcP
	WxEsmsu2epCfI5pKS13/BOfJjDscdHLlB4xGbxO2sW2+8EMVFdyqPbayiQ3FlLt5KxcFY7bknkM
	54EsnXZrEh7nBCAzJ3+sPVy2ZGIMflf2oFdxK9BEh0owNv0LuNOuhT0QciUHmUStI5IYyrxIsdU
	qhMkH247X2zT2zff/PP/eovqlwWC6NldV77JB/JUI6ZAXJzNQyQfrhlMh5d2iDtTaS1XMrEaV/3
	dWoBvb/XbEu/ffY0V3YJyEFmKPTZlxuXdEz0nOrPJjrEmho3NbmqS/sVPnRheMdOvEAv7xr2eyW
	87lSNeq521ZcG9l0vOXm+2E+ExQYrwMHpW
X-Received: by 2002:a05:7300:8b15:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38a72633ca9mr4188847eec.26.1797553587864;
        Thu, 17 Dec 2026 16:26:27 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm22515815eec.28.2026.12.17.16.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:26:27 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com,
 leonardi@redhat.com, niuxuewei.nxw@antgroup.com
Subject: Re: [PATCH net v3 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Date: Fri, 18 Dec 2026 09:26:21 +0900
Message-ID: <179755358177.2566576.3943961112439505646@ikotaslabs.com>
In-Reply-To: <ayRg1M/xW2G4hxuU@devvm29614.prn0.facebook.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
 <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
 <ayRg1M/xW2G4hxuU@devvm29614.prn0.facebook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

> After seeing it, I agree with your original suggestion to
> just skip by default, that way we can leave out the memory_available() /
> cgroup helpers?

Agreed. Making the test opt-in lets us drop those helpers.

Thanks,
Ryosuke
