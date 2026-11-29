Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976770;
	b=yrUONHNrx0UT5/DtY+GvJc5uB14WalSRtV8za3L9SiGYQnwTEVa4d6pGYCN5IY77cmf5
	 VM9LW6lNL4Yw+SZ/NPcR/zFTfvXQ0raLaEODXzAEuQEKtN+8AkTsbnnx4U5o3ewFsQq5W
	 GybXa2YBg5pOt2WRORyQ3I4ZTMdW6YtZ/iwEKN23kDvnuAXWdS6Aoi4L0H57kpIKDMUfQ
	 zGn7Flw7ICGo7giDe1cd9hON1zZp/+tdQYmzl5PXjjixxd0qFYd9dSyIYUW51cES8T60U
	 gviuUmdA4B3/NKaNeSoBS0+8BKe/K5AHaFTlAvfywZCi7zPc62HMRExfZst9x/q11gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ivcb9wuRArh25WU93x99Ec2ap4Q3L13R78HzLH6Z3WU=;
	b=wQo3uAVgZxmewHNsgbxf5/ZaSWT4apDJKzJw6lUT3nZz85o6MQ06luwY3FRp152Ea/xc
	 9g3Nj9ZMRI/VxhVJtAlKsJv9enB+yNdWyncDqBscjZa8pJr2Q9X0TcUE+Ai0kMoIwvZFR
	 1NhCKzYgmbd1+BoSKHF52feMqU3a3VOkLqfSaKERRPx+f2kk6mje1RIXo7YPNGP9/qvWF
	 Pnkpz2n5jeZulVigBbdT/YsK7ZYpNXjFOaLmUbbDgovPuOHG115PeW/pTj+EjDwmoe/Yu
	 syWB829EflSPAl5mjQveqytkRHMxxsEthJ3tli/cZbBPL6dHgLf8b10+gqrn1+45G/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdwaLJ5e;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97DD606A339
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 18:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdwaLJ5e
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3831d564bcfso3395901eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 10:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795976769; x=1796581569; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ivcb9wuRArh25WU93x99Ec2ap4Q3L13R78HzLH6Z3WU=;
        b=QdwaLJ5eQtuji3ZdvTlWuTwDLx1T/fgzTCQDET/o/7eMlQyHZD9sStRiFBP0Vm3WGC
         VbaEwhuHhingdGhscGNGvcAtT3lf3dxhH4qop6Un6A0VaNPt8PPpf56WG41IHlqX1FpW
         gviLMcMxbodTdW8dMjdUr4ycPnfRhaVU54E1wmJkHqhmH2Wah+Tz7Xw4H7l6vTuygbyH
         +1tagYBGT6THahe7XBkt0vmnK6WWSbS9vkibOfC7q7UneFkIp5BcsqHrPEKJ1cfrWYdZ
         MsU2MQXV/qssVOmIBcaaEYrDznwEoPDkwUPQMVLnDOvOakKg94sVr/XQTmSe/M0rpsCI
         JNwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795976769; x=1796581569;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ivcb9wuRArh25WU93x99Ec2ap4Q3L13R78HzLH6Z3WU=;
        b=ZKaMBEVRaFee8+TEjNPc6wIgPxZyZatF7RCqyA2O41x0mJeOEJcttk2cw2V+gLkmH8
         7uniTyYkmFoVp0TmzZ1M4u1WilWff8IpkmwMqREcksARYJX1jm4b0sIx+OV1W3oHhBxO
         4/06Kbh3/2APBmZd8l5c1zdf7qRN19kgPXB8CtUR2HZhvOixfDCQtPIcAJlW2bXJFL8o
         JsEFrdvgzS2t+pIncM7p/OpEr52bw/9KAY/b5a6q1Go1a6ekJ9zU0RMjyHmRq+6pfvGu
         WL0OlsTSKWc7BUenEWmKa2n4jcU9HcTNg4PrZvaBeolR4tmIQW7CPiyG0y2hF/JZ+VGn
         JWBQ==
X-Forwarded-Encrypted: i=1; AL+hErH5HaoZyCJ6FbSymGAbAh1BcxSjEsose6+ohEPvlj3MU99ewKIKfH074PSkLVB+w1PcteybdzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oPjxZyW7qttGP2+MbHxkNSzfb3m2EQPhHsXqO+byMFQgbD2QR
	lbY+GNM8MI/yRwzfKtigSvlopWFnqJk22l1ahLX5rFyFGZ4CPimSTGyt
X-Gm-Gg: AZFdTZdUf2xduK9fdfMnYOe0gS1SuoVeYCfbgOMOZX55/OjOcMEkMd3K0Ixm6asK5ZT
	KY5/0ebrgmq/gZo+DKYnm3KUVrEGlizPLiEMxIJkWvDxfGO/gYC9L7ZG2x20/70ek0h2qlwTZTN
	xkaW5e8BuhcSVZJQ9DFmfj2n+DIu3FzmANcdZsDboYvlzqVoL6eRFwvhLfUDfcoFL2P0+3/B5l5
	euNzUSXBlBmCX2h2CBNHSzvSa3MxSrHBFUBcQ9Bqdkrhqbg2jjfTUvHnpKEBxeuiyU6ailTM7M+
	V8n03XkVcvzEf+EzUIzDXIAhtTcgAf8DF0FvwBlzZzIjWuy8cyWmLL65DV6peCT0g0FQHZls2h9
	5zF5nHVBkfFdlldn48DJ2VBjNtG6G7n3FV7E4uK69TGXXTlGM6VSym6GPceKMx9Hl7SN87pCsIj
	uHYBh7aJqEILwy3WMR/3pIoBq6/Y5DlgyxksuEJmKc4f1+Xna6AqiDcmDo3/2504veRANBDMd6q
	n+X8bJndNGEXgH+/d52RdlLO3TjY/oK+Z3FHobn6OuZ53yhY1aOlNJvZXNzXzJXUVXcS/Yx148s
	h2wVhmoHPwuQL3uU3wI1BRI=
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id 5a478bee46e88-386a72872d3mr24724909eec.17.1795976768754;
        Sun, 29 Nov 2026 10:26:08 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6c::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm90811491eec.15.2026.11.29.10.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:26:08 -0800 (PST)
Date: Sun, 29 Nov 2026 10:24:32 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: "kuba@kernel.org" <kuba@kernel.org>, netdev@vger.kernel.org, 
	sashiko@lists.linux.dev
Subject: Re: [BUG] netdev-ai Sashiko instance failing to fetch threads
 (Failed)
Message-ID: <awxtxa4_T73zqxPA@devvm16445.scu0.facebook.com>
References: <90f997b8-9862-41f2-9577-f935fad75041.ref@yahoo.com>
 <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>
 <awuiWdX9IgN4UGsG@devvm16445.scu0.facebook.com>
 <b223f6f6-d210-42d4-a31f-604a9bbbbada@yahoo.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b223f6f6-d210-42d4-a31f-604a9bbbbada@yahoo.com>

On 11/29, Mieczyslaw Nalewaj wrote:
> On 11/29/2026 4:56 AM, Stanislav Fomichev wrote:
> > On 11/28, Mieczyslaw Nalewaj wrote:
> >> Hi Jakub,
> >>
> >> It looks like the netdev-ai Sashiko instance (https://netdev-ai.bots.linux.dev/sashiko/) at linux.dev is currently failing to fetch incoming threads from the mailing list (while the main sashiko.dev instance is working fine).
> >> All recent entries are stuck in the "Fetching thread ..." state and immediately end up with "0/0 Failed" (author: unknown).
> >> Recent examples from today (2026-11-28):
> >> • 20261128080700.3828378-1-kuniyu@google.com
> >> • 20261128083639.1404522-1-yuyanghuang@google.com
> >> • 20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org
> >>
> >> Could you take a look at the fetcher service / logs on netdev-ai?
> > 
> > Looks like lore is returning 403 due to missing user agent. I have
> > fixed/patched and re-triggered all 80-ish failed series. Will check
> > tomorrow to see if anything good came out of it.
> 
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129020508.70428-1-zhaogongyi%252540bytedance.com%40sashiko.local remains to be retried.

Please ignore it, it is a left over from me trying to fix the real one:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129020508.70428-1-zhaogongyi%40bytedance.com
