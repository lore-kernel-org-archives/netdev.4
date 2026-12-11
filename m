Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979649;
	b=y5qrT/1AzEIgSDBcxxgTYQznHpBA00uzHxh8THS6tlZ9NFLJr/hUAqdfLfZrbmpFBUYk
	 iTaAhJ8xHEyB7u7MHAgCTeE5fe3wxr7iCURsWR44inMav5doB5QIpmWYyTvHc6i8WXoWa
	 gZWxlJ7zUu48nrIMKx/hRX1m89/7viLbgNEiMhR7yQxkyTmixgLiHTGjqidxuxz/l+Ce3
	 +bkX88zH3HygNdNDP5VctzSJ9D79VIhau1khjLbcF9h67M9DodrwRPP/vvKd9U14X6ilO
	 hMGT4E58FdW52q/Nu9FgbZBPrbr2qfClUA9BNwpe1ZP58RiT+qHLLmbMgQNpJHR5BWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979649;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
	b=XrVrLsYR8hv8pYzgYMn23pDFn4hT8eRc7w+5MvzyglLyKu9GVKOfYZZLhn59VkXRJYmF
	 D87BcQyW6hB4yBOvjqaD7RUbnXTpGj5lfD9JTUEHng5+jxzbxO+2FrPcSZOTVKFWY/cBq
	 aSHNqQlso1sMnVqXGV5QzdBb8LvmntkUwuu6kjIfnmZ3VHs62Lqea5m3bJR9n1Nvi+Vf4
	 iwqiobunGlw+jtGQ75pBRG0MknY3agMG/AWsSll8y9cfxQcv+RIExajgHK1sZPq57yloQ
	 LV7PtyRoODUTkgmNMwKZbWQmScpuAfHWGsJ6DoPW0Pkt1xAOfxaraDe+b3ZX7cmsFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsGEajIt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SIVRpy0c;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49AF606A680
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49AF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsGEajIt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SIVRpy0c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796979647;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
	b=NsGEajItnxNCRUJ9sDJxbHHu+YgwvcwfUjJcFLkRQr9OOSuufgzPSmTTa/9ZSdgDm05OOg
	Me5i25KQwj1sEfevDjw+yHHaqvjNvf/Wscmh/O2nogC7uclHnPvaSd4Z+sMdg2HLLB5cDE
	0Acso8PvTEj5TZxNPt5Otiy0gZ0TXG0=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-674-4K46YpqJOVa81cWJyIakeg-1; Fri, 11 Dec 2026 09:00:45 +0000
X-MC-Unique: 4K46YpqJOVa81cWJyIakeg-1
X-Mimecast-MFC-AGG-ID: 4K46YpqJOVa81cWJyIakeg_1796979644
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4903fc8537aso249802f8f.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796979644; x=1797584444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
        b=SIVRpy0c19gb8h9iQbYD7gBRKJWcYDNtuA32Gg0q1oWOHPHDIurFCwUZ+trcoqkKeL
         VaPzlI3BOehmR3tnDMpmcmq510U1GOdGhSTdkuQZFe1FBDIo/VI+uJsMLsKhwuSQG2w3
         kKe61jfFq/fM2oh4auBsqFy5IcNvq59GYQEx1+sJdZJySYc/jgd9Wy+Wg2+ARMhTnnRr
         eSoN3bdxKXCfArRnaOILQj9cqQ6jmQfOIVxK+ToTklKkcFaFYyaGlcu27KysvckHBaer
         mZVz6sJyB+wT5ObFucuGcMCGi8I++Ouf5IXFyJd6OisebD887CbtmAm5Cq9nydaY3oTT
         f4eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979644; x=1797584444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
        b=C1K663fZBBG2JkRXJzZ48KIuHG9gwidRG0wJuReEnrN8QMZ7ifMbRIsiO3K6QEHn2f
         98LYwB6cugRs7GeWOIgfJd+CjXov9dh4WQUPrrD33ipp+OEQ3jUJAJMQENghYMPp2W3B
         PZVMAzP6umf7AUzn/bQzJuxYVEniBV8CEHIqr7Wis8OEclULtH2eLaH4iAHwShN80pVd
         JaDTeEMrhjcev5Men7rEq4yBNqXEvd+dYJ92jToAPXvKy8h+X8Py3hjTtW84bwxkvTj0
         6yaVPghGBhHSyIXtWVei5bkBh79KtSqaz0ZAZ1SJgaQGscRBg6sfxD9bP1T9c0G1iBRY
         ws7g==
X-Forwarded-Encrypted: i=1; AL+hErE7vKB27pMhSn/V64zTmVwEurGBt/vhvFtnjsXLoRB+hv+oa8jAbl58cek035RZECXJJ7G16Cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUJUPJYEg8dFlM2+O75XEbookieS9EeOVEftZAhn5MGekx5AGx
	7TgKFIdACYXP5G9e4V3fntyu/ZFsXMs0W3uHOcC40SbhCo7NZNniKXDNRo8QaRHXpSupZ3g8iz3
	bgjQ6Ky4lt9Rp0A8QvMT+8x2a/ed4/eMyVKKcY7Q03aytIyR+qln4O87CIg==
X-Gm-Gg: AZFdTZcthavpwS8KRzThoixrW9ePhARptGOwTQfmxWGefYSuZaWl7jTDS/vsghJ66WE
	+TWdwpeSpFTC+IZTndNr6GzHcJLabVGtTyj3YnMd/QuL5+cRouzrbLWLsEdjB36N9WY9dgI3Vl/
	89iEVBkZN+BG3zdX6/6PB5cb0qfbtqUXP44hZVKmKcqoK7c6+h/L4BKIVEHvU2uEJIKbMnMn22y
	GbYDP78SVNC9JXxiaf10SnkKQKKbCNxd39wCmrEpqyk8MsejJMf6DAOVaJunaY/tMA55Cuq56on
	gAaGJbWYL81hQIlqr26L5pwj5tQxysb4XdkG/sifO+hp7JiEnUphjQZYn5XwEt61fFf8P6e00BC
	XD751UA9ZUZpShZqsryfW76XAx9yU3ol3B4nQBJITOJ2fRgGBgiU0V4YkcoJwkHenQ0uN3r3fL0
	22XYNPwZAIRmljMfphHP8eAIiO+wLzEsqiyYgjrLLusju/
X-Received: by 2002:a05:6000:2ad2:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e33d82bd6amr2008723f8f.40.1796979643100;
        Fri, 11 Dec 2026 01:00:43 -0800 (PST)
X-Received: by 2002:a05:6000:2ad2:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e33d82bd6amr2008601f8f.40.1796979641994;
        Fri, 11 Dec 2026 01:00:41 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm3957753f8f.18.2026.12.11.01.00.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:00:41 -0800 (PST)
Message-ID: <b565556a-cc59-4627-b9c7-c13a03d2450c@redhat.com>
Date: Fri, 11 Dec 2026 10:00:40 +0100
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
Subject: Re: pull-request: ieee802154 for net 2026-12-03
To: Stefan Schmidt <stefan@datenfreihafen.org>, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, kuba@kernel.org
References: <20261203111447.305861-1-stefan@datenfreihafen.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203111447.305861-1-stefan@datenfreihafen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 12:14, Stefan Schmidt wrote:
> An update from ieee802154 for your *net* tree:
> 
> Hui Peng fixed problems in the ca8210, cc2520 and mcr20a drivers.
> 
> Joas Antonio dos Santos ensured that frame submissions are handled correctly in
> corner cases for the atusb driver.
> 
> Wentao Liang fixes a pending urb in atusb and ensures references are relased in
> fakelb and phy.
> 
> This will be my last pull request for ieee802154, I am stepping down as
> maintainer. Miquel and Alex will review/ack patches on the list directly.
> It has been an interesting decade. So long, and thanks for all the fish.
I'm sorry for the latency.

Quickly skimming over the contents, most of the patches there address
issues broken from day-1 - with one notable exception.

We received explicit guidance from Linus to defer if possible this kind
of fixes, especially when the impact is low.

I'm wondering if make sense to pull this series _after_ rc8, so that it would
land into 7.5-rc1. WDYT?

/P



